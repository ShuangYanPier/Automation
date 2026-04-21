# -*- coding: utf-8 -*-
"""
2023/9/5 first version by @author: chuj@certusnet.com.cn
: query the wireshark log
:
"""
import os, re
from testsuite.libraries.text_file import ReadPcapOmcOperateSoap
from testsuite.libraries.logger import Logging
from testsuite.libraries.exception_test import RaiseExceptionTest
#import set_value_checke_variable as var


class AddObject(object):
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
        self.request = "cwmp:AddObject"
        self.response = "cwmp:AddObjectResponse"
        self.instanceNumber = ""
      #  self.value_wireshark = []
        self.ok_cnt = 0
        self.err_cnt = 0

    def parser_wireshark_log_to_dict(self):
        self.wireshark_lst_origin = self.wireshark_parser_obj.parser_pcap_file()

    def clean_wireshark_lst_header_body(self):
        result = []
        tmp_dict = {}
        for item in self.wireshark_lst_origin:
            tmp_dict['Arrival Time'] = item['Arrival Time']
            tmp_dict['Epoch Time'] = item['Epoch Time']
            try:
                tmp_dict['Body'] = item['soap']['soap_env:Envelope']['soap_env:Body']
            except:
                tmp_dict['Body'] = item['soap']['soap:Envelope']['soap:Body']
            result.append(tmp_dict)
            tmp_dict = {}
        return result

    def check_AddObject(self, tmp_dict):
        print("tmp_dict['Body'][self.request]['ObjectName']", tmp_dict['Body'][self.request]['ObjectName'])
        if self.name == tmp_dict['Body'][self.request]['ObjectName']:
            self.ok_cnt += 1
            print("ok_cnt1", self.ok_cnt)
        else:
            self.err_cnt += 1
        print(tmp_dict['Body'][self.request]['ParameterKey'], "tmp_dict['Body'][self.request]['ParameterKey']")
        if tmp_dict['Body'][self.request]['ParameterKey']:
            self.ok_cnt += 1
            print("ok_cnt2", self.ok_cnt)
        else:
            self.err_cnt += 1

    def check_AddObjectResponse(self, tmp_dict):
        print("tmp_dict['Body'][self.response]['InstanceNumber']", tmp_dict['Body'][self.response]['InstanceNumber'])
        if tmp_dict['Body'][self.response]['InstanceNumber']:
            self.ok_cnt += 1
            print("ok_cnt3", self.ok_cnt)
        else:
            self.err_cnt += 1
        print(tmp_dict['Body'][self.response]['Status'], "tmp_dict['Body'][self.response]['Status']")
        if tmp_dict['Body'][self.response]['Status'] == "0":
            self.ok_cnt += 1
            print("ok_cnt4", self.ok_cnt)
        elif tmp_dict['Body'][self.response]['Status'] == "1":
            self.ok_cnt += 1
            print("ok_cnt5", self.ok_cnt)
        return tmp_dict['Body'][self.response]['InstanceNumber']


    def check_result(self):
        self.wireshark_lst_after_clean = []
        wireshark_lst = self.clean_wireshark_lst_header_body()
        rsp, req = 0, 0
        for tmp_dict in wireshark_lst:
            for key in tmp_dict['Body'].keys():
                print("The key is: ", key)
                if self.request == key and req == 0:
                    self.check_AddObject(tmp_dict)
                    req = 1
                if self.response == key and rsp == 0:
                    self.instanceNumber = self.check_AddObjectResponse(tmp_dict)
                    rsp = 1


    def check_count(self):
        self.log.info("ok count:%s, error count:%s" % (self.ok_cnt, self.err_cnt))
        if self.err_cnt > 0:
            self.raise_exception.case_fail("Failure!")
        elif self.ok_cnt > 3:
            self.raise_exception.case_pass("PASS!")
        else:
            self.raise_exception.case_invalid("Invalid")

    def main(self):
        self.parser_wireshark_log_to_dict()
        self.check_result()
        self.check_count()
        print("self.instanceNumber", self.instanceNumber)
        return self.instanceNumber


def add_object_check_py(log_path, wireshark_log, name=''):
    add_object_obj = AddObject(log_path, wireshark_log, name=name)
    instanceNumber = add_object_obj.main()
    return instanceNumber



if __name__ == "__main__":
    log_path = r'D:\results\Value_Change_Time_LocalTimeZone'
    wireshark_log = r'D:\results\Value_Change_Time_LocalTimeZone\wireshark_omc.txt'
    name = r'Device.Time.LocalTimeZone'

    add_object_check_py(log_path, wireshark_log, name=name)
