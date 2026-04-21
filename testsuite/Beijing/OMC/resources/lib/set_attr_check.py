# -*- coding: utf-8 -*-
"""
2023/8/25 first version by @author: chuj@certusnet.com.cn
: check the wireshark log
:
"""
import os
from testsuite.libraries.text_file import ReadPcapOmcOperateSoap
from testsuite.libraries.logger import Logging
from testsuite.libraries.exception_test import RaiseExceptionTest

class SetAttr(object):
    def __init__(self, log_path, wireshark_log, *agrs, **kwargs):
        self.log_path = log_path
        self.wireshark_log = wireshark_log
        self.wireshark_lst_origin = []
        self.wireshark_2st_origin = []
        self.wireshark_lst_after_clean = []
        self.wireshark_2st_after_clean = []
        self.wireshark_parser_obj = ReadPcapOmcOperateSoap(self.log_path, self.wireshark_log)
        __logger_name = os.path.basename(__file__)
        self.log = Logging(self.log_path, __logger_name).log()
        self.raise_exception = RaiseExceptionTest(self.log_path)
        self.name = kwargs['name'] if 'name' in kwargs else None
        self.notification = kwargs['notification'] if 'notification' in kwargs else None
       # self.accessList = kwargs['accessList'] if 'accessList' in kwargs else ''
        self.accessList = kwargs['accessList'] if 'accessList' in kwargs else 'omc,admin'
        self.attr_cnt = int(kwargs['attr_cnt']) if 'attr_cnt' in kwargs and kwargs['attr_cnt'] else 1
        self.setAttributes = "cwmp:SetParameterAttributes"
        self.response = "cwmp:GetParameterAttributesResponse"
        self.setResponse = "cwmp:SetParameterAttributesResponse"
        self.ok_cnt = 0
        self.err_cnt = 0

    def parser_wireshark_log_to_dict(self):
        self.wireshark_lst_origin = self.wireshark_parser_obj.parser_pcap_file()
        self.wireshark_2st_origin = self.wireshark_parser_obj.parser_pcap_file()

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

    def clean_wireshark_2st_header_body(self):
        result = []
        tmp_dict = {}
        for item in self.wireshark_2st_origin:
            tmp_dict['Arrival Time'] = item['Arrival Time']
            tmp_dict['Epoch Time'] = item['Epoch Time']
            try:
                tmp_dict['Body'] = item['soap']['soap:Envelope']['soap:Body']
            except:
                tmp_dict['Body'] = item['soap']['soap_env:Envelope']['soap_env:Body']
            if "cwmp:SetParameterAttributes" in tmp_dict['Body']:
                result.append(tmp_dict)  # 只把含body添加上，不加except的情况，即不抓不含body的arrival time等
                tmp_dict = {}
        return result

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
            name_value_pair['AccessList'] = item['AccessList']
            name_value_lst.append(name_value_pair)
            name_value_pair = {}
        tmp_dict['ParameterAttributeStruct'] = name_value_lst
        tmp_dict.pop('Body')
        self.wireshark_lst_after_clean.append(tmp_dict)

    def get_rsp_name(self, tmp_dict):
        try:
            return tmp_dict['Body'][self.response]['ParameterList']['ParameterAttributeStruct']["Name"]
        except:
            return tmp_dict['Body'][self.response]['ParameterList']['ParameterAttributeStruct'][0]["Name"]
        else:
            return ""

    def get_rsp_value(self, tmp_dict, param="Name"):
        try:
            return tmp_dict['Body'][self.setAttributes]['ParameterList']['ParameterAttributeStruct'][param]
        except:
            return tmp_dict['Body'][self.setAttributes]['ParameterList']['ParameterAttributeStruct'][0][param]
        else:
            return ""

    def clean_wireshark_lst(self):
        self.wireshark_lst_after_clean = []
        wireshark_lst = self.clean_wireshark_lst_header_body()
        for tmp_dict in wireshark_lst:
            for key in tmp_dict['Body'].keys():
                if key == self.response and self.name in self.get_rsp_name(tmp_dict):
                    self.clean_wireshark_lst_response(tmp_dict)
        self.log.debug("wireshark_lst_after_clean: %s" % self.wireshark_lst_after_clean)

    def check_SetParameterAttribute(self):
        self.wireshark_2st_after_clean = []
        wireshark_2st = self.clean_wireshark_2st_header_body()
        for tmp_dict in wireshark_2st:
            if self.name == tmp_dict['Body'][self.setAttributes]['ParameterList']['SetParameterAttributesStruct']['Name']:
                self.log.debug("Check Name in cwmp:SetParameterAttribute successfully")
                self.ok_cnt += 1
            else:
                self.err_cnt += 1
                self.log.warning("Fail to check Name in cwmp:SetParameterAttribute ")
            if self.notification == tmp_dict['Body'][self.setAttributes]['ParameterList']['SetParameterAttributesStruct']['Notification']:
                self.log.debug("Check Notification in cwmp:SetParameterAttribute successfully")
                self.ok_cnt += 1
            else:
                self.err_cnt += 1
                self.log.warning("Fail to check Notification in cwmp:SetParameterAttribute")


    def check_setAtrrResponse(self):
        self.wireshark_lst_after_clean = []
        wireshark_lst = self.clean_wireshark_lst_header_body()
        for tmp_dict in wireshark_lst:
            for key in tmp_dict['Body'].keys():
                if self.setResponse in key:
                    self.log.debug("Check string 'cwmp:SetParameterAttributesResponse' successfully")
                    self.ok_cnt += 1

    def check_response(self):
        self.log.info("refer name:%s, value:%s" % (self.name, self.attr_cnt))
        if "Request" in self.wireshark_lst_after_clean[0].keys():
            if self.wireshark_lst_after_clean[0]['Request'] == self.response:
                self.log.debug("Check string 'cwmp:GetParameterAttributesRespons' successfully")
                self.ok_cnt += 1
            else:
                self.err_cnt += 1
                self.log.warning("The resonse is not : %s!" % self.response)
        else:
            self.err_cnt += 1
            self.log.warning("The request is not found!")
            

    def check_GetParameterAttributesResponse(self):
        if self.name:
            if self.wireshark_lst_after_clean[0]["ParameterAttributeStruct"][0]['Name'] == self.name:
                self.ok_cnt += 1
                self.log.debug("Check name in 'cwmp:GetParameterAttributesResponse' successfully")
            else:
                self.err_cnt += 1
                self.log.warning("The check result not same with given NAME!")
            if self.wireshark_lst_after_clean[0]["ParameterAttributeStruct"][0]['Notification'] == self.notification:
                self.ok_cnt += 1
                self.log.debug("Check Notification in 'cwmp:GetParameterAttributesResponse' successfully")
            else:
                self.err_cnt += 1
                self.log.warning("The check result in 'cwmp:GetParameterAttributesResponse' is not same with given Notification!")

            if self.accessList == 'omc,admin' and self.wireshark_lst_after_clean[0]["ParameterAttributeStruct"][0]['AccessList']['string'][0] == 'omc'\
                    and self.wireshark_lst_after_clean[0]["ParameterAttributeStruct"][0]['AccessList']['string'][1] == 'admin':
                self.ok_cnt += 1
                self.log.debug("Check accessList: omc and admin in 'cwmp:GetParameterAttributesResponse' successfully")
            elif self.accessList != 'omc,admin' and self.wireshark_lst_after_clean[0]["ParameterAttributeStruct"][0]['AccessList']['string'] == self.accessList:
                self.ok_cnt += 1
                self.log.debug("Check accessList, changed string in 'cwmp:GetParameterAttributesResponse' successfully")
            else:
                self.err_cnt += 1
                self.log.warning("The check result in 'cwmp:GetParameterAttributesResponse'is not same with given accessList!")


        if self.attr_cnt:
            name_lst_len = len(self.wireshark_lst_after_clean[0]["ParameterAttributeStruct"])
            self.log.info("The response list length:%s" % name_lst_len)
            if name_lst_len >= self.attr_cnt:
                self.ok_cnt += 1
            else:
                self.err_cnt += 1
                self.log.warning("The name list length is wrong expect: %s, real:" % (self.check_count(), name_lst_len))

    def check_count(self):
        self.log.info("ok count:%s, error count:%s" % (self.ok_cnt, self.err_cnt))
        if self.err_cnt > 0:
            self.raise_exception.case_fail("Failure!")
        elif self.ok_cnt > 10:
            self.raise_exception.case_pass("PASS!")
        else:
            self.raise_exception.case_invalid("Invalid")

    def main(self):
        self.parser_wireshark_log_to_dict()
        if not self.name.endswith(r'.'):
            self.check_setAtrrResponse()
            self.check_SetParameterAttribute()
            self.clean_wireshark_lst()
            self.check_response()
            self.check_GetParameterAttributesResponse()
            self.check_count()
        elif self.name.endswith(r'.'):
            self.log.warning("Do not support modify attribute when name ends with '.' ")
def set_attr_check_py(log_path, wireshark_log, check_name='', notification='', accessList='', attr_cnt=''):
    set_attr_obj = SetAttr(log_path, wireshark_log, name=check_name, notification=notification, accessList=accessList, attr_cnt=attr_cnt)
    set_attr_obj.main()

if __name__ == "__main__":
    log_path = r'D:\results\Query_Attr_FaultMgmt'
    wireshark_log = r'D:\results\Query_Attr_FaultMgmt\wireshark_omc.txt'
    check_name = r'Device.FaultMgmt.'
    notification = 1
    attr_cnt = 997
    accessList = r'omc,admin'
    set_attr_check_py(log_path, wireshark_log, name=check_name, notification=notification, accessList=accessList, attr_cnt=attr_cnt)
