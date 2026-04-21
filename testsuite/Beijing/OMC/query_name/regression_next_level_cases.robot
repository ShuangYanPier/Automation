*** Settings ***
Documentation
...  Case name: Query name regression cases, next level:True.
...  Author: chuj@certusnet.com.cn
...  *How To execute test case:*
...  - cd d:/robot5g
...  debug the logical OK or Not
...  robot -t test_tl_info --dryrun --variable CONFIGURATION:testsuite.config.bj_10 -b log -d d:/results testsuite/Beijing/OMC
...  Run the case command:
...  robot -t test_tl_info --variable CONFIGURATION:testsuite.config.bj_10 -b log -L TRACE -d d:/results testsuite/Beijing/OMC
...  robot -t test_tl_info -L TRACE --variable CONFIGURATION:testsuite.config.bj_10 -d d:/results testsuite/Beijing/OMC
...  robot -i Regression -L TRACE --variable CONFIGURATION:testsuite.config.bj_10 -d d:/results testsuite/Beijing/OMC/query_name/regression_next_level_cases.robot

Resource          ./case_keyword.robot

Force Tags          BJ    Regression

Suite Setup         Run keywords     Suite Setup
...                 AND              add_check_nodes_ethernet
...                 AND              add_check_nodes_service
...                 AND              suite_setup_add
Test Setup          Run Keywords     TestCase Setup
Test Teardown       Run keywords     TestCase Teardown
Suite Teardown      Run keywords     suite_teardown_add
...                 AND              OMC Close Browser
...                 AND              Suite Teardown

Test Template        OMC_Query_NextLevel


*** Variables ***
${wireshark_name}       wireshark_omc
${wireshark_filter}     "http and xml"

*** Test Cases ***
#OMC_Query_DeviceInfo_3GPPSpecVersion
#    Start Wireshark
#    Query Value        Device.DeviceInfo.3GPPSpecVersion
#    Stop Wireshark
# # DeviceInfo
Query_Name_all           .                         10
Query_Name_DeviceInfo    Device.DeviceInfo.        17
Query_Name_DeviceInfo_3GPPSpecVersion              Device.DeviceInfo.3GPPSpecVersion              1
Query_Name_DeviceInfo_AddEndPoint                  Device.DeviceInfo.AddEndPoint                  1
Query_Name_DeviceInfo_UpTime                       Device.DeviceInfo.UpTime                       1
## MU1
#Query_Name_DeviceInfo_MU                           Device.DeviceInfo.MU.1                               1
Query_Name_DeviceInfo_MU1                          Device.DeviceInfo.MU.1.                              26
Query_Name_MU_AdditionalHardwareVersion            Device.DeviceInfo.MU.1.AdditionalHardwareVersion     1
Query_Name_MU_HardwarePlatform                     Device.DeviceInfo.MU.1.HardwarePlatform              1
Query_Name_MU_VendorUnitFamilyType                 Device.DeviceInfo.MU.1.VendorUnitFamilyType          1
Query_Name_MU_SwUpgrade_Status                     Device.DeviceInfo.MU.1.SwUpgrade.Status              1
## slot1
#Query_Name_MU_1_Slot                               Device.DeviceInfo.MU.1.Slot.1                         1
Query_Name_MU_1_Slot1                              Device.DeviceInfo.MU.1.Slot.1.                         18
Query_Name_MU_1_Slot_1_SerialNumber                Device.DeviceInfo.MU.1.Slot.1.SerialNumber             1
Query_Name_MU_1_Slot_1_SwUpgrade_Status            Device.DeviceInfo.MU.1.Slot.1.SwUpgrade.Status         1
## EU1
Query_Name_MU_1_Slot_1_EU1                                Device.DeviceInfo.MU.1.Slot.1.EU.1.                          15
Query_Name_MU_1_Slot_1_EU_1_DLCRCSum                      Device.DeviceInfo.MU.1.Slot.1.EU.1.DLCRCSum                  1
Query_Name_MU_1_Slot_1_EU_1_ULCRCSum                      Device.DeviceInfo.MU.1.Slot.1.EU.1.ULCRCSum                  1
Query_Name_MU_1_Slot_1_EU_1_SwUpgrade_Status              Device.DeviceInfo.MU.1.Slot.1.EU.1.SwUpgrade.Status          1
##RU1
Query_Name_MU_1_Slot_1_EU_1_RU1                                 Device.DeviceInfo.MU.1.Slot.1.EU.1.RU.1.                     19
#Query_Name_MU_1_Slot_1_EU_1_RU_1_DateOfLastService              Device.DeviceInfo.MU.1.Slot.1.EU.1.RU.1.DateOfLastService    1
Query_Name_MU_1_Slot_1_EU_1_RU_1_ProvisioningCode               Device.DeviceInfo.MU.1.Slot.1.EU.1.RU.1.ProvisioningCode     1
Query_Name_MU_1_Slot_1_EU_1_RU_1_Status                         Device.DeviceInfo.MU.1.Slot.1.EU.1.RU.1.Status                   1
Query_Name_MU_1_Slot_1_EU_1_RU_1_SwUpgrade                      Device.DeviceInfo.MU.1.Slot.1.EU.1.RU.1.SwUpgrade.               3
Query_Name_MU_1_Slot_1_EU_1_RU_1_SwUpgrade_Status               Device.DeviceInfo.MU.1.Slot.1.EU.1.RU.1.SwUpgrade.Status         1
Query_Name_MU_1_Slot_1_EU_1_RU_1_ProvisioningCode               Device.DeviceInfo.MU.1.Slot.1.EU.1.RU.1.ProvisioningCode     1
#
## RF Channel
Query_Name_MU_1_Slot_1_EU_1_RU_1_RFChannel1                     Device.DeviceInfo.MU.1.Slot.1.EU.1.RU.1.RFChannel.1.              2
Query_Name_MU_1_Slot_1_EU_1_RU_1_RFChannel_1_TxGain             Device.DeviceInfo.MU.1.Slot.1.EU.1.RU.1.RFChannel.1.TxGain        1

# # Ethernet
# Interface
Query_Name_Ethernet                                              Device.Ethernet.                                      2
Query_Name_Ethernet_Interface                                    Device.Ethernet.Interface.                            9
Query_Name_Ethernet_Interface1                                   Device.Ethernet.Interface.1.                          12
Query_Name_Ethernet_Interface_1_DuplexMode                       Device.Ethernet.Interface.1.DuplexMode                1
Query_Name_Ethernet_Interface_1_UserLabel                        Device.Ethernet.Interface.1.UserLabel                 1
#Query_Name_Ethernet_Interface_1_VlanInterface                    Device.Ethernet.Interface.1.VlanInterface

# IPv4Address
#Query_Name_Ethernet_Interface_1_IPv4Address                      Device.Ethernet.Interface.1.IPv4Address.1                         1
Query_Name_Ethernet_Interface_1_IPv4Address1                     Device.Ethernet.Interface.1.IPv4Address.1.                        5
Query_Name_Ethernet_Interface_1_IPv4Address_AddressingType       Device.Ethernet.Interface.1.IPv4Address.1.AddressingType          1
Query_Name_Ethernet_Interface_1_IPv4Address_SubnetMask           Device.Ethernet.Interface.1.IPv4Address.1.SubnetMask              1

# IPv6Address
#Query_Name_Ethernet_Interface_1_IPv6Address                      Device.Ethernet.Interface.1.IPv6Address.1                         1
Query_Name_Ethernet_Interface_1_IPv6Address1                     Device.Ethernet.Interface.1.IPv6Address.1.                        5
Query_Name_Ethernet_Interface_1_IPv6Address_DefaultGateway       Device.Ethernet.Interface.1.IPv6Address.1.DefaultGateway          1
Query_Name_Ethernet_Interface_1_IPv6Address_PrefixLength         Device.Ethernet.Interface.1.IPv6Address.1.PrefixLength            1

Query_Name_Ethernet_Interface_2_DuplexMode                       Device.Ethernet.Interface.2.DuplexMode                           1
Query_Name_Ethernet_Interface_2_UserLabel                        Device.Ethernet.Interface.2.UserLabel                            1
#Query_Name_Ethernet_Interface_2_VlanInterface                    Device.Ethernet.Interface.2.VlanInterface

# IPv4Address
Query_Name_Ethernet_Interface_2_IPv4Address_AddressingType       Device.Ethernet.Interface.2.IPv4Address.1.AddressingType         1
Query_Name_Ethernet_Interface_2_IPv4Address_PortType             Device.Ethernet.Interface.2.IPv4Address.1.PortType               1

# IPv6Address
Query_Name_Ethernet_Interface_6_IPv6Address_DefaultGateway       Device.Ethernet.Interface.6.IPv6Address.1.DefaultGateway         1
Query_Name_Ethernet_Interface_6_IPv6Address_PrefixLength         Device.Ethernet.Interface.6.IPv6Address.1.PrefixLength           1

# Interface
Query_Name_Ethernet_Interface_3_DuplexMode                       Device.Ethernet.Interface.3.DuplexMode                           1
Query_Name_Ethernet_Interface_3_Name                             Device.Ethernet.Interface.3.Name                                 1
Query_Name_Ethernet_Interface_3_UserLabel                        Device.Ethernet.Interface.3.UserLabel                            1
#Query_Name_Ethernet_Interface_3_VlanInterface                    Device.Ethernet.Interface.3.VlanInterface

# IPv4Address
Query_Name_Ethernet_Interface_3_IPv4Address_AddressingType       Device.Ethernet.Interface.3.IPv4Address.1.AddressingType         1
Query_Name_Ethernet_Interface_3_IPv4Address_SubnetMask           Device.Ethernet.Interface.3.IPv4Address.1.SubnetMask             1

# IPv6Address

Query_Name_Ethernet_Interface_6_IPv6Address_Origin               Device.Ethernet.Interface.6.IPv6Address.1.Origin                 1
Query_Name_Ethernet_Interface_6_IPv6Address_PortType             Device.Ethernet.Interface.6.IPv6Address.1.PortType               1

# Interface
Query_Name_Ethernet_Interface_4_DuplexMode                       Device.Ethernet.Interface.4.DuplexMode                           1
Query_Name_Ethernet_Interface_4_UserLabel                        Device.Ethernet.Interface.4.UserLabel                            1
#Query_Name_Ethernet_Interface_4_VlanInterface                    Device.Ethernet.Interface.4.VlanInterface

# IPv4Address
Query_Name_Ethernet_Interface_4_IPv4Address_AddressingType       Device.Ethernet.Interface.4.IPv4Address.1.AddressingType         1

# Interface
Query_Name_Ethernet_Interface_5_Status                           Device.Ethernet.Interface.5.Status                               1
Query_Name_Ethernet_Interface_5_UserLabel                        Device.Ethernet.Interface.5.UserLabel                            1
#Query_Name_Ethernet_Interface_5_VlanInterface                    Device.Ethernet.Interface.5.VlanInterface

# IPv4Address
Query_Name_Ethernet_Interface_5_IPv4Address_SubnetMask           Device.Ethernet.Interface.5.IPv4Address.1.SubnetMask             1

# IpRoute
Query_Name_Ethernet_IpRoute                                      Device.Ethernet.IpRoute.                                         15
Query_Name_Ethernet_IpRoute1                                     Device.Ethernet.IpRoute.1.                                       5
Query_Name_Ethernet_IpRoute_1_DstIpNetwork                       Device.Ethernet.IpRoute.1.DstIpNetwork                           1
Query_Name_Ethernet_IpRoute_1_PrefixLength                       Device.Ethernet.IpRoute.1.PrefixLength                           1

Query_Name_Ethernet_IpRoute2                                     Device.Ethernet.IpRoute.2.                                       5
Query_Name_Ethernet_IpRoute_2_DstIpNetwork                       Device.Ethernet.IpRoute.2.DstIpNetwork                           1

Query_Name_Ethernet_IpRoute3                                     Device.Ethernet.IpRoute.3.                                       5
Query_Name_Ethernet_IpRoute_3_PrefixLength                       Device.Ethernet.IpRoute.3.PrefixLength                           1

Query_Name_Ethernet_IpRoute4                                     Device.Ethernet.IpRoute.4.                                       5
Query_Name_Ethernet_IpRoute_4_IpVer                              Device.Ethernet.IpRoute.4.IpVer                                  1

Query_Name_Ethernet_IpRoute5                                     Device.Ethernet.IpRoute.5.                                       5
Query_Name_Ethernet_IpRoute_5_PrefixLength                       Device.Ethernet.IpRoute.5.PrefixLength                           1

# # FAP
# GPS
Query_Name_FAP                                                   Device.FAP.                                        4
Query_Name_gps                                                   Device.FAP.GPS.                                    3
Query_Name_gps_NumberOfSatellites                                Device.FAP.GPS.NumberOfSatellites                  1

#MRMgmt
Query_Name_MRMgmt                                                Device.FAP.MRMgmt.                                                                      1
Query_Name_MRMgmt_Config                                         Device.FAP.MRMgmt.Config.                                                               1
Query_Name_MRMgmt_Config_1                                       Device.FAP.MRMgmt.Config.1.                                                             15
Query_Name_MRMgmt_Config_1_UploadPeriod                          Device.FAP.MRMgmt.Config.1.UploadPeriod                                                 1

# PerfMgmt
Query_Name_PerfMgmt                                              Device.FAP.PerfMgmt.                                                        1
Query_Name_PerfMgmt_Config                                       Device.FAP.PerfMgmt.Config.                                                 1
Query_Name_PerfMgmt_Config_1                                     Device.FAP.PerfMgmt.Config.1.                                               10
Query_Name_PerfMgmt_Config_1_ReplenishEnable                     Device.FAP.PerfMgmt.Config.1.ReplenishEnable                                1
# SCMgmt
Query_Name_SCMgmt                                                               Device.FAP.SCMgmt.                                                               1
Query_Name_SCMgmt_Congig                                                        Device.FAP.SCMgmt.Config.                                                        1
Query_Name_SCMgmt_Congig_1                                                      Device.FAP.SCMgmt.Config.1.                                                      153
Query_Name_SCMgmt_Congig_1_XnS-NODERELEASEREQUESTEnable                         Device.FAP.SCMgmt.Config.1.XnS-NODERELEASEREQUESTEnable                          1
Query_Name_SCMgmt_Congig_1_XnXNSETUPRESPONSEEnable                              Device.FAP.SCMgmt.Config.1.XnXNSETUPRESPONSEEnable                               1

# # FaultMgmt
Query_Name_FaultMgmt                                                   Device.FaultMgmt.                                       11
Query_Name_FaultMgmt_ExpeditedEventNumberOfEntries                     Device.FaultMgmt.ExpeditedEventNumberOfEntries          1
Query_Name_FaultMgmt_HistoryEventNumberOfEntries                       Device.FaultMgmt.HistoryEventNumberOfEntries            1

# CurrentAlarm  这个序号是跳变的。
Query_Name_FaultMgmn_CurrentAlarm                                      Device.FaultMgmt.CurrentAlarm.                           1

# ExpeditedEvent 这个序号是跳变的。
Query_Name_FaultMgmn_ExpeditedEvent                                    Device.FaultMgmt.ExpeditedEvent.                           1

#HistoryEvent
Query_Name_FaultMgmn_HistoryEvent_1                                    Device.FaultMgmt.HistoryEvent.1.                           11
Query_Name_FaultMgmn_HistoryEvent_1_AdditionalInformation              Device.FaultMgmt.HistoryEvent.1.AdditionalInformation      1
Query_Name_FaultMgmn_HistoryEvent_1_FaultLocation                      Device.FaultMgmt.HistoryEvent.1.FaultLocation              1


#Query_Name_FaultMgmn_HistoryEvent_2                                    Device.FaultMgmt.HistoryEvent.2.                           11
#Query_Name_FaultMgmn_HistoryEvent_2_FaultLocation                      Device.FaultMgmt.HistoryEvent.2.FaultLocation              1
#Query_Name_FaultMgmn_HistoryEvent_2_EventType                          Device.FaultMgmt.HistoryEvent.2.EventType                  1
##Query_Name_FaultMgmn_HistoryEvent_2_SerialNumber                       Device.FaultMgmt.HistoryEvent.2.SerialNumber               1
#
#
#Query_Name_FaultMgmn_HistoryEvent_3                                    Device.FaultMgmt.HistoryEvent.3.                           11
##Query_Name_FaultMgmn_HistoryEvent_3_OUI                                Device.FaultMgmt.HistoryEvent.3.OUI                        1
#Query_Name_FaultMgmn_HistoryEvent_3_PerceivedSeverity                  Device.FaultMgmt.HistoryEvent.3.PerceivedSeverity          1
#Query_Name_FaultMgmn_HistoryEvent_3_SpecificProblem                    Device.FaultMgmt.HistoryEvent.3.SpecificProblem            1

Query_Name_FaultMgmn_SupportedAlarm_1                                  Device.FaultMgmt.SupportedAlarm.1.                         5
Query_Name_FaultMgmn_SupportedAlarm_1_EventType                        Device.FaultMgmt.SupportedAlarm.1.EventType                1
Query_Name_FaultMgmn_SupportedAlarm_2_SpecificProblem                  Device.FaultMgmt.SupportedAlarm.2.SpecificProblem          1
Query_Name_FaultMgmn_SupportedAlarm_3_ProbableCause                    Device.FaultMgmt.SupportedAlarm.3.ProbableCause            1

# # LogMgmt
Query_Name_LogMgmt                                                     Device.LogMgmt.                          6
Query_Name_LogMgmt_LogLevel                                            Device.LogMgmt.LogLevel                  1
Query_Name_LogMgmt_PeriodicUploadInterval                              Device.LogMgmt.PeriodicUploadInterval    1

# # ManagementServer
Query_Name_ManagementServer                                            Device.ManagementServer.                                 19
Query_Name_ManagementServer_NATDetected                                Device.ManagementServer.NATDetected                      1
Query_Name_ManagementServer_STUNEnable                                 Device.ManagementServer.STUNEnable                       1
Query_Name_ManagementServer_STUNUsername                               Device.ManagementServer.STUNUsername                     1

# Service
Query_Name_FAPService                                                               Device.Services.FAPService.                                                               1
Query_Name_FAPService_1                                                             Device.Services.FAPService.1.                                                             4
Query_Name_FAPService_1_Capabilities                                                Device.Services.FAPService.1.Capabilities.                                                1
Query_Name_FAPService_1_Capabilities_NR                                             Device.Services.FAPService.1.Capabilities.NR.                                             1
Query_Name_FAPService_1_Capabilities_NR_NNSFSupported                               Device.Services.FAPService.1.Capabilities.NR.NNSFSupported                                1

Query_Name_FAPService_1_CellConfig                                                  Device.Services.FAPService.1.CellConfig.                                                  1
Query_Name_FAPService_1_CellConfig_1                                                Device.Services.FAPService.1.CellConfig.1.                                                1
Query_Name_FAPService_1_CellConfig_1_NR                                             Device.Services.FAPService.1.CellConfig.1.NR.                                             1
Query_Name_FAPService_1_CellConfig_1_NR_CN                                          Device.Services.FAPService.1.CellConfig.1.NR.CN.                                          4
Query_Name_FAPService_1_CellConfig_1_NR_CN_CellReservedForOtherUse                  Device.Services.FAPService.1.CellConfig.1.NR.CN.CellReservedForOtherUse                   1

Query_Name_FAPService_1_CellConfig_1_NR_CN_TA1    Device.Services.FAPService.1.CellConfig.1.NR.CN.TA.    1
Query_Name_FAPService_1_CellConfig_1_NR_CN_TA_11    Device.Services.FAPService.1.CellConfig.1.NR.CN.TA.1.    5
Query_Name_FAPService_1_CellConfig_1_NR_CN_TA_1_TAC                                 Device.Services.FAPService.1.CellConfig.1.NR.CN.TA.1.TAC                                  1

Query_Name_FAPService_1_CellConfig_1_NR_CN_TA_1_PLMNList1    Device.Services.FAPService.1.CellConfig.1.NR.CN.TA.1.PLMNList.    1
Query_Name_FAPService_1_CellConfig_1_NR_CN_TA_1_PLMNList1_11    Device.Services.FAPService.1.CellConfig.1.NR.CN.TA.1.PLMNList.1.    1

Query_Name_FAPService_1_CellConfig_1_Capabilities1    Device.Services.FAPService.1.CellConfig.1.NR.Capabilities.    5
Query_Name_FAPService_1_CellConfig_1_Capabilities_PRBNum                            Device.Services.FAPService.1.CellConfig.1.NR.Capabilities.PRBNum                                 1
Query_Name_FAPService_1_CellConfig_1_Capabilities_UeInactiveTimer                   Device.Services.FAPService.1.CellConfig.1.NR.Capabilities.UeInactiveTimer                        1

Query_Name_FAPService_1_CellConfig_1_NR_RAN1    Device.Services.FAPService.1.CellConfig.1.NR.RAN.    22
Query_Name_FAPService_1_CellConfig_1_NR_RAN_OpState                                    Device.Services.FAPService.1.CellConfig.1.NR.RAN.OpState                                         1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_RuList                                     Device.Services.FAPService.1.CellConfig.1.NR.RAN.RuList                                          1

Query_Name_FAPService_1_CellConfig_1_NR_RAN_CipheringAlgorithm_Nea0Enable1    Device.Services.FAPService.1.CellConfig.1.NR.RAN.CipheringAlgorithm.    4
Query_Name_FAPService_1_CellConfig_1_NR_RAN_CipheringAlgorithm_Nea0Enable              Device.Services.FAPService.1.CellConfig.1.NR.RAN.CipheringAlgorithm.Nea0Enable                   1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_CipheringAlgorithm_Nea3Enable              Device.Services.FAPService.1.CellConfig.1.NR.RAN.CipheringAlgorithm.Nea3Enable                   1

Query_Name_FAPService_1_CellConfig_1_NR_RAN_Common_cellType                            Device.Services.FAPService.1.CellConfig.1.NR.RAN.Common.cellType                                 1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_Drx_1_DrxAlgoSwitch                        Device.Services.FAPService.1.CellConfig.1.NR.RAN.Drx.1.DrxAlgoSwitch                             1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_Drx_1_QCI                                  Device.Services.FAPService.1.CellConfig.1.NR.RAN.Drx.1.QCI                                       1

Query_Name_FAPService_1_CellConfig_1_NR_RAN_EnergySaveParam_EnergySavingTime           Device.Services.FAPService.1.CellConfig.1.NR.RAN.EnergySaveParam.EnergySavingTime                1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_EnergySaveParam_PrbLowThreshold            Device.Services.FAPService.1.CellConfig.1.NR.RAN.EnergySaveParam.PrbLowThreshold                 1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_EnergySaveParam_RRCLowThreshold            Device.Services.FAPService.1.CellConfig.1.NR.RAN.EnergySaveParam.RRCLowThreshold                 1

Query_Name_FAPService_1_CellConfig_1_NR_RAN_IntegrityProtAlgorithm1          Device.Services.FAPService.1.CellConfig.1.NR.RAN.IntegrityProtAlgorithm.    4
Query_Name_FAPService_1_CellConfig_1_NR_RAN_IntegrityProtAlgorithm_Nia0Enable          Device.Services.FAPService.1.CellConfig.1.NR.RAN.IntegrityProtAlgorithm.Nia0Enable               1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_IntegrityProtAlgorithm_Nia3Enable          Device.Services.FAPService.1.CellConfig.1.NR.RAN.IntegrityProtAlgorithm.Nia3Enable               1

Query_Name_FAPService_1_CellConfig_1_NR_RAN_Mobility1     Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.    2
Query_Name_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode1    Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.    2
Query_Name_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_IRAT1    Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.IRAT.    2
Query_Name_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_IRAT_B1MeasureCtrl1    Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.IRAT.B1MeasureCtrl.     3
Query_Name_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_IRAT_B1MeasureCtrl_11    Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.IRAT.B1MeasureCtrl.     3
Query_Name_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_IRAT_B1MeasureCtrl_1_B1ThresholdEUTRASinr    Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.IRAT.B1MeasureCtrl.1.B1ThresholdEUTRASinr                             1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_IRAT_B1MeasureCtrl_1_ReportOnLeave           Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.IRAT.B1MeasureCtrl.1.ReportOnLeave                                    1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_IRAT_B1MeasureCtrl_1_ReportQuantity          Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.IRAT.B1MeasureCtrl.1.ReportQuantity                                   1

Query_Name_FAPService_1_CellConfig_1_NR_RAN1      Device.Services.FAPService.1.CellConfig.1.NR.RAN.PCCHConfig.     4
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PCCHConfig                                                     Device.Services.FAPService.1.CellConfig.1.NR.RAN.PCCHConfig.DefaultPagingCycle                                                           1

Query_Name_FAPService_1_CellConfig_1_NR_RAN_PDCP1    Device.Services.FAPService.1.CellConfig.1.NR.RAN.PDCP.    4
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PDCP_1_PdcpSnSizeUL                                            Device.Services.FAPService.1.CellConfig.1.NR.RAN.PDCP.1.PdcpSnSizeUL                                                                     1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PDCP_1_QCI                                                     Device.Services.FAPService.1.CellConfig.1.NR.RAN.PDCP.1.QCI                                                                              1

Query_Name_FAPService_1_CellConfig_1_NR_RAN_PDCP_2_DiscardTimer                                            Device.Services.FAPService.1.CellConfig.1.NR.RAN.PDCP.2.DiscardTimer                                                                     1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PDCP_2_QCI                                                     Device.Services.FAPService.1.CellConfig.1.NR.RAN.PDCP.2.QCI                                                                              1

Query_Name_FAPService_1_CellConfig_1_NR_RAN_PDCP_3_QCI                                                     Device.Services.FAPService.1.CellConfig.1.NR.RAN.PDCP.3.QCI                                                                              1

Query_Name_FAPService_1_CellConfig_1_NR_RAN_PDCP_4_DiscardTimer                                            Device.Services.FAPService.1.CellConfig.1.NR.RAN.PDCP.4.DiscardTimer                                                                     1

Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY1    Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.    10
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_DmrsTypeAPosition                                              Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.DmrsTypeAPosition                                                            1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_TimeAlignmentTimerCommon                                       Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.TimeAlignmentTimerCommon                                                     1

Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_Antenna1    Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.Antenna.    2
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_Antenna_NumOfRxAntenna                                         Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.Antenna.NumOfRxAntenna                                                       1

Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDCCH_CommonControlResourceSet_CceRegMappingType1    Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDCCH.CommonControlResourceSet.CceRegMappingType.     4
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDCCH_CommonControlResourceSet_CceRegMappingType_InterleaverSize    Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDCCH.CommonControlResourceSet.CceRegMappingType.InterleaverSize                  1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDCCH_CommonControlResourceSet_Duration                             Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDCCH.CommonControlResourceSet.Duration                                           1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDCCH_CommonControlResourceSet_PrecoderGranularity                  Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDCCH.CommonControlResourceSet.PrecoderGranularity                                1

Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDCCH_CommonSearchSpaceList1    Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDCCH.CommonSearchSpaceList.    2
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDCCH_CommonSearchSpaceList_2_DciFormat00And10En                   Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDCCH.CommonSearchSpaceList.2.DciFormat00And10En                                   1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDCCH_CommonSearchSpaceList_2_SearchSpaceType                      Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDCCH.CommonSearchSpaceList.2.SearchSpaceType                                      1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDCCH_CommonSearchSpaceList_2_nrofCandidates_AggregationLevel4     Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDCCH.CommonSearchSpaceList.2.nrofCandidates.AggregationLevel4                     1

Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDCCH_PDCCHConfigCommon1    Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDCCH.PDCCHConfigCommon.    6
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDCCH_PDCCHConfigCommon_RaSearchSpace                              Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDCCH.PDCCHConfigCommon.RaSearchSpace                                              1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDCCH_PDCCHConfigCommon_SearchSpaceZero                            Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDCCH.PDCCHConfigCommon.SearchSpaceZero                                            1

Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDSCH1    Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDSCH.     3
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDSCH_DlAdditionalDmrsPos                                          Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDSCH.DlAdditionalDmrsPos                                                          1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDSCH_DlDmrsMaxLength                                              Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDSCH.DlDmrsMaxLength                                                              1

Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDSCH_PDSCHTimeDomainResourceAllocationList1    Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDSCH.PDSCHTimeDomainResourceAllocationList.    4
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDSCH_PDSCHTimeDomainResourceAllocationList_2_StartSymbolAndLength    Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDSCH.PDSCHTimeDomainResourceAllocationList.2.StartSymbolAndLength              1

Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL1    Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.    1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_11    Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.    18
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_Bandwidth                                                          Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.Bandwidth                                                                          1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUCCH_PucchRBNum                                                   Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUCCH.PucchRBNum                                                                   1

Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUCCHConfigCommon_PucchResourceCommon                              Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUCCHConfigCommon.PucchResourceCommon                                              1

Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUCCHPowerControl1    Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUCCHPowerControl.    6
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUCCHPowerControl_DeltaFPUCCHf0                                    Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUCCHPowerControl.DeltaFPUCCHf0                                                    1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUCCHPowerControl_DeltaFPUCCHf1                                    Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUCCHPowerControl.DeltaFPUCCHf1                                                    1
uery_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUCCHPowerControl_PucchPcSwitch                                    Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUCCHPowerControl.PucchPcSwitch                                                    1

Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUSCH1    Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUSCH.    3
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUSCH_UlAdditionalDmrsPos                                          Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUSCH.UlAdditionalDmrsPos                                                          1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUSCH_UlDmrsMaxLength                                              Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUSCH.UlDmrsMaxLength                                                              1

Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUSCHConfigCommon1    Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUSCHConfigCommon.    3
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUSCHConfigCommon_P0NominalWithGrant                               Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUSCHConfigCommon.P0NominalWithGrant                                               1

Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUSCHPowerControl1    Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUSCHPowerControl.    5
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUSCHPowerControl_DeltaMCS                                         Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUSCHPowerControl.DeltaMCS                                                         1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUSCHPowerControl_Msg3Alpha                                        Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUSCHPowerControl.Msg3Alpha                                                        1

Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUSCHTimeDomainAllocationList1    Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUSCHTimeDomainAllocationList.    1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUSCHTimeDomainAllocationList_11    Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUSCHTimeDomainAllocationList.1.    3
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUSCHTimeDomainAllocationList_1_StartSymbolAndLength               Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUSCHTimeDomainAllocationList.1.StartSymbolAndLength                               1

Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUSCHTimeDomainAllocationList_2_K2                                 Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUSCHTimeDomainAllocationList.2.K2                                                 1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUSCHTimeDomainAllocationList_2_MappingType                        Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUSCHTimeDomainAllocationList.2.MappingType                                        1

Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_RACHConfigCommon1    Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.RACHConfigCommon.    13
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_RACHConfigCommon_Msg3TransformPrecoder                             Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.RACHConfigCommon.Msg3TransformPrecoder                                             1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_RACHConfigCommon_RootSequenceIndex                                 Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.RACHConfigCommon.RootSequenceIndex                                                 1

Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_RACHConfigGeneric    Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.RACHConfigGeneric.    8
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_RACHConfigGeneric_PreambleTransMax                                 Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.RACHConfigGeneric.PreambleTransMax                                                 1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_RACHConfigGeneric_RaResponseWindow                                 Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.RACHConfigGeneric.RaResponseWindow                                                 1

Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_FrequencyInfoDLSIB1    Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.FrequencyInfoDLSIB.    3
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_FrequencyInfoDLSIB_MultiFrequencyBandListNRSIB1    Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.FrequencyInfoDLSIB.MultiFrequencyBandListNRSIB.    1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_FrequencyInfoDLSIB_MultiFrequencyBandListNRSIB_11    Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.FrequencyInfoDLSIB.MultiFrequencyBandListNRSIB.1.    1
#Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_FrequencyInfoDLSIB_MultiFrequencyBandListNRSIB_1_FreqBandIndicatorNR           Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.FrequencyInfoDLSIB.MultiFrequencyBandListNRSIB.1.FreqBandIndicatorNR                           1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_FrequencyInfoDLSIB_OffsetToPointA                                              Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.FrequencyInfoDLSIB.OffsetToPointA                                                              1

Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_PUSCH1    Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.PUSCH.    1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_PUSCH_PuschTpcAccumulation                                                     Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.PUSCH.PuschTpcAccumulation                                                                     1

Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_SSB1     Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.SSB.     3
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_SSB_SsbPeriodicityServingCell                                                  Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.SSB.SsbPeriodicityServingCell                                                                  1

Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_TddULDLConfigurationCommon1    Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.TddULDLConfigurationCommon.    3
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_TddULDLConfigurationCommon_ReferenceSubcarrierSpacing                          Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.TddULDLConfigurationCommon.ReferenceSubcarrierSpacing                                          1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_TddULDLConfigurationCommon_pattern2_NrofUplinkSlots                            Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.TddULDLConfigurationCommon.pattern2.NrofUplinkSlots                                            1

Query_Name_FAPService_1_CellConfig_1_NR_RAN_RF1    Device.Services.FAPService.1.CellConfig.1.NR.RAN.RF.    10
Query_Name_FAPService_1_CellConfig_1_NR_RAN_RF_NRARFCNDL                                                                       Device.Services.FAPService.1.CellConfig.1.NR.RAN.RF.NRARFCNDL                                                                                       1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_RF_SsbFrequency                                                                    Device.Services.FAPService.1.CellConfig.1.NR.RAN.RF.SsbFrequency                                                                                    1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_RF_ULBandwidth                                                                     Device.Services.FAPService.1.CellConfig.1.NR.RAN.RF.ULBandwidth                                                                                     1

Query_Name_FAPService_1_CellConfig_1_NR_RAN_RLC1    Device.Services.FAPService.1.CellConfig.1.NR.RAN.RLC.    5
Query_Name_FAPService_1_CellConfig_1_NR_RAN_RLC_2_RlcMode                                                                      Device.Services.FAPService.1.CellConfig.1.NR.RAN.RLC.2.RlcMode                                                                                      1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_RLC_2_UlRlcSnSize                                                                  Device.Services.FAPService.1.CellConfig.1.NR.RAN.RLC.2.UlRlcSnSize                                                                                  1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_RLC_3_UlRlcSnSize                                                                  Device.Services.FAPService.1.CellConfig.1.NR.RAN.RLC.3.UlRlcSnSize                                                                                  1

Query_Name_FAPService_1_CellConfig_1_NR_RAN_RRCTimers1   Device.Services.FAPService.1.CellConfig.1.NR.RAN.RRCTimers.    11
Query_Name_FAPService_1_CellConfig_1_NR_RAN_RRCTimers_N310                                                                     Device.Services.FAPService.1.CellConfig.1.NR.RAN.RRCTimers.N310                                                                                     1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_RRCTimers_T310                                                                     Device.Services.FAPService.1.CellConfig.1.NR.RAN.RRCTimers.T310                                                                                     1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_RRCTimers_T311                                                                     Device.Services.FAPService.1.CellConfig.1.NR.RAN.RRCTimers.T311                                                                                     1

Query_Name_FAPService_1_CellConfig_1_NR_RAN_SysInfoCtrlParam_MultiBandInfoListSIB1                                             Device.Services.FAPService.1.CellConfig.1.NR.RAN.SysInfoCtrlParam.MultiBandInfoListSIB1                                                             1

Query_Name_FAPService_1_CellConfig_1_NR_VoNR1    Device.Services.FAPService.1.CellConfig.1.NR.VoNR.    4
Query_Name_FAPService_1_CellConfig_1_NR_VoNR_PdcpInitParam                                                                     Device.Services.FAPService.1.CellConfig.1.NR.VoNR.PdcpInitParam.                                                                                    1
Query_Name_FAPService_1_CellConfig_1_NR_VoNR_VoSupport                                                                         Device.Services.FAPService.1.CellConfig.1.NR.VoNR.VoSupport                                                                                         1

Query_Name_FAPService_1_FAPControl1                                                                                            Device.Services.FAPService.1.FAPControl.     3
Query_Name_FAPService_1_FAPControl_LocalBreakout_Enable                                                                        Device.Services.FAPService.1.FAPControl.LocalBreakout.Enable                                                                                        1

Query_Name_FAPService_1_FAPControl_LocalBreakout_DnsRules_RuleList_1    Device.Services.FAPService.1.FAPControl.LocalBreakout.DnsRules.RuleList.1.     2
Query_Name_FAPService_1_FAPControl_LocalBreakout_IpRoute_RuleList_1_SourceIP                                                   Device.Services.FAPService.1.FAPControl.LocalBreakout.IpRules.RuleList.1.SourceIP                                                                   1
Query_Name_FAPService_1_FAPControl_LocalBreakout_IpRoute_RuleList_1_TargetPrefixLength                                         Device.Services.FAPService.1.FAPControl.LocalBreakout.IpRules.RuleList.1.TargetPrefixLength                                                         1
Query_Name_FAPService_1_FAPControl_LocalBreakout_NssaiRules_Enable                                                             Device.Services.FAPService.1.FAPControl.LocalBreakout.NssaiRules.Enable                                                                             1

Query_Name_FAPService_1_FAPControl_LocalBreakout_IpRules_RuleList1    Device.Services.FAPService.1.FAPControl.LocalBreakout.IpRules.RuleList.    1
Query_Name_FAPService_1_FAPControl_LocalBreakout_IpRules_RuleList_11    Device.Services.FAPService.1.FAPControl.LocalBreakout.IpRules.RuleList.1.    12
Query_Name_FAPService_1_FAPControl_LocalBreakout_PlmnRules_RuleList_1_PLMNID                                                   Device.Services.FAPService.1.FAPControl.LocalBreakout.PlmnRules.RuleList.1.PLMNID                                                                   1
Query_Name_FAPService_1_FAPControl_LocalBreakout_TrafficRules_RuleList_1_CycleFrom                                             Device.Services.FAPService.1.FAPControl.LocalBreakout.TrafficRules.RuleList.1.CycleFrom                                                             1
Query_Name_FAPService_1_FAPControl_LocalBreakout_TrafficRules_RuleList_1_ULRateLimit                                           Device.Services.FAPService.1.FAPControl.LocalBreakout.TrafficRules.RuleList.1.ULRateLimit                                                           1
Query_Name_FAPService_1_FAPControl_LocalBreakout_TrafficStatistics_Dns_1_DomainName                                            Device.Services.FAPService.1.FAPControl.LocalBreakout.TrafficStatistics.Dns.1.DomainName                                                            1

Query_Name_FAPService_1_FAPControl_LocalBreakout_TrafficStatistics_Dns_1_DomainIpList    Device.Services.FAPService.1.FAPControl.LocalBreakout.TrafficStatistics.Dns.1.DomainIpList.    1
#Query_Name_FAPService_1_FAPControl_LocalBreakout_TrafficStatistics_Dns_1_DomainIpList_1    Device.Services.FAPService.1.FAPControl.LocalBreakout.TrafficStatistics.Dns.1.DomainIpList.1    1
Query_Name_FAPService_1_FAPControl_LocalBreakout_TrafficStatistics_Dns_1_DomainIpList_11    Device.Services.FAPService.1.FAPControl.LocalBreakout.TrafficStatistics.Dns.1.DomainIpList.1.    1
Query_Name_FAPService_1_FAPControl_LocalBreakout_TrafficStatistics_Dns_1_DomainIpList_1_DomainIp                               Device.Services.FAPService.1.FAPControl.LocalBreakout.TrafficStatistics.Dns.1.DomainIpList.1.DomainIp                                               1

Query_Name_FAPService_1_FAPControl_LocalBreakout_TrafficStatistics_IP1    Device.Services.FAPService.1.FAPControl.LocalBreakout.TrafficStatistics.IP.    1
Query_Name_FAPService_1_FAPControl_LocalBreakout_TrafficStatistics_IP_11    Device.Services.FAPService.1.FAPControl.LocalBreakout.TrafficStatistics.IP.1.    2
Query_Name_FAPService_1_FAPControl_LocalBreakout_TrafficStatistics_IP_1_IPAddress    Device.Services.FAPService.1.FAPControl.LocalBreakout.TrafficStatistics.IP.1.IPAddress    1

Query_Name_FAPService_1_FAPControl_LocalBreakout_TrafficStatistics_Nssai1    Device.Services.FAPService.1.FAPControl.LocalBreakout.TrafficStatistics.Nssai.   1
Query_Name_FAPService_1_FAPControl_LocalBreakout_TrafficStatistics_Nssai_11    Device.Services.FAPService.1.FAPControl.LocalBreakout.TrafficStatistics.Nssai.1.    2
Query_Name_FAPService_1_FAPControl_LocalBreakout_TrafficStatistics_Nssai_1_SNSSAI    Device.Services.FAPService.1.FAPControl.LocalBreakout.TrafficStatistics.Nssai.1.SNSSAI    1
Query_Name_FAPService_1_FAPControl_LocalBreakout_TrafficStatistics_Nssai_1_Throughput     Device.Services.FAPService.1.FAPControl.LocalBreakout.TrafficStatistics.Nssai.1.Throughput    1

Query_Name_FAPService_1_FAPControl_LocalBreakout_TrafficStatistics_Plmn1    Device.Services.FAPService.1.FAPControl.LocalBreakout.TrafficStatistics.Plmn.    1
Query_Name_FAPService_1_FAPControl_LocalBreakout_TrafficStatistics_Plmn_11    Device.Services.FAPService.1.FAPControl.LocalBreakout.TrafficStatistics.Plmn.1.    2
Query_Name_FAPService_1_FAPControl_LocalBreakout_TrafficStatistics_Plmn_1_PLMNID    Device.Services.FAPService.1.FAPControl.LocalBreakout.TrafficStatistics.Plmn.1.PLMNID    1
Query_Name_FAPService_1_FAPControl_LocalBreakout_TrafficStatistics_Plmn_1_Throughput    Device.Services.FAPService.1.FAPControl.LocalBreakout.TrafficStatistics.Plmn.1.Throughput    1


Query_Name_FAPService_1_FAPControl_NR1    Device.Services.FAPService.1.FAPControl.NR.    4
Query_Name_FAPService_1_FAPControl_NR_AMFPoolConfigParam1    Device.Services.FAPService.1.FAPControl.NR.AMFPoolConfigParam.    1
Query_Name_FAPService_1_FAPControl_NR_AMFPoolConfigParam_11    Device.Services.FAPService.1.FAPControl.NR.AMFPoolConfigParam.1.    6
Query_Name_FAPService_1_FAPControl_NR_AMFPoolConfigParam_1_AmfIP1                                                              Device.Services.FAPService.1.FAPControl.NR.AMFPoolConfigParam.1.AmfIP1                                                                              1
Query_Name_FAPService_1_FAPControl_NR_AMFPoolConfigParam_1_GUAMI_1_AmfPointer                                                  Device.Services.FAPService.1.FAPControl.NR.AMFPoolConfigParam.1.GUAMI.1.AmfPointer                                                                  1

Query_Name_FAPService_1_FAPControl_SelfConfig_Startup1    Device.Services.FAPService.1.FAPControl.SelfConfig.Startup.    3
Query_Name_FAPService_1_FAPControl_SelfConfig_Startup_FailureCause                                                             Device.Services.FAPService.1.FAPControl.SelfConfig.Startup.FailureCause                                                                             1

Query_Name_FAPService_1_Transport_SCTP_Enable                                                                                  Device.Services.FAPService.1.Transport.SCTP.Enable                                                                                                  1
Query_Name_FAPService_1_Transport_SCTP_MaxPathRetransmits                                                                      Device.Services.FAPService.1.Transport.SCTP.MaxPathRetransmits                                                                                      1
Query_Name_FAPService_1_Transport_SCTP_ValCookieLife                                                                           Device.Services.FAPService.1.Transport.SCTP.ValCookieLife                                                                                           1

# # SoftwareCtrl
Query_Name_SoftwareCtrl                                                     Device.SoftwareCtrl.                          5
Query_Name_SoftwareCtrl_ActivateEnable                                      Device.SoftwareCtrl.ActivateEnable            1
Query_Name_SoftwareCtrl_ActivateTime                                        Device.SoftwareCtrl.ActivateTime              1

# Time
Query_Name_Time                                                        Device.Time.                     8
Query_Name_Time_CurrentLocalTime                                       Device.Time.CurrentLocalTime     1
Query_Name_Time_LocalTimeZoneName                                      Device.Time.LocalTimeZoneName    1
Query_Name_Time_NTPServer1                                             Device.Time.NTPServer1           1
Query_Name_Time_NTPServer3                                             Device.Time.NTPServer3           1


