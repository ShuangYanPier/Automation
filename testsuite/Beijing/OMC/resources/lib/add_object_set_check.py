# -*- coding: utf-8 -*-
"""
2023/04/ first version by @author: chuj@certusnet.com.cn
2023/09/09 Add the verification of "cwmp:GetParameterValues" and modify some parts to adjust case "Add Object" by Chujia
: query the wireshark log
:
"""
import os
from testsuite.libraries.text_file import ReadPcapOmcOperateSoap
from testsuite.libraries.logger import Logging
from testsuite.libraries.exception_test import RaiseExceptionTest
import set_value_checke_variable as var


class AddObjSetValue(object):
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
        self.value_type = kwargs['value_type'] if 'value_type' in kwargs else None
        self.replane = int(kwargs['replane']) if 'replane' in kwargs and kwargs['replane'] else 0
        self.request = "cwmp:SetParameterValues"
        self.response = "cwmp:SetParameterValuesResponse"
        self.getRequest = "cwmp:GetParameterValues"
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
        if type(tmp_dict["Name"]) is str:  # if the type is list -> keep live message.
            self.wireshark_lst_after_clean.append(tmp_dict)

    def clean_wireshark_lst_getRequest(self, tmp_dict):
        tmp_dict['Request'] = self.getRequest
        tmp_dict["string"] = tmp_dict['Body'][self.getRequest]['ParameterNames']['string']
        tmp_dict.pop('Body')
        if type(tmp_dict["string"]) is str:  # if the type is list -> keep live message.
            self.wireshark_lst_after_clean.append(tmp_dict)

    def clean_wireshark_lst_response(self, tmp_dict):
        tmp_dict['Request'] = self.response
        tmp_dict['Status'] = tmp_dict['Body'][self.response]['Status']
        try:
            tmp_dict['Status'] = int(tmp_dict['Status'])
        except:
            tmp_dict['Status'] = -1
        tmp_dict.pop('Body')
        # tmp_dict.pop('Header')
        self.wireshark_lst_after_clean.append(tmp_dict)

    def clean_wireshark_lst(self):
        self.wireshark_lst_after_clean = []
        wireshark_lst = self.clean_wireshark_lst_header_body()
        rsp, req, getreq = 0, 0, 0
        for tmp_dict in wireshark_lst:
            for key in tmp_dict['Body'].keys():
                if key == self.response and rsp == 0 and "Status" in tmp_dict['Body'][self.response]:
                    self.clean_wireshark_lst_response(tmp_dict)
                    rsp = 1
                elif key == self.request and req == 0 and \
                        self.name in tmp_dict['Body'][self.request]['ParameterList']['ParameterValueStruct']['Name']:
                    self.clean_wireshark_lst_request(tmp_dict)
                    req = 1
                elif key == self.getRequest and getreq == 0 and \
                        self.name in tmp_dict['Body'][self.getRequest]['ParameterNames']['string']:
                    self.clean_wireshark_lst_getRequest(tmp_dict)
                    getreq = 1
        self.log.info("wireshark_lst_after_clean: %s" % self.wireshark_lst_after_clean)

    def check_result(self):
        self.log.info("refer name:%s, value:%s" % (self.name, self.value))
        if "Request" in self.wireshark_lst_after_clean[1].keys():
            if self.wireshark_lst_after_clean[1]['Request'] == self.request:
                self.ok_cnt += 1
            else:
                self.err_cnt += 1
                self.log.warning("The request(%s) is not same with given: %s!" %
                                 (self.wireshark_lst_after_clean[1]['Request'], self.request))
        else:
            self.err_cnt += 1
            self.log.warning("The request is not found in the wireshark log!")
        if "Request" in self.wireshark_lst_after_clean[2].keys():
            if self.wireshark_lst_after_clean[2]['Request'] == self.response:
                self.ok_cnt += 1
            else:
                self.err_cnt += 1
                self.log.warning("The response in the log(%s) is not same with given: %s!" %
                                 (self.wireshark_lst_after_clean[2]['Request'], self.response))
        else:
            self.err_cnt += 1
            self.log.warning("The response is not found in wireshark log!")
        if "Request" in self.wireshark_lst_after_clean[0].keys():
            if self.wireshark_lst_after_clean[0]['Request'] == self.getRequest:
                self.ok_cnt += 1
            else:
                self.err_cnt += 1
                self.log.warning("The getRequest(%s) is not same with given: %s!" %
                                 (self.wireshark_lst_after_clean[0]['Request'], self.getRequest))
        else:
            self.err_cnt += 1
            self.log.warning("The getRequest is not found in the wireshark log!")

    def check_name(self):
        if self.name:
            if self.wireshark_lst_after_clean[1]['Name'] == 'Device.' + self.name:
                self.ok_cnt += 1
            else:
                self.err_cnt += 1
                self.log.warning("The set parameter name(%s) not same with given parameter(%s)!" %
                                 (self.wireshark_lst_after_clean[0]['Name'], 'Device.' + self.name))

    def check_value(self):
        if self.value:
            wireshark_value = self.wireshark_lst_after_clean[1]['Value']
            value = var.Nc2tr[self.value] if self.value in var.Nc2tr else self.value
            if "ReportQuantity" in self.name:
                value = var.Nc2tr_ReportQuantity[self.value]
            elif "MaxNrofRSIndexToReport" in self.name:
                value = var.Nc2tr_MaxNrofRSIndexToReport[self.value] if self.value in [33, "33"] else self.value
            elif "RptQuantityRsIndex" in self.name:
                value = var.Nc2tr_RptQuantityRsIndex[self.value] if self.value in var.Nc2tr_RptQuantityRsIndex \
                    else self.value
            elif "NrofSSBlocksToAverage" in self.name:
                value = var.Nc2tr_NrofSSBlocksToAverage[self.value] if self.value in var.Nc2tr_NrofSSBlocksToAverage \
                    else self.value
            elif "ThresholdRSRP" in self.name:
                value = var.Nc2tr_ffff[self.value] if self.value in var.Nc2tr_ffff else self.value
            elif "ThresholdRSRQ" in self.name:
                value = var.Nc2tr_ffff[self.value] if self.value in var.Nc2tr_ffff else self.value
            elif "ThresholdSINR" in self.name:
                value = var.Nc2tr_ffff[self.value] if self.value in var.Nc2tr_ffff else self.value
            elif "Mobility.IdleMode.IntraFreq.Pmax" in self.name:
                value = var.Nc2tr_Mobility_IdleMode_IntraFreq_Pmax[self.value] \
                    if self.value in var.Nc2tr_Mobility_IdleMode_IntraFreq_Pmax else self.value
            elif "Mobility.IdleMode.IntraFreq.QQualMinSIB" in self.name:
                value = var.Nc2tr_Mobility_IdleMode_IntraFreq_QQualMinSIB[self.value] \
                    if self.value in var.Nc2tr_Mobility_IdleMode_IntraFreq_QQualMinSIB else self.value
            elif "Mobility.IdleMode.IntraFreq.SIntraSearchQ" in self.name:
                value = var.Nc2tr_Mobility_IdleMode_IntraFreq_SIntraSearchQ[self.value] \
                    if self.value in var.Nc2tr_Mobility_IdleMode_IntraFreq_SIntraSearchQ else self.value
            elif "Mobility.IdleMode.IntraFreq.SNonIntraSearchP" in self.name:
                value = var.Nc2tr_Mobility_IdleMode_IntraFreq_SNonIntraSearchP[self.value] \
                    if self.value in var.Nc2tr_Mobility_IdleMode_IntraFreq_SNonIntraSearchP else self.value
            elif "Mobility.IdleMode.IntraFreq.SNonIntraSearchQ" in self.name:
                value = var.Nc2tr_Mobility_IdleMode_IntraFreq_SNonIntraSearchQ[self.value] \
                    if self.value in var.Nc2tr_Mobility_IdleMode_IntraFreq_SNonIntraSearchQ else self.value
            elif "Mobility.IdleMode.IntraFreq.ThreshServingLowQ" in self.name:
                value = var.Nc2tr_Mobility_IdleMode_IntraFreq_ThreshServingLowP[self.value] \
                    if self.value in var.Nc2tr_Mobility_IdleMode_IntraFreq_ThreshServingLowP else self.value
            elif "QQualMinOffsetCell" in self.name:
                value = var.Nc2tr_QQualMinOffsetCell[self.value] \
                    if self.value in var.Nc2tr_QQualMinOffsetCell else self.value
            elif "QRxLevMinOffsetCell" in self.name:
                value = var.Nc2tr_QRxLevMinOffsetCell[self.value] \
                    if self.value in var.Nc2tr_QRxLevMinOffsetCell else self.value
            elif "LTECell.1.CIO" in self.name:
                value = var.Nc2tr_LTECell_CIO[self.value] \
                    if self.value in var.Nc2tr_LTECell_CIO else self.value
            elif "NRCell.1.CIO" in self.name:
                value = var.Nc2tr_NRCell_CIO[self.value] \
                    if self.value in var.Nc2tr_NRCell_CIO else self.value
            elif "NR.RAN.PDCP." in self.name:
                value = var.Nc2tr_PDCP_PdcpSnSize[self.value] \
                    if self.value in var.Nc2tr_PDCP_PdcpSnSize else self.value
            else:
                value = var.Nc2tr[self.value] if self.value in var.Nc2tr else self.value
            if wireshark_value.startswith('[truncated]') and wireshark_value[11:] in value:
                self.ok_cnt += 1
            elif wireshark_value == value:
                self.ok_cnt += 1
            else:
                self.err_cnt += 1
                self.log.warning("wireshark_value type:%s, given value type:%s" % (wireshark_value, value))
                self.log.warning("The set value(%s) not same with given value(%s)!" % (wireshark_value, value))

    def check_status(self):
        if self.replane in [0, 1, '0', '1']:
            if self.wireshark_lst_after_clean[2]['Status'] == int(self.replane):
                self.ok_cnt += 1
            else:
                self.err_cnt += 1
                self.log.warning("The response of the status ERROR, status in log:%s, expected:%s!" %
                                 (self.wireshark_lst_after_clean[2]['Status'], int(self.replane)))

    def check_count(self):
        self.log.info("ok count:%s, error count:%s" % (self.ok_cnt, self.err_cnt))
        if self.err_cnt > 0:
            self.raise_exception.case_fail("Failure!")
        elif self.ok_cnt > 4:
            self.raise_exception.case_pass("PASS!")
        else:
            self.raise_exception.case_invalid("Invalid")

    def main(self):
        self.parser_wireshark_log_to_dict()
        self.clean_wireshark_lst()
        self.check_result()
        self.check_name()
        self.check_value()
        # self.check_status()   no need to replane temporary add&del
        self.check_count()


def add_object_set_check_py(log_path, wireshark_log, name='', value='', value_type='string', replane=0):
    query_value_obj = AddObjSetValue(log_path, wireshark_log, name=name, value=value, value_type=value_type, replane=replane)
    query_value_obj.main()


if __name__ == "__main__":
    log_path = r'D:\results\Set_Value_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_IRAT_B1MeasureCtrl_1_TimeToTrigger5'
    wireshark_log = r'D:\results\Set_Value_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_IRAT_B1MeasureCtrl_1_TimeToTrigger5\wireshark_omc.txt'
    name = r'Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.IRAT.B1MeasureCtrl.1.TimeToTrigger'
    # value = "Release 15"
    value = 'TIME_T_TRG_MS100'
    value_type = 'unsignedInt'
    replane = 1


    add_object_set_check_py(log_path, wireshark_log, name=name, value=value, value_type=value_type, replane=replane)
