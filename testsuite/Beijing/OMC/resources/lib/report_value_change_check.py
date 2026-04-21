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


class ValueChange(object):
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
        self.value_omc = kwargs['value_omc'] if 'value_omc' in kwargs else None
        self.attr_omc = kwargs['attr_omc'] if 'attr_omc' in kwargs else None
        self.init_name()
        self.init_value()
        self.init_value_omc()
        self.request = "cwmp:Inform"
        self.response = "cwmp:InformResponse"
        self.skip_event_code = ["6 CONNECTION REQUEST", "2 PERIODIC"]
        self.value_wireshark = []
        self.ok_cnt = 0
        self.err_cnt = 0

    def init_name(self):
        name_tmp = []
        if self.name:
            if "|" not in self.name:
                name_tmp = [self.name]
            else:
                self.name = self.name.split("|")
                for index, attr in enumerate(self.attr_omc):
                    if attr in [2, '2']:
                        name_tmp.append(self.name[index])
        self.name = name_tmp
        self.log.info("name input after initial: %s " % self.name)


    def init_value(self):
        value_tmp = []
        if self.value:
            if "|" not in self.value:
                value_tmp = [self.value]
            else:
                self.value = self.value.split("|")
                for index, attr in enumerate(self.attr_omc):
                    if attr in [2, '2']:
                        value_tmp.append(self.value[index])
        self.value = value_tmp
        self.log.info("vlaue input after initial: %s " % self.value)

    def init_value_omc(self):
        value_tmp = []
        if self.value_omc and len(self.value_omc) == len(self.attr_omc):
            for index, attr in enumerate(self.attr_omc):
                if attr in [2, '2']:
                    value_tmp.append(self.value_omc[index])
            self.value_omc = value_tmp
            self.log.info("vlaue_omc after initial: %s " % self.value_omc)
        else:
            if len(self.value_omc) != len(self.attr_omc):
                self.log.warning("The input value_omc(%s) != attr_omc(%s)" % (self.value_omc, self.attr_omc))
                raise "ERROR: input value and attr length not same."


    def deal_oma_value_time(self):
        """
        del the Z at the last of the value.
        """
        for index, value in enumerate(self.value_omc):
            if re.search(r"^\d{4}-\d{2}-\d+T\d+:\d+:\d{2}", value) and value.endswith("Z"):
                self.value_omc[index] = value[:-1] + "-00:00"
            elif re.search(r"^\d{4}-\d{2}-\d+T\d+:\d+:\d{2}-\d{2}:\d{2}", value) and value.endswith("Z"):
                self.value_omc[index] = value[:-1]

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
        # event_code = None
        # try:
        #     event_code = tmp_dict['Body'][self.request]['Event']['EventStruct']['EventCode']['#text']
        # except:
        #     self.log.info("Not find the EventCode.")
        # if event_code in self.skip_event_code:
        #     self.log.info("Skip this info, the EventCode:%s" % (event_code))
        #     return False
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
        return True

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
        names_wireshark = [x['Name'] for x in param_wireshark]
        flag = True
        if len(self.name) == 0:
            flag = False
        for name in self.name:
            if name not in names_wireshark:
                print("666666", name)
                flag = False
        print("555555:", flag)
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
                    req_res = self.clean_wireshark_lst_request(tmp_dict)
                    req = 1 if req_res else 0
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
            else:
                self.err_cnt += 1
                self.log.warning("The response in the log(%s) is not same with given: %s!" %
                                 (self.wireshark_lst_after_clean[1]['Request'], self.response))
        else:
            self.err_cnt += 1
            self.log.warning("The response is not found in wireshark log!")

    def check_name(self):
        self.log.info("Check the Name. Setting name:%s" % (self.name))
        if self.name:
            param_wireshark = self.wireshark_lst_after_clean[0]['parameter_lst']
            names_wireshark = [x['Name'] for x in param_wireshark]
            for name in self.name:
                if name not in names_wireshark:
                    self.err_cnt += 1
                    self.log.warning("The parameter name in wireshark(%s) not same with given parameter(%s)!" %
                                     (names_wireshark, self.name))
                else:
                    self.ok_cnt += 1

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
                abs(float(epoch_time) - float(current_time_conv)) <= 28800 + 2:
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
        self.log.info("Check the Event.")
        if self.wireshark_lst_after_clean[0]['event_array_type'] == "cwmp:EventStruct[1]" and \
                self.wireshark_lst_after_clean[0]['event_code'] == "4 VALUE CHANGE":
            self.ok_cnt += 1
        else:
            self.err_cnt += 1
            self.log.warning("The event array type(%s) or the EventCode(%s) error!" %
                             (self.wireshark_lst_after_clean[0]['event_array_type'],
                              self.wireshark_lst_after_clean[0]['even_code']))

    def convert_value_from_confd_to_real(self, name_in, value_in):
        # value = var.Nc2tr[value_in] if value_in in var.Nc2tr else value_in
        if "ReportQuantity" in name_in:
            value = var.Nc2tr_ReportQuantity[value_in]
        elif "MaxNrofRSIndexToReport" in name_in:
            value = var.Nc2tr_MaxNrofRSIndexToReport[value_in] if value_in in [33, "33"] else value_in
        elif "RptQuantityRsIndex" in name_in:
            value = var.Nc2tr_RptQuantityRsIndex[value_in] if value_in in var.Nc2tr_RptQuantityRsIndex \
                else value_in
        elif "NrofSSBlocksToAverage" in name_in:
            value = var.Nc2tr_NrofSSBlocksToAverage[value_in] if value_in in var.Nc2tr_NrofSSBlocksToAverage \
                else value_in
        elif "ThresholdRSRP" in name_in:
            value = var.Nc2tr_ffff[value_in] if value_in in var.Nc2tr_ffff else value_in
        elif "ThresholdRSRQ" in name_in:
            value = var.Nc2tr_ffff[value_in] if value_in in var.Nc2tr_ffff else value_in
        elif "ThresholdSINR" in name_in:
            value = var.Nc2tr_ffff[value_in] if value_in in var.Nc2tr_ffff else value_in
        elif "RAN.Mobility.IdleMode.IntraFreq.CellReselectionSubPriority" in name_in:
            value = var.Nc2tr_Mobility_IdleMode_IntraFreq_CellReselectionSubPriority[value_in] \
                if value_in in var.Nc2tr_Mobility_IdleMode_IntraFreq_CellReselectionSubPriority else value_in
        elif "Mobility.IdleMode.IntraFreq.Pmax" in name_in:
            value = var.Nc2tr_Mobility_IdleMode_IntraFreq_Pmax[value_in] \
                if value_in in var.Nc2tr_Mobility_IdleMode_IntraFreq_Pmax else value_in
        elif "NR.RAN.Mobility.IdleMode.IntraFreq.QQualMinSIB1" in name_in or \
                "NR.RAN.Mobility.IdleMode.IntraFreq.QQualMinSIB2" in name_in:
            value = var.Nc2tr_Mobility_IdleMode_IntraFreq_QQualMinSIB1[value_in] \
                if value_in in var.Nc2tr_Mobility_IdleMode_IntraFreq_QQualMinSIB1 else value_in
        elif "Mobility.IdleMode.IntraFreq.QQualMinSIB" in name_in:
            value = var.Nc2tr_Mobility_IdleMode_IntraFreq_QQualMinSIB[value_in] \
                if value_in in var.Nc2tr_Mobility_IdleMode_IntraFreq_QQualMinSIB else value_in
        elif "Mobility.IdleMode.IntraFreq.SIntraSearchQ" in name_in:
            value = var.Nc2tr_Mobility_IdleMode_IntraFreq_SIntraSearchQ[value_in] \
                if value_in in var.Nc2tr_Mobility_IdleMode_IntraFreq_SIntraSearchQ else value_in
        elif "Mobility.IdleMode.IntraFreq.SNonIntraSearchP" in name_in:
            value = var.Nc2tr_Mobility_IdleMode_IntraFreq_SNonIntraSearchP[value_in] \
                if value_in in var.Nc2tr_Mobility_IdleMode_IntraFreq_SNonIntraSearchP else value_in
        elif "Mobility.IdleMode.IntraFreq.SNonIntraSearchQ" in name_in:
            value = var.Nc2tr_Mobility_IdleMode_IntraFreq_SNonIntraSearchQ[value_in] \
                if value_in in var.Nc2tr_Mobility_IdleMode_IntraFreq_SNonIntraSearchQ else value_in
        elif "Mobility.IdleMode.IntraFreq.ThreshServingLowQ" in name_in:
            value = var.Nc2tr_Mobility_IdleMode_IntraFreq_ThreshServingLowP[value_in] \
                if value_in in var.Nc2tr_Mobility_IdleMode_IntraFreq_ThreshServingLowP else value_in
        elif "QQualMinOffsetCell" in name_in:
            value = var.Nc2tr_QQualMinOffsetCell[value_in] \
                if value_in in var.Nc2tr_QQualMinOffsetCell else value_in
        elif "QRxLevMinOffsetCell" in name_in:
            value = var.Nc2tr_QRxLevMinOffsetCell[value_in] \
                if value_in in var.Nc2tr_QRxLevMinOffsetCell else value_in
        elif "LTECell.1.CIO" in name_in:
            value = var.Nc2tr_LTECell_CIO[value_in] \
                if value_in in var.Nc2tr_LTECell_CIO else value_in
        elif "NRCell.1.CIO" in name_in:
            value = var.Nc2tr_NRCell_CIO[value_in] \
                if value_in in var.Nc2tr_NRCell_CIO else value_in
        elif re.search("NR\.RAN\.NeighborList\.LTECell\.\d+\.Qoffset", name_in):
            value = var.NR_RAN_NeighborList_LTECell_i_Qoffset[value_in] \
                if value_in in var.NR_RAN_NeighborList_LTECell_i_Qoffset else value_in
        elif re.search("NR\.RAN\.NeighborList\.NRCell\.\d+\.Qoffset", name_in):
            value = var.NR_RAN_NeighborList_NRCell_i_Qoffset[value_in] \
                if value_in in var.NR_RAN_NeighborList_NRCell_i_Qoffset else value_in
        elif re.search("NR.RAN.NeighborList.NRCell.\d+.ssbSubcarrierSpacing", name_in):
            value = var.RAN_NeighborList_NRCell_i_ssbSubcarrierSpacing[value_in] \
                if value_in in var.RAN_NeighborList_NRCell_i_ssbSubcarrierSpacing else value_in
        elif "NR.RAN.OpState" in name_in:
            value = var.NR_RAN_OpState[value_in] \
                if value_in in var.NR_RAN_OpState else value_in
        elif "NR.RAN.PCCHConfig.DefaultPagingCycle" in name_in:
            value = var.Nc2tr_PCCHConfig_DefaultPagingCycle[value_in] \
                if value_in in var.Nc2tr_PCCHConfig_DefaultPagingCycle else value_in
        elif "NR.RAN.PCCHConfig.DefaultPagingCycle" in name_in:
            value = var.NR_RAN_PCCHConfig_DefaultPagingCycle[value_in] \
                if value_in in var.NR_RAN_PCCHConfig_DefaultPagingCycle else value_in
        elif "NR.RAN.PCCHConfig.N" in name_in and name_in.endswith("N"):
            value = var.NR_RAN_PCCHConfig_N[value_in] \
                if value_in in var.NR_RAN_PCCHConfig_N else value_in
        elif "NR.RAN.PCCHConfig.Ns" in name_in:
            value = var.NR_RAN_PCCHConfig_Ns[value_in] \
                if value_in in var.NR_RAN_PCCHConfig_Ns else value_in
        elif re.search("NR\.RAN\.PDCP\.\d+\.DiscardTimer", name_in):
            value = var.NR_RAN_PDCP_i_DiscardTimer[value_in] \
                if value_in in var.NR_RAN_PDCP_i_DiscardTimer else value_in
        elif re.search("NR\.RAN\.PDCP\.\d+\.PdcpSnSize", name_in):
            value = var.Nc2tr_PDCP_PdcpSnSize[value_in] \
                if value_in in var.Nc2tr_PDCP_PdcpSnSize else value_in
        elif re.search("NR\.RAN\.PHY\.Antenna\.NumOf\wxAntenna", name_in):
            value = var.Nc2tr_PHY_Antenna_NumOfRxAntenna[value_in] \
                if value_in in var.Nc2tr_PHY_Antenna_NumOfRxAntenna else value_in
        elif re.search("NR\.RAN\.PHY\.BWP\.BWPDL\.\d+.Bandwidth", name_in):
            value = var.Nc2tr_PHY_BWP_BWPDL_i_Bandwidth[value_in] \
                if value_in in var.Nc2tr_PHY_BWP_BWPDL_i_Bandwidth else value_in
        elif re.search("NR\.RAN\.PHY\.BWP\.BWP[DU]L\.\d+\.CyclicPrefix", name_in):
            value = var.Nc2tr_PHY_BWP_BWPDL_i_CyclicPrefix[value_in] \
                if value_in in var.Nc2tr_PHY_BWP_BWPDL_i_CyclicPrefix else value_in
        elif re.search("NR\.RAN\.PHY\.BWP\.BWP[DU]L\.\d+\.[DU]lBWPId", name_in):
            value = var.Nc2tr_PHY_BWP_BWPDL_i_DlBWPId[value_in] \
                if value_in in var.Nc2tr_PHY_BWP_BWPDL_i_DlBWPId else value_in
        elif re.search("NR\.RAN\.PHY\.BWP\.BWP[DU]L\.\d+.SubcarrierSpacing", name_in):
            value = var.Nc2tr_PHY_BWP_BWPDL_i_SubcarrierSpacing[value_in] \
                if value_in in var.Nc2tr_PHY_BWP_BWPDL_i_SubcarrierSpacing else value_in
        elif re.search("NR\.RAN\.PHY\.BWP\.BWPDL\.\d+\.PDCCH\.CommonControlResourceSet\.PdcchDMRSScramblingID", name_in):
            value = var.Nc2tr_PDCCH_CommonControlResourceSet_PdcchDMRSScramblingID[value_in] \
                if value_in in var.Nc2tr_PDCCH_CommonControlResourceSet_PdcchDMRSScramblingID else value_in
        elif re.search("NR\.RAN\.PHY\.BWP\.BWPDL\.\d+\.PDCCH\.CommonControlResourceSet\.PrecoderGranularity", name_in):
            value = var.Nc2tr_PDCCH_CommonControlResourceSet_PrecoderGranularity[value_in] \
                if value_in in var.Nc2tr_PDCCH_CommonControlResourceSet_PrecoderGranularity else value_in
        elif "PDCCH.CommonControlResourceSet.CceRegMappingType.InterleaverSize" in name_in:
            value = var.Nc2tr_PDCCH_CommonControlResourceSet_CceRegMappingType_InterleaverSize[value_in] \
                if value_in in var.Nc2tr_PDCCH_CommonControlResourceSet_CceRegMappingType_InterleaverSize else value_in
        elif "PDCCH.CommonControlResourceSet.CceRegMappingType.RegBundleSize" in name_in:
            value = var.Nc2tr_PDCCH_CommonControlResourceSet_CceRegMappingType_RegBundleSize[value_in] \
                if value_in in var.Nc2tr_PDCCH_CommonControlResourceSet_CceRegMappingType_RegBundleSize else value_in
        elif "PDCCH.CommonControlResourceSet.CceRegMappingType.RegType" in name_in:
            value = var.Nc2tr_PDCCH_CommonControlResourceSet_CceRegMappingType_RegType[value_in] \
                if value_in in var.Nc2tr_PDCCH_CommonControlResourceSet_CceRegMappingType_RegType else value_in
        elif "PDCCH.CommonControlResourceSet.CceRegMappingType.ShiftIndex" in name_in:
            value = var.Nc2tr_PDCCH_CommonControlResourceSet_CceRegMappingType_ShiftIndex[value_in] \
                if value_in in var.Nc2tr_PDCCH_CommonControlResourceSet_CceRegMappingType_ShiftIndex else value_in
        elif re.search("NR\.RAN\.PHY\.BWP\.BWPDL\.\d+\.PDSCH\.DlDmrsMaxLength", name_in):
            value = var.Nc2tr_BWPDL_i_PDSCH_DlDmrsMaxLength[value_in] \
                if value_in in var.Nc2tr_BWPDL_i_PDSCH_DlDmrsMaxLength else value_in
        elif re.search("BWP\.BWPDL\.\d+\.PDSCH.PDSCHTimeDomainResourceAllocationList\.\d+\.K0", name_in):
            value = var.Nc2tr_PDSCH_PDSCHTimeDomainResourceAllocationList_i_K0[value_in] \
                if value_in in var.Nc2tr_PDSCH_PDSCHTimeDomainResourceAllocationList_i_K0 else value_in
        elif re.search("NR\.RAN\.PHY\.BWP\.BWPUL\.\d+\.Bandwidth", name_in):
            value = var.Nc2tr_PHY_BWP_BWPUL_i_Bandwidth[value_in] \
                if value_in in var.Nc2tr_PHY_BWP_BWPUL_i_Bandwidth else value_in
        elif re.search("NR\.RAN\.PHY\.BWP\.BWPUL\.\d+\.SrsAlpha", name_in):
            value = var.Nc2tr_PHY_BWP_BWPUL_i_SrsAlpha[value_in] \
                if value_in in var.Nc2tr_PHY_BWP_BWPUL_i_SrsAlpha else value_in
        elif re.search("NR\.RAN\.PHY\.BWP\.BWPUL\.\d+\.PUCCHConfigCommon\.HoppingId", name_in):
            value = var.Nc2tr_PHY_BWP_BWPUL_i_PUCCHConfigCommon_HoppingId[value_in] \
                if value_in in var.Nc2tr_PHY_BWP_BWPUL_i_PUCCHConfigCommon_HoppingId else value_in
        elif re.search("NR\.RAN\.PHY\.BWP\.BWPUL\.\d+\.PUCCHConfigCommon\.PucchGroupHopping", name_in):
            value = var.PUCCHConfigCommon_PucchGroupHopping[value_in] \
                if value_in in var.PUCCHConfigCommon_PucchGroupHopping else value_in
        elif re.search("NR\.RAN\.PHY\.BWP\.BWPUL\d+\.PUSCH.UlDmrsMaxLength", name_in):
            value = var.RAN_PHY_BWP_BWPUL_i_PUSCH_UlDmrsMaxLength[value_in] \
                if value_in in var.RAN_PHY_BWP_BWPUL_i_PUSCH_UlDmrsMaxLength else value_in
        elif re.search("NR.RAN.PHY.BWP.BWPUL.\d+.PUSCHConfigCommon.GroupHoppingEnabledTransformPrecoding", name_in):
            value = var.PUSCHConfigCommon_GroupHoppingEnabledTransformPrecoding[value_in] \
                if value_in in var.PUSCHConfigCommon_GroupHoppingEnabledTransformPrecoding else value_in
        elif re.search("NR.RAN.PHY.BWP.BWPUL.\d+.PUSCHPowerControl.DeltaMCS", name_in):
            value = var.NR_RAN_PHY_BWP_BWPUL_i_PUSCHPowerControl_DeltaMCS[value_in] \
                if value_in in var.NR_RAN_PHY_BWP_BWPUL_i_PUSCHPowerControl_DeltaMCS else value_in
        elif re.search("NR.RAN.PHY.BWP.BWPUL.\d+.RACHConfigCommon.CBPreamblesPerSSB", name_in):
            value = var.NR_RAN_PHY_BWP_BWPUL_i_RACHConfigCommon_CBPreamblesPerSSB[value_in] \
                if value_in in var.NR_RAN_PHY_BWP_BWPUL_i_RACHConfigCommon_CBPreamblesPerSSB else value_in
        elif re.search("NR.RAN.PHY.BWP.BWPUL.\d+.RACHConfigCommon.Msg1SubcarrierSpacing", name_in):
            value = var.NR_RAN_PHY_BWP_BWPUL_i_RACHConfigCommon_Msg1SubcarrierSpacing[value_in] \
                if value_in in var.NR_RAN_PHY_BWP_BWPUL_i_RACHConfigCommon_Msg1SubcarrierSpacing else value_in
        elif re.search("NR.RAN.PHY.BWP.BWPUL.\d+.RACHConfigCommon.RaContentionResolutionTimer", name_in):
            value = var.NR_RAN_PHY_BWP_BWPUL_i_RACHConfigCommon_RaContentionResolutionTimer[value_in] \
                if value_in in var.NR_RAN_PHY_BWP_BWPUL_i_RACHConfigCommon_RaContentionResolutionTimer else value_in
        elif re.search("NR.RAN.PHY.BWP.BWPUL.\d+.RACHConfigCommon.RaMsg3SizeGroupA", name_in):
            value = var.NR_RAN_PHY_BWP_BWPUL_i_RACHConfigCommon_RaMsg3SizeGroupA[value_in] \
                if value_in in var.NR_RAN_PHY_BWP_BWPUL_i_RACHConfigCommon_RaMsg3SizeGroupA else value_in
        elif re.search("NR.RAN.PHY.BWP.BWPUL.\d+.RACHConfigCommon.RestrictedSetConfig", name_in):
            value = var.NR_RAN_PHY_BWP_BWPUL_i_RACHConfigCommon_RestrictedSetConfig[value_in] \
                if value_in in var.NR_RAN_PHY_BWP_BWPUL_i_RACHConfigCommon_RestrictedSetConfig else value_in
        elif re.search("NR.RAN.PHY.BWP.BWPUL.\d+.RACHConfigCommon.SSBPerRACHOccasionChoice", name_in):
            value = var.NR_RAN_PHY_BWP_BWPUL_i_RACHConfigCommon_SSBPerRACHOccasionChoice[value_in] \
                if value_in in var.NR_RAN_PHY_BWP_BWPUL_i_RACHConfigCommon_SSBPerRACHOccasionChoice else value_in
        elif re.search("NR.RAN.PHY.BWP.BWPUL.\d+.RACHConfigGeneric.Msg1FDM", name_in):
            value = var.NR_RAN_PHY_BWP_BWPUL_i_RACHConfigGeneric_Msg1FDM[value_in] \
                if value_in in var.NR_RAN_PHY_BWP_BWPUL_i_RACHConfigGeneric_Msg1FDM else value_in
        elif re.search("NR.RAN.PHY.BWP.BWPUL.\d+.RACHConfigGeneric.PowerRampingStep", name_in):
            value = var.NR_RAN_PHY_BWP_BWPUL_i_RACHConfigGeneric_PowerRampingStep[value_in] \
                if value_in in var.NR_RAN_PHY_BWP_BWPUL_i_RACHConfigGeneric_PowerRampingStep else value_in
        elif re.search("NR.RAN.PHY.BWP.BWPUL.\d+.RACHConfigGeneric.PreambleTransMax", name_in):
            value = var.NR_RAN_PHY_BWP_BWPUL_i_RACHConfigGeneric_PreambleTransMax[value_in] \
                if value_in in var.NR_RAN_PHY_BWP_BWPUL_i_RACHConfigGeneric_PreambleTransMax else value_in
        elif re.search("NR.RAN.PHY.BWP.BWPUL.\d+.RACHConfigGeneric.RaResponseWindow", name_in):
            value = var.NR_RAN_PHY_BWP_BWPUL_i_RACHConfigGeneric_RaResponseWindow[value_in] \
                if value_in in var.NR_RAN_PHY_BWP_BWPUL_i_RACHConfigGeneric_RaResponseWindow else value_in
        elif re.search("NR.RAN.PHY.BWP.BWPUL.\d+.SrsAlpha", name_in):
            value = var.NR_RAN_PHY_BWP_BWPUL_i_SrsAlpha[value_in] \
                    if value_in in var.NR_RAN_PHY_BWP_BWPUL_i_SrsAlpha else value_in
        elif re.search("NR.RAN.PHY.BWP.BWPUL.\d+.SrsPowerControlAdjustmentStates", name_in):
            value = var.NR_RAN_PHY_BWP_BWPUL_i_SrsPowerControlAdjustmentStates[value_in] \
                if value_in in var.NR_RAN_PHY_BWP_BWPUL_i_SrsPowerControlAdjustmentStates else value_in
        elif re.search("NR.RAN.PHY.BWP.BWPUL.\d+.SubcarrierSpacing", name_in):
            value = var.NR_RAN_PHY_BWP_BWPUL_i_SubcarrierSpacing[value_in] \
                if value_in in var.NR_RAN_PHY_BWP_BWPUL_i_SubcarrierSpacing else value_in
        elif re.search("NR.RAN.PHY.DmrsTypeAPosition", name_in):
            value = var.NR_RAN_PHY_DmrsTypeAPosition[value_in] \
                if value_in in var.NR_RAN_PHY_DmrsTypeAPosition else value_in
        elif re.search("NR.RAN.PHY.FrequencyInfoDLSIB.MultiFrequencyBandListNRSIB.\d+.FreqBandIndicatorNR", name_in):
            value = var.NR_RAN_PHY_FrequencyInfoDLSIB_MultiFrequencyBandListNRSIB_i_FreqBandIndicatorNR[value_in] \
                if value_in in var.NR_RAN_PHY_FrequencyInfoDLSIB_MultiFrequencyBandListNRSIB_i_FreqBandIndicatorNR else value_in
        elif re.search("NR.RAN.PHY.SSB.SsbPeriodicityServingCell", name_in):
            value = var.NR_RAN_PHY_SSB_SsbPeriodicityServingCell[value_in] \
                if value_in in var.NR_RAN_PHY_SSB_SsbPeriodicityServingCell else value_in
        elif re.search("NR.RAN.PHY.SubCarrierSpacingCommon", name_in):
            value = var.NR_RAN_PHY_SubCarrierSpacingCommon[value_in] \
                if value_in in var.NR_RAN_PHY_SubCarrierSpacingCommon else value_in
        elif re.search("NR.RAN.PHY.TddULDLConfigurationCommon.ReferenceSubcarrierSpacing", name_in):
            value = var.NR_RAN_PHY_TddULDLConfigurationCommon_ReferenceSubcarrierSpacing[value_in] \
                if value_in in var.NR_RAN_PHY_TddULDLConfigurationCommon_ReferenceSubcarrierSpacing else value_in
        elif re.search("NR.RAN.PHY.TddULDLConfigurationCommon.pattern\d+.DlULTransmissionPeriodicity", name_in):
            value = var.NR_RAN_PHY_TddULDLConfigurationCommon_pattern1_DlULTransmissionPeriodicity[value_in] \
                if value_in in var.NR_RAN_PHY_TddULDLConfigurationCommon_pattern1_DlULTransmissionPeriodicity else value_in
        elif re.search("NR.RAN.RF.DLBandwidth", name_in):
            value = var.NR_RAN_RF_DLBandwidth[value_in] \
                if value_in in var.NR_RAN_RF_DLBandwidth else value_in
        elif re.search("NR.RAN.RF.FreqBandIndicator", name_in):
            value = var.NR_RAN_RF_FreqBandIndicator[value_in] \
                if value_in in var.NR_RAN_RF_FreqBandIndicator else value_in
        elif re.search("NR.RAN.RF.PSCHPowerOffset", name_in):
            value = var.NR_RAN_RF_PSCHPowerOffset[value_in] \
                if value_in in var.NR_RAN_RF_PSCHPowerOffset else value_in
        elif re.search("NR.RAN.RF.ULBandwidth", name_in):
            value = var.NR_RAN_RF_DLBandwidth[value_in] \
                if value_in in var.NR_RAN_RF_DLBandwidth else value_in
        elif re.search("NR.RAN.RLC.\d+.\wlRlcSnSize", name_in):
            value = var.NR_RAN_RLC_i_DlRlcSnSize[value_in] \
                if value_in in var.NR_RAN_RLC_i_DlRlcSnSize else value_in
        elif re.search("NR.RAN.RLC.\d+.GNBRlcReassemblyTimer", name_in):
            value = var.NR_RAN_RLC_i_GNBRlcReassemblyTimer[value_in] \
                if value_in in var.NR_RAN_RLC_i_GNBRlcReassemblyTimer else value_in
        elif re.search("NR.RAN.RLC.\d+.RlcMode", name_in):
            value = var.NR_RAN_RLC_i_RlcMode[value_in] \
                if value_in in var.NR_RAN_RLC_i_RlcMode else value_in
        elif "NR.RAN.RRCTimers.N310" in name_in:
            value = var.NR_RAN_RRCTimers_N310[value_in] \
                if value_in in var.NR_RAN_RRCTimers_N310 else value_in
        elif "NR.RAN.RRCTimers.N311" in name_in:
            value = var.NR_RAN_RRCTimers_N311[value_in] \
                if value_in in var.NR_RAN_RRCTimers_N311 else value_in
        elif "NR.RAN.RRCTimers.T300" in name_in:
            value = var.NR_RAN_RRCTimers_T300[value_in] \
                if value_in in var.NR_RAN_RRCTimers_T300 else value_in
        elif "NR.RAN.RRCTimers.T301" in name_in:
            value = var.NR_RAN_RRCTimers_T301[value_in] \
                    if value_in in var.NR_RAN_RRCTimers_T301 else value_in
        elif "NR.RAN.RRCTimers.T304" in name_in:
            value = var.NR_RAN_RRCTimers_T304[value_in] \
                if value_in in var.NR_RAN_RRCTimers_T304 else value_in
        elif "NR.RAN.RRCTimers.T310" in name_in:
            value = var.NR_RAN_RRCTimers_T310[value_in] \
                if value_in in var.NR_RAN_RRCTimers_T310 else value_in
        elif "NR.RAN.RRCTimers.T311" in name_in:
            value = var.NR_RAN_RRCTimers_T311[value_in] \
                if value_in in var.NR_RAN_RRCTimers_T311 else value_in
        elif "NR.RAN.RRCTimers.T319" in name_in:
            value = var.NR_RAN_RRCTimers_T319[value_in] \
                if value_in in var.NR_RAN_RRCTimers_T319 else value_in
        elif "NR.RAN.RRCTimers.T320" in name_in:
            value = var.NR_RAN_RRCTimers_T320[value_in] \
                if value_in in var.NR_RAN_RRCTimers_T320 else value_in
        elif "NR.RAN.RRCTimers.T380" in name_in:
            value = var.NR_RAN_RRCTimers_T380[value_in] \
                if value_in in var.NR_RAN_RRCTimers_T380 else value_in
        elif "NR.SelfConfig.SONConfigParam.SyncMode" in name_in:
            value = var.NR_SelfConfig_SONConfigParam_SyncMode[value_in] \
                if value_in in var.NR_SelfConfig_SONConfigParam_SyncMode else value_in
        elif "FAPControl.SelfConfig.Startup.Status" in name_in:
            value = var.FAPControl_SelfConfig_Startup_Status[value_in] \
                if value_in in var.FAPControl_SelfConfig_Startup_Status else value_in
        else:
            value = var.Nc2tr[value_in] if value_in in var.Nc2tr else value_in
        return value

    def get_value_from_wireshark(self):
        param_wireshark = self.wireshark_lst_after_clean[0]['parameter_lst']
        self.value_wireshark = []
        for name in self.name:
            for param in param_wireshark:
                if name == param['Name']:
                    self.value_wireshark.append(param["Value"])
        self.log.info("The wireshark log params values: %s" % self.value_wireshark)

    def check_value(self):
        if self.value and self.value_omc:
            self.get_value_from_wireshark()
            self.log.info("Check the value, value setting:%s, value omc:%s, value wireshark:%s " %
                          (self.value, self.value_omc, self.value_wireshark))
            # print(self.name, self.value, self.value_omc, self.value_wireshark)
            for name, value_set, value_omc, value_wireshark in zip(self.name, self.value, self.value_omc, self.value_wireshark):
                value_set = self.convert_value_from_confd_to_real(name, value_set)
                # print(name, value_set, value_oam, value_wireshark)
                if len(set((value_set, value_omc, value_wireshark))) == 1:
                    self.ok_cnt += 1
                else:
                    self.err_cnt += 1
                    self.log.warning("Check the values, parameter:%s, \nvalue setting:%s, value omc:%s, value wireshark:%s " %
                                     (name, value_set, value_omc, value_wireshark))

    def check_count(self):
        self.log.info("ok count:%s, error count:%s" % (self.ok_cnt, self.err_cnt))
        if self.err_cnt > 0:
            self.raise_exception.case_fail("Failure!")
        elif self.ok_cnt >= 1:
            self.raise_exception.case_pass("PASS!")
        else:
            self.raise_exception.case_invalid("Invalid")

    def main(self):
        self.deal_oma_value_time()
        self.parser_wireshark_log_to_dict()
        self.clean_wireshark_lst()
        # self.log.info("self.wireshark_lst_after_clean: %s" % self.wireshark_lst_after_clean)
        if len(set(self.attr_omc)) == 1 and "2" not in self.attr_omc:
            if len(self.wireshark_lst_after_clean) != 0:
                self.err_cnt += 1
            else:
                self.ok_cnt += 1
        elif len(self.wireshark_lst_after_clean) != 2:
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
            self.check_value()
        self.check_count()


def report_value_change_check_py(log_path, wireshark_log, name='', value='', value_omc='', attr_omc=''):
    query_value_obj = ValueChange(log_path, wireshark_log, name=name, value=value,
                                  value_omc=value_omc, attr_omc=attr_omc)
    query_value_obj.main()


if __name__ == "__main__":
    log_path = r'D:\results\Value_Change_Ethernet_interface_all'
    wireshark_log = r'D:\results\Value_Change_Ethernet_interface_all\wireshark_omc.txt'
    name = r'Device.Ethernet.Interface.1.IPv6Address.1.DefaultGateway|Device.Ethernet.Interface.1.IPv6Address.1.IPAddress|Device.Ethernet.Interface.1.IPv6Address.1.Origin|Device.Ethernet.Interface.1.IPv6Address.1.PortType|Device.Ethernet.Interface.1.IPv6Address.1.PrefixLength|Device.Ethernet.Interface.1.MaxBitRate|Device.Ethernet.Interface.1.UserLabel'
    # value = "Release 15"
    value_set = '::|fe80:0000:0000:0000:9ec2:c4ff:fe09:9ca4|static|OTHER|64|1000|veth_0'
    value_omc = ['::', 'fe80:0000:0000:0000:9ec2:c4ff:fe09:9ca4', 'Static', 'other', '64', '1000', 'veth_0']
    attr_omc = ['2', '2', '2', '2', '2', '2', '2']

    report_value_change_check_py(log_path, wireshark_log, name=name, value=value_set,
                                 value_omc=value_omc, attr_omc=attr_omc)
