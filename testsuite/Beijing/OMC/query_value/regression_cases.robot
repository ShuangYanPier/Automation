*** Settings ***
Documentation
...  Case name: Query Value regression cases.
...  Author: chuj@certusnet.com.cn
...  *How To execute test case:*
...  - cd d:/robot5g
...  debug the logical OK or Not
...  robot -t test_tl_info --dryrun --variable CONFIGURATION:testsuite.config.bj_10 -b log -d d:/results testsuite/Beijing/OMC
...  Run the case command:
...  robot -t test_tl_info --variable CONFIGURATION:testsuite.config.bj_10 -b log -L TRACE -d d:/results testsuite/Beijing/OMC
...  robot -t test_tl_info -L TRACE --variable CONFIGURATION:testsuite.config.bj_10 -d d:/results testsuite/Beijing/OMC
...  robot -i Regression -L TRACE --variable CONFIGURATION:testsuite.config.bj_10 -d d:/results testsuite/Beijing/OMC/query_value/regression_cases.robot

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
Query_Value_DeviceInfo_3GPPSpecVersion              Device.DeviceInfo.3GPPSpecVersion
Query_Value_DeviceInfo_Manufacturer                 Device.DeviceInfo.Manufacturer
Query_Value_DeviceInfo_UpTime                       Device.DeviceInfo.UpTime
# MU1
Query_Value_DeviceInfo_MU1                          Device.DeviceInfo.MU.1.
Query_Value_MU_AdditionalHardwareVersion            Device.DeviceInfo.MU.1.AdditionalHardwareVersion
Query_Value_MU_SwUpgrade_Status                     Device.DeviceInfo.MU.1.SwUpgrade.Status
# slot1
Query_Value_MU_1_Slot1                              Device.DeviceInfo.MU.1.Slot.1.
Query_Value_MU_1_Slot_1_DataModelSpecVersion        Device.DeviceInfo.MU.1.Slot.1.DataModelSpecVersion
Query_Value_MU_1_Slot_1_SoftwareVersion             Device.DeviceInfo.MU.1.Slot.1.SoftwareVersion
Query_Value_MU_1_Slot_1_SwUpgrade_Status            Device.DeviceInfo.MU.1.Slot.1.SwUpgrade.Status
# EU1
Query_Value_MU_1_Slot_1_EU1                                Device.DeviceInfo.MU.1.Slot.1.EU.1.
Query_Value_MU_1_Slot_1_EU_1_DLCRCSum                      Device.DeviceInfo.MU.1.Slot.1.EU.1.DLCRCSum
Query_Value_MU_1_Slot_1_EU_1_Reboot                        Device.DeviceInfo.MU.1.Slot.1.EU.1.Reboot
Query_Value_MU_1_Slot_1_EU_1_SwUpgrade_Status              Device.DeviceInfo.MU.1.Slot.1.EU.1.SwUpgrade.Status
#RU1
Query_Value_MU_1_Slot_1_EU_1_RU1                                 Device.DeviceInfo.MU.1.Slot.1.EU.1.RU.1.
Query_Value_MU_1_Slot_1_EU_1_RU_1_MaxTxPower                     Device.DeviceInfo.MU.1.Slot.1.EU.1.RU.1.MaxTxPower
Query_Value_MU_1_Slot_1_EU_1_RU_1_ModelName                      Device.DeviceInfo.MU.1.Slot.1.EU.1.RU.1.ModelName
Query_Value_MU_1_Slot_1_EU_1_RU_1_SwUpgrade_Stage                Device.DeviceInfo.MU.1.Slot.1.EU.1.RU.1.SwUpgrade.Stage
Query_Value_MU_1_Slot_1_EU_1_RU_1_SwUpgrade_Status               Device.DeviceInfo.MU.1.Slot.1.EU.1.RU.1.SwUpgrade.Status

# RF Channel
Query_Value_MU_1_Slot_1_EU_1_RU_1_RFChannel1                     Device.DeviceInfo.MU.1.Slot.1.EU.1.RU.1.RFChannel.1.
Query_Value_MU_1_Slot_1_EU_1_RU_1_RFChannel_1_NoisePwdBm         Device.DeviceInfo.MU.1.Slot.1.EU.1.RU.1.RFChannel.1.NoisePwdBm

## Ethernet
# Interface
Query_Value_Ethernet_Interface1                                   Device.Ethernet.Interface.1.
Query_Value_Ethernet_Interface_1_DuplexMode                       Device.Ethernet.Interface.1.DuplexMode
Query_Value_Ethernet_Interface_1_Name                             Device.Ethernet.Interface.1.Name
Query_Value_Ethernet_Interface_1_UserLabel                        Device.Ethernet.Interface.1.UserLabel
#Query_Value_Ethernet_Interface_1_VlanInterface                    Device.Ethernet.Interface.1.VlanInterface

# IPv4Address
Query_Value_Ethernet_Interface_1_IPv4Address1                     Device.Ethernet.Interface.1.IPv4Address.1.
Query_Value_Ethernet_Interface_1_IPv4Address_AddressingType       Device.Ethernet.Interface.1.IPv4Address.1.AddressingType
Query_Value_Ethernet_Interface_1_IPv4Address_SubnetMask           Device.Ethernet.Interface.1.IPv4Address.1.SubnetMask

# IPv6Address
Query_Value_Ethernet_Interface_1_IPv6Address1                     Device.Ethernet.Interface.1.IPv6Address.1.
Query_Value_Ethernet_Interface_1_IPv6Address_DefaultGateway       Device.Ethernet.Interface.1.IPv6Address.1.DefaultGateway
Query_Value_Ethernet_Interface_1_IPv6Address_Origin               Device.Ethernet.Interface.1.IPv6Address.1.Origin
Query_Value_Ethernet_Interface_1_IPv6Address_PrefixLength         Device.Ethernet.Interface.1.IPv6Address.1.PrefixLength

Query_Value_Ethernet_Interface_2_DuplexMode                       Device.Ethernet.Interface.2.DuplexMode
Query_Value_Ethernet_Interface_2_UserLabel                        Device.Ethernet.Interface.2.UserLabel
#Query_Value_Ethernet_Interface_2_VlanInterface                    Device.Ethernet.Interface.2.VlanInterface

# IPv4Address
Query_Value_Ethernet_Interface_2_IPv4Address_AddressingType       Device.Ethernet.Interface.2.IPv4Address.1.AddressingType
Query_Value_Ethernet_Interface_2_IPv4Address_SubnetMask           Device.Ethernet.Interface.2.IPv4Address.1.SubnetMask

# IPv6Address
Query_Value_Ethernet_Interface_2_IPv6Address_IPAddress            Device.Ethernet.Interface.2.IPv6Address.1.IPAddress
Query_Value_Ethernet_Interface_2_IPv6Address_Origin               Device.Ethernet.Interface.2.IPv6Address.1.Origin

# Interface
Query_Value_Ethernet_Interface5                                   Device.Ethernet.Interface.5.
Query_Value_Ethernet_Interface_5_MaxBitRate                       Device.Ethernet.Interface.5.MaxBitRate
Query_Value_Ethernet_Interface_5_PortLocation                     Device.Ethernet.Interface.5.PortLocation
Query_Value_Ethernet_Interface_5_SignTransMedia                   Device.Ethernet.Interface.5.SignTransMedia

#Query_Value_Ethernet_Interface_5_VlanInterface                    Device.Ethernet.Interface.5.VlanInterface

# IPv4Address
Query_Value_Ethernet_Interface_5_IPv4Address1                     Device.Ethernet.Interface.5.IPv4Address.1.
Query_Value_Ethernet_Interface_5_IPv4Address_AddressingType       Device.Ethernet.Interface.5.IPv4Address.1.AddressingType
Query_Value_Ethernet_Interface_5_IPv4Address_SubnetMask           Device.Ethernet.Interface.5.IPv4Address.1.SubnetMask

# IpRoute
Query_Value_Ethernet_IpRoute1                                     Device.Ethernet.IpRoute.1.
Query_Value_Ethernet_IpRoute_1_GatewayIpAddress                   Device.Ethernet.IpRoute.1.GatewayIpAddress
Query_Value_Ethernet_IpRoute_1_PrefixLength                       Device.Ethernet.IpRoute.1.PrefixLength

Query_Value_Ethernet_IpRoute2                                     Device.Ethernet.IpRoute.2.
Query_Value_Ethernet_IpRoute_2_DstIpNetwork                       Device.Ethernet.IpRoute.2.DstIpNetwork
Query_Value_Ethernet_IpRoute_2_IpVer                              Device.Ethernet.IpRoute.2.IpVer
Query_Value_Ethernet_IpRoute_2_PrefixLength                       Device.Ethernet.IpRoute.2.PrefixLength

Query_Value_Ethernet_IpRoute3                                     Device.Ethernet.IpRoute.3.
Query_Value_Ethernet_IpRoute_3_GatewayIpAddress                   Device.Ethernet.IpRoute.3.GatewayIpAddress
Query_Value_Ethernet_IpRoute_3_InterfaceName                      Device.Ethernet.IpRoute.3.InterfaceName

Query_Value_Ethernet_IpRoute4                                     Device.Ethernet.IpRoute.4.
Query_Value_Ethernet_IpRoute_4_DstIpNetwork                       Device.Ethernet.IpRoute.4.DstIpNetwork
Query_Value_Ethernet_IpRoute_4_InterfaceName                      Device.Ethernet.IpRoute.4.InterfaceName

Query_Value_Ethernet_IpRoute5                                     Device.Ethernet.IpRoute.5.
Query_Value_Ethernet_IpRoute_5_DstIpNetwork                       Device.Ethernet.IpRoute.5.DstIpNetwork
Query_Value_Ethernet_IpRoute_5_InterfaceName                      Device.Ethernet.IpRoute.5.InterfaceName

# # FAP
# GPS
Query_Value_gps                                                   Device.FAP.GPS.
Query_Value_gps_LockedLatitude                                    Device.FAP.GPS.LockedLatitude
Query_Value_gps_LockedLongitude                                   Device.FAP.GPS.LockedLongitude
Query_Value_gps_NumberOfSatellites                                Device.FAP.GPS.NumberOfSatellites

#MRMgmt
Query_Value_MRMgmt_Config_1                                       Device.FAP.MRMgmt.Config.1.
Query_Value_MRMgmt_Config_1_MRNCGIList                            Device.FAP.MRMgmt.Config.1.MRNCGIList
Query_Value_MRMgmt_Config_1_UserLabel                             Device.FAP.MRMgmt.Config.1.UserLabel

# PerfMgmt
Query_Value_PerfMgmt_Config1                                      Device.FAP.PerfMgmt.Config.1.
Query_Value_PerfMgmt_Config_1_Alias                               Device.FAP.PerfMgmt.Config.1.Alias
Query_Value_PerfMgmt_Config_1_ReplenishEnable                     Device.FAP.PerfMgmt.Config.1.ReplenishEnable
Query_Value_PerfMgmt_Config_1_Username                            Device.FAP.PerfMgmt.Config.1.Username

# SCMgmt
Query_Value_SCMgmt_Congig_1_CUPort                                               Device.FAP.SCMgmt.Config.1.CUPort
Query_Value_SCMgmt_Congig_1_SCSamplingBeginTime                                  Device.FAP.SCMgmt.Config.1.SCSamplingBeginTime
Query_Value_SCMgmt_Congig_1_UuDLInformationTransferEnable                        Device.FAP.SCMgmt.Config.1.UuDLInformationTransferEnable
Query_Value_SCMgmt_Congig_1_UuEnable                                             Device.FAP.SCMgmt.Config.1.UuEnable
Query_Value_SCMgmt_Congig_1_UuExtendAllEnable                                    Device.FAP.SCMgmt.Config.1.UuExtendAllEnable
Query_Value_SCMgmt_Congig_1_UuRRCReconfigurationCompleteEnable                   Device.FAP.SCMgmt.Config.1.UuRRCReconfigurationCompleteEnable
Query_Value_SCMgmt_Congig_1_UuSecurityModeCommandEnable                          Device.FAP.SCMgmt.Config.1.UuSecurityModeCommandEnable
Query_Value_SCMgmt_Congig_1_X2EN-DCCONFIGURATIONUPDATEEnable                     Device.FAP.SCMgmt.Config.1.X2EN-DCCONFIGURATIONUPDATEEnable
Query_Value_SCMgmt_Congig_1_X2SGNBADDITIONREQUESTEnable                          Device.FAP.SCMgmt.Config.1.X2SGNBADDITIONREQUESTEnable
Query_Value_SCMgmt_Congig_1_X2SGNBMODIFICATIONREQUIREDEnable                     Device.FAP.SCMgmt.Config.1.X2SGNBMODIFICATIONREQUIREDEnable
Query_Value_SCMgmt_Congig_1_XnCELLACTIVATIONFAILUREEnable                        Device.FAP.SCMgmt.Config.1.XnCELLACTIVATIONFAILUREEnable
Query_Value_SCMgmt_Congig_1_XnHANDOVERPREPARATIONFAILUREEnable                   Device.FAP.SCMgmt.Config.1.XnHANDOVERPREPARATIONFAILUREEnable
Query_Value_SCMgmt_Congig_1_XnRRCTRANSFEREnable                                  Device.FAP.SCMgmt.Config.1.XnRRCTRANSFEREnable
Query_Value_SCMgmt_Congig_1_XnS-NODEMODIFICATIONREQUESTEnable                    Device.FAP.SCMgmt.Config.1.XnS-NODEMODIFICATIONREQUESTEnable
Query_Value_SCMgmt_Congig_1_XnSNSTATUSTRANSFEREnable                             Device.FAP.SCMgmt.Config.1.XnSNSTATUSTRANSFEREnable
Query_Value_SCMgmt_Congig_1_XnXNSETUPRESPONSEEnable                              Device.FAP.SCMgmt.Config.1.XnXNSETUPRESPONSEEnable

# # FaultMgmt
Query_Value_FaultMgmt                                                   Device.FaultMgmt.                       50
Query_Value_FaultMgmt_CurrentAlarmNumberOfEntries                       Device.FaultMgmt.CurrentAlarmNumberOfEntries
Query_Value_FaultMgmt_MaxCurrentAlarmEntries                            Device.FaultMgmt.MaxCurrentAlarmEntries
#Query_Value_FaultMgmt_QueuedEvent                                       Device.FaultMgmt.QueuedEvent
Query_Value_FaultMgmt_SupportedAlarmNumberOfEntries                     Device.FaultMgmt.SupportedAlarmNumberOfEntries

# CurrentAlarm
#Query_Value_FaultMgmn_CurrentAlarm                                      Device.FaultMgmt.CurrentAlarm.
#Query_Value_FaultMgmn_CurrentAlarm_1_AdditionalInformation              Device.FaultMgmt.CurrentAlarm.1.AdditionalInformation
#Query_Value_FaultMgmn_CurrentAlarm_1_FaultLocation                      Device.FaultMgmt.CurrentAlarm.1.FaultLocation
#Query_Value_FaultMgmn_CurrentAlarm_1_OUI                                Device.FaultMgmt.CurrentAlarm.1.OUI
#Query_Value_FaultMgmn_CurrentAlarm_1_SpecificProblem                    Device.FaultMgmt.CurrentAlarm.1.SpecificProblem

# ExpeditedEvent
#Query_Value_FaultMgmn_ExpeditedEvent                                    Device.FaultMgmt.ExpeditedEvent.
Query_Value_FaultMgmn_ExpeditedEvent_1_AdditionalInformation            Device.FaultMgmt.ExpeditedEvent.1.AdditionalInformation
Query_Value_FaultMgmn_ExpeditedEvent_1_ManagedObjectInstance            Device.FaultMgmt.ExpeditedEvent.1.ManagedObjectInstance
Query_Value_FaultMgmn_ExpeditedEvent_1_ProbableCause                    Device.FaultMgmt.ExpeditedEvent.1.ProbableCause
Query_Value_FaultMgmn_ExpeditedEvent_1_SpecificProblem                  Device.FaultMgmt.ExpeditedEvent.1.SpecificProblem

Query_Value_FaultMgmn_HistoryEvent_1                                    Device.FaultMgmt.HistoryEvent.1.
Query_Value_FaultMgmn_HistoryEvent_1_AdditionalInformation              Device.FaultMgmt.HistoryEvent.1.AdditionalInformation
Query_Value_FaultMgmn_HistoryEvent_1_ManagedObjectInstance              Device.FaultMgmt.HistoryEvent.1.ManagedObjectInstance
Query_Value_FaultMgmn_HistoryEvent_1_SpecificProblem                    Device.FaultMgmt.HistoryEvent.1.SpecificProblem

#Query_Value_FaultMgmn_HistoryEvent_2                                    Device.FaultMgmt.HistoryEvent.2.
#Query_Value_FaultMgmn_HistoryEvent_2_AdditionalInformation              Device.FaultMgmt.HistoryEvent.2.AdditionalInformation
#Query_Value_FaultMgmn_HistoryEvent_2_ManagedObjectInstance              Device.FaultMgmt.HistoryEvent.2.ManagedObjectInstance
#Query_Value_FaultMgmn_HistoryEvent_2_SpecificProblem                    Device.FaultMgmt.HistoryEvent.2.SpecificProblem
#
#
#Query_Value_FaultMgmn_HistoryEvent_3                                    Device.FaultMgmt.HistoryEvent.3.
#Query_Value_FaultMgmn_HistoryEvent_3_AdditionalInformation              Device.FaultMgmt.HistoryEvent.3.AdditionalInformation
#Query_Value_FaultMgmn_HistoryEvent_3_EventType                          Device.FaultMgmt.HistoryEvent.3.EventType
#Query_Value_FaultMgmn_HistoryEvent_3_SpecificProblem                    Device.FaultMgmt.HistoryEvent.3.SpecificProblem

Query_Value_FaultMgmn_SupportedAlarm_1_EventType                        Device.FaultMgmt.SupportedAlarm.1.EventType
Query_Value_FaultMgmn_SupportedAlarm_1_ReportingMechanism               Device.FaultMgmt.SupportedAlarm.1.ReportingMechanism
Query_Value_FaultMgmn_SupportedAlarm_1_SpecificProblem                  Device.FaultMgmt.SupportedAlarm.1.SpecificProblem

#Query_Value_FaultMgmn_SupportedAlarm_2_ReportingMechanism               Device.FaultMgmt.SupportedAlarm.2.ReportingMechanism
#Query_Value_FaultMgmn_SupportedAlarm_2_SpecificProblem                  Device.FaultMgmt.SupportedAlarm.2.SpecificProblem
#
#Query_Value_FaultMgmn_SupportedAlarm_3_EventType                        Device.FaultMgmt.SupportedAlarm.3.EventType
#Query_Value_FaultMgmn_SupportedAlarm_3_PerceivedSeverity                Device.FaultMgmt.SupportedAlarm.3.PerceivedSeverity

# # LogMgmt
Query_Value_LogMgmt                                                     Device.LogMgmt.
Query_Value_LogMgmt_LogLevel                                            Device.LogMgmt.LogLevel
Query_Value_LogMgmt_Password                                            Device.LogMgmt.Password
Query_Value_LogMgmt_PeriodicUploadEnable                                Device.LogMgmt.PeriodicUploadEnable
Query_Value_LogMgmt_PeriodicUploadInterval                              Device.LogMgmt.PeriodicUploadInterval
Query_Value_LogMgmt_URL                                                 Device.LogMgmt.URL
Query_Value_LogMgmt_Username                                            Device.LogMgmt.Username

# # ManagementServer
Query_Value_ManagementServer                                            Device.ManagementServer.
Query_Value_ManagementServer_ConnectionRequestPassword                  Device.ManagementServer.ConnectionRequestPassword
Query_Value_ManagementServer_PeriodicInformInterval                     Device.ManagementServer.PeriodicInformInterval
Query_Value_ManagementServer_PeriodicInformTime                         Device.ManagementServer.PeriodicInformTime
Query_Value_ManagementServer_Username                                   Device.ManagementServer.Username


# Service
Query_Value_FAPService_1_Capabilities                                                Device.Services.FAPService.1.Capabilities.
Query_Value_FAPService_1_Capabilities_NR                                             Device.Services.FAPService.1.Capabilities.NR.
Query_Value_FAPService_1_Capabilities_NR_NNSFSupported                               Device.Services.FAPService.1.Capabilities.NR.NNSFSupported
Query_Value_FAPService_1_CellConfig_1_NR_CN_EmergencyAreaID                          Device.Services.FAPService.1.CellConfig.1.NR.CN.EmergencyAreaID

Query_Value_FAPService_1_CellConfig_1_NR_CN_PLMNList_1_CellReservedForOperatorUse    Device.Services.FAPService.1.CellConfig.1.NR.CN.PLMNList.1.CellReservedForOperatorUse
Query_Value_FAPService_1_CellConfig_1_NR_CN_TA_1_TAC                                 Device.Services.FAPService.1.CellConfig.1.NR.CN.TA.1.TAC

Query_Value_FAPService_1_CellConfig_1_Capabilities_MaxUEsServed                      Device.Services.FAPService.1.CellConfig.1.NR.Capabilities.MaxUEsServed
Query_Value_FAPService_1_CellConfig_1_Capabilities_UeInactiveTimer                   Device.Services.FAPService.1.CellConfig.1.NR.Capabilities.UeInactiveTimer

Query_Value_FAPService_1_CellConfig_1_RAN_MaxTxPower                                 Device.Services.FAPService.1.CellConfig.1.NR.RAN.MaxTxPower
Query_Value_FAPService_1_CellConfig_1_RAN_UserLabel                                  Device.Services.FAPService.1.CellConfig.1.NR.RAN.UserLabel

Query_Value_FAPService_1_CellConfig_1_RAN_CellEnable_AdminState                      Device.Services.FAPService.1.CellConfig.1.NR.RAN.CellEnable.AdminState
Query_Value_FAPService_1_CellConfig_1_RAN_CipheringAlgorithm_Nea3Enable              Device.Services.FAPService.1.CellConfig.1.NR.RAN.CipheringAlgorithm.Nea3Enable

Query_Value_FAPService_1_CellConfig_1_RAN_Common_cellType                            Device.Services.FAPService.1.CellConfig.1.NR.RAN.Common.cellType

Query_Value_FAPService_1_CellConfig_1_RAN_Drx_1_DrxAlgoSwitch                        Device.Services.FAPService.1.CellConfig.1.NR.RAN.Drx.1.DrxAlgoSwitch
Query_Value_FAPService_1_CellConfig_1_RAN_Drx_1_DrxInactivityTimer                   Device.Services.FAPService.1.CellConfig.1.NR.RAN.Drx.1.DrxInactivityTimer
Query_Value_FAPService_1_CellConfig_1_RAN_Drx_1_QCI                                  Device.Services.FAPService.1.CellConfig.1.NR.RAN.Drx.1.QCI

Query_Value_FAPService_1_CellConfig_1_RAN_EnergySaveParam_EnergySavingDelayTime      Device.Services.FAPService.1.CellConfig.1.NR.RAN.EnergySaveParam.EnergySavingDelayTime
Query_Value_FAPService_1_CellConfig_1_RAN_EnergySaveParam_EnergySavingType           Device.Services.FAPService.1.CellConfig.1.NR.RAN.EnergySaveParam.EnergySavingType
Query_Value_FAPService_1_CellConfig_1_RAN_EnergySaveParam_RRCLowThreshold            Device.Services.FAPService.1.CellConfig.1.NR.RAN.EnergySaveParam.RRCLowThreshold

Query_Value_FAPService_1_CellConfig_1_RAN_IntegrityProtAlgorithm_Nia0Enable          Device.Services.FAPService.1.CellConfig.1.NR.RAN.IntegrityProtAlgorithm.Nia0Enable
Query_Value_FAPService_1_CellConfig_1_RAN_IntegrityProtAlgorithm_Nia3Enable          Device.Services.FAPService.1.CellConfig.1.NR.RAN.IntegrityProtAlgorithm.Nia3Enable

Query_Value_FAPService_1_CellConfig_1_RAN_Mobility_ConnMode_IRAT_B1MeasureCtrl_1_B1ThresholdEUTRARsrp    Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.IRAT.B1MeasureCtrl.1.B1ThresholdEUTRARsrp
Query_Value_FAPService_1_CellConfig_1_RAN_Mobility_ConnMode_IRAT_B1MeasureCtrl_1_MeasurePurpose          Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.IRAT.B1MeasureCtrl.1.MeasurePurpose
Query_Value_FAPService_1_CellConfig_1_RAN_Mobility_ConnMode_IRAT_B1MeasureCtrl_1_TimeToTrigger           Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.IRAT.B1MeasureCtrl.1.TimeToTrigger

Query_Value_FAPService_1_CellConfig_1_RAN_Mobility_ConnMode_IRAT_B1MeasureCtrl_2_B1ThresholdEUTRARsrp    Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.IRAT.B1MeasureCtrl.2.B1ThresholdEUTRARsrp
Query_Value_FAPService_1_CellConfig_1_RAN_Mobility_ConnMode_IRAT_B1MeasureCtrl_2_MaxReportCells          Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.IRAT.B1MeasureCtrl.2.MaxReportCells
Query_Value_FAPService_1_CellConfig_1_RAN_Mobility_ConnMode_IRAT_B1MeasureCtrl_2_TimeToTrigger           Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.IRAT.B1MeasureCtrl.2.TimeToTrigger

Query_Value_FAPService_1_CellConfig_1_RAN_PCCHConfig                                                     Device.Services.FAPService.1.CellConfig.1.NR.RAN.PCCHConfig.DefaultPagingCycle
Query_Value_FAPService_1_CellConfig_1_RAN_PagingFrameOffset                                              Device.Services.FAPService.1.CellConfig.1.NR.RAN.PCCHConfig.PagingFrameOffset

Query_Value_FAPService_1_CellConfig_1_RAN_PDCP_1_PdcpSnSizeUL                                            Device.Services.FAPService.1.CellConfig.1.NR.RAN.PDCP.1.PdcpSnSizeUL
Query_Value_FAPService_1_CellConfig_1_RAN_PDCP_1_QCI                                                     Device.Services.FAPService.1.CellConfig.1.NR.RAN.PDCP.1.QCI

Query_Value_FAPService_1_CellConfig_1_RAN_PDCP_2_DiscardTimer                                            Device.Services.FAPService.1.CellConfig.1.NR.RAN.PDCP.2.DiscardTimer
Query_Value_FAPService_1_CellConfig_1_RAN_PDCP_2_PdcpSnSizeDL                                            Device.Services.FAPService.1.CellConfig.1.NR.RAN.PDCP.2.PdcpSnSizeDL

Query_Value_FAPService_1_CellConfig_1_RAN_PDCP_4_PdcpSnSizeUL                                            Device.Services.FAPService.1.CellConfig.1.NR.RAN.PDCP.4.PdcpSnSizeUL
Query_Value_FAPService_1_CellConfig_1_RAN_PDCP_4_QCI                                                     Device.Services.FAPService.1.CellConfig.1.NR.RAN.PDCP.4.QCI


Query_Value_FAPService_1_CellConfig_1_NR_RAN_PHY_DmrsTypeAPosition                                              Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.DmrsTypeAPosition
Query_Value_FAPService_1_CellConfig_1_NR_RAN_PHY_SubCarrierSpacingCommon                                        Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.SubCarrierSpacingCommon
Query_Value_FAPService_1_CellConfig_1_NR_RAN_PHY_TimeAlignmentTimerCommon                                       Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.TimeAlignmentTimerCommon

Query_Value_FAPService_1_CellConfig_1_NR_RAN_PHY_Antenna_NumOfRxAntenna                                         Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.Antenna.NumOfRxAntenna
Query_Value_FAPService_1_CellConfig_1_NR_RAN_PHY_Antenna_NumOfTxAntenna                                         Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.Antenna.NumOfTxAntenna

Query_Value_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_Bandwidth                                          Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.Bandwidth
Query_Value_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDCCH_CommonControlResourceSet_CceRegMappingType_RegBundleSize      Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDCCH.CommonControlResourceSet.CceRegMappingType.RegBundleSize
Query_Value_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDCCH_CommonControlResourceSet_PrecoderGranularity                  Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDCCH.CommonControlResourceSet.PrecoderGranularity

Query_Value_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDCCH_CommonSearchSpaceList_2_ControlResourceSetId                 Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDCCH.CommonSearchSpaceList.2.ControlResourceSetId
Query_Value_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDCCH_CommonSearchSpaceList_2_SearchSpaceId                        Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDCCH.CommonSearchSpaceList.2.SearchSpaceId
Query_Value_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDCCH_CommonSearchSpaceList_2_nrofCandidates_AggregationLevel8     Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDCCH.CommonSearchSpaceList.2.nrofCandidates.AggregationLevel8

Query_Value_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDCCH_PDCCHConfigCommon_ControlResourceSetZero                     Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDCCH.PDCCHConfigCommon.ControlResourceSetZero
Query_Value_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDCCH_PDCCHConfigCommon_SearchSpaceZero                            Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDCCH.PDCCHConfigCommon.SearchSpaceZero

Query_Value_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDSCH_DlAdditionalDmrsPos                                          Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDSCH.DlAdditionalDmrsPos
Query_Value_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDSCH_DlDmrsMaxLength                                              Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDSCH.DlDmrsMaxLength

Query_Value_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDSCH_PDSCHTimeDomainResourceAllocationList_1_k0                   Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDSCH.PDSCHTimeDomainResourceAllocationList.1.K0
Query_Value_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDSCH_PDSCHTimeDomainResourceAllocationList_2_StartSymbolAndLength    Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDSCH.PDSCHTimeDomainResourceAllocationList.2.StartSymbolAndLength

Query_Value_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_Bandwidth                                                          Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.Bandwidth
Query_Value_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_SrsPowerControlAdjustmentStates                                    Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.SrsPowerControlAdjustmentStates
Query_Value_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUCCH_PucchRBNum                                                   Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUCCH.PucchRBNum

Query_Value_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUCCHConfigCommon_HoppingId                                        Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUCCHConfigCommon.HoppingId
Query_Value_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUCCHConfigCommon_PucchResourceCommon                              Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUCCHConfigCommon.PucchResourceCommon

Query_Value_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUCCHPowerControl_DeltaFPUCCHf0                                    Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUCCHPowerControl.DeltaFPUCCHf0
Query_Value_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUCCHPowerControl_DeltaFPUCCHf3                                    Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUCCHPowerControl.DeltaFPUCCHf3
Query_Value_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUCCHPowerControl_PucchPcSwitch                                    Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUCCHPowerControl.PucchPcSwitch

Query_Value_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUSCH_UlAdditionalDmrsPos                                          Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUSCH.UlAdditionalDmrsPos
Query_Value_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUSCH_UlTimeAlignmentTimer                                         Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUSCH.UlTimeAlignmentTimer

Query_Value_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUSCHConfigCommon_P0NominalWithGrant                               Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUSCHConfigCommon.P0NominalWithGrant

Query_Value_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUSCHPowerControl_DeltaMCS                                         Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUSCHPowerControl.DeltaMCS
Query_Value_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUSCHPowerControl_TwoPUSCHPCAdjustmentStates                       Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUSCHPowerControl.TwoPUSCHPCAdjustmentStates

Query_Value_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUSCHTimeDomainAllocationList_1_K2                                 Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUSCHTimeDomainAllocationList.1.K2
Query_Value_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUSCHTimeDomainAllocationList_1_StartSymbolAndLength               Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUSCHTimeDomainAllocationList.1.StartSymbolAndLength

Query_Value_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUSCHTimeDomainAllocationList_2_StartSymbolAndLength               Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUSCHTimeDomainAllocationList.2.StartSymbolAndLength

Query_Value_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_RACHConfigCommon_CBPreamblesPerSSB                                 Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.RACHConfigCommon.CBPreamblesPerSSB
Query_Value_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_RACHConfigCommon_RestrictedSetConfig                               Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.RACHConfigCommon.RestrictedSetConfig
Query_Value_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_RACHConfigCommon_RsrpThresholdSSB                                  Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.RACHConfigCommon.RsrpThresholdSSB
Query_Value_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_RACHConfigCommon_TotalNumberOfRAPreambles                          Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.RACHConfigCommon.TotalNumberOfRAPreambles

Query_Value_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_RACHConfigGeneric_Msg1FDM                                          Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.RACHConfigGeneric.Msg1FDM
Query_Value_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_RACHConfigGeneric_ZeroCorrelationZoneConfig                        Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.RACHConfigGeneric.ZeroCorrelationZoneConfig

Query_Value_FAPService_1_CellConfig_1_NR_RAN_PHY_FrequencyInfoDLSIB_MultiFrequencyBandListNRSIB_1_FreqBandIndicatorNR           Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.FrequencyInfoDLSIB.MultiFrequencyBandListNRSIB.1.FreqBandIndicatorNR
Query_Value_FAPService_1_CellConfig_1_NR_RAN_PHY_PUSCH_PuschTpcAccumulation                                                     Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.PUSCH.PuschTpcAccumulation

Query_Value_FAPService_1_CellConfig_1_NR_RAN_PHY_SSB_SsbPeriodicityServingCell                                                  Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.SSB.SsbPeriodicityServingCell
Query_Value_FAPService_1_CellConfig_1_NR_RAN_PHY_SSB_SsbSubcarrierOffset                                                        Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.SSB.SsbSubcarrierOffset
Query_Value_FAPService_1_CellConfig_1_NR_RAN_PHY_SSB_SsbPositionsInBurst_InOneGroup                                             Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.SSB.SsbPositionsInBurst.InOneGroup

Query_Value_FAPService_1_CellConfig_1_NR_RAN_PHY_TddULDLConfigurationCommon_ReferenceSubcarrierSpacing                          Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.TddULDLConfigurationCommon.ReferenceSubcarrierSpacing
Query_Value_FAPService_1_CellConfig_1_NR_RAN_PHY_TddULDLConfigurationCommon_pattern1_DlULTransmissionPeriodicity                Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.TddULDLConfigurationCommon.pattern1.DlULTransmissionPeriodicity
Query_Value_FAPService_1_CellConfig_1_NR_RAN_PHY_TddULDLConfigurationCommon_pattern2_NrofUplinkSymbols                          Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.TddULDLConfigurationCommon.pattern2.NrofUplinkSymbols

Query_Value_FAPService_1_CellConfig_1_NR_RAN_RF_DLBandwidth                                                                     Device.Services.FAPService.1.CellConfig.1.NR.RAN.RF.DLBandwidth
Query_Value_FAPService_1_CellConfig_1_NR_RAN_RF_PSCHPowerOffset                                                                 Device.Services.FAPService.1.CellConfig.1.NR.RAN.RF.PSCHPowerOffset
Query_Value_FAPService_1_CellConfig_1_NR_RAN_RF_gNBDUId                                                                         Device.Services.FAPService.1.CellConfig.1.NR.RAN.RF.gNBDUId

Query_Value_FAPService_1_CellConfig_1_NR_RAN_RLC_1_DlRlcSnSize                                                                  Device.Services.FAPService.1.CellConfig.1.NR.RAN.RLC.1.DlRlcSnSize
Query_Value_FAPService_1_CellConfig_1_NR_RAN_RLC_2_QCI                                                                          Device.Services.FAPService.1.CellConfig.1.NR.RAN.RLC.2.QCI
uery_Value_FAPService_1_CellConfig_1_NR_RAN_RLC_3_RlcMode                                                                      Device.Services.FAPService.1.CellConfig.1.NR.RAN.RLC.3.RlcMode
Query_Value_FAPService_1_CellConfig_1_NR_RAN_RLC_3_UlRlcSnSize                                                                  Device.Services.FAPService.1.CellConfig.1.NR.RAN.RLC.3.UlRlcSnSize

Query_Value_FAPService_1_CellConfig_1_NR_RAN_RRCTimers_N310                                                                     Device.Services.FAPService.1.CellConfig.1.NR.RAN.RRCTimers.N310
Query_Value_FAPService_1_CellConfig_1_NR_RAN_RRCTimers_N311                                                                     Device.Services.FAPService.1.CellConfig.1.NR.RAN.RRCTimers.N311
Query_Value_FAPService_1_CellConfig_1_NR_RAN_RRCTimers_T300                                                                     Device.Services.FAPService.1.CellConfig.1.NR.RAN.RRCTimers.T300
Query_Value_FAPService_1_CellConfig_1_NR_RAN_RRCTimers_T301                                                                     Device.Services.FAPService.1.CellConfig.1.NR.RAN.RRCTimers.T301
Query_Value_FAPService_1_CellConfig_1_NR_RAN_RRCTimers_T302                                                                     Device.Services.FAPService.1.CellConfig.1.NR.RAN.RRCTimers.T302
Query_Value_FAPService_1_CellConfig_1_NR_RAN_RRCTimers_T304                                                                     Device.Services.FAPService.1.CellConfig.1.NR.RAN.RRCTimers.T304
Query_Value_FAPService_1_CellConfig_1_NR_RAN_RRCTimers_T310                                                                     Device.Services.FAPService.1.CellConfig.1.NR.RAN.RRCTimers.T310
Query_Value_FAPService_1_CellConfig_1_NR_RAN_RRCTimers_T311                                                                     Device.Services.FAPService.1.CellConfig.1.NR.RAN.RRCTimers.T311
Query_Value_FAPService_1_CellConfig_1_NR_RAN_RRCTimers_T319                                                                     Device.Services.FAPService.1.CellConfig.1.NR.RAN.RRCTimers.T319
Query_Value_FAPService_1_CellConfig_1_NR_RAN_RRCTimers_T320                                                                     Device.Services.FAPService.1.CellConfig.1.NR.RAN.RRCTimers.T320
Query_Value_FAPService_1_CellConfig_1_NR_RAN_RRCTimers_T380                                                                     Device.Services.FAPService.1.CellConfig.1.NR.RAN.RRCTimers.T380

#Query_Value_FAPService_1_CellConfig_1_NR_RAN_SysInfoCtrlParam_IdleModeRATMobile                                                 Device.Services.FAPService.1.CellConfig.1.NR.RAN.SysInfoCtrlParam.IdleModeRATMobile.
Query_Value_FAPService_1_CellConfig_1_NR_RAN_SysInfoCtrlParam_MultiBandInfoListSIB1                                             Device.Services.FAPService.1.CellConfig.1.NR.RAN.SysInfoCtrlParam.MultiBandInfoListSIB1

Query_Value_FAPService_1_CellConfig_1_NR_VoNR_PdcpInitParam_1_RohcEn                                                            Device.Services.FAPService.1.CellConfig.1.NR.VoNR.PdcpInitParam.1.RohcEn
Query_Value_FAPService_1_CellConfig_1_NR_VoNR_VoNRSwitch                                                                        Device.Services.FAPService.1.CellConfig.1.NR.VoNR.VoNRSwitch
Query_Value_FAPService_1_CellConfig_1_NR_VoNR_VoSupport                                                                         Device.Services.FAPService.1.CellConfig.1.NR.VoNR.VoSupport

Query_Value_FAPService_1_FAPControl_LocalBreakout_Enable                                                                        Device.Services.FAPService.1.FAPControl.LocalBreakout.Enable
Query_Value_FAPService_1_FAPControl_LocalBreakout_IpRoute_RuleList_1_TargetPrefixLength                                         Device.Services.FAPService.1.FAPControl.LocalBreakout.IpRules.RuleList.1.TargetPrefixLength

Query_Value_FAPService_1_FAPControl_LocalBreakout_NssaiRules_Enable                                                             Device.Services.FAPService.1.FAPControl.LocalBreakout.NssaiRules.Enable
Query_Value_FAPService_1_FAPControl_LocalBreakout_PlmnRules_RuleList_1_PLMNID                                                   Device.Services.FAPService.1.FAPControl.LocalBreakout.PlmnRules.RuleList.1.PLMNID

Query_Value_FAPService_1_FAPControl_LocalBreakout_TrafficRules_RuleList_1_CycleFrom                                             Device.Services.FAPService.1.FAPControl.LocalBreakout.TrafficRules.RuleList.1.CycleFrom
Query_Value_FAPService_1_FAPControl_LocalBreakout_TrafficRules_RuleList_1_ULRateLimit                                           Device.Services.FAPService.1.FAPControl.LocalBreakout.TrafficRules.RuleList.1.ULRateLimit

Query_Value_FAPService_1_FAPControl_LocalBreakout_TrafficStatistics_Dns_1_DomainName                                            Device.Services.FAPService.1.FAPControl.LocalBreakout.TrafficStatistics.Dns.1.DomainName
Query_Value_FAPService_1_FAPControl_LocalBreakout_TrafficStatistics_Dns_1_DomainIpList_1_DomainIp                               Device.Services.FAPService.1.FAPControl.LocalBreakout.TrafficStatistics.Dns.1.DomainIpList.1.DomainIp

Query_Value_FAPService_1_FAPControl_NR_AMFPoolConfigParam_1_AmfIP1                                                              Device.Services.FAPService.1.FAPControl.NR.AMFPoolConfigParam.1.AmfIP1
Query_Value_FAPService_1_FAPControl_NR_AMFPoolConfigParam_1_GUAMI_1_AmfSetID                                                    Device.Services.FAPService.1.FAPControl.NR.AMFPoolConfigParam.1.GUAMI.1.AmfSetID

Query_Value_FAPService_1_FAPControl_SelfConfig_Startup_FailureCause                                                             Device.Services.FAPService.1.FAPControl.SelfConfig.Startup.FailureCause
Query_Value_FAPService_1_FAPControl_SelfConfig_Startup_Status                                                                   Device.Services.FAPService.1.FAPControl.SelfConfig.Startup.Status

Query_Value_FAPService_1_Transport_SCTP_Enable                                                                                  Device.Services.FAPService.1.Transport.SCTP.Enable
Query_Value_FAPService_1_Transport_SCTP_MaxPathRetransmits                                                                      Device.Services.FAPService.1.Transport.SCTP.MaxPathRetransmits
Query_Value_FAPService_1_Transport_SCTP_ValCookieLife                                                                           Device.Services.FAPService.1.Transport.SCTP.ValCookieLife

# # SoftwareCtrl
Query_Value_SoftwareCtrl                                                     Device.SoftwareCtrl.
Query_Value_SoftwareCtrl_ActivateEnable                                      Device.SoftwareCtrl.ActivateEnable
Query_Value_SoftwareCtrl_SystemCurrentVersion                                Device.SoftwareCtrl.SystemCurrentVersion

# Time
Query_Value_Time_CurrentLocalTime                                       Device.Time.CurrentLocalTime
Query_Value_Time_Enable                                                 Device.Time.Enable
Query_Value_Time_LocalTimeZoneName                                      Device.Time.LocalTimeZoneName
Query_Value_Time_NTPServer1                                             Device.Time.NTPServer1
Query_Value_Time_NTPServer5                                             Device.Time.NTPServer5

