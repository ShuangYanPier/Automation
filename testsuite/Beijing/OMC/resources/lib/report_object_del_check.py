# -*- coding: utf-8 -*-
"""
2023/04/ first version by @author: chuj@certusnet.com.cn
: query the wireshark log
:
"""
import os, re, time
from testsuite.libraries.text_file import ReadPcapOmcOperateSoap
from testsuite.libraries.logger import Logging
from testsuite.libraries.exception_test import RaiseExceptionTest
import set_value_checke_variable as var


class ObjectDel(object):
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
        self.value = kwargs['value'] if 'value' in kwargs else None
        self.init_name()
        self.init_value()
        self.expect_name = []
        self.value_omc = kwargs['value_omc'] if 'value_omc' in kwargs else None
        self.request = "cwmp:Inform"
        self.response = "cwmp:InformResponse"
        self.event_code = "104 DELETE OBJECT"
        self.skip_event_code = ["6 CONNECTION REQUEST", "2 PERIODIC"]
        self.value_wireshark = []
        self.ok_cnt = 0
        self.err_cnt = 0

    def init_name(self):
        if self.name:
            if "|" not in self.name:
                self.name = [self.name]
            else:
                self.name = self.name.split("|")
        self.log.info("Name input after initial: %s " % self.name)

    def init_value(self):
        if self.value:
            if "|" not in self.value:
                self.value = [self.value]
            else:
                self.value = self.value.split("|")
        self.log.info("vlaue input after initial: %s " % self.value)

    def generate_object(self):
        self.expect_name = []
        if len(self.name) != len(self.value):
            self.log.warning("The input name and vaule length unequal, name:%s, value:%s" % (self.name, self.value))
            return
        for name, value in zip(self.name, self.value):
            value_use = int(value) + 1
            self.expect_name.append(name + str(value_use))
        self.log.info("The expected names:%s" % self.expect_name)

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
        # self.log.info("clean_wireshark_lst_header_body: %s" % result)
        return result

    def get_req_value(self, tmp_dict):
        try:
            param_lst = tmp_dict['Body'][self.request]['ParameterList']['ParameterValueStruct']
            if type(param_lst) is dict:
                param_lst = [param_lst]
            return param_lst
        except:
            return ""

    def clean_wireshark_lst_request(self, tmp_dict):
        tmp_dict['Request'] = self.request
        tmp_dict["event_array_type"] = tmp_dict['Body'][self.request]['Event']['@soap_enc:arrayType']
        tmp_dict['event_code'] = tmp_dict['Body'][self.request]['Event']['EventStruct']['EventCode']['#text']
        tmp_dict["DeviceId_type"] = tmp_dict['Body'][self.request]['DeviceId']['@xsi:type']
        tmp_dict["DeviceId_Manufacturer"] = tmp_dict['Body'][self.request]['DeviceId']['Manufacturer']['#text']
        tmp_dict["DeviceId_OUI"] = tmp_dict['Body'][self.request]['DeviceId']['OUI']['#text']
        tmp_dict["DeviceId_ProductClass"] = tmp_dict['Body'][self.request]['DeviceId']['ProductClass']['#text']
        tmp_dict["DeviceId_SerialNumber"] = tmp_dict['Body'][self.request]['DeviceId']['SerialNumber']['#text']
        tmp_dict["MaxEnvelopes"] = tmp_dict['Body'][self.request]['MaxEnvelopes']['#text']
        tmp_dict["CurrentTime"] = tmp_dict['Body'][self.request]['CurrentTime']['#text']
        tmp_dict["RetryCount"] = tmp_dict['Body'][self.request]['RetryCount']['#text']
        tmp_dict["parameter_lst"] = self.get_req_value(tmp_dict)
        tmp_dict.pop('Body')
        # tmp_dict.pop('Header')
        self.wireshark_lst_after_clean.append(tmp_dict)

    def clean_wireshark_lst_response(self, tmp_dict):
        tmp_dict['Request'] = self.response
        tmp_dict['MaxEnvelopes'] = tmp_dict['Body'][self.response]['MaxEnvelopes']
        try:
            tmp_dict['MaxEnvelopes'] = int(tmp_dict['MaxEnvelopes'])
        except:
            tmp_dict['MaxEnvelopes'] = -1
        tmp_dict.pop('Body')
        # tmp_dict.pop('Header')
        self.wireshark_lst_after_clean.append(tmp_dict)

    def is_param_name_match(self, tmp_dict):
        param_wireshark = self.get_req_value(tmp_dict)
        names_wireshark = [x['Value'] for x in param_wireshark]
        self.log.info("is_param_name_match, names_wireshark:%s" % names_wireshark)
        flag = True
        for name in self.expect_name:
            if name not in names_wireshark:
                flag = False
                self.log.warning("The expect name:%s not in wireshark:%s" % (name, names_wireshark))
        return flag

    def is_request_skip(self, tmp_dict):
        res = False
        if self.request in tmp_dict['Body']:
            try:
                event_code = tmp_dict['Body'][self.request]['Event']['EventStruct']['EventCode']['#text']
            except:
                event_code = None
                self.log.info("Not find the EventCode.")
            if event_code in self.skip_event_code or event_code is None:
                self.log.info("Skip this info, the EventCode:%s" % (event_code))
                res = True
        return res

    def clean_wireshark_lst(self):
        self.wireshark_lst_after_clean = []
        wireshark_lst = self.clean_wireshark_lst_header_body()
        rsp, req = 0, 0
        for tmp_dict in wireshark_lst:
            if self.is_request_skip(tmp_dict):
                continue
            for key in tmp_dict['Body'].keys():
                # print("key:%s, self.request:%s, equal:%s" % (key, self.request, self.request == key))
                if self.request == key and req == 0 and \
                        self.is_param_name_match(tmp_dict):
                    self.clean_wireshark_lst_request(tmp_dict)
                    req = 1
                elif self.response == key and rsp == 0 and req == 1:
                    self.clean_wireshark_lst_response(tmp_dict)
                    rsp = 1
        self.log.info("wireshark_lst_after_clean,len:%s, contents: %s" %
                      (len(self.wireshark_lst_after_clean), self.wireshark_lst_after_clean))

    def check_result(self):
        self.log.info("Check the request and response.")
        if "Request" in self.wireshark_lst_after_clean[0].keys():
            if self.wireshark_lst_after_clean[0]['Request'] == self.request:
                self.ok_cnt += 1
                self.log.info("Check request info successfully!")
            else:
                self.err_cnt += 1
                self.log.warning("The request(%s) is not same with given: %s!" %
                                 (self.wireshark_lst_after_clean[0]['Request'], self.request))
        else:
            self.err_cnt += 1
            self.log.warning("The request is not found in the wireshark log!")
        if "Request" in self.wireshark_lst_after_clean[1].keys():
            if self.wireshark_lst_after_clean[1]['Request'] == self.response:
                self.ok_cnt += 1
                self.log.info("Check response info successfully!")
            else:
                self.err_cnt += 1
                self.log.warning("The response in the log(%s) is not same with given: %s!" %
                                 (self.wireshark_lst_after_clean[1]['Request'], self.response))
        else:
            self.err_cnt += 1
            self.log.warning("The response is not found in wireshark log!")

    def check_name(self):
        self.log.info("Check the Name. Setting name:%s" % (self.expect_name))
        if self.expect_name:
            param_wireshark = self.wireshark_lst_after_clean[0]['parameter_lst']
            names_wireshark = [x['Value'] for x in param_wireshark]
            for name in self.expect_name:
                if name not in names_wireshark:
                    self.err_cnt += 1
                    self.log.warning("The parameter name in wireshark(%s) not same with given parameter(%s)!" %
                                     (names_wireshark, self.expect_name))
                else:
                    self.ok_cnt += 1
                    self.log.info("Check name:%s successfully!" % name)

    def is_hexadecimal(self, input):
        try:
            _ = int(input, 16)
            return True
        except ValueError:
            return False

    def check_device_id(self):
        """
        cmcc 表67 DeviceIdStruct参数信息
        """
        req = self.wireshark_lst_after_clean[0]
        if req['DeviceId_type'] == 'cwmp:DeviceIdStruct':
            self.ok_cnt += 1
            self.log.info("Check DeviceID type successfully!")
        else:
            self.err_cnt += 1
            self.log.warning("Check DeviceID type failure, wireshark report:%s, expect:%s!" %
                             (req['DeviceId_type'], "cwmp:DeviceIdStruct"))
        if req['DeviceId_Manufacturer'] == "CertusNet" or len(req['DeviceId_Manufacturer']) <= 64:
            self.ok_cnt += 1
            self.log.info("Check DeviceId Manufacturer successfully!")
        else:
            self.err_cnt += 1
            self.log.warning("Check DeviceId Manufacturer failure, wireshark report:%s, expect length <= 64!" %
                             (req['DeviceId_Manufacturer']))
        if type(req['DeviceId_OUI']) is str and len(req['DeviceId_OUI']) == 6 and req['DeviceId_OUI'].isupper \
                and self.is_hexadecimal(req['DeviceId_OUI']):
            self.ok_cnt += 1
            self.log.info("Check DeviceId OUI successfully!")
        else:
            self.err_cnt += 1
            self.log.warning("Check DeviceId OUI failure, wireshark report:%s, "
                             "expect length == 6, capital, hex num!" % req['DeviceId_OUI'])
        if type(req['DeviceId_ProductClass']) is str and len(req['DeviceId_ProductClass']) <= 64:
            self.ok_cnt += 1
            self.log.info("Check DeviceId ProductClass successfully!")
        else:
            self.err_cnt += 1
            self.log.warning("Check DeviceId ProductClass failure, wireshark report:%s,  expect length <= 64!" %
                             (req['DeviceId_ProductClass']))
        if type(req['DeviceId_SerialNumber']) is str and len(req['DeviceId_SerialNumber']) <= 64:
            self.ok_cnt += 1
            self.log.info("Check DeviceId SerialNumber successfully!")
        else:
            self.err_cnt += 1
            self.log.warning("Check DeviceId SerialNumber failure, wireshark report:%s,  expect length <= 64!" %
                             (req['DeviceId_SerialNumber']))

    def check_max_envelopes(self):
        req = self.wireshark_lst_after_clean[0]
        if req['MaxEnvelopes'] == "1":
            self.ok_cnt += 1
            self.log.info("Check MaxEnvelopes successfully!")
        else:
            self.err_cnt += 1
            self.log.warning("Check MaxEnvelopes failure, wireshark report:%s,  expect: 1!" %
                             (req['MaxEnvelopes']))

    def current_time_convert(self, cur_time):
        cur_time_strp = time.strptime(cur_time, "%Y-%m-%dT%H:%M:%SZ")
        cur_time_epoch = time.mktime(cur_time_strp)
        return cur_time_epoch

    def check_current_time(self):
        req = self.wireshark_lst_after_clean[0]
        epoch_time = req['Epoch Time']
        current_time = req['CurrentTime']
        current_time_conv = self.current_time_convert(current_time)
        if re.search("\d{4}-\d{2}-\d{2}T\d{2}:\d{2}:\d{2}Z", current_time) and \
                abs(float(epoch_time) - float(current_time_conv)) <= 28800+2:
            self.ok_cnt += 1
            self.log.info("Check CurrentTime successfully!")
        else:
            self.err_cnt += 1
            self.log.warning("Check CurrentTime failure, wireshark report:%s,  please check!" %
                             (req['CurrentTime']))

    def check_retry_count(self):
        req = self.wireshark_lst_after_clean[0]
        if req['RetryCount'] == "0":
            self.ok_cnt += 1
            self.log.info("Check RetryCount successfully!")
        else:
            self.err_cnt += 1
            self.log.warning("Check RetryCount failure, wireshark report:%s,  expect: 0!" %
                             (req['RetryCount']))

    def check_event(self):
        self.log.info("Check the Event...")
        if self.wireshark_lst_after_clean[0]['event_array_type'] == "cwmp:EventStruct[1]" and \
                self.wireshark_lst_after_clean[0]['event_code'] == self.event_code:
            self.ok_cnt += 1
            self.log.info("Check Event successfully!")
        else:
            self.err_cnt += 1
            self.log.warning("The event array type(%s) or the EventCode(%s) error!" %
                             (self.wireshark_lst_after_clean[0]['event_array_type'],
                              self.wireshark_lst_after_clean[0]['even_code']))

    def get_value_from_wireshark(self):
        param_wireshark = self.wireshark_lst_after_clean[0]['parameter_lst']
        self.value_wireshark = []
        for name in self.name:
            for param in param_wireshark:
                if name == param['Name']:
                    self.value_wireshark.append(param["Value"])
        self.log.info("The wireshark log params values: %s" % self.value_wireshark)

    def check_count(self):
        self.log.info("ok count:%s, error count:%s" % (self.ok_cnt, self.err_cnt))
        if self.err_cnt > 0:
            self.raise_exception.case_fail("Failure!")
        elif self.ok_cnt > 3:
            self.raise_exception.case_pass("PASS!")
        else:
            self.raise_exception.case_invalid("Invalid")

    def main(self):
        self.generate_object()
        self.parser_wireshark_log_to_dict()
        self.clean_wireshark_lst()
        # self.log.info("self.wireshark_lst_after_clean: %s" % self.wireshark_lst_after_clean)
        if len(self.wireshark_lst_after_clean) != 2:
            self.err_cnt += 1
            self.log.warning("Wireshark log Error! wireshark_lst_after_clean: %s" % self.wireshark_lst_after_clean)
        else:
            self.check_result()
            self.check_name()
            self.check_device_id()
            self.check_max_envelopes()
            self.check_current_time()
            self.check_retry_count()
            self.check_event()
        self.check_count()


def report_object_del_check_py(log_path, wireshark_log, name='', value='', value_omc=''):
    query_value_obj = ObjectDel(log_path, wireshark_log, name=name, value=value, value_omc=value_omc)
    query_value_obj.main()


if __name__ == "__main__":
    log_path = r'D:\results\20230919_185632\OMC.Report_Object_Add_Delete.Device_Info_Cases\Value_Change_MU_1_Slot'
    wireshark_log = r'D:\results\20230919_185632\OMC.Report_Object_Add_Delete.Device_Info_Cases\Value_Change_MU_1_Slot\wireshark_omc_del.txt'
    name = r'Device.DeviceInfo.MU.1.Slot.'
    # value = "Release 15"
    value_set = '2'
    value_omc = ['Device.DeviceInfo.MU.1.Slot.3']

    report_object_del_check_py(log_path, wireshark_log, name=name, value=value_set, value_omc=value_omc)
