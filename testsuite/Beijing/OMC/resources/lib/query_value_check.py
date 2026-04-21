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

class QueryValue(object):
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
        self.value = kwargs['value'] if 'value' in kwargs else None
        self.keep_alive = ['Device.ManagementServer.PeriodicInformInterval',
                           'Device.ManagementServer.ConnectionRequestURL',
                           'Device.ManagementServer.ConnectionRequestUsername',
                           'Device.ManagementServer.ConnectionRequestPassword',
                           'Device.DeviceInfo.MU.1.SoftwareVersion',
                           'Device.DeviceInfo.MU.1.HardwareVersion']
        self.request = "cwmp:GetParameterValues"
        self.response = "cwmp:GetParameterValuesResponse"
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
        tmp_dict['Request'] = "GetParameterValues"
        tmp_dict["Name"] = tmp_dict['Body'][self.request]['ParameterNames']["string"]
        tmp_dict.pop('Body')
        # tmp_dict.pop('Header')
        if type(tmp_dict["Name"]) is str:  # if the type is list -> keep live message.
            self.wireshark_lst_after_clean.append(tmp_dict)

    def is_keep_alive(self, tmp):
        cnt = 0
        for item in tmp:
            if item['Name'] in self.keep_alive:
                cnt += 1
        if len(tmp) == 6 and cnt == 6:
            return True
        return False

    def clean_wireshark_lst_response(self, tmp_dict):
        name_value_pair = {}
        name_value_lst = []
        tmp_dict['Request'] = "GetParameterValuesResponse"
        tmp_dict['ParameterValueStruct'] = tmp_dict['Body'][self.response]['ParameterList']['ParameterValueStruct']
        if type(tmp_dict['ParameterValueStruct']) is dict:
            tmp_dict['ParameterValueStruct'] = [tmp_dict['ParameterValueStruct']]
        if self.is_keep_alive(tmp_dict['ParameterValueStruct']):
            return
        for item in tmp_dict['ParameterValueStruct']:
            name_value_pair['Name'] = item['Name']
            try:
                name_value_pair['Value'] = item['Value']['#text']
            except:
                name_value_pair['Value'] = ''
            name_value_lst.append(name_value_pair)
        tmp_dict['ParameterValueStruct'] = name_value_lst
        tmp_dict.pop('Body')
        # tmp_dict.pop('Header')
        self.wireshark_lst_after_clean.append(tmp_dict)

    def get_rsp_name(self, tmp_dict):
        try:
            return tmp_dict['Body'][self.response]['ParameterList']['ParameterValueStruct']["Name"]
        except:
            return tmp_dict['Body'][self.response]['ParameterList']['ParameterValueStruct'][0]["Name"]
        else:
            return ""

    def clean_wireshark_lst(self):
        self.wireshark_lst_after_clean = []
        wireshark_lst = self.clean_wireshark_lst_header_body()
        rsp, req = 0, 0
        for tmp_dict in wireshark_lst:
            for key in tmp_dict['Body'].keys():
                if self.response in key and rsp == 0 and self.name in self.get_rsp_name(tmp_dict):
                    self.clean_wireshark_lst_response(tmp_dict)
                    rsp = 1
                elif self.request in key and req == 0 and \
                        self.name in tmp_dict['Body'][self.request]['ParameterNames']["string"]:
                    self.clean_wireshark_lst_request(tmp_dict)
                    req = 1
        self.log.info("wireshark_lst_after_clean,len:%s, contents: %s" %
                      (len(self.wireshark_lst_after_clean), self.wireshark_lst_after_clean))

    def check_result(self):
        self.log.info("refer name:%s, value:%s" % (self.name, self.value))
        if "Request" in self.wireshark_lst_after_clean[0].keys():
            if self.wireshark_lst_after_clean[0]['Request'] == "GetParameterValues":
                self.ok_cnt += 1
            else:
                self.err_cnt += 1
                self.log.warning("The request is not GetParameterValues!")
        else:
            self.err_cnt += 1
            self.log.warning("The request is not found!")
        if "Request" in self.wireshark_lst_after_clean[1].keys():
            if self.wireshark_lst_after_clean[1]['Request'] == "GetParameterValuesResponse":
                self.ok_cnt += 1
            else:
                self.err_cnt += 1
                self.log.warning("The response is not GetParameterValuesResponse!")
        else:
            self.err_cnt += 1
            self.log.warning("The response is not found!")

    def check_name_value(self):
        if self.name:
            if self.wireshark_lst_after_clean[0]['Name'] == self.name and \
                    self.wireshark_lst_after_clean[1]["ParameterValueStruct"][0]['Name'] == self.name:
                self.ok_cnt += 1
            else:
                self.err_cnt += 1
                self.log.warning("The name not same!")
        if self.value:
            if self.wireshark_lst_after_clean[1]["ParameterValueStruct"][0]['Value'] == self.value:
                self.ok_cnt += 1
            else:
                self.err_cnt += 1
                self.log.warning("The value not match, give value:%s, omc value:%s" %
                                 (self.value, self.wireshark_lst_after_clean[1]["ParameterValueStruct"][0]['Value']))
        elif self.value == '' or self.value is None:
            if "Value" in self.wireshark_lst_after_clean[1]["ParameterValueStruct"][0].keys():
                self.ok_cnt += 1
            else:
                self.err_cnt += 1
                self.log.warning("There is no 'Value' key: %s" %
                                 (self.wireshark_lst_after_clean[1]["ParameterValueStruct"][0]))

    def check_name_batch(self):
        if self.name:
            if self.wireshark_lst_after_clean[0]['Name'] == self.name:
                self.ok_cnt += 1
            else:
                self.err_cnt += 1
                self.log.warning("The name not same whit request name!")
            for item in self.wireshark_lst_after_clean[1]["ParameterValueStruct"]:
                if self.name in item['Name']:
                    self.ok_cnt += 1
                else:
                    self.err_cnt += 1
                    self.log.warning("The name not same! response name:%s" % item['Name'])
                if self.value == '' or self.value is None:
                    if "Value" in item.keys():
                        self.ok_cnt += 1
                    else:
                        self.err_cnt += 1
                        self.log.warning("There is no 'Value' key: %s" % item)

    def check_count(self):
        self.log.info("ok count:%s, error count:%s" % (self.ok_cnt, self.err_cnt))
        if self.err_cnt > 0:
            self.raise_exception.case_fail("Failure!")
        elif self.ok_cnt > 2:
            self.raise_exception.case_pass("PASS!")
        else:
            self.raise_exception.case_invalid("Invalid")

    def main(self):
        self.parser_wireshark_log_to_dict()
        if self.name.endswith(r'.'):
            self.clean_wireshark_lst()
            self.check_result()
            self.check_name_batch()
            self.check_count()
        elif not self.name.endswith(r'.'):
            self.clean_wireshark_lst()
            self.check_result()
            self.check_name_value()
            self.check_count()




def query_value_check_py(log_path, wireshark_log, name=None, value=None):
    query_value_obj = QueryValue(log_path, wireshark_log, name=name, value=value)
    query_value_obj.main()

if __name__ == "__main__":
    log_path = r'd:\results\20231215_115437\R4_Daily_CI.Daily_Ci_Omc_Query_Value\T08_Query_Value_DeviceInfo_3GPPSpecVersion'
    wireshark_log = r'd:\results\20231215_115437\R4_Daily_CI.Daily_Ci_Omc_Query_Value\T08_Query_Value_DeviceInfo_3GPPSpecVersion\wireshark_omc.txt'
    name = r'Device.DeviceInfo.3GPPSpecVersion'
    # value = "Release 15"

    query_value_check_py(log_path, wireshark_log, name=name)
