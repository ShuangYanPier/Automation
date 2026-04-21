# -*- coding: utf-8 -*-
"""
2023/03/ first version by @author: chuj@certusnet.com.cn

"""

try:
    from .logger import Logging
    from .xml_parser import ReadXmlStringToDict
except:
    from logger import Logging
    from xml_parser import ReadXmlStringToDict

import re
import os


class ReadPcapOmcOperateSoap(object):
    def __init__(self, log_path, log_file, info_type=["soap"], *args, **kwargs):
        """
        Get the http information.
        :param log_path: log path.
        :param log_file: log file.

        """
        self.log_path = log_path
        self.pcap_file = log_file
        __logger_name = os.path.basename(__file__)
        self.log = Logging(self.log_path, __logger_name).log()
        self.default_paras_flag = 0
        self.paras_result = []
        self.frame_paras_result = {}
        self.soap_info = ""
        self.info_type = info_type
        self.frame_regex = '^Frame\s+\d+:\s+\d+'
        self.default_paras = ["Arrival Time", "Epoch Time"]
        self.omc_soap_key_paras = ["GetParameterNames", "GetParameterValues",
                                   "SetParameterValues", "SetParameterValuesResponse",
                                   "AddObject", "AddObjectResponse",
                                   "DeleteObject", "DeleteObjectResponse",
                                   "EventCode", "GetParameterAttributesResponse",
                                   "SetParameterAttributesResponse"]

    def get_message(self, frame):
        line_num = 0
        for line in frame:
            for key in self.info_type:
                if key in line:
                    return key
            line_num += 1
            if line_num > 220 or re.search(self.frame_regex, line):
                break
        return None

    def get_default_value(self, line):
        value = line.split(":", 1)[1].strip()
        return value

    def get_default_paras(self, frame):
        self.default_paras_flag = 0
        for index, line in enumerate(frame):
            if len(self.default_paras) == self.default_paras_flag:
                return
            for item in self.default_paras:
                if item in line:
                    self.default_paras_flag += 1
                    value = self.get_default_value(line)
                    if item == "Arrival Time":
                        value = value.replace(" China Standard Time", '')
                        value = value.replace(" 中国标准时间", '')
                    if item == "Epoch Time":
                        value = value.replace(" seconds", '')
                    self.frame_paras_result[item] = value

    def get_soap_info(self, frame):
        soap_start_flag = False
        self.soap_info = ""
        for line in frame:
            if "eXtensible Markup Language" in line:
                soap_start_flag = True
                continue
            if soap_start_flag:
                self.soap_info += line

    def parser_soap_info(self, message):
        soap_dict = ReadXmlStringToDict(self.log_path, self.soap_info).xml_convert()
        self.frame_paras_result[message] = soap_dict

    def get_paras(self, message, frame):
        """
        get parameters from the whole message.
        :param frame: total frame lines
        :return:
        """
        self.frame_paras_result = {}
        self.get_default_paras(frame)
        self.get_soap_info(frame)
        self.parser_soap_info(message)

    def parser_pcap_file(self):
        """
        Start parser the egate file.
        :return:
        """
        frame = []
        self.result_info = []
        # frame_regex = '^Frame\s+\d+:\s+\d+'
        with open(self.pcap_file, encoding='utf-8') as f:
            while 1:
                mylog = f.readlines(50000000)
                if len(mylog) == 0:
                    break
                for line in mylog:
                    # fetch one frame of pcap info.
                    if re.search(self.frame_regex, line) or line == mylog[-1]:
                        if line == mylog[-1]:
                            frame.append(line)
                        message = self.get_message(frame)
                        if message:
                            self.get_paras(message, frame)
                        if self.frame_paras_result:
                            self.paras_result.append(self.frame_paras_result)
                            self.frame_paras_result = {}
                        frame = []
                    else:
                        frame.append(line)
        # self.log.info("pcap:%s" % self.paras_result)
        return self.paras_result


if __name__ == "__main__":
    log_path = r"D:\results\20230306_083320\OMC.Template.Test_Tl_Info"
    log_file = r"D:\results\20230306_083320\OMC.Template.Test_Tl_Info\wireshark.txt"


    read = ReadPcapOmcOperateSoap(log_path, log_file)
    read.parser_pcap_file()
