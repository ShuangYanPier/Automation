# -*- coding: utf-8 -*-
"""
2023/04/ first version by @author: chuj@certusnet.com.cn
: query the wireshark log
:
"""
import os
import re
from testsuite.libraries.text_file import ReadPcapOmcOperateSoap
from testsuite.libraries.logger import Logging
from testsuite.libraries.exception_test import RaiseExceptionTest
from query_name_params import add_parameters, cmcc_parameters

class QueryName(object):
    def __init__(self, log_path, wireshark_log, *agrs, **kwargs):
        self.log_path = log_path
        self.wireshark_log = wireshark_log
        self.wireshark_lst_origin = []
        self.wireshark_lst_after_clean = []
        self.wireshark_parser_obj = ReadPcapOmcOperateSoap(self.log_path, self.wireshark_log)
        __logger_name = os.path.basename(__file__)
        self.log = Logging(self.log_path, __logger_name).log()
        self.raise_exception = RaiseExceptionTest(self.log_path)
        self.name = kwargs['name'] if 'name' in kwargs else None
        self.name_cnt = int(kwargs['name_cnt']) if 'name_cnt' in kwargs else None
        self.next_level = str(kwargs['next_level']) if 'next_level' in kwargs else None
        self.request = "cwmp:GetParameterNames"
        self.response = "cwmp:GetParameterNamesResponse"
        self.ok_cnt = 0
        self.err_cnt = 0

    def parser_wireshark_log_to_dict(self):
        self.wireshark_lst_origin = self.wireshark_parser_obj.parser_pcap_file()
        # self.log.info("wireshark to dict: %s" % self.wireshark_lst_origin)

    def clean_wireshark_lst_header_body(self):
        result = []
        tmp_dict = {}
        for item in self.wireshark_lst_origin:
            tmp_dict['Arrival Time'] = item['Arrival Time']
            tmp_dict['Epoch Time'] = item['Epoch Time']
            try:
                # tmp_dict['Header'] = item['soap']['soap_env:Envelope']['soap_env:Header']
                tmp_dict['Body'] = item['soap']['soap_env:Envelope']['soap_env:Body']
            except:
                # tmp_dict['Header'] = item['soap']['soap:Envelope']['soap:Header']
                tmp_dict['Body'] = item['soap']['soap:Envelope']['soap:Body']
            result.append(tmp_dict)
            tmp_dict = {}
        return result

    def clean_wireshark_lst_request(self, tmp_dict):
        tmp_dict['Request'] = self.request
        tmp_dict["Name"] = tmp_dict['Body'][self.request]['ParameterPath']
        tmp_dict["NextLevel"] = tmp_dict['Body'][self.request]['NextLevel']
        tmp_dict.pop('Body')
        # tmp_dict.pop('Header')
        if type(tmp_dict["Name"]) is str:  # if the type is list -> keep live message.
            self.wireshark_lst_after_clean.append(tmp_dict)

    def clean_wireshark_lst_response(self, tmp_dict):
        name_value_pair = {}
        name_value_lst = []
        tmp_dict['Request'] = self.response
        tmp_dict['ParameterInfoStruct'] = tmp_dict['Body'][self.response]['ParameterList'] \
            ['ParameterInfoStruct']
        if type(tmp_dict['ParameterInfoStruct']) is dict:
            tmp_dict['ParameterInfoStruct'] = [tmp_dict['ParameterInfoStruct']]
        for item in tmp_dict['ParameterInfoStruct']:
            name_value_pair['Name'] = item['Name']
            name_value_pair['Writable'] = item['Writable']
            name_value_lst.append(name_value_pair)
            name_value_pair = {}
        tmp_dict['ParameterInfoStruct'] = name_value_lst
        tmp_dict.pop('Body')
        # tmp_dict.pop('Header')
        self.wireshark_lst_after_clean.append(tmp_dict)
        # print("wireshark_lst_after_clean:%s" % self.wireshark_lst_after_clean)

    def get_rsp_name(self, tmp_dict):
        try:
            return tmp_dict['Body'][self.response]['ParameterList']['ParameterInfoStruct']["Name"]
        except:
            return tmp_dict['Body'][self.response]['ParameterList']['ParameterInfoStruct'][0]["Name"]
        else:
            return ""

    def clean_wireshark_lst(self):
        self.wireshark_lst_after_clean = []
        wireshark_lst = self.clean_wireshark_lst_header_body()
        rsp, req = 0, 0
        for tmp_dict in wireshark_lst:
            for key in tmp_dict['Body'].keys():
                if key == self.request and req == 0 and self.name in tmp_dict['Body'][self.request]['ParameterPath']:
                    self.clean_wireshark_lst_request(tmp_dict)
                    req = 1
                elif key == self.response and req == 1 and rsp == 0:
                    if self.name in self.get_rsp_name(tmp_dict) or "Manufacturer" in self.name:
                        self.clean_wireshark_lst_response(tmp_dict)
                        rsp = 1
        self.log.debug("wireshark_lst_after_clean: %s" % self.wireshark_lst_after_clean)

    def check_wireshark_info(self):
        self.log.info("refer name:%s, value:%s" % (self.name, self.name_cnt))
        if "Request" in self.wireshark_lst_after_clean[0].keys():
            if self.wireshark_lst_after_clean[0]['Request'] == self.request:
                self.ok_cnt += 1
                self.log.info("Check request info successfully!")
            else:
                self.err_cnt += 1
                self.log.warning("The request is not request: %s!" % self.request)
        else:
            self.err_cnt += 1
            self.log.warning("The request is not found!")
        if "Request" in self.wireshark_lst_after_clean[1].keys():
            if self.wireshark_lst_after_clean[1]['Request'] == self.response:
                self.ok_cnt += 1
                self.log.info("Check response info successfully!")
            else:
                self.err_cnt += 1
                self.log.warning("The response is not response: %s!" % self.response)
        else:
            self.err_cnt += 1
            self.log.warning("The response is not found!")

    def check_name(self):
        if self.name:
            # print("self.name:", self.name)
            # print('self.wireshark_lst_after_clean[1]["ParameterInfoStruct"]', self.wireshark_lst_after_clean[1]["ParameterInfoStruct"])
            if self.name.split(r".")[-1] == "Manufacturer" and self.wireshark_lst_after_clean[0]['Name'] == self.name:
                self.ok_cnt += 1
                self.log.info("Check request name successfully!")
            elif self.wireshark_lst_after_clean[0]['Name'] == self.name and \
                    self.wireshark_lst_after_clean[1]["ParameterInfoStruct"][0]['Name'] == self.name:
                self.ok_cnt += 1
                self.log.info("Check response name successfully!")
            else:
                self.err_cnt += 1
                self.log.warning("The query result not same with given NAME!")
        if self.name_cnt:
            if self.name.split(r".")[-1] == "Manufacturer":
                flag_ok = True
                for item in self.wireshark_lst_after_clean[1]["ParameterInfoStruct"]:
                    if self.name == item['Name']:
                        self.ok_cnt += 1
                        self.log.info("Check name count successfully!")
                        flag_ok = True
                        break
                if not flag_ok:
                    self.err_cnt += 1
                    self.log.warning("Fore Manufacturer, query result not contain the name:%s" % self.name)
            elif len(self.wireshark_lst_after_clean[1]["ParameterInfoStruct"]) == self.name_cnt:
                self.ok_cnt += 1
                self.log.info("Check name count successfully!")
            else:
                self.err_cnt += 1
                self.log.warning("The name length not match, expect length:%s, omc report value length:%s" %
                                 (self.name_cnt, len(self.wireshark_lst_after_clean[1]["ParameterInfoStruct"])))

    def check_name_batch(self):
        """
        check the request and response name.
        """
        if self.name:
            if self.wireshark_lst_after_clean[0]['Name'] == self.name:
                self.ok_cnt += 1
                self.log.info("Check request name successfully!")
            else:
                self.err_cnt += 1
                self.log.warning("The name not same whit request name!")
            for item in self.wireshark_lst_after_clean[1]["ParameterInfoStruct"]:
                if self.name in item['Name']:
                    self.ok_cnt += 1
                    self.log.info("Check response names successfully!")
                else:
                    self.err_cnt += 1
                    self.log.warning("The response name(%s) not contain expect name(%s)!" % (item['Name'], self.name))
        if self.name_cnt:
            name_lst_len = len(self.wireshark_lst_after_clean[1]["ParameterInfoStruct"])
            print(self.wireshark_lst_after_clean[1]["ParameterInfoStruct"][0]["Name"])
            name_rsp = self.wireshark_lst_after_clean[1]["ParameterInfoStruct"][0]["Name"]
            if self.next_level == "1" and not self.name.endswith(".") and name_lst_len > 1:
                self.err_cnt += 1
                self.log.warning("The request name not endswith dot the response name should be one name! "
                                 "response name length:%s, expect 1" % (name_lst_len,))
            if name_lst_len == 1:
                if self.next_level == "0" and name_rsp == self.name:
                    self.ok_cnt += 1
                    self.log.info("Check response name by next level is 0 if response same with request, successfully!")
                elif self.next_level == "1" and not self.name.endswith(".") and name_rsp == self.name:
                    self.ok_cnt += 1
                    self.log.info("Check response name by next level = 1 "
                                  "if response same with request name w/o dot end, successfully!")
                elif self.next_level == "1" and self.name.endswith(".") and len(self.name) <= len(name_rsp):
                    self.ok_cnt += 1
                    self.log.info("Check response name by next level = 1 "
                                  "if response contain request name w dot end, successfully!")
                else:
                    self.err_cnt += 1
                    self.log.warning("The response name not same! "
                                     "response name:%s, expect name:%s" % (name_rsp, self.name))
            else:
                for item in self.wireshark_lst_after_clean[1]["ParameterInfoStruct"]:
                    if self.name in item["Name"]:
                        self.ok_cnt += 1
                    else:
                        self.err_cnt += 1
                        self.log.warning("The response name not contain the request name! "
                                         "response name:%s, expect name:%s" % (name_rsp, self.name))
            if name_lst_len >= self.name_cnt:
                self.ok_cnt += 1
                self.log.info("Check name count successfully!")
            else:
                self.err_cnt += 1
                self.log.warning("The name list length is wrong expect:%s, real:%s" % (self.name_cnt, name_lst_len))

    def check_next_level(self):
        # print("next level:", self.next_level)
        if self.next_level:
            wireshark_next_level = self.wireshark_lst_after_clean[0]['NextLevel']
            if self.wireshark_lst_after_clean[0]['NextLevel'] == self.next_level:
                self.ok_cnt += 1
                self.log.info("Check NextLevel successfully!")
            else:
                self.err_cnt += 1
                self.log.warning("The query NextLevel(%s) not same with given(%s)!" %
                                 (wireshark_next_level, self.next_level))

    def check_writable(self):
        for item in self.wireshark_lst_after_clean[1]["ParameterInfoStruct"]:
            name = item['Name']
            name = re.sub("\.\d+\.", '.{i}.', name)
            # name = name[:-1] if name.endswith(".") else name
            # print("check writable, name:", name)
            # print(type(cmcc_parameters), type(add_parameters))
            parameters = dict(**add_parameters, **cmcc_parameters)
            # parameters = cmcc_parameters
            try:
                writable_set = parameters[name][0]
                if writable_set == "R":
                    writable_set = "0"
                elif writable_set == "RW":
                    writable_set = "1"
            except Exception as e:
                writable_set = "1"
                self.log.info("Get the writable setting from cmcc parameters fail, set default value: 1.")
            # print("writable_set:%s, item:%s " % (writable_set, item))
            if writable_set == item['Writable']:
                self.ok_cnt += 1
                self.log.info("Check writable successfully!")
            else:
                self.err_cnt += 1
                self.log.warning("The writable not same! name: %s Writable in response %s, expected:%s" %
                                 (name, item['Writable'], writable_set))

    def check_count(self):
        self.log.info("ok count:%s, error count:%s" % (self.ok_cnt, self.err_cnt))
        if self.name_cnt:
            ok_cnt = self.name_cnt + 1
        else:
            ok_cnt = 2
        if self.err_cnt > 0:
            self.raise_exception.case_fail("Failure!")
        elif self.ok_cnt > ok_cnt:
            self.raise_exception.case_pass("PASS!")
        else:
            self.raise_exception.case_invalid("Invalid")

    def main(self):
        self.parser_wireshark_log_to_dict()
        self.clean_wireshark_lst()
        self.check_wireshark_info()
        self.check_name_batch()
        self.check_next_level()
        self.check_writable()
        self.check_count()
        # if self.name.endswith(r'.'):
        #     self.clean_wireshark_lst()
        #     self.check_wireshark_info()
        #     self.check_name_batch()
        #     self.check_next_level()
        #     self.check_writable()
        #     self.check_count()
        # elif not self.name.endswith(r'.'):
        #     self.clean_wireshark_lst()
        #     self.check_wireshark_info()
        #     self.check_name()
        #     self.check_next_level()
        #     self.check_writable()
        #     self.check_count()


def query_name_check_py(log_path, wireshark_log, name=None, name_cnt=None, next_level=None):
    query_value_obj = QueryName(log_path, wireshark_log, name=name, name_cnt=name_cnt, next_level=next_level)
    query_value_obj.main()


if __name__ == "__main__":
    log_path = r'D:\results\test'
    wireshark_log = r'D:\results\test\wireshark_omc.txt'
    name = r'Device.FaultMgmt.HistoryEvent.1.AdditionalInformation'
    # value = "Release 15"
    name_cnt = 1
    next_level = 0

    query_name_check_py(log_path, wireshark_log, name=name, name_cnt=name_cnt, next_level=next_level)
