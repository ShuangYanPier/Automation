*** Settings ***
Documentation
...  Case name: Add Object -> DeviceInfo
...  Author: wuzhenhui@certusnet.com.cn
...  *How To execute test case:*
...  - cd d:/5g_bj
...  debug the logical OK or Not
...  robot -t test_tl_info --dryrun --variable CONFIGURATION:testsuite.config.bj_10 -b log -d d:/results testsuite/Beijing/OMC
...  Run the case command:
...  robot -t test_tl_info --variable CONFIGURATION:testsuite.config.bj_10 -b log -L TRACE -d d:/results testsuite/Beijing/OMC
...  robot -t test_tl_info -L TRACE --variable CONFIGURATION:testsuite.config.bj_10 -d d:/results testsuite/Beijing/OMC
...  robot -t Add_Object_FAP_MRMgmt_Config -L TRACE --variable CONFIGURATION:testsuite.config.bj_162 -d d:/results testsuite/Beijing/OMC/add_object
...  robot -t Add_Del_Object_Device_Services_FAPService_FAPControl_NR_AMFPoolConfigParam --variable CONFIGURATION:testsuite.config.bj_6_10 -d d:/results testsuite/Beijing/OMC/add_del_object


Resource          ./case_keyword.robot

Force Tags          BJ    OMC    FAP

Suite Setup         Run keywords     Suite Setup
...                 AND              OMC Login    ${True}
...                 AND              OMC Open Device Info
...                 AND              OMC Select TestLine and Parameter Setting in DeviceInfo
...                 AND              Create BBU Server Ssh Connection
Test Setup          Run Keywords     TestCase Setup
Test Teardown       Run keywords     TestCase Teardown
Suite Teardown      Run keywords     Suite Teardown
...                 AND              OMC Close Browser

#Test Template        OMC_Add_Object
Test Template         OMC_Add_and_Del_Object

*** Variables ***
${wireshark_name}       wireshark_omc
${wireshark_name1}       wireshark_omc1
${wireshark_name2}       wireshark_omc2
${wireshark_filter}     "http and xml"

*** Test Cases ***

## Device_Info_Case & Service
#Mo fuction of attribute mofitication   Ethernet.Interface.1.MACAddress,Name,PortLocation,SignTransMedia,Status,VlanInterface
## Notice:Please adjust parts of IPv4Address and IPv6Address according to actual xml or configuration

##########Interface1 start
#Add_Del_Object_DeviceInfo_MU                      DeviceInfo.MU.                        DnPrefix         CertusNet-DnPrefix          string
Add_Del_Object_DeviceInfo_MU_Slot_EU                        DeviceInfo.MU.1.Slot.1.EU.                          UserLabel           CertusNet-UserLabel             string
Add_Del_Object_DeviceInfo_MU_Slot_EU_RU                     DeviceInfo.MU.1.Slot.1.EU.1.RU.                     MaxTxPower          24                              unsignedInt
Add_Del_Object_DeviceInfo_MU_Slot_EU_RU_RFChannel           DeviceInfo.MU.1.Slot.1.EU.1.RU.1.RFChannel.         TxGain              0                               string

#不支持的多实例节点20240115
#Add_Del_Object_Device_Services_FAPService_FAPControl_NR_AMFPoolConfigParam														Services.FAPService.1.FAPControl.NR.AMFPoolConfigParam.													PLMNID							46000			string
#Add_Del_Object_Device_Services_FAPService_FAPControl_NR_XnIpAddrMapInfo														Services.FAPService.1.FAPControl.NR.XnIpAddrMapInfo.														gNBID							137				unsignedInt
# localBreakout不支持
# Add_Del_Object_Device_Services_FAPService_FAPControl_LocalBreakout_IpRules_RuleList											Services.FAPService.1.FAPControl.LocalBreakout.IpRules.RuleList.											IPversion						1				string
# Add_Del_Object_Device_Services_FAPService_FAPControl_LocalBreakout_DnsRules_RuleList											Services.FAPService.1.FAPControl.LocalBreakout.DnsRules.RuleList.											DomainName						null			string
# Add_Del_Object_Device_Services_FAPService_FAPControl_LocalBreakout_DnsRules_RuleList_DomainIpList								Services.FAPService.1.FAPControl.LocalBreakout.DnsRules.RuleList.1.DomainIpList.							DomainIp						null			string
# Add_Del_Object_Device_Services_FAPService_FAPControl_LocalBreakout_PlmnRules_RuleList											Services.FAPService.1.FAPControl.LocalBreakout.PlmnRules.RuleList.											PLMNID							null			string
# Add_Del_Object_Device_Services_FAPService_FAPControl_LocalBreakout_NssaiRules_RuleList											Services.FAPService.1.FAPControl.LocalBreakout.NssaiRules.RuleList.											SNSSAI							0				string
# Add_Del_Object_Device_Services_FAPService_FAPControl_LocalBreakout_TrafficRules_RuleList										Services.FAPService.1.FAPControl.LocalBreakout.TrafficRules.RuleList.										ServerIP						null			string
# Add_Del_Object_Device_Services_FAPService_FAPControl_LocalBreakout_TrafficStatistics_IP										Services.FAPService.1.FAPControl.LocalBreakout.TrafficStatistics.IP.										IPAddress						null			string
# Add_Del_Object_Device_Services_FAPService_FAPControl_LocalBreakout_TrafficStatistics_Dns										Services.FAPService.1.FAPControl.LocalBreakout.TrafficStatistics.Dns.										Throughput						null			string
# Add_Del_Object_Device_Services_FAPService_FAPControl_LocalBreakout_TrafficStatistics_Plmn										Services.FAPService.1.FAPControl.LocalBreakout.TrafficStatistics.Plmn.										Throughput						null			string
# Add_Del_Object_Device_Services_FAPService_FAPControl_LocalBreakout_TrafficStatistics_Nssai										Services.FAPService.1.FAPControl.LocalBreakout.TrafficStatistics.Nssai.										Throughput						null			string
# bug 7308 DU 回复目前不支持 Add_Del_Object_Device_Services_FAPService_CellConfig																			Services.FAPService.1.CellConfig.																			NR.CN.EmergencyAreaID						1				unsignedInt
# bug 7179 Add_Del_Object_Device_Services_FAPService_CellConfig_NR_VoNR_PdcpInitParam														Services.FAPService.1.CellConfig.1.NR.VoNR.PdcpInitParam.													VoNRSwitch							0			boolean
#Add_Del_Object_Device_Services_FAPService_CellConfig_NR_NGC_TA																#Services.FAPService.1.CellConfig.1.NR.NGC.TA						##xpath查不到这个节点NGC,SharedCell_EquipList
#Add_Del_Object_Device_Services_FAPService_CellConfig_NR_NGC_TA_PLMNList														#Services.FAPService.1.CellConfig.1.NR.NGC.TA.{i}.PLMNList
#Add_Del_Object_Device_Services_FAPService_CellConfig_NR_NGC_TA_PLMNList_SliceList												#Services.FAPService.1.CellConfig.1.NR.NGC.TA.{i}.PLMNList.{i}.SliceList
#Add_Del_Object_Device_Services_FAPService_CellConfig_NR_RAN_SharedCell_EquipList												#Services.FAPService.1.CellConfig.1.NR.RAN.SharedCell.EquipList		#xpath查不到这个节点NGC,SharedCell_EquipList
# 7306 Device_Services_FAPService_CellConfig_NR_RAN_PHY_FrequencyInfoDLSIB_MultiFrequencyBandListNRSIB					Services.FAPService.1.CellConfig.1.NR.RAN.PHY.FrequencyInfoDLSIB.MultiFrequencyBandListNRSIB.				FreqBandIndicatorNR				41				unsignedInt
Add_Del_Object_Device_Services_FAPService_CellConfig_NR_RAN_PHY_FrequencyInfoDLSIB_ScsSpecificCarrierList						Services.FAPService.1.CellConfig.1.NR.RAN.PHY.FrequencyInfoDLSIB.ScsSpecificCarrierList.					SCSSpecificCarrier.CarrierBandwidth				273				unsignedInt
Add_Del_Object_Device_Services_FAPService_CellConfig_NR_RAN_PHY_BWP_BWPDL														Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.													Bandwidth						100				unsignedInt
Add_Del_Object_Device_Services_FAPService_CellConfig_NR_RAN_PHY_BWP_BWPUL														Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.													Bandwidth						100				unsignedInt
Add_Del_Object_Device_Services_FAPService_CellConfig_NR_RAN_PHY_BWP_BWPUL_PUSCHTimeDomainAllocationList						Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUSCHTimeDomainAllocationList.					K2								1				unsignedInt
Add_Del_Object_Device_Services_FAPService_CellConfig_NR_RAN_PHY_BWP_BWPDL_PDCCH_CommonSearchSpaceList							Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDCCH.CommonSearchSpaceList.						ControlResourceSetId			0				unsignedInt
Add_Del_Object_Device_Services_FAPService_CellConfig_NR_RAN_PHY_BWP_BWPDL_PDSCH_PDSCHTimeDomainResourceAllocationList			Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDSCH.PDSCHTimeDomainResourceAllocationList.		K0								0				unsignedInt
Add_Del_Object_Device_Services_FAPService_CellConfig_NR_RAN_NeighborList_NRCell												Services.FAPService.1.CellConfig.1.NR.RAN.NeighborList.NRCell.												Blacklisted						0				boolean
Add_Del_Object_Device_Services_FAPService_CellConfig_NR_RAN_NeighborList_LTECell												Services.FAPService.1.CellConfig.1.NR.RAN.NeighborList.LTECell.												Blacklisted						0				boolean
Add_Del_Object_Device_Services_FAPService_CellConfig_NR_RAN_Mobility_ConnMode_NR_A1MeasureCtrl									Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.NR.A1MeasureCtrl.								A1ThresholdRSRP					66				unsignedInt
Add_Del_Object_Device_Services_FAPService_CellConfig_NR_RAN_Mobility_ConnMode_NR_A2MeasureCtrl									Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.NR.A2MeasureCtrl.								A2ThresholdRSRP					46				unsignedInt
Add_Del_Object_Device_Services_FAPService_CellConfig_NR_RAN_Mobility_ConnMode_NR_A3MeasureCtrl									Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.NR.A3MeasureCtrl.								A3OffsetRSRP					2				unsignedInt
Add_Del_Object_Device_Services_FAPService_CellConfig_NR_RAN_Mobility_ConnMode_NR_A4MeasureCtrl									Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.NR.A4MeasureCtrl.								A4ThresholdRSRP					46				unsignedInt
Add_Del_Object_Device_Services_FAPService_CellConfig_NR_RAN_Mobility_ConnMode_NR_A5MeasureCtrl									Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.NR.A5MeasureCtrl.								A5Threshold1RSRP				46				unsignedInt
Add_Del_Object_Device_Services_FAPService_CellConfig_NR_RAN_Mobility_ConnMode_IRAT_B1MeasureCtrl								Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.IRAT.B1MeasureCtrl.								B1ThresholdEUTRARsrp			66				unsignedInt
Add_Del_Object_Device_Services_FAPService_CellConfig_NR_RAN_Mobility_ConnMode_IRAT_B2MeasureCtrl								Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.IRAT.B2MeasureCtrl.								B2Threshold1RSRP				46				unsignedInt
Add_Del_Object_Device_Services_FAPService_CellConfig_NR_RAN_Mobility_IdleMode_InterFreq_Carrier								Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.IdleMode.InterFreq.Carrier.								AbsThreshSSBlocksConsolidation		70			unsignedInt
Add_Del_Object_Device_Services_FAPService_CellConfig_NR_RAN_Mobility_ConnMode_NR_PeriodMeasCtrl								Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.NR.PeriodMeasCtrl.								ReportQuantity					100			    string
#CGI的xpath是空的，Device_Services_FAPService_CellConfig_NR_RAN_Mobility_ConnMode_NR_ReportCGI										Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.NR.ReportCGI.									PhysCellId						0				unsignedInt
Add_Del_Object_Device_Ethernet_Interface_IPv4Address																			Ethernet.Interface.20.IPv4Address.																			AddressingType					Static			string
Add_Del_Object_Device_Ethernet_Interface_IPv6Address																			Ethernet.Interface.20.IPv6Address.																			Origin							Static			string
Add_Del_Object_Device_Ethernet_Interface_VlanInterface																		    Ethernet.Interface.20.VlanInterface.																		Enable					        1               boolean
Add_Del_Object_Device_Ethernet_IpRoute																							Ethernet.IpRoute.																							IpVer							ipv4			unsignedInt



