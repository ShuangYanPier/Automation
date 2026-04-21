# -*- coding: utf-8 -*-
"""
2023/04/ first version by @author: chuj@certusnet.com.cn
: query the wireshark log
:
"""
import os
from testsuite.libraries.text_file import ReadPcapOmcOperateSoap
from testsuite.libraries.logger import Logging
from testsuite.libraries.exception_test import RaiseExceptionTest

class QueryAttr(object):
    def __init__(self, log_path, wireshark_log, *agrs, **kwargs):
        self.log_path = log_path
        self.wireshark_log = wireshark_log
        self.wireshark_lst_origin = []
        self.wireshark_lst_after_clean = []
        self.wireshark_parser_obj = ReadPcapOmcOperateSoap(self.log_path, self.wireshark_log)
        __logger_name = os.path.basename(__file__)
        self.log = Logging(self.log_path, __logger_name).log()
        self.raise_exception = RaiseExceptionTest(self.log_path)
        # print("kwargs:", kwargs)
        self.name = kwargs['name'] if 'name' in kwargs else None
        self.attr_cnt = int(kwargs['attr_cnt']) if 'attr_cnt' in kwargs and kwargs['attr_cnt'] else 1
        self.request = "cwmp:GetParameterAttributes"
        self.response = "cwmp:GetParameterAttributesResponse"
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
        tmp_dict["Name"] = tmp_dict['Body'][self.request]['ParameterNames']['string']
        tmp_dict.pop('Body')
        # tmp_dict.pop('Header')
        if type(tmp_dict["Name"]) is str:  # if the type is list -> keep live message.
            self.wireshark_lst_after_clean.append(tmp_dict)

    def clean_wireshark_lst_response(self, tmp_dict):
        name_value_pair = {}
        name_value_lst = []
        tmp_dict['Request'] = self.response
        tmp_dict['ParameterAttributeStruct'] = tmp_dict['Body'][self.response]['ParameterList'] \
            ['ParameterAttributeStruct']
        if type(tmp_dict['ParameterAttributeStruct']) is dict:
            tmp_dict['ParameterAttributeStruct'] = [tmp_dict['ParameterAttributeStruct']]
        for item in tmp_dict['ParameterAttributeStruct']:
            name_value_pair['Name'] = item['Name']
            name_value_pair['Notification'] = item['Notification']
            name_value_pair['AccessList'] = item['AccessList']['string']
            name_value_lst.append(name_value_pair)
            name_value_pair = {}
        tmp_dict['ParameterAttributeStruct'] = name_value_lst
        tmp_dict.pop('Body')
        # tmp_dict.pop('Header')
        print("rsp:", tmp_dict)
        self.wireshark_lst_after_clean.append(tmp_dict)

    def get_rsp_name(self, tmp_dict):
        try:
            return tmp_dict['Body'][self.response]['ParameterList']['ParameterAttributeStruct']["Name"]
        except:
            return tmp_dict['Body'][self.response]['ParameterList']['ParameterAttributeStruct'][0]["Name"]
        else:
            return ""

    def clean_wireshark_lst(self):
        self.wireshark_lst_after_clean = []
        wireshark_lst = self.clean_wireshark_lst_header_body()
        rsp, req = 0, 0
        for tmp_dict in wireshark_lst:
            for key in tmp_dict['Body'].keys():
                if key == self.response and rsp == 0 and self.name in self.get_rsp_name(tmp_dict):
                    self.clean_wireshark_lst_response(tmp_dict)
                    rsp = 1
                elif key == self.request and req == 0 and \
                        self.name in tmp_dict['Body'][self.request]['ParameterNames']['string']:
                    self.clean_wireshark_lst_request(tmp_dict)
                    req = 1
        self.log.debug("wireshark_lst_after_clean: %s" % self.wireshark_lst_after_clean)

    def check_result(self):
        self.log.info("refer name:%s, value:%s" % (self.name, self.attr_cnt))
        if "Request" in self.wireshark_lst_after_clean[0].keys():
            if self.wireshark_lst_after_clean[0]['Request'] == self.request:
                self.ok_cnt += 1
                self.log.info("Check the request successfully!")
            else:
                self.err_cnt += 1
                self.log.warning("The request is not request: %s!" % self.request)
        else:
            self.err_cnt += 1
            self.log.warning("The request is not found!")
        if "Request" in self.wireshark_lst_after_clean[1].keys():
            if self.wireshark_lst_after_clean[1]['Request'] == self.response:
                self.ok_cnt += 1
                self.log.info("Check the response successfully!")
            else:
                self.err_cnt += 1
                self.log.warning("The response is not response: %s!" % self.response)
        else:
            self.err_cnt += 1
            self.log.warning("The response is not found!")

    def check_name(self):
        if self.name:
            if self.wireshark_lst_after_clean[0]['Name'] == self.name and \
                    self.wireshark_lst_after_clean[1]["ParameterAttributeStruct"][0]['Name'] == self.name:
                self.ok_cnt += 1
                self.log.info("Check name successfully!")
            else:
                self.err_cnt += 1
                self.log.warning("The query result not same with given NAME!")
        if self.attr_cnt:
            if self.name.split(r".")[-1] == "Manufacturer":
                flag_ok = True
                for item in self.wireshark_lst_after_clean[1]["ParameterAttributeStruct"]:
                    if self.name in item['Name']:
                        self.ok_cnt += 1
                        self.log.info("Check the names successfully!")
                    else:
                        flag_ok = False
                        break
                if not flag_ok:
                    self.err_cnt += 1
                    self.log.warning("Fore Manufacturer, query result not contain the name:%s" % self.name)
            elif len(self.wireshark_lst_after_clean[1]["ParameterAttributeStruct"]) == self.attr_cnt:
                self.ok_cnt += 1
                self.log.info("Check the report name length successfully!")
            else:
                self.err_cnt += 1
                self.log.warning("The name length not match, expect length:%s, omc report value length:%s" %
                                 (self.attr_cnt, len(self.wireshark_lst_after_clean[1]["ParameterAttributeStruct"])))

    def check_name_batch(self):
        if self.name:
            if self.wireshark_lst_after_clean[0]['Name'] == self.name:
                self.log.info("Check the name successfully!")
                self.ok_cnt += 1
            else:
                self.err_cnt += 1
                self.log.warning("The name not same whit request name!")
            for item in self.wireshark_lst_after_clean[1]["ParameterAttributeStruct"]:
                if self.name in item['Name']:
                    self.log.info("Check the names successfully!")
                    self.ok_cnt += 1
                else:
                    self.err_cnt += 1
                    self.log.warning("The name not same! response name:%s" % item['Name'])
                if item['Notification'] in ["0", "1", "2"]:
                    self.log.info("Check the Notification successfully!")
                    self.ok_cnt += 1
                else:
                    self.err_cnt += 1
                    self.log.warning("The Notification error! response notification:%s" % item['Notification'])
                if len(item['AccessList']) >= 0:
                    self.log.info("Check the AccessList successfully!")
                    self.ok_cnt += 1
                else:
                    self.err_cnt += 1
                    self.log.warning("The AccessList error! response AccessList:%s" % item['AccessList'])

        if self.attr_cnt:
            name_lst_len = len(self.wireshark_lst_after_clean[1]["ParameterAttributeStruct"])
            self.log.info("The response list length:%s" % name_lst_len)
            if name_lst_len >= self.attr_cnt:
                self.ok_cnt += 1
                self.log.info("Check the report name length successfully!")
            else:
                self.err_cnt += 1
                self.log.warning("The name list length is wrong expect: %s, real:" % (self.attr_cnt, name_lst_len))

    def check_count(self):
        self.log.info("ok count:%s, error count:%s" % (self.ok_cnt, self.err_cnt))
        if self.attr_cnt:
            ok_cnt = self.attr_cnt + 1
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
        self.check_result()
        self.check_name_batch()
        self.check_count()
        # if self.name.endswith(r'.'):
        #     self.clean_wireshark_lst()
        #     self.check_result()
        #     self.check_name_batch()
        #     self.check_count()
        # elif not self.name.endswith(r'.'):
        #     self.clean_wireshark_lst()
        #     self.check_result()
        #     self.check_name()
        #     self.check_count()


def query_attr_check_py(log_path, wireshark_log, name='', attr_cnt=''):
    query_value_obj = QueryAttr(log_path, wireshark_log, name=name, attr_cnt=attr_cnt)
    query_value_obj.main()

if __name__ == "__main__":
    log_path = r'D:\results\Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1'
    wireshark_log = r'D:\results\Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1\wireshark_omc.txt'
    name = r'Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.'
    # value = "Release 15"
    attr_cnt = 78

    query_attr_check_py(log_path, wireshark_log, name=name, attr_cnt=attr_cnt)
