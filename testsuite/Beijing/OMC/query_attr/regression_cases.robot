*** Settings ***
Documentation
...  Case name: Query Attribute regression cases.
...  Author: chuj@certusnet.com.cn
...  *How To execute test case:*
...  - cd d:/robot5g
...  debug the logical OK or Not
...  robot -t test_tl_info --dryrun --variable CONFIGURATION:testsuite.config.bj_6_10 -b log -d d:/results testsuite/Beijing/OMC
...  Run the case command:
...  robot -t test_tl_info --variable CONFIGURATION:testsuite.config.bj_6_10 -b log -L TRACE -d d:/results testsuite/Beijing/OMC
...  robot -t test_tl_info -L TRACE --variable CONFIGURATION:testsuite.config.bj_6_10 -d d:/results testsuite/Beijing/OMC
...  robot -i Regression -L TRACE --variable CONFIGURATION:testsuite.config.bj_6_10 -d d:/results testsuite/Beijing/OMC/query_attr/regression_cases.robot
...  robot -t Query_Attr_Ethernet_Interface1 --variable CONFIGURATION:testsuite.config.bj_6_10 -d d:/results testsuite/Beijing/OMCquery_attr/regression_cases.robot

Resource          ./case_keyword.robot

Force Tags          BJ   Regression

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
Query_Attr_DeviceInfo_3GPPSpecVersion              Device.DeviceInfo.3GPPSpecVersion
Query_Attr_DeviceInfo_HardwarePlatform             Device.DeviceInfo.HardwarePlatform
Query_Attr_DeviceInfo_UpTime                       Device.DeviceInfo.UpTime
# MU1
Query_Attr_DeviceInfo_MU1                          Device.DeviceInfo.MU.1.                              98
Query_Attr_MU_AdditionalHardwareVersion            Device.DeviceInfo.MU.1.AdditionalHardwareVersion
Query_Attr_MU_SwUpgrade_Status                     Device.DeviceInfo.MU.1.SwUpgrade.Status
# slot1
Query_Attr_MU_1_Slot1                              Device.DeviceInfo.MU.1.Slot.1.                                    65
Query_Attr_MU_1_Slot_1_3GPPSpecVersion             Device.DeviceInfo.MU.1.Slot.1.3GPPSpecVersion
Query_Attr_MU_1_Slot_1_ProvisioningCode            Device.DeviceInfo.MU.1.Slot.1.ProvisioningCode
Query_Attr_MU_1_Slot_1_SwUpgrade_Status            Device.DeviceInfo.MU.1.Slot.1.SwUpgrade.Status
# EU1
Query_Attr_MU_1_Slot_1_EU1                                Device.DeviceInfo.MU.1.Slot.1.EU.1.                         45
Query_Attr_MU_1_Slot_1_EU_1_DLCRCSum                      Device.DeviceInfo.MU.1.Slot.1.EU.1.DLCRCSum
Query_Attr_MU_1_Slot_1_EU_1_SwUpgrade_Status              Device.DeviceInfo.MU.1.Slot.1.EU.1.SwUpgrade.Status
#RU1
Query_Attr_MU_1_Slot_1_EU_1_RU1                                 Device.DeviceInfo.MU.1.Slot.1.EU.1.RU.1.              25
#Query_Attr_MU_1_Slot_1_EU_1_RU_1_DateOfLastService              Device.DeviceInfo.MU.1.Slot.1.EU.1.RU.1.DateOfLastService
Query_Attr_MU_1_Slot_1_EU_1_RU_1_Manufacturer                   Device.DeviceInfo.MU.1.Slot.1.EU.1.RU.1.Manufacturer


Query_Attr_MU_1_Slot_1_EU_1_RU_1_RFTxStatus                     Device.DeviceInfo.MU.1.Slot.1.EU.1.RU.1.RFTxStatus
Query_Attr_MU_1_Slot_1_EU_1_RU_1_Status                         Device.DeviceInfo.MU.1.Slot.1.EU.1.RU.1.Status
Query_Attr_MU_1_Slot_1_EU_1_RU_1_SwUpgrade                      Device.DeviceInfo.MU.1.Slot.1.EU.1.RU.1.SwUpgrade.     4
Query_Attr_MU_1_Slot_1_EU_1_RU_1_SwUpgrade_Status               Device.DeviceInfo.MU.1.Slot.1.EU.1.RU.1.SwUpgrade.Status

# RF Channel
Query_Attr_MU_1_Slot_1_EU_1_RU_1_RFChannel1                     Device.DeviceInfo.MU.1.Slot.1.EU.1.RU.1.RFChannel.1.   3
Query_Attr_MU_1_Slot_1_EU_1_RU_1_RFChannel_1_NoisePwdBm         Device.DeviceInfo.MU.1.Slot.1.EU.1.RU.1.RFChannel.1.NoisePwdBm
Query_Attr_MU_1_Slot_1_EU_1_RU_1_RFChannel_1_TxGain             Device.DeviceInfo.MU.1.Slot.1.EU.1.RU.1.RFChannel.1.TxGain

# # Ethernet
# Interface
Query_Attr_Ethernet_Interface1                                   Device.Ethernet.Interface.1.                        25
Query_Attr_Ethernet_Interface_1_DuplexMode                       Device.Ethernet.Interface.1.DuplexMode
Query_Attr_Ethernet_Interface_1_UserLabel                        Device.Ethernet.Interface.1.UserLabel
#Query_Attr_Ethernet_Interface_1_VlanInterface                    Device.Ethernet.Interface.1.VlanInterface

# IPv4Address
Query_Attr_Ethernet_Interface_1_IPv4Address1                     Device.Ethernet.Interface.1.IPv4Address.1.           6
Query_Attr_Ethernet_Interface_1_IPv4Address_DefaultGateway       Device.Ethernet.Interface.1.IPv4Address.1.DefaultGateway
Query_Attr_Ethernet_Interface_1_IPv4Address_SubnetMask           Device.Ethernet.Interface.1.IPv4Address.1.SubnetMask

# IPv6Address
Query_Attr_Ethernet_Interface_1_IPv6Address1                     Device.Ethernet.Interface.1.IPv6Address.1.           6
Query_Attr_Ethernet_Interface_1_IPv6Address_PrefixLength         Device.Ethernet.Interface.1.IPv6Address.1.PrefixLength

Query_Attr_Ethernet_Interface_2_DuplexMode                       Device.Ethernet.Interface.2.DuplexMode
Query_Attr_Ethernet_Interface_2_MaxBitRate                       Device.Ethernet.Interface.2.MaxBitRate
Query_Attr_Ethernet_Interface_2_UserLabel                        Device.Ethernet.Interface.2.UserLabel
#Query_Attr_Ethernet_Interface_2_VlanInterface                    Device.Ethernet.Interface.2.VlanInterface

# IPv4Address
Query_Attr_Ethernet_Interface_2_IPv4Address_AddressingType       Device.Ethernet.Interface.2.IPv4Address.1.AddressingType

Query_Attr_Ethernet_Interface_2_IPv4Address_SubnetMask           Device.Ethernet.Interface.2.IPv4Address.1.SubnetMask

# IPv6Address
Query_Attr_Ethernet_Interface_2_IPv6Address_DefaultGateway       Device.Ethernet.Interface.2.IPv6Address.1.DefaultGateway
Query_Attr_Ethernet_Interface_2_IPv6Address_IPAddress            Device.Ethernet.Interface.2.IPv6Address.1.IPAddress
Query_Attr_Ethernet_Interface_2_IPv6Address_PrefixLength         Device.Ethernet.Interface.2.IPv6Address.1.PrefixLength

# Interface
Query_Attr_Ethernet_Interface_3_DuplexMode                       Device.Ethernet.Interface.3.DuplexMode
Query_Attr_Ethernet_Interface_3_UserLabel                        Device.Ethernet.Interface.3.UserLabel
#Query_Attr_Ethernet_Interface_3_VlanInterface                    Device.Ethernet.Interface.3.VlanInterface

# IPv4Address
Query_Attr_Ethernet_Interface_3_IPv4Address1                     Device.Ethernet.Interface.3.IPv4Address.1.           6
Query_Attr_Ethernet_Interface_3_IPv4Address_AddressingType       Device.Ethernet.Interface.3.IPv4Address.1.AddressingType
Query_Attr_Ethernet_Interface_3_IPv4Address_SubnetMask           Device.Ethernet.Interface.3.IPv4Address.1.SubnetMask

# IPv6Address
Query_Attr_Ethernet_Interface_6_IPv6Address1                     Device.Ethernet.Interface.6.IPv6Address.1.           6
Query_Attr_Ethernet_Interface_6_IPv6Address_PrefixLength         Device.Ethernet.Interface.6.IPv6Address.1.PrefixLength

# Interface
Query_Attr_Ethernet_Interface_4                                  Device.Ethernet.Interface.4.                        19
Query_Attr_Ethernet_Interface_4_DuplexMode                       Device.Ethernet.Interface.4.DuplexMode
Query_Attr_Ethernet_Interface_4_MACAddress                       Device.Ethernet.Interface.4.MACAddress
Query_Attr_Ethernet_Interface_4_UserLabel                        Device.Ethernet.Interface.4.UserLabel
#Query_Attr_Ethernet_Interface_4_VlanInterface                    Device.Ethernet.Interface.4.VlanInterface

# IPv4Address
Query_Attr_Ethernet_Interface_4_IPv4Address_AddressingType       Device.Ethernet.Interface.4.IPv4Address.1.AddressingType
Query_Attr_Ethernet_Interface_4_IPv4Address_SubnetMask           Device.Ethernet.Interface.4.IPv4Address.1.SubnetMask

# Interface
Query_Attr_Ethernet_Interface_5_DuplexMode                       Device.Ethernet.Interface.5.DuplexMode
Query_Attr_Ethernet_Interface_5_UserLabel                        Device.Ethernet.Interface.5.UserLabel
#Query_Attr_Ethernet_Interface_5_VlanInterface                    Device.Ethernet.Interface.5.VlanInterface

# IPv4Address
Query_Attr_Ethernet_Interface_5_IPv4Address_AddressingType       Device.Ethernet.Interface.5.IPv4Address.1.AddressingType
Query_Attr_Ethernet_Interface_5_IPv4Address_SubnetMask           Device.Ethernet.Interface.5.IPv4Address.1.SubnetMask

# IpRoute
Query_Attr_Ethernet_IpRoute1                                     Device.Ethernet.IpRoute.1.                           6
Query_Attr_Ethernet_IpRoute_1_DstIpNetwork                       Device.Ethernet.IpRoute.1.DstIpNetwork

Query_Attr_Ethernet_IpRoute2                                     Device.Ethernet.IpRoute.2.                           6
Query_Attr_Ethernet_IpRoute_2_PrefixLength                       Device.Ethernet.IpRoute.2.PrefixLength

Query_Attr_Ethernet_IpRoute3                                     Device.Ethernet.IpRoute.3.
Query_Attr_Ethernet_IpRoute_3_PrefixLength                       Device.Ethernet.IpRoute.3.PrefixLength

Query_Attr_Ethernet_IpRoute4                                     Device.Ethernet.IpRoute.4.                           6
Query_Attr_Ethernet_IpRoute_4_DstIpNetwork                       Device.Ethernet.IpRoute.4.DstIpNetwork
Query_Attr_Ethernet_IpRoute_4_GatewayIpAddress                   Device.Ethernet.IpRoute.4.GatewayIpAddress

# # FAP
# GPS
Query_Attr_gps                                                   Device.FAP.GPS.                                       4
Query_Attr_gps_LockedLatitude                                    Device.FAP.GPS.LockedLatitude
Query_Attr_gps_NumberOfSatellites                                Device.FAP.GPS.NumberOfSatellites

#MRMgmt
Query_Attr_MRMgmt_Config_1                                       Device.FAP.MRMgmt.Config.1.                          16
Query_Attr_MRMgmt_Config_1_MRNCGIList                            Device.FAP.MRMgmt.Config.1.MRNCGIList
Query_Attr_MRMgmt_Config_1_MrUsername                            Device.FAP.MRMgmt.Config.1.MrUsername
Query_Attr_MRMgmt_Config_1_UserLabel                             Device.FAP.MRMgmt.Config.1.UserLabel

# PerfMgmt
Query_Attr_PerfMgmt_Config_1_Alias                               Device.FAP.PerfMgmt.Config.1.Alias
Query_Attr_PerfMgmt_Config_1_Enable                              Device.FAP.PerfMgmt.Config.1.Enable
Query_Attr_PerfMgmt_Config_1_Username                            Device.FAP.PerfMgmt.Config.1.Username

# SCMgmt
Query_Attr_SCMgmt_Congig_1                                                      Device.FAP.SCMgmt.Config.1.          154
Query_Attr_SCMgmt_Congig_1_CUPort                                               Device.FAP.SCMgmt.Config.1.CUPort

Query_Attr_SCMgmt_Congig_1_SCTimePeriod2                                        Device.FAP.SCMgmt.Config.1.SCTimePeriod2
Query_Attr_SCMgmt_Congig_1_UuExtendDtchPrbAssnDlEnable                          Device.FAP.SCMgmt.Config.1.UuExtendDtchPrbAssnDlEnable
Query_Attr_SCMgmt_Congig_1_UuRRCReestablishmentCompleteEnable                   Device.FAP.SCMgmt.Config.1.UuRRCReestablishmentCompleteEnable
Query_Attr_SCMgmt_Congig_1_UuUECapabilityInformationEnable                      Device.FAP.SCMgmt.Config.1.UuUECapabilityInformationEnable
Query_Attr_SCMgmt_Congig_1_X2PARTIALRESETCONFIRMEnable                          Device.FAP.SCMgmt.Config.1.X2PARTIALRESETCONFIRMEnable
Query_Attr_SCMgmt_Congig_1_X2SGNBCOUNTERCHECKREQUESTEnable                      Device.FAP.SCMgmt.Config.1.X2SGNBCOUNTERCHECKREQUESTEnable
Query_Attr_SCMgmt_Congig_1_X2SGNBRELEASEREQUESTACKNOWLEDGEEnable                Device.FAP.SCMgmt.Config.1.X2SGNBRELEASEREQUESTACKNOWLEDGEEnable
Query_Attr_SCMgmt_Congig_1_XnCELLACTIVATIONREQUESTEnable                        Device.FAP.SCMgmt.Config.1.XnCELLACTIVATIONREQUESTEnable
Query_Attr_SCMgmt_Congig_1_XnHANDOVERCANCELEnable                               Device.FAP.SCMgmt.Config.1.XnHANDOVERCANCELEnable
Query_Attr_SCMgmt_Congig_1_XnRESETREQUESTEnable                                 Device.FAP.SCMgmt.Config.1.XnRESETREQUESTEnable
Query_Attr_SCMgmt_Congig_1_XnS-NODECHANGEREQUIREDEnable                         Device.FAP.SCMgmt.Config.1.XnS-NODECHANGEREQUIREDEnable
Query_Attr_SCMgmt_Congig_1_XnS-NODERELEASEREQUESTACKNOWLEDGEEnable              Device.FAP.SCMgmt.Config.1.XnS-NODERELEASEREQUESTACKNOWLEDGEEnable
Query_Attr_SCMgmt_Congig_1_XnXNSETUPRESPONSEEnable                              Device.FAP.SCMgmt.Config.1.XnXNSETUPRESPONSEEnable

# # FaultMgmt
Query_Attr_FaultMgmt                                                   Device.FaultMgmt.                             500  # 997
Query_Attr_FaultMgmt_CurrentAlarmNumberOfEntries                       Device.FaultMgmt.CurrentAlarmNumberOfEntries
Query_Attr_FaultMgmt_SupportedAlarmNumberOfEntries                     Device.FaultMgmt.SupportedAlarmNumberOfEntries

# CurrentAlarm  错误分支number随时变化
Query_Attr_FaultMgmn_CurrentAlarm                                      Device.FaultMgmt.CurrentAlarm.
#Query_Attr_FaultMgmn_CurrentAlarm_1_AdditionalInformation              Device.FaultMgmt.CurrentAlarm.1.AdditionalInformation
#Query_Attr_FaultMgmn_CurrentAlarm_1_AdditionalText                     Device.FaultMgmt.CurrentAlarm.1.AdditionalText
#Query_Attr_FaultMgmn_CurrentAlarm_1_AlarmChangedTime                   Device.FaultMgmt.CurrentAlarm.1.AlarmChangedTime
#Query_Attr_FaultMgmn_CurrentAlarm_1_AlarmIdentifier                    Device.FaultMgmt.CurrentAlarm.1.AlarmIdentifier
#Query_Attr_FaultMgmn_CurrentAlarm_1_AlarmRaisedTime                    Device.FaultMgmt.CurrentAlarm.1.AlarmRaisedTime
#Query_Attr_FaultMgmn_CurrentAlarm_1_EventTime                          Device.FaultMgmt.CurrentAlarm.1.EventTime
#Query_Attr_FaultMgmn_CurrentAlarm_1_EventType                          Device.FaultMgmt.CurrentAlarm.1.EventType
#Query_Attr_FaultMgmn_CurrentAlarm_1_FaultLocation                      Device.FaultMgmt.CurrentAlarm.1.FaultLocation
#Query_Attr_FaultMgmn_CurrentAlarm_1_ManagedObjectInstance              Device.FaultMgmt.CurrentAlarm.1.ManagedObjectInstance
#Query_Attr_FaultMgmn_CurrentAlarm_1_OUI                                Device.FaultMgmt.CurrentAlarm.1.OUI
#Query_Attr_FaultMgmn_CurrentAlarm_1_PerceivedSeverity                  Device.FaultMgmt.CurrentAlarm.1.PerceivedSeverity
#Query_Attr_FaultMgmn_CurrentAlarm_1_ProbableCause                      Device.FaultMgmt.CurrentAlarm.1.ProbableCause
#Query_Attr_FaultMgmn_CurrentAlarm_1_SerialNumber                       Device.FaultMgmt.CurrentAlarm.1.SerialNumber
#Query_Attr_FaultMgmn_CurrentAlarm_1_SpecificProblem                    Device.FaultMgmt.CurrentAlarm.1.SpecificProblem

# ExpeditedEvent 错误分支number随时变化
Query_Attr_FaultMgmn_ExpeditedEvent                                    Device.FaultMgmt.ExpeditedEvent.
#Query_Attr_FaultMgmn_ExpeditedEvent_1_AdditionalInformation            Device.FaultMgmt.ExpeditedEvent.1.AdditionalInformation
#Query_Attr_FaultMgmn_ExpeditedEvent_1_AdditionalText                   Device.FaultMgmt.ExpeditedEvent.1.AdditionalText
#Query_Attr_FaultMgmn_ExpeditedEvent_1_AlarmIdentifier                  Device.FaultMgmt.ExpeditedEvent.1.AlarmIdentifier
#Query_Attr_FaultMgmn_ExpeditedEvent_1_EventTime                        Device.FaultMgmt.ExpeditedEvent.1.EventTime
#Query_Attr_FaultMgmn_ExpeditedEvent_1_EventType                        Device.FaultMgmt.ExpeditedEvent.1.EventType
#Query_Attr_FaultMgmn_ExpeditedEvent_1_FaultLocation                    Device.FaultMgmt.ExpeditedEvent.1.FaultLocation
#Query_Attr_FaultMgmn_ExpeditedEvent_1_ManagedObjectInstance            Device.FaultMgmt.ExpeditedEvent.1.ManagedObjectInstance
#Query_Attr_FaultMgmn_ExpeditedEvent_1_NotificationType                 Device.FaultMgmt.ExpeditedEvent.1.NotificationType
#Query_Attr_FaultMgmn_ExpeditedEvent_1_OUI                              Device.FaultMgmt.ExpeditedEvent.1.OUI
#Query_Attr_FaultMgmn_ExpeditedEvent_1_PerceivedSeverity                Device.FaultMgmt.ExpeditedEvent.1.PerceivedSeverity
#Query_Attr_FaultMgmn_ExpeditedEvent_1_ProbableCause                    Device.FaultMgmt.ExpeditedEvent.1.ProbableCause
#Query_Attr_FaultMgmn_ExpeditedEvent_1_SerialNumber                     Device.FaultMgmt.ExpeditedEvent.1.SerialNumber
#Query_Attr_FaultMgmn_ExpeditedEvent_1_SpecificProblem                  Device.FaultMgmt.ExpeditedEvent.1.SpecificProblem

Query_Attr_FaultMgmn_HistoryEvent_1                                    Device.FaultMgmt.HistoryEvent.1.               10
Query_Attr_FaultMgmn_HistoryEvent_1_AdditionalInformation              Device.FaultMgmt.HistoryEvent.1.AdditionalInformation
Query_Attr_FaultMgmn_HistoryEvent_1_SpecificProblem                    Device.FaultMgmt.HistoryEvent.1.SpecificProblem

#Query_Attr_FaultMgmn_HistoryEvent_2                                    Device.FaultMgmt.HistoryEvent.2.               10
##Query_Attr_FaultMgmn_HistoryEvent_2_OUI                                Device.FaultMgmt.HistoryEvent.2.OUI
#Query_Attr_FaultMgmn_HistoryEvent_2_SpecificProblem                    Device.FaultMgmt.HistoryEvent.2.SpecificProblem
#
#
#Query_Attr_FaultMgmn_HistoryEvent_3                                    Device.FaultMgmt.HistoryEvent.3.               10
#Query_Attr_FaultMgmn_HistoryEvent_3_AdditionalInformation              Device.FaultMgmt.HistoryEvent.3.AdditionalInformation
#Query_Attr_FaultMgmn_HistoryEvent_3_SpecificProblem                    Device.FaultMgmt.HistoryEvent.3.SpecificProblem

Query_Attr_FaultMgmn_SupportedAlarm_1                                  Device.FaultMgmt.SupportedAlarm.1.              6
Query_Attr_FaultMgmn_SupportedAlarm_1_SpecificProblem                  Device.FaultMgmt.SupportedAlarm.1.SpecificProblem

Query_Attr_FaultMgmn_SupportedAlarm_2                                  Device.FaultMgmt.SupportedAlarm.2.              6
Query_Attr_FaultMgmn_SupportedAlarm_2_EventType                        Device.FaultMgmt.SupportedAlarm.2.EventType
Query_Attr_FaultMgmn_SupportedAlarm_2_SpecificProblem                  Device.FaultMgmt.SupportedAlarm.2.SpecificProblem

# # LogMgmt
Query_Attr_LogMgmt                                                     Device.LogMgmt.                    7
Query_Attr_LogMgmt_LogLevel                                            Device.LogMgmt.LogLevel
Query_Attr_LogMgmt_Password                                            Device.LogMgmt.Password
Query_Attr_LogMgmt_PeriodicUploadEnable                                Device.LogMgmt.PeriodicUploadEnable
Query_Attr_LogMgmt_PeriodicUploadInterval                              Device.LogMgmt.PeriodicUploadInterval
Query_Attr_LogMgmt_URL                                                 Device.LogMgmt.URL
Query_Attr_LogMgmt_Username                                            Device.LogMgmt.Username

# # ManagementServer
Query_Value_ManagementServer                                            Device.ManagementServer.                    20
Query_Value_ManagementServer_ConnectionRequestPassword                  Device.ManagementServer.ConnectionRequestPassword
Query_Value_ManagementServer_STUNEnable                                 Device.ManagementServer.STUNEnable
Query_Value_ManagementServer_Username                                   Device.ManagementServer.Username

# Service
Query_Attr_FAPService_1_Capabilities                                                Device.Services.FAPService.1.Capabilities.       3
Query_Attr_FAPService_1_Capabilities_NR                                             Device.Services.FAPService.1.Capabilities.NR.    2
Query_Attr_FAPService_1_Capabilities_NR_NNSFSupported                               Device.Services.FAPService.1.Capabilities.NR.NNSFSupported

Query_Attr_FAPService_1_CellConfig                                                  Device.Services.FAPService.1.CellConfig.            582
Query_Attr_FAPService_1_CellConfig_1                                                Device.Services.FAPService.1.CellConfig.1.          581
Query_Attr_FAPService_1_CellConfig_1_NR                                             Device.Services.FAPService.1.CellConfig.1.NR.       580
Query_Attr_FAPService_1_CellConfig_1_NR_CN                                          Device.Services.FAPService.1.CellConfig.1.NR.CN.     13
Query_Attr_FAPService_1_CellConfig_1_NR_CN_CellReservedForOtherUse                  Device.Services.FAPService.1.CellConfig.1.NR.CN.CellReservedForOtherUse
Query_Attr_FAPService_1_CellConfig_1_NR_CN_EmergencyAreaID                          Device.Services.FAPService.1.CellConfig.1.NR.CN.EmergencyAreaID

Query_Attr_FAPService_1_CellConfig_1_NR_CN_PLMNList_1_CellReservedForOperatorUse    Device.Services.FAPService.1.CellConfig.1.NR.CN.PLMNList.1.CellReservedForOperatorUse
Query_Attr_FAPService_1_CellConfig_1_NR_CN_TA_1_CellReservedForOperatorUse          Device.Services.FAPService.1.CellConfig.1.NR.CN.PLMNList.1.CellReservedForOperatorUse

Query_Attr_FAPService_1_CellConfig_1_NR_CN_TA_1                                     Device.Services.FAPService.1.CellConfig.1.NR.CN.TA.1.        6
Query_Attr_FAPService_1_CellConfig_1_NR_CN_TA_1_TAC                                 Device.Services.FAPService.1.CellConfig.1.NR.CN.TA.1.TAC

Query_Attr_FAPService_1_CellConfig_1_Capabilities                                   Device.Services.FAPService.1.CellConfig.1.NR.Capabilities.      6
Query_Attr_FAPService_1_CellConfig_1_Capabilities_MaxUEsServed                      Device.Services.FAPService.1.CellConfig.1.NR.Capabilities.MaxUEsServed
Query_Attr_FAPService_1_CellConfig_1_Capabilities_UeInactiveTimer                   Device.Services.FAPService.1.CellConfig.1.NR.Capabilities.UeInactiveTimer

Query_Attr_FAPService_1_CellConfig_1_RAN_MaxTxPower                                 Device.Services.FAPService.1.CellConfig.1.NR.RAN.           555
Query_Attr_FAPService_1_CellConfig_1_RAN_UserLabel                                  Device.Services.FAPService.1.CellConfig.1.NR.RAN.UserLabel

Query_Attr_FAPService_1_CellConfig_1_RAN_CellEnable_AdminState                      Device.Services.FAPService.1.CellConfig.1.NR.RAN.CellEnable.AdminState

Query_Attr_FAPService_1_CellConfig_1_RAN_CellRestriction_CellBarred                 Device.Services.FAPService.1.CellConfig.1.NR.RAN.CellRestriction.CellBarred

Query_Attr_FAPService_1_CellConfig_1_RAN_CipheringAlgorithm_Nea0Enable              Device.Services.FAPService.1.CellConfig.1.NR.RAN.CipheringAlgorithm.Nea0Enable
Query_Attr_FAPService_1_CellConfig_1_RAN_CipheringAlgorithm_Nea3Enable              Device.Services.FAPService.1.CellConfig.1.NR.RAN.CipheringAlgorithm.Nea3Enable

Query_Attr_FAPService_1_CellConfig_1_RAN_Common_cellType                            Device.Services.FAPService.1.CellConfig.1.NR.RAN.Common.cellType

Query_Attr_FAPService_1_CellConfig_1_RAN_Drx_1                                      Device.Services.FAPService.1.CellConfig.1.NR.RAN.Drx.1.                  7
Query_Attr_FAPService_1_CellConfig_1_RAN_Drx_1_DrxAlgoSwitch                        Device.Services.FAPService.1.CellConfig.1.NR.RAN.Drx.1.DrxAlgoSwitch
Query_Attr_FAPService_1_CellConfig_1_RAN_Drx_1_QCI                                  Device.Services.FAPService.1.CellConfig.1.NR.RAN.Drx.1.QCI

Query_Attr_FAPService_1_CellConfig_1_RAN_EnergySaveParam                            Device.Services.FAPService.1.CellConfig.1.NR.RAN.EnergySaveParam.          8
Query_Attr_FAPService_1_CellConfig_1_RAN_EnergySaveParam_EnergySavingDelayTime      Device.Services.FAPService.1.CellConfig.1.NR.RAN.EnergySaveParam.EnergySavingDelayTime
Query_Attr_FAPService_1_CellConfig_1_RAN_EnergySaveParam_RRCLowThreshold            Device.Services.FAPService.1.CellConfig.1.NR.RAN.EnergySaveParam.RRCLowThreshold

Query_Attr_FAPService_1_CellConfig_1_RAN_IntegrityProtAlgorithm_Nia0Enable          Device.Services.FAPService.1.CellConfig.1.NR.RAN.IntegrityProtAlgorithm.Nia0Enable

Query_Attr_FAPService_1_CellConfig_1_RAN_Mobility_ConnMode_IRAT_B1MeasureCtrl_1                         Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.IRAT.B1MeasureCtrl.1.               13
Query_Attr_FAPService_1_CellConfig_1_RAN_Mobility_ConnMode_IRAT_B1MeasureCtrl_1_B1ThresholdEUTRARsrp    Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.IRAT.B1MeasureCtrl.1.B1ThresholdEUTRARsrp
Query_Attr_FAPService_1_CellConfig_1_RAN_Mobility_ConnMode_IRAT_B1MeasureCtrl_1_MeasurePurpose          Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.IRAT.B1MeasureCtrl.1.MeasurePurpose
Query_Attr_FAPService_1_CellConfig_1_RAN_Mobility_ConnMode_IRAT_B1MeasureCtrl_1_ReportAmount            Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.IRAT.B1MeasureCtrl.1.ReportAmount
Query_Attr_FAPService_1_CellConfig_1_RAN_Mobility_ConnMode_IRAT_B1MeasureCtrl_1_TimeToTrigger           Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.IRAT.B1MeasureCtrl.1.TimeToTrigger

Query_Attr_FAPService_1_CellConfig_1_RAN_PCCHConfig                                                     Device.Services.FAPService.1.CellConfig.1.NR.RAN.PCCHConfig.DefaultPagingCycle
Query_Attr_FAPService_1_CellConfig_1_RAN_N                                                              Device.Services.FAPService.1.CellConfig.1.NR.RAN.PCCHConfig.N
Query_Attr_FAPService_1_CellConfig_1_RAN_Ns                                                             Device.Services.FAPService.1.CellConfig.1.NR.RAN.PCCHConfig.Ns
Query_Attr_FAPService_1_CellConfig_1_RAN_PagingFrameOffset                                              Device.Services.FAPService.1.CellConfig.1.NR.RAN.PCCHConfig.PagingFrameOffset

Query_Attr_FAPService_1_CellConfig_1_RAN_PDCP_1                                                         Device.Services.FAPService.1.CellConfig.1.NR.RAN.PDCP.1.                5
Query_Attr_FAPService_1_CellConfig_1_RAN_PDCP_1_PdcpSnSizeUL                                            Device.Services.FAPService.1.CellConfig.1.NR.RAN.PDCP.1.PdcpSnSizeUL
Query_Attr_FAPService_1_CellConfig_1_RAN_PDCP_1_QCI                                                     Device.Services.FAPService.1.CellConfig.1.NR.RAN.PDCP.1.QCI

Query_Attr_FAPService_1_CellConfig_1_RAN_PDCP_2_DiscardTimer                                            Device.Services.FAPService.1.CellConfig.1.NR.RAN.PDCP.2.DiscardTimer
Query_Attr_FAPService_1_CellConfig_1_RAN_PDCP_2_PdcpSnSizeUL                                            Device.Services.FAPService.1.CellConfig.1.NR.RAN.PDCP.2.PdcpSnSizeUL
Query_Attr_FAPService_1_CellConfig_1_RAN_PDCP_2_QCI                                                     Device.Services.FAPService.1.CellConfig.1.NR.RAN.PDCP.2.QCI


Query_Attr_FAPService_1_CellConfig_1_RAN_PDCP_4_DiscardTimer                                            Device.Services.FAPService.1.CellConfig.1.NR.RAN.PDCP.4.DiscardTimer
Query_Attr_FAPService_1_CellConfig_1_RAN_PDCP_4_QCI                                                     Device.Services.FAPService.1.CellConfig.1.NR.RAN.PDCP.4.QCI


Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_DmrsTypeAPosition                                              Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.DmrsTypeAPosition
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_TimeAlignmentTimerCommon                                       Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.TimeAlignmentTimerCommon

Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_Antenna_NumOfRxAntenna                                         Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.Antenna.NumOfRxAntenna
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_Antenna_NumOfTxAntenna                                         Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.Antenna.NumOfTxAntenna

Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_Bandwidth                                          Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.Bandwidth
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_SubcarrierSpacing                                  Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.SubcarrierSpacing

Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1                                                                     Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.                      78
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDCCH_CommonControlResourceSet_CceRegMappingType_InterleaverSize    Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDCCH.CommonControlResourceSet.CceRegMappingType.InterleaverSize
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDCCH_CommonControlResourceSet_PrecoderGranularity                  Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDCCH.CommonControlResourceSet.PrecoderGranularity

Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDCCH_CommonSearchSpaceList_2_ControlResourceSetId                 Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDCCH.CommonSearchSpaceList.2.ControlResourceSetId
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDCCH_CommonSearchSpaceList_2_DciFormat00And10En                   Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDCCH.CommonSearchSpaceList.2.DciFormat00And10En
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDCCH_CommonSearchSpaceList_2_SearchSpaceType                      Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDCCH.CommonSearchSpaceList.2.SearchSpaceType
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDCCH_CommonSearchSpaceList_2_nrofCandidates_AggregationLevel8     Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDCCH.CommonSearchSpaceList.2.nrofCandidates.AggregationLevel8

Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDCCH_PDCCHConfigCommon_ControlResourceSetZero                     Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDCCH.PDCCHConfigCommon.ControlResourceSetZero
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDCCH_PDCCHConfigCommon_PagingSearchSpace                          Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDCCH.PDCCHConfigCommon.PagingSearchSpace
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDCCH_PDCCHConfigCommon_SearchSpaceZero                            Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDCCH.PDCCHConfigCommon.SearchSpaceZero

Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDSCH_DlAdditionalDmrsPos                                          Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDSCH.DlAdditionalDmrsPos
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDSCH_DlDmrsMaxLength                                              Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDSCH.DlDmrsMaxLength

Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDSCH_PDSCHTimeDomainResourceAllocationList_1_k0                   Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDSCH.PDSCHTimeDomainResourceAllocationList.1.K0
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDSCH_PDSCHTimeDomainResourceAllocationList_2_StartSymbolAndLength    Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDSCH.PDSCHTimeDomainResourceAllocationList.2.StartSymbolAndLength

Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1                                                                    Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.                   95
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_Bandwidth                                                          Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.Bandwidth
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_StartPrbPosition                                                   Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.StartPrbPosition
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUCCH_PucchRBNum                                                   Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUCCH.PucchRBNum

Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUCCHConfigCommon_HoppingId                                        Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUCCHConfigCommon.HoppingId
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUCCHConfigCommon_PucchResourceCommon                              Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUCCHConfigCommon.PucchResourceCommon

Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUCCHPowerControl_DeltaFPUCCHf0                                    Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUCCHPowerControl.DeltaFPUCCHf0
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUCCHPowerControl_PucchPcSwitch                                    Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUCCHPowerControl.PucchPcSwitch

Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUSCH_UlAdditionalDmrsPos                                          Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUSCH.UlAdditionalDmrsPos
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUSCH_UlTimeAlignmentTimer                                         Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUSCH.UlTimeAlignmentTimer

Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUSCHConfigCommon_GroupHoppingEnabledTransformPrecoding            Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUSCHConfigCommon.GroupHoppingEnabledTransformPrecoding
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUSCHConfigCommon_P0NominalWithGrant                               Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUSCHConfigCommon.P0NominalWithGrant

Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUSCHPowerControl_DeltaMCS                                         Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUSCHPowerControl.DeltaMCS
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUSCHPowerControl_TwoPUSCHPCAdjustmentStates                       Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUSCHPowerControl.TwoPUSCHPCAdjustmentStates

Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUSCHTimeDomainAllocationList_1_K2                                 Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUSCHTimeDomainAllocationList.1.K2
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUSCHTimeDomainAllocationList_1_StartSymbolAndLength               Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUSCHTimeDomainAllocationList.1.StartSymbolAndLength

Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUSCHTimeDomainAllocationList_2_K2                                 Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUSCHTimeDomainAllocationList.2.K2
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUSCHTimeDomainAllocationList_2_StartSymbolAndLength               Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUSCHTimeDomainAllocationList.2.StartSymbolAndLength

Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_RACHConfigCommon_CBPreamblesPerSSB                                 Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.RACHConfigCommon.CBPreamblesPerSSB
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_RACHConfigCommon_MessagePowerOffsetGroupB                          Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.RACHConfigCommon.MessagePowerOffsetGroupB
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_RACHConfigCommon_RaMsg3SizeGroupA                                  Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.RACHConfigCommon.RaMsg3SizeGroupA
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_RACHConfigCommon_TotalNumberOfRAPreambles                          Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.RACHConfigCommon.TotalNumberOfRAPreambles

Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_RACHConfigGeneric_Msg1FDM                                          Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.RACHConfigGeneric.Msg1FDM
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_RACHConfigGeneric_ZeroCorrelationZoneConfig                        Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.RACHConfigGeneric.ZeroCorrelationZoneConfig

Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_FrequencyInfoDLSIB_MultiFrequencyBandListNRSIB_1_FreqBandIndicatorNR           Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.FrequencyInfoDLSIB.MultiFrequencyBandListNRSIB.1.FreqBandIndicatorNR
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_FrequencyInfoDLSIB_OffsetToPointA                                              Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.FrequencyInfoDLSIB.OffsetToPointA
#Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_FrequencyInfoDLSIB_ScsSpecificCarrierList                                      Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.FrequencyInfoDLSIB.ScsSpecificCarrierList.
#Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_FrequencyInfoULSIB_ScsSpecificCarrierList                                      Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.FrequencyInfoULSIB.ScsSpecificCarrierList.
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_PUSCH_PuschTpcAccumulation                                                     Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.PUSCH.PuschTpcAccumulation

Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_SSB_SsbPeriodicityServingCell                                                  Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.SSB.SsbPeriodicityServingCell

Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_TddULDLConfigurationCommon_ReferenceSubcarrierSpacing                          Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.TddULDLConfigurationCommon.                          14
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_TddULDLConfigurationCommon_pattern1_NrofUplinkSymbols                          Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.TddULDLConfigurationCommon.pattern1.NrofUplinkSymbols
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_TddULDLConfigurationCommon_pattern2_NrofUplinkSymbols                          Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.TddULDLConfigurationCommon.pattern2.NrofUplinkSymbols

Query_Attr_FAPService_1_CellConfig_1_NR_RAN_RF                                                                                 Device.Services.FAPService.1.CellConfig.1.NR.RAN.RF.                    11
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_RF_DLBandwidth                                                                     Device.Services.FAPService.1.CellConfig.1.NR.RAN.RF.DLBandwidth
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_RF_gNBDUId                                                                         Device.Services.FAPService.1.CellConfig.1.NR.RAN.RF.gNBDUId

# RLC下的数字随机
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_RLC_1                                                                               Device.Services.FAPService.1.CellConfig.1.NR.RAN.RLC.                5

Query_Attr_FAPService_1_CellConfig_1_NR_RAN_RRCTimers_N310                                                                     Device.Services.FAPService.1.CellConfig.1.NR.RAN.RRCTimers.N310
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_RRCTimers_N311                                                                     Device.Services.FAPService.1.CellConfig.1.NR.RAN.RRCTimers.N311
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_RRCTimers_T320                                                                     Device.Services.FAPService.1.CellConfig.1.NR.RAN.RRCTimers.T320
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_RRCTimers_T380                                                                     Device.Services.FAPService.1.CellConfig.1.NR.RAN.RRCTimers.T380

#Query_Attr_FAPService_1_CellConfig_1_NR_RAN_SysInfoCtrlParam_IdleModeRATMobile                                                 Device.Services.FAPService.1.CellConfig.1.NR.RAN.SysInfoCtrlParam.IdleModeRATMobile.
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_SysInfoCtrlParam_MultiBandInfoListSIB1                                             Device.Services.FAPService.1.CellConfig.1.NR.RAN.SysInfoCtrlParam.MultiBandInfoListSIB1

Query_Attr_FAPService_1_CellConfig_1_NR_VoNR_PdcpInitParam_1_RohcEn                                                            Device.Services.FAPService.1.CellConfig.1.NR.VoNR.PdcpInitParam.1.RohcEn
Query_Attr_FAPService_1_CellConfig_1_NR_VoNR_VoSupport                                                                         Device.Services.FAPService.1.CellConfig.1.NR.VoNR.VoSupport

Query_Attr_FAPService_1_FAPControl_LocalBreakout                                                                               Device.Services.FAPService.1.FAPControl.LocalBreakout.                               65
Query_Attr_FAPService_1_FAPControl_LocalBreakout_IpRoute_RuleList_1_SourceIPv6                                                 Device.Services.FAPService.1.FAPControl.LocalBreakout.IpRules.RuleList.1.SourceIPv6
Query_Attr_FAPService_1_FAPControl_LocalBreakout_IpRoute_RuleList_1_TargetPrefixLength                                         Device.Services.FAPService.1.FAPControl.LocalBreakout.IpRules.RuleList.1.TargetPrefixLength

Query_Attr_FAPService_1_FAPControl_LocalBreakout_NssaiRules_Enable                                                             Device.Services.FAPService.1.FAPControl.LocalBreakout.NssaiRules.Enable
Query_Attr_FAPService_1_FAPControl_LocalBreakout_PlmnRules_RuleList_1_PLMNID                                                   Device.Services.FAPService.1.FAPControl.LocalBreakout.PlmnRules.RuleList.1.PLMNID

Query_Attr_FAPService_1_FAPControl_LocalBreakout_TrafficRules_RuleList_1_CycleFrom                                             Device.Services.FAPService.1.FAPControl.LocalBreakout.TrafficRules.RuleList.1.CycleFrom
Query_Attr_FAPService_1_FAPControl_LocalBreakout_TrafficRules_RuleList_1_ULRateLimit                                           Device.Services.FAPService.1.FAPControl.LocalBreakout.TrafficRules.RuleList.1.ULRateLimit

Query_Attr_FAPService_1_FAPControl_LocalBreakout_TrafficStatistics_Dns_1_DomainName                                            Device.Services.FAPService.1.FAPControl.LocalBreakout.TrafficStatistics.Dns.1.DomainName
Query_Attr_FAPService_1_FAPControl_LocalBreakout_TrafficStatistics_Dns_1_DomainIpList_1_DomainIp                               Device.Services.FAPService.1.FAPControl.LocalBreakout.TrafficStatistics.Dns.1.DomainIpList.1.DomainIp

Query_Attr_FAPService_1_FAPControl_NR_AMFPoolConfigParam_1_AmfIP1                                                              Device.Services.FAPService.1.FAPControl.NR.AMFPoolConfigParam.1.AmfIP1
Query_Attr_FAPService_1_FAPControl_NR_AMFPoolConfigParam_1_RelativeAmfCapacity                                                 Device.Services.FAPService.1.FAPControl.NR.AMFPoolConfigParam.1.RelativeAmfCapacity
Query_Attr_FAPService_1_FAPControl_NR_AMFPoolConfigParam_1_GUAMI_1_AmfSetID                                                    Device.Services.FAPService.1.FAPControl.NR.AMFPoolConfigParam.1.GUAMI.1.AmfSetID

Query_Attr_FAPService_1_FAPControl_SelfConfig_Startup_FailureCause                                                             Device.Services.FAPService.1.FAPControl.SelfConfig.Startup.FailureCause
Query_Attr_FAPService_1_FAPControl_SelfConfig_Startup_StageStage                                                               Device.Services.FAPService.1.FAPControl.SelfConfig.Startup.Stage
Query_Attr_FAPService_1_FAPControl_SelfConfig_Startup_Status                                                                   Device.Services.FAPService.1.FAPControl.SelfConfig.Startup.Status

Query_Attr_FAPService_1_Transport_SCTP                                                                                         Device.Services.FAPService.1.Transport.SCTP.                10
Query_Attr_FAPService_1_Transport_SCTP_Enable                                                                                  Device.Services.FAPService.1.Transport.SCTP.Enable
Query_Attr_FAPService_1_Transport_SCTP_MaxPathRetransmits                                                                      Device.Services.FAPService.1.Transport.SCTP.MaxPathRetransmits
Query_Attr_FAPService_1_Transport_SCTP_ValCookieLife                                                                           Device.Services.FAPService.1.Transport.SCTP.ValCookieLife

# # SoftwareCtrl
Query_Attr_SoftwareCtrl                                                     Device.SoftwareCtrl.
Query_Attr_SoftwareCtrl_ActivateEnable                                      Device.SoftwareCtrl.ActivateEnable
Query_Attr_SoftwareCtrl_SystemCurrentVersion                                Device.SoftwareCtrl.SystemCurrentVersion

# Time
Query_Attr_Time_CurrentLocalTime                                       Device.Time.CurrentLocalTime
Query_Attr_Time_Enable                                                 Device.Time.Enable
Query_Attr_Time_LocalTimeZoneName                                      Device.Time.LocalTimeZoneName
Query_Attr_Time_NTPServer1                                             Device.Time.NTPServer1
Query_Attr_Time_NTPServer5                                             Device.Time.NTPServer5


