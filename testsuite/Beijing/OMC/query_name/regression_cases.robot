*** Settings ***
Documentation
...  Case name: Query name regression cases, next level:False.
...  Author: chuj@certusnet.com.cn
...  *How To execute test case:*
...  - cd d:/robot5g
...  debug the logical OK or Not
...  robot -t test_tl_info --dryrun --variable CONFIGURATION:testsuite.config.bj_10 -b log -d d:/results testsuite/Beijing/OMC
...  Run the case command:
...  robot -t test_tl_info --variable CONFIGURATION:testsuite.config.bj_10 -b log -L TRACE -d d:/results testsuite/Beijing/OMC
...  robot -t test_tl_info -L TRACE --variable CONFIGURATION:testsuite.config.bj_10 -d d:/results testsuite/Beijing/OMC
...  robot -i Regression -L TRACE --variable CONFIGURATION:testsuite.config.bj_10 -d d:/results testsuite/Beijing/OMC/query_name/regression_cases.robot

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

Test Template        OMC_Query


*** Variables ***
${wireshark_name}       wireshark_omc
${wireshark_filter}     "http and xml"

*** Test Cases ***
#OMC_Query_DeviceInfo_3GPPSpecVersion
#    Start Wireshark
#    Query Value        Device.DeviceInfo.3GPPSpecVersion
#    Stop Wireshark
# # DeviceInfo
Query_Name_all           .                     2528
Query_Name_DeviceInfo    Device.DeviceInfo.    135
Query_Name_DeviceInfo_3GPPSpecVersion              Device.DeviceInfo.3GPPSpecVersion              1
Query_Name_DeviceInfo_ManufacturerOUI              Device.DeviceInfo.ManufacturerOUI              1
Query_Name_DeviceInfo_UpTime                       Device.DeviceInfo.UpTime                       1
## MU1
#Query_Name_DeviceInfo_MU                           Device.DeviceInfo.MU.1                               98
Query_Name_DeviceInfo_MU1                          Device.DeviceInfo.MU.1.                              98
Query_Name_MU_AdditionalHardwareVersion            Device.DeviceInfo.MU.1.AdditionalHardwareVersion     1
Query_Name_MU_SwUpgrade_Status                     Device.DeviceInfo.MU.1.SwUpgrade.Status              1
## slot1
#Query_Name_MU_1_Slot                               Device.DeviceInfo.MU.1.Slot.1                          68
Query_Name_MU_1_Slot1                              Device.DeviceInfo.MU.1.Slot.1.                         67
Query_Name_MU_1_Slot_1_Reboot                      Device.DeviceInfo.MU.1.Slot.1.Reboot                   1
Query_Name_MU_1_Slot_1_SwUpgrade_Status            Device.DeviceInfo.MU.1.Slot.1.SwUpgrade.Status         1
## EU1
#Query_Name_MU_1_Slot_1_EU                                 Device.DeviceInfo.MU.1.Slot.1.EU.1                           46
Query_Name_MU_1_Slot_1_EU1                                Device.DeviceInfo.MU.1.Slot.1.EU.1.                          40
Query_Name_MU_1_Slot_1_EU_1_DLCRCSum                      Device.DeviceInfo.MU.1.Slot.1.EU.1.DLCRCSum                  1
Query_Name_MU_1_Slot_1_EU_1_SerialNumber                  Device.DeviceInfo.MU.1.Slot.1.EU.1.SerialNumber              1
Query_Name_MU_1_Slot_1_EU_1_SwUpgrade_Status              Device.DeviceInfo.MU.1.Slot.1.EU.1.SwUpgrade.Status          1
##RU1
#Query_Name_MU_1_Slot_1_EU_1_RU1                                 Device.DeviceInfo.MU.1.Slot.1.EU.1.RU.1                      27
Query_Name_MU_1_Slot_1_EU_1_RU11                                Device.DeviceInfo.MU.1.Slot.1.EU.1.RU.1.                     26
Query_Name_MU_1_Slot_1_EU_1_RU_1_DateOfManufacture              Device.DeviceInfo.MU.1.Slot.1.EU.1.RU.1.DateOfManufacture    1
Query_Name_MU_1_Slot_1_EU_1_RU_1_Status                         Device.DeviceInfo.MU.1.Slot.1.EU.1.RU.1.Status                   1

Query_Name_MU_1_Slot_1_EU_1_RU_1_SwUpgrade                      Device.DeviceInfo.MU.1.Slot.1.EU.1.RU.1.SwUpgrade.               4
Query_Name_MU_1_Slot_1_EU_1_RU_1_UserLabel                      Device.DeviceInfo.MU.1.Slot.1.EU.1.RU.1.UserLabel                1
Query_Name_MU_1_Slot_1_EU_1_RU_1_SwUpgrade_Status               Device.DeviceInfo.MU.1.Slot.1.EU.1.RU.1.SwUpgrade.Status         1
#
## RF Channel
Query_Name_MU_1_Slot_1_EU_1_RU_1_RFChannel1                     Device.DeviceInfo.MU.1.Slot.1.EU.1.RU.1.RFChannel.1.              3
Query_Name_MU_1_Slot_1_EU_1_RU_1_RFChannel_1_NoisePwdBm         Device.DeviceInfo.MU.1.Slot.1.EU.1.RU.1.RFChannel.1.NoisePwdBm    1
#Query_Name_MU_1_Slot_1_EU_1_RU_1_RFChannel4                     Device.DeviceInfo.MU.1.Slot.1.EU.1.RU.1.RFChannel.4.              3
#Query_Name_MU_1_Slot_1_EU_1_RU_1_RFChannel_4_NoisePwdBm         Device.DeviceInfo.MU.1.Slot.1.EU.1.RU.1.RFChannel.4.NoisePwdBm    1

# Interface
Query_Name_Ethernet                                              Device.Ethernet.                                      282
#Query_Name_Ethernet                                              Device.Ethernet                                       282
#Query_Name_Ethernet_Interface                                    Device.Ethernet.Interface                             190
Query_Name_Ethernet_Interface                                    Device.Ethernet.Interface.                            190
#Query_Name_Ethernet_Interface1                                   Device.Ethernet.Interface.1                           25
Query_Name_Ethernet_Interface1                                   Device.Ethernet.Interface.1.                          25
#Query_Name_Ethernet_Interface_1_VlanInterface                    Device.Ethernet.Interface.1.VlanInterface

# IPv4Address
#Query_Name_Ethernet_Interface_1_IPv4Address                      Device.Ethernet.Interface.1.IPv4Address.1                         6
Query_Name_Ethernet_Interface_1_IPv4Address1                     Device.Ethernet.Interface.1.IPv4Address.1.                        6
Query_Name_Ethernet_Interface_1_IPv4Address_SubnetMask           Device.Ethernet.Interface.1.IPv4Address.1.SubnetMask              1

# IPv6Address
#Query_Name_Ethernet_Interface_1_IPv6Address                      Device.Ethernet.Interface.1.IPv6Address.1                         6
Query_Name_Ethernet_Interface_1_IPv6Address1                     Device.Ethernet.Interface.1.IPv6Address.1.                        6
Query_Name_Ethernet_Interface_1_IPv6Address_PrefixLength         Device.Ethernet.Interface.1.IPv6Address.1.PrefixLength            1

Query_Name_Ethernet_Interface_2_DuplexMode                       Device.Ethernet.Interface.2.DuplexMode                           1
Query_Name_Ethernet_Interface_2_Enable                           Device.Ethernet.Interface.2.Enable                               1
#Query_Name_Ethernet_Interface_2_VlanInterface                    Device.Ethernet.Interface.2.VlanInterface

# IPv4Address
Query_Name_Ethernet_Interface_2_IPv4Address_AddressingType       Device.Ethernet.Interface.2.IPv4Address.1.AddressingType         1
Query_Name_Ethernet_Interface_2_IPv4Address_DefaultGateway       Device.Ethernet.Interface.2.IPv4Address.1.DefaultGateway         1

# IPv6Address
#Query_Name_Ethernet_Interface_2_IPv6Address_DefaultGateway       Device.Ethernet.Interface.2.IPv6Address.1.DefaultGateway         1
#Query_Name_Ethernet_Interface_2_IPv6Address_PrefixLength         Device.Ethernet.Interface.2.IPv6Address.1.PrefixLength           1

# Interface
Query_Name_Ethernet_Interface_3_DuplexMode                       Device.Ethernet.Interface.3.DuplexMode                           1
Query_Name_Ethernet_Interface_3_MACAddress                       Device.Ethernet.Interface.3.MACAddress                           1
Query_Name_Ethernet_Interface_3_MaxBitRate                       Device.Ethernet.Interface.3.MaxBitRate                           1
Query_Name_Ethernet_Interface_3_PortLocation                     Device.Ethernet.Interface.3.PortLocation                         1
Query_Name_Ethernet_Interface_3_UserLabel                        Device.Ethernet.Interface.3.UserLabel                            1
#Query_Name_Ethernet_Interface_3_VlanInterface                    Device.Ethernet.Interface.3.VlanInterface

# IPv4Address
Query_Name_Ethernet_Interface_3_IPv4Address_AddressingType       Device.Ethernet.Interface.3.IPv4Address.1.AddressingType         1

# IPv6Address
Query_Name_Ethernet_Interface_6_IPv6Address_DefaultGateway       Device.Ethernet.Interface.6.IPv6Address.1.DefaultGateway         1
Query_Name_Ethernet_Interface_6_IPv6Address_PrefixLength         Device.Ethernet.Interface.6.IPv6Address.1.PrefixLength           1

# Interface
Query_Name_Ethernet_Interface_4_DuplexMode                       Device.Ethernet.Interface.4.DuplexMode                           1
Query_Name_Ethernet_Interface_4_MaxBitRate                       Device.Ethernet.Interface.4.MaxBitRate                           1
Query_Name_Ethernet_Interface_4_UserLabel                        Device.Ethernet.Interface.4.UserLabel                            1
#Query_Name_Ethernet_Interface_4_VlanInterface                    Device.Ethernet.Interface.4.VlanInterface

# IPv4Address
Query_Name_Ethernet_Interface_4_IPv4Address_AddressingType       Device.Ethernet.Interface.4.IPv4Address.1.AddressingType         1
Query_Name_Ethernet_Interface_4_IPv4Address_SubnetMask           Device.Ethernet.Interface.4.IPv4Address.1.SubnetMask             1

# Interface
Query_Name_Ethernet_Interface_5_DuplexMode                       Device.Ethernet.Interface.5.DuplexMode                           1
Query_Name_Ethernet_Interface_5_Name                             Device.Ethernet.Interface.5.Name                                 1
Query_Name_Ethernet_Interface_5_UserLabel                        Device.Ethernet.Interface.5.UserLabel                            1
#Query_Name_Ethernet_Interface_5_VlanInterface                    Device.Ethernet.Interface.5.VlanInterface

# IPv4Address
Query_Name_Ethernet_Interface_5_IPv4Address_AddressingType       Device.Ethernet.Interface.5.IPv4Address.1.AddressingType         1
Query_Name_Ethernet_Interface_5_IPv4Address_SubnetMask           Device.Ethernet.Interface.5.IPv4Address.1.SubnetMask             1

# IpRoute
#Query_Name_Ethernet_IpRoute                                      Device.Ethernet.IpRoute                                         91
#Query_Name_Ethernet_IpRoute1                                     Device.Ethernet.IpRoute.1                                       6
Query_Name_Ethernet_IpRoute1                                     Device.Ethernet.IpRoute.                                         91
Query_Name_Ethernet_IpRoute11                                    Device.Ethernet.IpRoute.1.                                       6
Query_Name_Ethernet_IpRoute_1_GatewayIpAddress                   Device.Ethernet.IpRoute.1.GatewayIpAddress                       1

#Query_Name_Ethernet_IpRoute2                                     Device.Ethernet.IpRoute.2                                        6
Query_Name_Ethernet_IpRoute21                                    Device.Ethernet.IpRoute.2.                                       6
Query_Name_Ethernet_IpRoute_2_DstIpNetwork                       Device.Ethernet.IpRoute.2.DstIpNetwork                           1
Query_Name_Ethernet_IpRoute_2_PrefixLength                       Device.Ethernet.IpRoute.2.PrefixLength                           1

Query_Name_Ethernet_IpRoute_3_DstIpNetwork                       Device.Ethernet.IpRoute.3.DstIpNetwork                           1
Query_Name_Ethernet_IpRoute_3_PrefixLength                       Device.Ethernet.IpRoute.3.PrefixLength                           1

Query_Name_Ethernet_IpRoute4                                     Device.Ethernet.IpRoute.4.                                       6
Query_Name_Ethernet_IpRoute_4_DstIpNetwork                       Device.Ethernet.IpRoute.4.DstIpNetwork                           1

Query_Name_Ethernet_IpRoute5                                     Device.Ethernet.IpRoute.5.                                       6
Query_Name_Ethernet_IpRoute_5_PrefixLength                       Device.Ethernet.IpRoute.5.PrefixLength                           1

# # FAP
# GPS
#Query_Name_FAP                                                   Device.FAP                                         192
Query_Name_FAP1                                                  Device.FAP.                                        192
Query_Name_gps                                                   Device.FAP.GPS.                                    4
Query_Name_gps1                                                  Device.FAP.GPS.                                    4
Query_Name_gps_NumberOfSatellites                                Device.FAP.GPS.NumberOfSatellites                  1

#MRMgmt
#Query_Name_MRMgmt                                                Device.FAP.MRMgmt                                                                      18
#Query_Name_MRMgmt_Config                                         Device.FAP.MRMgmt.Config                                                               17
#Query_Name_MRMgmt_Config_1                                       Device.FAP.MRMgmt.Config.1                                                             16
Query_Name_MRMgmt1                                               Device.FAP.MRMgmt.                                                                      18
Query_Name_MRMgmt_Config1                                        Device.FAP.MRMgmt.Config.                                                               17
Query_Name_MRMgmt_Config_11                                      Device.FAP.MRMgmt.Config.1.                                                             16
Query_Name_MRMgmt_Config_1_MRNCGIList                            Device.FAP.MRMgmt.Config.1.MRNCGIList                                                   1
Query_Name_MRMgmt_Config_1_UserLabel                             Device.FAP.MRMgmt.Config.1.UserLabel                                                    1

# PerfMgmt
#Query_Name_PerfMgmt                                              Device.FAP.PerfMgmt                                                        13
#Query_Name_PerfMgmt_Config                                       Device.FAP.PerfMgmt.Config                                                 12
#Query_Name_PerfMgmt_Config_1                                     Device.FAP.PerfMgmt.Config.1                                               11
Query_Name_PerfMgmt1                                             Device.FAP.PerfMgmt.                                                        13
Query_Name_PerfMgmt_Config1                                      Device.FAP.PerfMgmt.Config.                                                 12
Query_Name_PerfMgmt_Config_11                                    Device.FAP.PerfMgmt.Config.1.                                               11
Query_Name_PerfMgmt_Config_1_Alias                               Device.FAP.PerfMgmt.Config.1.Alias                                          1
Query_Name_PerfMgmt_Config_1_PeriodicUploadTime                  Device.FAP.PerfMgmt.Config.1.PeriodicUploadTime                             1
Query_Name_PerfMgmt_Config_1_Username                            Device.FAP.PerfMgmt.Config.1.Username                                       1

# SCMgmt
#Query_Name_SCMgmt1                                                              Device.FAP.SCMgmt                                                                156
#Query_Name_SCMgmt_Congig1                                                       Device.FAP.SCMgmt.Config                                                         155
#Query_Name_SCMgmt_Congig_11                                                     Device.FAP.SCMgmt.Config.1                                                       154
Query_Name_SCMgmt                                                               Device.FAP.SCMgmt.                                                               156
Query_Name_SCMgmt_Congig                                                        Device.FAP.SCMgmt.Config.                                                        155
Query_Name_SCMgmt_Congig_1                                                      Device.FAP.SCMgmt.Config.1.                                                      154
Query_Name_SCMgmt_Congig_1_CUPort                                               Device.FAP.SCMgmt.Config.1.CUPort                                                1
Query_Name_SCMgmt_Congig_1_SCSamplingBeginTime                                  Device.FAP.SCMgmt.Config.1.SCSamplingBeginTime                                   1
Query_Name_SCMgmt_Congig_1_UuCounterCheckResponseEnable                         Device.FAP.SCMgmt.Config.1.UuCounterCheckResponseEnable                          1
Query_Name_SCMgmt_Congig_1_UuExtendTAEnable                                     Device.FAP.SCMgmt.Config.1.UuExtendTAEnable                                      1
Query_Name_SCMgmt_Congig_1_UuSecurityModeCommandEnable                          Device.FAP.SCMgmt.Config.1.UuSecurityModeCommandEnable                           1
Query_Name_SCMgmt_Congig_1_X2EN-DCX2SETUPFAILUREEnable                          Device.FAP.SCMgmt.Config.1.X2EN-DCX2SETUPFAILUREEnable                           1
Query_Name_SCMgmt_Congig_1_X2SGNBCHANGEREQUIREDEnable                           Device.FAP.SCMgmt.Config.1.X2SGNBCHANGEREQUIREDEnable                            1
Query_Name_SCMgmt_Congig_1_XnAllEnable                                          Device.FAP.SCMgmt.Config.1.XnAllEnable                                           1
Query_Name_SCMgmt_Congig_1_XnRANPAGINGEnable                                    Device.FAP.SCMgmt.Config.1.XnRANPAGINGEnable                                     1
Query_Name_SCMgmt_Congig_1_XnS-NODEMODIFICATIONREQUESTEnable                    Device.FAP.SCMgmt.Config.1.XnS-NODEMODIFICATIONREQUESTEnable                     1
Query_Name_SCMgmt_Congig_1_XnXNSETUPRESPONSEEnable                              Device.FAP.SCMgmt.Config.1.XnXNSETUPRESPONSEEnable                               1

# # FaultMgmt
#Query_Name_FaultMgmt                                                   Device.FaultMgmt                                       56
Query_Name_FaultMgmt1                                                  Device.FaultMgmt.                                       56
Query_Name_FaultMgmt_CurrentAlarmNumberOfEntries                       Device.FaultMgmt.CurrentAlarmNumberOfEntries            1
Query_Name_FaultMgmt_SupportedAlarmNumberOfEntries                     Device.FaultMgmt.SupportedAlarmNumberOfEntries          1

# CurrentAlarm  这个序号是跳变的。
Query_Name_FaultMgmn_CurrentAlarm                                      Device.FaultMgmt.CurrentAlarm.                           0

# ExpeditedEvent 这个序号是跳变的。
Query_Name_FaultMgmn_ExpeditedEvent                                    Device.FaultMgmt.ExpeditedEvent.                           0

#Query_Name_FaultMgmn_HistoryEvent_1                                    Device.FaultMgmt.HistoryEvent.1                           14
Query_Name_FaultMgmn_HistoryEvent_1                                   Device.FaultMgmt.HistoryEvent.1.                           12
Query_Name_FaultMgmn_HistoryEvent_1_AdditionalInformation              Device.FaultMgmt.HistoryEvent.1.AdditionalInformation      1
Query_Name_FaultMgmn_HistoryEvent_1_SpecificProblem                    Device.FaultMgmt.HistoryEvent.1.SpecificProblem            1

##Query_Name_FaultMgmn_HistoryEvent_2                                    Device.FaultMgmt.HistoryEvent.2                            14
#Query_Name_FaultMgmn_HistoryEvent_21                                   Device.FaultMgmt.HistoryEvent.2.                           10
#Query_Name_FaultMgmn_HistoryEvent_2_FaultLocation                      Device.FaultMgmt.HistoryEvent.2.FaultLocation              1
#Query_Name_FaultMgmn_HistoryEvent_2_SpecificProblem                    Device.FaultMgmt.HistoryEvent.2.SpecificProblem            1
#
##Query_Name_FaultMgmn_HistoryEvent_3                                    Device.FaultMgmt.HistoryEvent.3                            14
#Query_Name_FaultMgmn_HistoryEvent_31                                   Device.FaultMgmt.HistoryEvent.3.                           10
#Query_Name_FaultMgmn_HistoryEvent_3_AdditionalInformation              Device.FaultMgmt.HistoryEvent.3.AdditionalInformation      1
#Query_Name_FaultMgmn_HistoryEvent_3_SpecificProblem                    Device.FaultMgmt.HistoryEvent.3.SpecificProblem            1

#Query_Name_FaultMgmn_SupportedAlarm_1                                  Device.FaultMgmt.SupportedAlarm.1                          6
Query_Name_FaultMgmn_SupportedAlarm_1                                 Device.FaultMgmt.SupportedAlarm.1.                         6
Query_Name_FaultMgmn_SupportedAlarm_1_EventType                        Device.FaultMgmt.SupportedAlarm.1.EventType                1
Query_Name_FaultMgmn_SupportedAlarm_1_SpecificProblem                  Device.FaultMgmt.SupportedAlarm.1.SpecificProblem          1
Query_Name_FaultMgmn_SupportedAlarm_2_SpecificProblem                  Device.FaultMgmt.SupportedAlarm.2.SpecificProblem          1
Query_Name_FaultMgmn_SupportedAlarm_3_EventType                        Device.FaultMgmt.SupportedAlarm.3.EventType                1

# # LogMgmt
#Query_Name_LogMgmt                                                     Device.LogMgmt                           7
Query_Name_LogMgmt1                                                    Device.LogMgmt.                          7
Query_Name_LogMgmt_LogLevel                                            Device.LogMgmt.LogLevel                  1
Query_Name_LogMgmt_PeriodicUploadEnable                                Device.LogMgmt.PeriodicUploadEnable      1
Query_Name_LogMgmt_Username                                            Device.LogMgmt.Username                  1

# # ManagementServer
#Query_Name_ManagementServer                                            Device.ManagementServer                                  20
Query_Name_ManagementServer1                                           Device.ManagementServer.                                 20
Query_Name_ManagementServer_ConnectionRequestPassword                  Device.ManagementServer.ConnectionRequestPassword        1
Query_Name_ManagementServer_STUNEnable                                 Device.ManagementServer.STUNEnable                       1
Query_Name_ManagementServer_Username                                   Device.ManagementServer.Username                         1

# Service
#Query_Name_FAPService                                                               Device.Services.FAPService                                                                752
#Query_Name_FAPService_1                                                             Device.Services.FAPService.1                                                              751
#Query_Name_FAPService_1_Capabilities                                                Device.Services.FAPService.1.Capabilities                                                 3
#Query_Name_FAPService_1_Capabilities_NR                                             Device.Services.FAPService.1.Capabilities.NR                                              2
Query_Name_FAPService1                                                              Device.Services.FAPService.                                                               752
Query_Name_FAPService_11                                                            Device.Services.FAPService.1.                                                             751
Query_Name_FAPService_1_Capabilities1                                               Device.Services.FAPService.1.Capabilities.                                                3
Query_Name_FAPService_1_Capabilities_NR1                                            Device.Services.FAPService.1.Capabilities.NR.                                             2
Query_Name_FAPService_1_Capabilities_NR_NNSFSupported                               Device.Services.FAPService.1.Capabilities.NR.NNSFSupported                                1

#Query_Name_FAPService_1_CellConfig                                                  Device.Services.FAPService.1.CellConfig                                                   582
#Query_Name_FAPService_1_CellConfig_1                                                Device.Services.FAPService.1.CellConfig.1                                                 581
#Query_Name_FAPService_1_CellConfig_1_NR                                             Device.Services.FAPService.1.CellConfig.1.NR                                              580
#Query_Name_FAPService_1_CellConfig_1_NR_CN                                          Device.Services.FAPService.1.CellConfig.1.NR.CN                                           13
Query_Name_FAPService_1_CellConfig1                                                  Device.Services.FAPService.1.CellConfig.                                                  582
Query_Name_FAPService_1_CellConfig_11                                                Device.Services.FAPService.1.CellConfig.1.                                                581
Query_Name_FAPService_1_CellConfig_1_NR1                                             Device.Services.FAPService.1.CellConfig.1.NR.                                             580
Query_Name_FAPService_1_CellConfig_1_NR_CN1                                          Device.Services.FAPService.1.CellConfig.1.NR.CN.                                          13
Query_Name_FAPService_1_CellConfig_1_NR_CN_CellReservedForOtherUse                  Device.Services.FAPService.1.CellConfig.1.NR.CN.CellReservedForOtherUse                   1
Query_Name_FAPService_1_CellConfig_1_NR_CN_TA_1_TAC                                 Device.Services.FAPService.1.CellConfig.1.NR.CN.TA.1.TAC                                  1


Query_Name_FAPService_1_CellConfig_1_Capabilities_MaxUEsServed                      Device.Services.FAPService.1.CellConfig.1.NR.Capabilities.MaxUEsServed                           1
Query_Name_FAPService_1_CellConfig_1_Capabilities_UeInactiveTimer                   Device.Services.FAPService.1.CellConfig.1.NR.Capabilities.UeInactiveTimer                        1

Query_Name_FAPService_1_CellConfig_1_RAN_MaxTxPower                                 Device.Services.FAPService.1.CellConfig.1.NR.RAN.MaxTxPower                                      1
Query_Name_FAPService_1_CellConfig_1_RAN_UserLabel                                  Device.Services.FAPService.1.CellConfig.1.NR.RAN.UserLabel                                       1

Query_Name_FAPService_1_CellConfig_1_RAN_CellEnable_AdminState                      Device.Services.FAPService.1.CellConfig.1.NR.RAN.CellEnable.AdminState                           1
Query_Name_FAPService_1_CellConfig_1_RAN_CipheringAlgorithm_Nea0Enable              Device.Services.FAPService.1.CellConfig.1.NR.RAN.CipheringAlgorithm.Nea0Enable                   1
Query_Name_FAPService_1_CellConfig_1_RAN_CipheringAlgorithm_Nea3Enable              Device.Services.FAPService.1.CellConfig.1.NR.RAN.CipheringAlgorithm.Nea3Enable                   1

Query_Name_FAPService_1_CellConfig_1_RAN_Common_cellType                            Device.Services.FAPService.1.CellConfig.1.NR.RAN.Common.cellType                                 1

Query_Name_FAPService_1_CellConfig_1_RAN_Drx_1_DrxAlgoSwitch                        Device.Services.FAPService.1.CellConfig.1.NR.RAN.Drx.1.DrxAlgoSwitch                             1
Query_Name_FAPService_1_CellConfig_1_RAN_Drx_1_QCI                                  Device.Services.FAPService.1.CellConfig.1.NR.RAN.Drx.1.QCI                                       1

Query_Name_FAPService_1_CellConfig_1_RAN_EnergySaveParam_EnergySavingDelayTime      Device.Services.FAPService.1.CellConfig.1.NR.RAN.EnergySaveParam.EnergySavingDelayTime           1
Query_Name_FAPService_1_CellConfig_1_RAN_EnergySaveParam_PrbLowThreshold            Device.Services.FAPService.1.CellConfig.1.NR.RAN.EnergySaveParam.PrbLowThreshold                 2
Query_Name_FAPService_1_CellConfig_1_RAN_EnergySaveParam_RRCLowThreshold            Device.Services.FAPService.1.CellConfig.1.NR.RAN.EnergySaveParam.RRCLowThreshold                 1

Query_Name_FAPService_1_CellConfig_1_RAN_IntegrityProtAlgorithm_Nia0Enable          Device.Services.FAPService.1.CellConfig.1.NR.RAN.IntegrityProtAlgorithm.Nia0Enable               1

Query_Name_FAPService_1_CellConfig_1_RAN_Mobility_ConnMode_IRAT_B1MeasureCtrl_1_B1ThresholdEUTRARsrp    Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.IRAT.B1MeasureCtrl.1.B1ThresholdEUTRARsrp                             1
Query_Name_FAPService_1_CellConfig_1_RAN_Mobility_ConnMode_IRAT_B1MeasureCtrl_1_MaxReportCells          Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.IRAT.B1MeasureCtrl.1.MaxReportCells                                   1
Query_Name_FAPService_1_CellConfig_1_RAN_Mobility_ConnMode_IRAT_B1MeasureCtrl_1_TimeToTrigger           Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.IRAT.B1MeasureCtrl.1.TimeToTrigger                                    1

Query_Name_FAPService_1_CellConfig_1_RAN_PCCHConfig                                                     Device.Services.FAPService.1.CellConfig.1.NR.RAN.PCCHConfig.DefaultPagingCycle                                                           1
Query_Name_FAPService_1_CellConfig_1_RAN_N                                                              Device.Services.FAPService.1.CellConfig.1.NR.RAN.PCCHConfig.N                                                                            2


Query_Name_FAPService_1_CellConfig_1_RAN_PDCP_1_DiscardTimer                                            Device.Services.FAPService.1.CellConfig.1.NR.RAN.PDCP.1.DiscardTimer                                                                     1
Query_Name_FAPService_1_CellConfig_1_RAN_PDCP_1_QCI                                                     Device.Services.FAPService.1.CellConfig.1.NR.RAN.PDCP.1.QCI                                                                              1

Query_Name_FAPService_1_CellConfig_1_RAN_PDCP_2_DiscardTimer                                            Device.Services.FAPService.1.CellConfig.1.NR.RAN.PDCP.2.DiscardTimer                                                                     1
Query_Name_FAPService_1_CellConfig_1_RAN_PDCP_3_QCI                                                     Device.Services.FAPService.1.CellConfig.1.NR.RAN.PDCP.3.QCI                                                                              1

Query_Name_FAPService_1_CellConfig_1_RAN_PDCP_4_DiscardTimer                                            Device.Services.FAPService.1.CellConfig.1.NR.RAN.PDCP.4.DiscardTimer                                                                     1
Query_Name_FAPService_1_CellConfig_1_RAN_PDCP_4_QCI                                                     Device.Services.FAPService.1.CellConfig.1.NR.RAN.PDCP.4.QCI                                                                              1

Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_DmrsTypeAPosition                                              Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.DmrsTypeAPosition                                                            1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_Antenna_NumOfTxAntenna                                         Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.Antenna.NumOfTxAntenna                                                       1

Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_Bandwidth                                          Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.Bandwidth                                                        1

Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDCCH_CommonControlResourceSet_CceRegMappingType_InterleaverSize    Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDCCH.CommonControlResourceSet.CceRegMappingType.InterleaverSize                  1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDCCH_CommonControlResourceSet_PrecoderGranularity                  Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDCCH.CommonControlResourceSet.PrecoderGranularity                                1

Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDCCH_CommonSearchSpaceList_2_ControlResourceSetId                 Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDCCH.CommonSearchSpaceList.2.ControlResourceSetId                                 1

Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDCCH_CommonSearchSpaceList_2_SearchSpaceType                      Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDCCH.CommonSearchSpaceList.2.SearchSpaceType                                      1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDCCH_CommonSearchSpaceList_2_nrofCandidates_AggregationLevel8     Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDCCH.CommonSearchSpaceList.2.nrofCandidates.AggregationLevel8                     1

Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDCCH_PDCCHConfigCommon_ControlResourceSetZero                     Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDCCH.PDCCHConfigCommon.ControlResourceSetZero                                     1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDCCH_PDCCHConfigCommon_SearchSpaceZero                            Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDCCH.PDCCHConfigCommon.SearchSpaceZero                                            1

Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDSCH_DlAdditionalDmrsPos                                          Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDSCH.DlAdditionalDmrsPos                                                          1

Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDSCH_PDSCHTimeDomainResourceAllocationList_1_k0                   Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDSCH.PDSCHTimeDomainResourceAllocationList.1.K0                                   1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDSCH_PDSCHTimeDomainResourceAllocationList_2_StartSymbolAndLength    Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDSCH.PDSCHTimeDomainResourceAllocationList.2.StartSymbolAndLength              1

Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_Bandwidth                                                          Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.Bandwidth                                                                          1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUCCH_PucchRBNum                                                   Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUCCH.PucchRBNum                                                                   1

Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUCCHConfigCommon_HoppingId                                        Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUCCHConfigCommon.HoppingId                                                        1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUCCHConfigCommon_PucchResourceCommon                              Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUCCHConfigCommon.PucchResourceCommon                                              1

Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUCCHPowerControl_DeltaFPUCCHf0                                    Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUCCHPowerControl.DeltaFPUCCHf0                                                    1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUCCHPowerControl_DeltaFPUCCHf1                                    Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUCCHPowerControl.DeltaFPUCCHf1                                                    1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUCCHPowerControl_DeltaFPUCCHf4                                    Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUCCHPowerControl.DeltaFPUCCHf4                                                    1

Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUSCH_UlTimeAlignmentTimer                                         Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUSCH.UlTimeAlignmentTimer                                                         1

Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUSCHConfigCommon_P0NominalWithGrant                               Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUSCHConfigCommon.P0NominalWithGrant                                               1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUSCHPowerControl_DeltaMCS                                         Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUSCHPowerControl.DeltaMCS                                                         1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUSCHPowerControl_TwoPUSCHPCAdjustmentStates                       Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUSCHPowerControl.TwoPUSCHPCAdjustmentStates                                       1

Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUSCHTimeDomainAllocationList_1_K2                                 Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUSCHTimeDomainAllocationList.1.K2                                                 1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUSCHTimeDomainAllocationList_1_MappingType                        Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUSCHTimeDomainAllocationList.1.MappingType                                        1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUSCHTimeDomainAllocationList_1_StartSymbolAndLength               Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUSCHTimeDomainAllocationList.1.StartSymbolAndLength                               1

Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUSCHTimeDomainAllocationList_2_K2                                 Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUSCHTimeDomainAllocationList.2.K2                                                 1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUSCHTimeDomainAllocationList_2_MappingType                        Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUSCHTimeDomainAllocationList.2.MappingType                                        1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUSCHTimeDomainAllocationList_2_StartSymbolAndLength               Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUSCHTimeDomainAllocationList.2.StartSymbolAndLength                               1

Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_RACHConfigCommon_CBPreamblesPerSSB                                 Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.RACHConfigCommon.CBPreamblesPerSSB                                                 1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_RACHConfigCommon_TotalNumberOfRAPreambles                          Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.RACHConfigCommon.TotalNumberOfRAPreambles                                          1

Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_RACHConfigGeneric_Msg1FDM                                          Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.RACHConfigGeneric.Msg1FDM                                                          1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_RACHConfigGeneric_ZeroCorrelationZoneConfig                        Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.RACHConfigGeneric.ZeroCorrelationZoneConfig                                        1

#Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_FrequencyInfoDLSIB_MultiFrequencyBandListNRSIB_1_FreqBandIndicatorNR           Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.FrequencyInfoDLSIB.MultiFrequencyBandListNRSIB.1.FreqBandIndicatorNR                           1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_PUSCH_PuschTpcAccumulation                                                     Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.PUSCH.PuschTpcAccumulation                                                                     1

Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_SSB_SsbPeriodicityServingCell                                                  Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.SSB.SsbPeriodicityServingCell                                                                  1

Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_TddULDLConfigurationCommon_ReferenceSubcarrierSpacing                          Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.TddULDLConfigurationCommon.ReferenceSubcarrierSpacing                                          1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_TddULDLConfigurationCommon_pattern2_DlULTransmissionPeriodicity                Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.TddULDLConfigurationCommon.pattern2.DlULTransmissionPeriodicity                                1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_TddULDLConfigurationCommon_pattern2_NrofUplinkSymbols                          Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.TddULDLConfigurationCommon.pattern2.NrofUplinkSymbols                                          1

Query_Name_FAPService_1_CellConfig_1_NR_RAN_RF_DLBandwidth                                                                     Device.Services.FAPService.1.CellConfig.1.NR.RAN.RF.DLBandwidth                                                                                     1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_RF_gNBDUId                                                                         Device.Services.FAPService.1.CellConfig.1.NR.RAN.RF.gNBDUId                                                                                         1

Query_Name_FAPService_1_CellConfig_1_NR_RAN_RLC_2_QCI                                                                          Device.Services.FAPService.1.CellConfig.1.NR.RAN.RLC.2.QCI                                                                                          1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_RLC_3_UlRlcSnSize                                                                  Device.Services.FAPService.1.CellConfig.1.NR.RAN.RLC.3.UlRlcSnSize                                                                                  1

Query_Name_FAPService_1_CellConfig_1_NR_RAN_RRCTimers_N310                                                                     Device.Services.FAPService.1.CellConfig.1.NR.RAN.RRCTimers.N310                                                                                     1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_RRCTimers_T310                                                                     Device.Services.FAPService.1.CellConfig.1.NR.RAN.RRCTimers.T310                                                                                     1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_RRCTimers_T380                                                                     Device.Services.FAPService.1.CellConfig.1.NR.RAN.RRCTimers.T380                                                                                     1

Query_Name_FAPService_1_CellConfig_1_NR_RAN_SysInfoCtrlParam_MultiBandInfoListSIB1                                             Device.Services.FAPService.1.CellConfig.1.NR.RAN.SysInfoCtrlParam.MultiBandInfoListSIB1                                                             1

Query_Name_FAPService_1_CellConfig_1_NR_VoNR_PdcpInitParam                                                                     Device.Services.FAPService.1.CellConfig.1.NR.VoNR.PdcpInitParam.                                                                                    1
Query_Name_FAPService_1_CellConfig_1_NR_VoNR_VoSupport                                                                         Device.Services.FAPService.1.CellConfig.1.NR.VoNR.VoSupport                                                                                         1

Query_Name_FAPService_1_FAPControl_LocalBreakout_Enable                                                                        Device.Services.FAPService.1.FAPControl.LocalBreakout.Enable                                                                                        1
Query_Name_FAPService_1_FAPControl_LocalBreakout_IpRoute_RuleList_1_SourceIPv6                                                 Device.Services.FAPService.1.FAPControl.LocalBreakout.IpRules.RuleList.1.SourceIPv6                                                                 1
Query_Name_FAPService_1_FAPControl_LocalBreakout_IpRoute_RuleList_1_TargetPrefixLength                                         Device.Services.FAPService.1.FAPControl.LocalBreakout.IpRules.RuleList.1.TargetPrefixLength                                                         1

Query_Name_FAPService_1_FAPControl_LocalBreakout_NssaiRules_Enable                                                             Device.Services.FAPService.1.FAPControl.LocalBreakout.NssaiRules.Enable                                                                             1
Query_Name_FAPService_1_FAPControl_LocalBreakout_PlmnRules_RuleList_1_PLMNID                                                   Device.Services.FAPService.1.FAPControl.LocalBreakout.PlmnRules.RuleList.1.PLMNID                                                                   1

Query_Name_FAPService_1_FAPControl_LocalBreakout_TrafficRules_RuleList_1_CycleFrom                                             Device.Services.FAPService.1.FAPControl.LocalBreakout.TrafficRules.RuleList.1.CycleFrom                                                             1
Query_Name_FAPService_1_FAPControl_LocalBreakout_TrafficRules_RuleList_1_ULRateLimit                                           Device.Services.FAPService.1.FAPControl.LocalBreakout.TrafficRules.RuleList.1.ULRateLimit                                                           1

Query_Name_FAPService_1_FAPControl_LocalBreakout_TrafficStatistics_Dns_1_DomainName                                            Device.Services.FAPService.1.FAPControl.LocalBreakout.TrafficStatistics.Dns.1.DomainName                                                            1

Query_Name_FAPService_1_FAPControl_NR_AMFPoolConfigParam_1_AmfIP1                                                              Device.Services.FAPService.1.FAPControl.NR.AMFPoolConfigParam.1.AmfIP1                                                                              1
Query_Name_FAPService_1_FAPControl_NR_AMFPoolConfigParam_1_RelativeAmfCapacity                                                 Device.Services.FAPService.1.FAPControl.NR.AMFPoolConfigParam.1.RelativeAmfCapacity                                                                 1
Query_Name_FAPService_1_FAPControl_NR_AMFPoolConfigParam_1_GUAMI_1_AmfSetID                                                    Device.Services.FAPService.1.FAPControl.NR.AMFPoolConfigParam.1.GUAMI.1.AmfSetID                                                                    1
Query_Name_FAPService_1_FAPControl_SelfConfig_Startup_FailureCause                                                             Device.Services.FAPService.1.FAPControl.SelfConfig.Startup.FailureCause                                                                             1
Query_Name_FAPService_1_Transport_SCTP_Enable                                                                                  Device.Services.FAPService.1.Transport.SCTP.Enable                                                                                                  1
Query_Name_FAPService_1_Transport_SCTP_ValCookieLife                                                                           Device.Services.FAPService.1.Transport.SCTP.ValCookieLife                                                                                           1

# # SoftwareCtrl
#Query_Name_SoftwareCtrl                                                     Device.SoftwareCtrl                           6
Query_Name_SoftwareCtrl1                                                    Device.SoftwareCtrl.                          6
Query_Name_SoftwareCtrl_ActivateEnable                                      Device.SoftwareCtrl.ActivateEnable            1
Query_Name_SoftwareCtrl_SystemCurrentVersion                                Device.SoftwareCtrl.SystemCurrentVersion      1

# Time
#Query_Name_Time                                                        Device.Time                      9
Query_Name_Time1                                                       Device.Time.                     9
Query_Name_Time_CurrentLocalTime                                       Device.Time.CurrentLocalTime     1
Query_Name_Time_NTPServer1                                             Device.Time.NTPServer1           1
Query_Name_Time_NTPServer5                                             Device.Time.NTPServer5           1



