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
import set_value_checke_variable as var


class SetValue(object):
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
        self.skip_event_code = {"6 CONNECTION REQUEST", "2 PERIODIC"}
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
        event_code = None
        try:
            event_code = tmp_dict['Body'][self.request]['Event']['EventStruct']['EventCode']['#text']
        except:
            self.log.info("Not find the EventCode.")
        if event_code in self.skip_event_code:
            self.log.info("Skip this info, the EventCode:%s" % (event_code))
            return
        tmp_dict['Request'] = self.request
        tmp_dict["Name"] = tmp_dict['Body'][self.request]['ParameterList']['ParameterValueStruct']['Name']
        tmp_dict["Value"] = tmp_dict['Body'][self.request]['ParameterList']['ParameterValueStruct']['Value']['#text']
        tmp_dict["ParameterKey"] = tmp_dict['Body'][self.request]['ParameterKey']
        tmp_dict.pop('Body')
        # tmp_dict.pop('Header')
        if type(tmp_dict["Name"]) is str:  # if the type is list -> keep live message.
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
        rsp, req = 0, 0
        for tmp_dict in wireshark_lst:
            for key in tmp_dict['Body'].keys():
                # if "event_code" in self.
                if key == self.response and rsp == 0 and "Status" in tmp_dict['Body'][self.response]:
                    self.clean_wireshark_lst_response(tmp_dict)
                    rsp = 1
                elif key == self.request and req == 0 and \
                        self.name in tmp_dict['Body'][self.request]['ParameterList']['ParameterValueStruct']['Name']:
                    self.clean_wireshark_lst_request(tmp_dict)
                    req = 0
        self.log.info("wireshark_lst_after_clean: %s" % self.wireshark_lst_after_clean)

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
        if self.name:
            if self.wireshark_lst_after_clean[0]['Name'] == 'Device.' + self.name:
                self.ok_cnt += 1
                self.log.info("Check the name successfully!")
            else:
                self.err_cnt += 1
                self.log.warning("The set parameter name(%s) not same with given parameter(%s)!" %
                                 (self.wireshark_lst_after_clean[0]['Name'], 'Device.' + self.name))

    def check_value(self):
        if self.value:
            wireshark_value = self.wireshark_lst_after_clean[0]['Value']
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
            elif "RAN.Mobility.IdleMode.IntraFreq.CellReselectionSubPriority" in self.name:
                value = var.Nc2tr_Mobility_IdleMode_IntraFreq_CellReselectionSubPriority[self.value] \
                    if self.value in var.Nc2tr_Mobility_IdleMode_IntraFreq_CellReselectionSubPriority else self.value
            elif "Mobility.IdleMode.IntraFreq.Pmax" in self.name:
                value = var.Nc2tr_Mobility_IdleMode_IntraFreq_Pmax[self.value] \
                    if self.value in var.Nc2tr_Mobility_IdleMode_IntraFreq_Pmax else self.value
            elif "NR.RAN.Mobility.IdleMode.IntraFreq.QQualMinSIB1" in self.name or \
                    "NR.RAN.Mobility.IdleMode.IntraFreq.QQualMinSIB2" in self.name:
                value = var.Nc2tr_Mobility_IdleMode_IntraFreq_QQualMinSIB1[self.value] \
                    if self.value in var.Nc2tr_Mobility_IdleMode_IntraFreq_QQualMinSIB1 else self.value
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
            elif re.search("NR\.RAN\.NeighborList\.LTECell\.\d+\.Qoffset", self.name):
                value = var.NR_RAN_NeighborList_LTECell_i_Qoffset[self.value] \
                    if self.value in var.NR_RAN_NeighborList_LTECell_i_Qoffset else self.value
            elif re.search("NR\.RAN\.NeighborList\.NRCell\.\d+\.Qoffset", self.name):
                value = var.NR_RAN_NeighborList_NRCell_i_Qoffset[self.value] \
                    if self.value in var.NR_RAN_NeighborList_NRCell_i_Qoffset else self.value
            elif "NR.RAN.OpState" in self.name:
                value = var.NR_RAN_OpState[self.value] \
                    if self.value in var.NR_RAN_OpState else self.value
            elif "NR.RAN.PCCHConfig.DefaultPagingCycle" in self.name:
                value = var.Nc2tr_PCCHConfig_DefaultPagingCycle[self.value] \
                    if self.value in var.Nc2tr_PCCHConfig_DefaultPagingCycle else self.value
            elif re.search("NR.RAN.NeighborList.NRCell.\d+.ssbSubcarrierSpacing", self.name):
                value = var.RAN_NeighborList_NRCell_i_ssbSubcarrierSpacing[self.value] \
                    if self.value in var.RAN_NeighborList_NRCell_i_ssbSubcarrierSpacing else self.value
            elif "NR.RAN.PCCHConfig.DefaultPagingCycle" in self.name:
                value = var.NR_RAN_PCCHConfig_DefaultPagingCycle[self.value] \
                    if self.value in var.NR_RAN_PCCHConfig_DefaultPagingCycle else self.value
            elif "NR.RAN.PCCHConfig.N" in self.name and self.name.endswith("N"):
                value = var.NR_RAN_PCCHConfig_N[self.value] \
                    if self.value in var.NR_RAN_PCCHConfig_N else self.value
            elif "NR.RAN.PCCHConfig.Ns" in self.name:
                value = var.NR_RAN_PCCHConfig_Ns[self.value] \
                    if self.value in var.NR_RAN_PCCHConfig_Ns else self.value
            elif "NR.RAN.PCCHConfig.Ns" in self.name:
                value = var.NR_RAN_PCCHConfig_Ns[self.value] \
                    if self.value in var.NR_RAN_PCCHConfig_Ns else self.value
            elif re.search("NR\.RAN\.PDCP\.\d+\.DiscardTimer", self.name):
                value = var.NR_RAN_PDCP_i_DiscardTimer[self.value] \
                    if self.value in var.NR_RAN_PDCP_i_DiscardTimer else self.value
            elif re.search("NR\.RAN\.PDCP\.\d+\.PdcpSnSize", self.name):
                value = var.Nc2tr_PDCP_PdcpSnSize[self.value] \
                    if self.value in var.Nc2tr_PDCP_PdcpSnSize else self.value
            elif re.search("NR\.RAN\.PHY\.Antenna\.NumOf\wxAntenna", self.name):
                value = var.Nc2tr_PHY_Antenna_NumOfRxAntenna[self.value] \
                    if self.value in var.Nc2tr_PHY_Antenna_NumOfRxAntenna else self.value
            elif re.search("NR\.RAN\.PHY\.BWP\.BWPDL\.\d+.Bandwidth", self.name):
                value = var.Nc2tr_PHY_BWP_BWPDL_i_Bandwidth[self.value] \
                    if self.value in var.Nc2tr_PHY_BWP_BWPDL_i_Bandwidth else self.value
            elif re.search("NR\.RAN\.PHY\.BWP\.BWP[DU]L\.\d+\.CyclicPrefix", self.name):
                value = var.Nc2tr_PHY_BWP_BWPDL_i_CyclicPrefix[self.value] \
                    if self.value in var.Nc2tr_PHY_BWP_BWPDL_i_CyclicPrefix else self.value
            elif re.search("NR\.RAN\.PHY\.BWP\.BWP[DU]L\.\d+\.[DU]lBWPId", self.name):
                value = var.Nc2tr_PHY_BWP_BWPDL_i_DlBWPId[self.value] \
                    if self.value in var.Nc2tr_PHY_BWP_BWPDL_i_DlBWPId else self.value
            elif re.search("NR\.RAN\.PHY\.BWP\.BWP[DU]L\.\d+.SubcarrierSpacing", self.name):
                value = var.Nc2tr_PHY_BWP_BWPDL_i_SubcarrierSpacing[self.value] \
                    if self.value in var.Nc2tr_PHY_BWP_BWPDL_i_SubcarrierSpacing else self.value
            elif re.search("NR\.RAN\.PHY\.BWP\.BWPDL\.\d+\.PDCCH\.CommonControlResourceSet\.PdcchDMRSScramblingID", self.name):
                value = var.Nc2tr_PDCCH_CommonControlResourceSet_PdcchDMRSScramblingID[self.value] \
                    if self.value in var.Nc2tr_PDCCH_CommonControlResourceSet_PdcchDMRSScramblingID else self.value
            elif re.search("NR\.RAN\.PHY\.BWP\.BWPDL\.\d+\.PDCCH\.CommonControlResourceSet\.PrecoderGranularity", self.name):
                value = var.Nc2tr_PDCCH_CommonControlResourceSet_PrecoderGranularity[self.value] \
                    if self.value in var.Nc2tr_PDCCH_CommonControlResourceSet_PrecoderGranularity else self.value
            elif "PDCCH.CommonControlResourceSet.CceRegMappingType.InterleaverSize" in self.name:
                value = var.Nc2tr_PDCCH_CommonControlResourceSet_CceRegMappingType_InterleaverSize[self.value] \
                    if self.value in var.Nc2tr_PDCCH_CommonControlResourceSet_CceRegMappingType_InterleaverSize else self.value
            elif "PDCCH.CommonControlResourceSet.CceRegMappingType.RegBundleSize" in self.name:
                value = var.Nc2tr_PDCCH_CommonControlResourceSet_CceRegMappingType_RegBundleSize[self.value] \
                    if self.value in var.Nc2tr_PDCCH_CommonControlResourceSet_CceRegMappingType_RegBundleSize else self.value
            elif "PDCCH.CommonControlResourceSet.CceRegMappingType.RegType" in self.name:
                value = var.Nc2tr_PDCCH_CommonControlResourceSet_CceRegMappingType_RegType[self.value] \
                    if self.value in var.Nc2tr_PDCCH_CommonControlResourceSet_CceRegMappingType_RegType else self.value
            elif "PDCCH.CommonControlResourceSet.CceRegMappingType.ShiftIndex" in self.name:
                value = var.Nc2tr_PDCCH_CommonControlResourceSet_CceRegMappingType_ShiftIndex[self.value] \
                    if self.value in var.Nc2tr_PDCCH_CommonControlResourceSet_CceRegMappingType_ShiftIndex else self.value
            elif re.search("NR\.RAN\.PHY\.BWP\.BWPDL\.\d+\.PDSCH\.DlDmrsMaxLength", self.name):
                value = var.Nc2tr_BWPDL_i_PDSCH_DlDmrsMaxLength[self.value] \
                    if self.value in var.Nc2tr_BWPDL_i_PDSCH_DlDmrsMaxLength else self.value
            elif re.search("BWP\.BWPDL\.\d+\.PDSCH.PDSCHTimeDomainResourceAllocationList\.\d+\.K0", self.name):
                value = var.Nc2tr_PDSCH_PDSCHTimeDomainResourceAllocationList_i_K0[self.value] \
                    if self.value in var.Nc2tr_PDSCH_PDSCHTimeDomainResourceAllocationList_i_K0 else self.value
            elif re.search("NR\.RAN\.PHY\.BWP\.BWPUL\.\d+\.Bandwidth", self.name):
                value = var.Nc2tr_PHY_BWP_BWPUL_i_Bandwidth[self.value] \
                    if self.value in var.Nc2tr_PHY_BWP_BWPUL_i_Bandwidth else self.value
            elif re.search("NR\.RAN\.PHY\.BWP\.BWPUL\.\d+\.SrsAlpha", self.name):
                value = var.Nc2tr_PHY_BWP_BWPUL_i_SrsAlpha[self.value] \
                    if self.value in var.Nc2tr_PHY_BWP_BWPUL_i_SrsAlpha else self.value
            elif re.search("NR\.RAN\.PHY\.BWP\.BWPUL\.\d+\.PUCCHConfigCommon\.HoppingId", self.name):
                value = var.Nc2tr_PHY_BWP_BWPUL_i_PUCCHConfigCommon_HoppingId[self.value] \
                    if self.value in var.Nc2tr_PHY_BWP_BWPUL_i_PUCCHConfigCommon_HoppingId else self.value
            elif re.search("NR\.RAN\.PHY\.BWP\.BWPUL\.\d+\.PUCCHConfigCommon\.PucchGroupHopping", self.name):
                value = var.PUCCHConfigCommon_PucchGroupHopping[self.value] \
                    if self.value in var.PUCCHConfigCommon_PucchGroupHopping else self.value
            elif re.search("NR\.RAN\.PHY\.BWP\.BWPUL\d+\.PUSCH.UlDmrsMaxLength", self.name):
                value = var.RAN_PHY_BWP_BWPUL_i_PUSCH_UlDmrsMaxLength[self.value] \
                    if self.value in var.RAN_PHY_BWP_BWPUL_i_PUSCH_UlDmrsMaxLength else self.value
            elif re.search("NR.RAN.PHY.BWP.BWPUL.\d+.PUSCHConfigCommon.GroupHoppingEnabledTransformPrecoding", self.name):
                value = var.PUSCHConfigCommon_GroupHoppingEnabledTransformPrecoding[self.value] \
                    if self.value in var.PUSCHConfigCommon_GroupHoppingEnabledTransformPrecoding else self.value
            elif re.search("NR.RAN.PHY.BWP.BWPUL.\d+.PUSCHPowerControl.DeltaMCS", self.name):
                value = var.NR_RAN_PHY_BWP_BWPUL_i_PUSCHPowerControl_DeltaMCS[self.value] \
                    if self.value in var.NR_RAN_PHY_BWP_BWPUL_i_PUSCHPowerControl_DeltaMCS else self.value
            elif re.search("NR.RAN.PHY.BWP.BWPUL.\d+.RACHConfigCommon.CBPreamblesPerSSB", self.name):
                if self.value not in var.NR_RAN_PHY_BWP_BWPUL_i_RACHConfigCommon_CBPreamblesPerSSB.values():
                    value = var.NR_RAN_PHY_BWP_BWPUL_i_RACHConfigCommon_CBPreamblesPerSSB[self.value] \
                        if self.value in var.NR_RAN_PHY_BWP_BWPUL_i_RACHConfigCommon_CBPreamblesPerSSB else self.value
            elif re.search("NR.RAN.PHY.BWP.BWPUL.\d+.RACHConfigCommon.Msg1SubcarrierSpacing", self.name):
                value = var.NR_RAN_PHY_BWP_BWPUL_i_RACHConfigCommon_Msg1SubcarrierSpacing[self.value] \
                    if self.value in var.NR_RAN_PHY_BWP_BWPUL_i_RACHConfigCommon_Msg1SubcarrierSpacing else self.value
            elif re.search("NR.RAN.PHY.BWP.BWPUL.\d+.RACHConfigCommon.RaContentionResolutionTimer", self.name):
                value = var.NR_RAN_PHY_BWP_BWPUL_i_RACHConfigCommon_RaContentionResolutionTimer[self.value] \
                    if self.value in var.NR_RAN_PHY_BWP_BWPUL_i_RACHConfigCommon_RaContentionResolutionTimer else self.value
            elif re.search("NR.RAN.PHY.BWP.BWPUL.\d+.RACHConfigCommon.RaMsg3SizeGroupA", self.name):
                value = var.NR_RAN_PHY_BWP_BWPUL_i_RACHConfigCommon_RaMsg3SizeGroupA[self.value] \
                    if self.value in var.NR_RAN_PHY_BWP_BWPUL_i_RACHConfigCommon_RaMsg3SizeGroupA else self.value
            elif re.search("NR.RAN.PHY.BWP.BWPUL.\d+.RACHConfigCommon.RestrictedSetConfig", self.name):
                value = var.NR_RAN_PHY_BWP_BWPUL_i_RACHConfigCommon_RestrictedSetConfig[self.value] \
                    if self.value in var.NR_RAN_PHY_BWP_BWPUL_i_RACHConfigCommon_RestrictedSetConfig else self.value
            elif re.search("NR.RAN.PHY.BWP.BWPUL.\d+.RACHConfigCommon.SSBPerRACHOccasionChoice", self.name):
                value = var.NR_RAN_PHY_BWP_BWPUL_i_RACHConfigCommon_SSBPerRACHOccasionChoice[self.value] \
                    if self.value in var.NR_RAN_PHY_BWP_BWPUL_i_RACHConfigCommon_SSBPerRACHOccasionChoice else self.value
            elif re.search("NR.RAN.PHY.BWP.BWPUL.\d+.RACHConfigGeneric.Msg1FDM", self.name):
                value = var.NR_RAN_PHY_BWP_BWPUL_i_RACHConfigGeneric_Msg1FDM[self.value] \
                    if self.value in var.NR_RAN_PHY_BWP_BWPUL_i_RACHConfigGeneric_Msg1FDM else self.value
            elif re.search("NR.RAN.PHY.BWP.BWPUL.\d+.RACHConfigGeneric.PowerRampingStep", self.name):
                value = var.NR_RAN_PHY_BWP_BWPUL_i_RACHConfigGeneric_PowerRampingStep[self.value] \
                    if self.value in var.NR_RAN_PHY_BWP_BWPUL_i_RACHConfigGeneric_PowerRampingStep else self.value
            elif re.search("NR.RAN.PHY.BWP.BWPUL.\d+.RACHConfigGeneric.PreambleTransMax", self.name):
                value = var.NR_RAN_PHY_BWP_BWPUL_i_RACHConfigGeneric_PreambleTransMax[self.value] \
                    if self.value in var.NR_RAN_PHY_BWP_BWPUL_i_RACHConfigGeneric_PreambleTransMax else self.value
            elif re.search("NR.RAN.PHY.BWP.BWPUL.\d+.RACHConfigGeneric.RaResponseWindow", self.name):
                value = var.NR_RAN_PHY_BWP_BWPUL_i_RACHConfigGeneric_RaResponseWindow[self.value] \
                    if self.value in var.NR_RAN_PHY_BWP_BWPUL_i_RACHConfigGeneric_RaResponseWindow else self.value
            elif re.search("NR.RAN.PHY.BWP.BWPUL.\d+.SrsAlpha", self.name):
                value = var.NR_RAN_PHY_BWP_BWPUL_i_SrsAlpha[self.value] \
                    if self.value in var.NR_RAN_PHY_BWP_BWPUL_i_SrsAlpha else self.value
            elif re.search("NR.RAN.PHY.BWP.BWPUL.\d+.SrsPowerControlAdjustmentStates", self.name):
                value = var.NR_RAN_PHY_BWP_BWPUL_i_SrsPowerControlAdjustmentStates[self.value] \
                    if self.value in var.NR_RAN_PHY_BWP_BWPUL_i_SrsPowerControlAdjustmentStates else self.value
            elif re.search("NR.RAN.PHY.BWP.BWPUL.\d+.SubcarrierSpacing", self.name):
                value = var.NR_RAN_PHY_BWP_BWPUL_i_SubcarrierSpacing[self.value] \
                    if self.value in var.NR_RAN_PHY_BWP_BWPUL_i_SubcarrierSpacing else self.value
            elif re.search("NR.RAN.PHY.DmrsTypeAPosition", self.name):
                value = var.NR_RAN_PHY_DmrsTypeAPosition[self.value] \
                    if self.value in var.NR_RAN_PHY_DmrsTypeAPosition else self.value
            elif re.search("NR.RAN.PHY.FrequencyInfoDLSIB.MultiFrequencyBandListNRSIB.\d+.FreqBandIndicatorNR", self.name):
                value = var.NR_RAN_PHY_FrequencyInfoDLSIB_MultiFrequencyBandListNRSIB_i_FreqBandIndicatorNR[self.value] \
                    if self.value in var.NR_RAN_PHY_FrequencyInfoDLSIB_MultiFrequencyBandListNRSIB_i_FreqBandIndicatorNR else self.value
            elif re.search("NR.RAN.PHY.SSB.SsbPeriodicityServingCell", self.name):
                value = var.NR_RAN_PHY_SSB_SsbPeriodicityServingCell[self.value] \
                    if self.value in var.NR_RAN_PHY_SSB_SsbPeriodicityServingCell else self.value
            elif re.search("NR.RAN.PHY.SubCarrierSpacingCommon", self.name):
                value = var.NR_RAN_PHY_SubCarrierSpacingCommon[self.value] \
                    if self.value in var.NR_RAN_PHY_SubCarrierSpacingCommon else self.value
            elif re.search("NR.RAN.PHY.TddULDLConfigurationCommon.ReferenceSubcarrierSpacing", self.name):
                value = var.NR_RAN_PHY_TddULDLConfigurationCommon_ReferenceSubcarrierSpacing[self.value] \
                    if self.value in var.NR_RAN_PHY_TddULDLConfigurationCommon_ReferenceSubcarrierSpacing else self.value
            elif re.search("NR.RAN.PHY.TddULDLConfigurationCommon.pattern\d+.DlULTransmissionPeriodicity", self.name):
                value = var.NR_RAN_PHY_TddULDLConfigurationCommon_pattern1_DlULTransmissionPeriodicity[self.value] \
                    if self.value in var.NR_RAN_PHY_TddULDLConfigurationCommon_pattern1_DlULTransmissionPeriodicity else self.value
            elif re.search("NR.RAN.RF.DLBandwidth", self.name):
                value = var.NR_RAN_RF_DLBandwidth[self.value] \
                    if self.value in var.NR_RAN_RF_DLBandwidth else self.value
            elif re.search("NR.RAN.RF.FreqBandIndicator", self.name):
                value = var.NR_RAN_RF_FreqBandIndicator[self.value] \
                    if self.value in var.NR_RAN_RF_FreqBandIndicator else self.value
            elif re.search("NR.RAN.RF.PSCHPowerOffset", self.name):
                value = var.NR_RAN_RF_PSCHPowerOffset[self.value] \
                    if self.value in var.NR_RAN_RF_PSCHPowerOffset else self.value
            elif re.search("NR.RAN.RF.ULBandwidth", self.name):
                value = var.NR_RAN_RF_DLBandwidth[self.value] \
                    if self.value in var.NR_RAN_RF_DLBandwidth else self.value
            elif re.search("NR.RAN.RLC.\d+.\wlRlcSnSize", self.name):
                value = var.NR_RAN_RLC_i_DlRlcSnSize[self.value] \
                    if self.value in var.NR_RAN_RLC_i_DlRlcSnSize else self.value
            elif re.search("NR.RAN.RLC.\d+.GNBRlcReassemblyTimer", self.name):
                value = var.NR_RAN_RLC_i_GNBRlcReassemblyTimer[self.value] \
                    if self.value in var.NR_RAN_RLC_i_GNBRlcReassemblyTimer else self.value
            elif re.search("NR.RAN.RLC.\d+.RlcMode", self.name):
                value = var.NR_RAN_RLC_i_RlcMode[self.value] \
                    if self.value in var.NR_RAN_RLC_i_RlcMode else self.value
            elif "NR.RAN.RRCTimers.N310" in self.name:
                value = var.NR_RAN_RRCTimers_N310[self.value] \
                    if self.value in var.NR_RAN_RRCTimers_N310 else self.value
            elif "NR.RAN.RRCTimers.N311" in self.name:
                value = var.NR_RAN_RRCTimers_N311[self.value] \
                    if self.value in var.NR_RAN_RRCTimers_N311 else self.value
            elif "NR.RAN.RRCTimers.T300" in self.name:
                value = var.NR_RAN_RRCTimers_T300[self.value] \
                    if self.value in var.NR_RAN_RRCTimers_T300 else self.value
            elif "NR.RAN.RRCTimers.T301" in self.name:
                value = var.NR_RAN_RRCTimers_T301[self.value] \
                    if self.value in var.NR_RAN_RRCTimers_T301 else self.value
            elif "NR.RAN.RRCTimers.T304" in self.name:
                value = var.NR_RAN_RRCTimers_T304[self.value] \
                    if self.value in var.NR_RAN_RRCTimers_T304 else self.value
            elif "NR.RAN.RRCTimers.T310" in self.name:
                value = var.NR_RAN_RRCTimers_T310[self.value] \
                    if self.value in var.NR_RAN_RRCTimers_T310 else self.value
            elif "NR.RAN.RRCTimers.T311" in self.name:
                value = var.NR_RAN_RRCTimers_T311[self.value] \
                    if self.value in var.NR_RAN_RRCTimers_T311 else self.value
            elif "NR.RAN.RRCTimers.T319" in self.name:
                value = var.NR_RAN_RRCTimers_T319[self.value] \
                    if self.value in var.NR_RAN_RRCTimers_T319 else self.value
            elif "NR.RAN.RRCTimers.T320" in self.name:
                value = var.NR_RAN_RRCTimers_T320[self.value] \
                    if self.value in var.NR_RAN_RRCTimers_T320 else self.value
            elif "NR.RAN.RRCTimers.T380" in self.name:
                value = var.NR_RAN_RRCTimers_T380[self.value] \
                    if self.value in var.NR_RAN_RRCTimers_T380 else self.value
            elif "NR.SelfConfig.SONConfigParam.SyncMode" in self.name:
                value = var.NR_SelfConfig_SONConfigParam_SyncMode[self.value] \
                    if self.value in var.NR_SelfConfig_SONConfigParam_SyncMode else self.value
            elif "FAPControl.SelfConfig.Startup.Status" in self.name:
                value = var.FAPControl_SelfConfig_Startup_Status[self.value] \
                    if self.value in var.FAPControl_SelfConfig_Startup_Status else self.value
            else:
                value = var.Nc2tr[self.value] if self.value in var.Nc2tr else self.value
            if wireshark_value.startswith('[truncated]') and wireshark_value[11:] in value:
                self.ok_cnt += 1
                self.log.info("Check the value successfully!")
            elif wireshark_value == value:
                self.ok_cnt += 1
                self.log.info("Check the value successfully!")
            else:
                self.err_cnt += 1
                # self.log.warning("wireshark_value type:%s, given value type:%s" % (wireshark_value, value))
                self.log.warning("The set value(%s) not same with given value(%s)!" % (wireshark_value, value))

    def check_parameter_key(self):
        if len(self.wireshark_lst_after_clean[0]['ParameterKey']) > 0:
            self.ok_cnt += 1
            self.log.info("ParameterKey check sucessfully!")
        else:
            self.err_cnt += 1
            self.log.warning("The ParameterKey (%s) check failure!" %
                             (self.wireshark_lst_after_clean[0]['ParameterKey']))

    def check_status(self):
        if self.replane in [0, 1, '0', '1']:
            if self.wireshark_lst_after_clean[1]['Status'] == int(self.replane):
                self.ok_cnt += 1
                self.log.info("Check the status successfully!")
            else:
                self.err_cnt += 1
                self.log.warning("The response of the status ERROR, status in log:%s, expected:%s!" %
                                 (self.wireshark_lst_after_clean[1]['Status'], int(self.replane)))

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
        self.clean_wireshark_lst()
        # self.log.info("self.wireshark_lst_after_clean: %s" % self.wireshark_lst_after_clean)
        self.check_result()
        self.check_name()
        self.check_value()
        self.check_status()
        self.check_count()


def set_value_check_py(log_path, wireshark_log, name='', value='', value_type='string', replane=0):
    query_value_obj = SetValue(log_path, wireshark_log, name=name, value=value, value_type=value_type, replane=replane)
    query_value_obj.main()


if __name__ == "__main__":
    log_path = r'D:\results\Set_Value_Services_FAPService_1_Transport_SCTP_Enable2'
    wireshark_log = r'D:\results\Set_Value_Services_FAPService_1_Transport_SCTP_Enable2\wireshark_omc.txt'
    name = r'Services.FAPService.1.Transport.SCTP.Enable'
    # value = "Release 15"
    value = '1'
    value_type = 'true'
    replane = 0


    set_value_check_py(log_path, wireshark_log, name=name, value=value, value_type=value_type, replane=replane)
