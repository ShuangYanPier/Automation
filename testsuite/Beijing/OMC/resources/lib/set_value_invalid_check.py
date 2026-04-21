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


class SetValueInvalid(object):
    def __init__(self, log_path, wireshark_log, *agrs, **kwargs):
        self.log_path = log_path
        self.wireshark_log = wireshark_log
        self.wireshark_lst_origin = []
        self.wireshark_lst_after_clean = []
        self.wireshark_parser_obj = ReadPcapOmcOperateSoap(self.log_path, self.wireshark_log)
        __logger_name = os.path.basename(__file__)
        self.log = Logging(self.log_path, __logger_name).log()
        self.raise_exception = RaiseExceptionTest(self.log_path)
        print("kwargs:", kwargs)
        self.name = kwargs['name'] if 'name' in kwargs else None
        self.value = kwargs['value'] if 'value' in kwargs else None
        # self.value_type = kwargs['value_type'] if 'value_type' in kwargs else None
        # self.replane = int(kwargs['replane']) if 'replane' in kwargs and kwargs['replane'] else 0
        self.request = "cwmp:SetParameterValues"
        self.response = "soap_env:Fault"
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
        tmp_dict["Name"] = tmp_dict['Body'][self.request]['ParameterList']['ParameterValueStruct']['Name']
        tmp_dict["Value"] = tmp_dict['Body'][self.request]['ParameterList']['ParameterValueStruct']['Value']['#text']
        tmp_dict.pop('Body')
        # tmp_dict.pop('Header')
        if type(tmp_dict["Name"]) is str:  # if the type is list -> keep live message.
            self.wireshark_lst_after_clean.append(tmp_dict)

    def clean_wireshark_lst_response(self, tmp_dict):
        tmp_dict['Request'] = self.response
        tmp_dict['cwmpFaultCode'] = tmp_dict['Body'][self.response]['detail']['cwmp:Fault']['FaultCode']  # 9003
        tmp_dict['cwmpFaultString'] = tmp_dict['Body'][self.response]['detail']['cwmp:Fault'][
            'FaultString']   # Invalid arguments
        tmp_dict['setValueFaultCode'] = tmp_dict['Body'][self.response]['detail']['cwmp:Fault'][
            'SetParameterValuesFault']['FaultCode']    # 9007
        tmp_dict['setValueFaultString'] = tmp_dict['Body'][self.response]['detail']['cwmp:Fault'][
            'SetParameterValuesFault']['FaultString']    # Invalid parameter value
        tmp_dict.pop('Body')
        # tmp_dict.pop('Header')
        self.wireshark_lst_after_clean.append(tmp_dict)

    def clean_wireshark_lst(self):
        self.wireshark_lst_after_clean = []
        wireshark_lst = self.clean_wireshark_lst_header_body()
        for tmp_dict in wireshark_lst:
            for key in tmp_dict['Body'].keys():
                if key == self.response:
                    self.clean_wireshark_lst_response(tmp_dict)
                elif key == self.request:
                    self.clean_wireshark_lst_request(tmp_dict)
        self.log.debug("wireshark_lst_after_clean: %s" % self.wireshark_lst_after_clean)

    def check_result(self):
        self.log.info("refer name:%s, value:%s" % (self.name, self.value))
        if "Request" in self.wireshark_lst_after_clean[0].keys():
            if self.wireshark_lst_after_clean[0]['Request'] == self.request:
                self.ok_cnt += 1
            else:
                self.err_cnt += 1
                self.log.warning("The request(%s) is not same with given: %s!" %
                                 (self.wireshark_lst_after_clean[0]['Request'], self.request))
        else:
            self.err_cnt += 1
            self.log.warning("The request is not found in the wireshark log!")
        try:
            if "Request" in self.wireshark_lst_after_clean[1].keys():
                if self.wireshark_lst_after_clean[1]['Request'] == self.response:
                    self.ok_cnt += 1
                else:
                    self.err_cnt += 1
                    self.log.warning("The response in the log(%s) is not same with given: %s!" %
                                     (self.wireshark_lst_after_clean[1]['Request'], self.response))
        except:
            self.err_cnt += 1
            self.log.warning("The response is not found in wireshark log!")

    def check_value(self):
        if self.value:
            wireshark_value = self.wireshark_lst_after_clean[0]['Value']
            if wireshark_value.startswith('[truncated]') and wireshark_value[11:] in self.value:
                self.ok_cnt += 1
            elif self.wireshark_lst_after_clean[0]['Value'] == self.value:
                self.ok_cnt += 1
            else:
                self.err_cnt += 1
                self.log.warning("The set value(%s) not same with given value(%s)!" % (wireshark_value, self.value))

    def check_name(self):
        if self.name:
            if self.wireshark_lst_after_clean[0]['Name'] == 'Device.' + self.name:
                self.ok_cnt += 1
            else:
                self.err_cnt += 1
                self.log.warning("The set parameter name(%s) not same with given parameter(%s)!" %
                                 (self.wireshark_lst_after_clean[0]['Name'], 'Device.' + self.name))

    def check_fault_contents(self):
        """
        Set invalid value the OMC should report match fault code.
        """
        if self.wireshark_lst_after_clean[1]['cwmpFaultCode'] == '9003':
            self.ok_cnt += 1
        else:
            self.err_cnt += 1
            self.log.warning("cwmp:Fault -> FaultCode set Error!")
        if self.wireshark_lst_after_clean[1]['cwmpFaultString'] == 'Invalid arguments':
            self.ok_cnt += 1
        else:
            self.err_cnt += 1
            self.log.warning("cwmp:Fault -> FaultString set Error!")
        if self.wireshark_lst_after_clean[1]['setValueFaultCode'] == '9007':
            self.ok_cnt += 1
        else:
            self.err_cnt += 1
            self.log.warning("cwmp:Fault -> SetParameterValuesFault -> FaultCode set Error!")
        if self.wireshark_lst_after_clean[1]['setValueFaultString'] == 'Invalid parameter value':
            self.ok_cnt += 1
        else:
            self.err_cnt += 1
            self.log.warning("cwmp:Fault -> SetParameterValuesFault -> FaultString set Error!")

    def check_count(self):
        self.log.info("ok count:%s, error count:%s" % (self.ok_cnt, self.err_cnt))
        if self.err_cnt > 0:
            self.raise_exception.case_fail("Failure!")
        elif self.ok_cnt > 7:
            self.raise_exception.case_pass("PASS!")
        else:
            self.raise_exception.case_invalid("Invalid")

    def main(self):
        self.parser_wireshark_log_to_dict()
        self.clean_wireshark_lst()
        # self.log.info("self.wireshark_lst_after_clean: %s" % self.wireshark_lst_after_clean)
        self.check_result()
        self.check_name()
        self.check_value()
        self.check_fault_contents()
        self.check_count()


def set_value_invalid_check_py(log_path, wireshark_log, name='', value=''):
    query_value_obj = SetValueInvalid(log_path, wireshark_log, name=name, value=value)
    query_value_obj.main()


if __name__ == "__main__":
    log_path = r'D:\results\20230525_140127\Ethernet_Invalid_Cases\Set_Value_Ethernet_IpRoute_3_DstIpNetwork1'
    wireshark_log = r'D:\results\20230525_140127\Ethernet_Invalid_Cases\Set_Value_Ethernet_IpRoute_3_DstIpNetwork1\wireshark_omc.txt'
    name = r'Ethernet.IpRoute.3.DstIpNetwork'
    # value = "Release 15"
    value = '10.10.8'



    set_value_invalid_check_py(log_path, wireshark_log, name=name, value=value)
