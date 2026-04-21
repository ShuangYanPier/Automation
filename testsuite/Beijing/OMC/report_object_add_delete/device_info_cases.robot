*** Settings ***
Documentation
...  Case name: e -> DeviceInfo
...  Author: chuj@certusnet.com.cn
...  *How To execute test case:*
...  - cd d:/robot5g
...  debug the logical OK or Not
...  robot -t test_tl_info --dryrun --variable CONFIGURATION:testsuite.config.bj_10 -b log -d d:/results testsuite/Beijing/OMC
...  Run the case command:
...  robot -i test_tl_info --variable CONFIGURATION:testsuite.config.bj_10 -b log -L TRACE -d d:/results testsuite/Beijing/OMC
...  robot -t Value_Change_MU_1_Slots -L TRACE --variable CONFIGURATION:testsuite.config.bj_10 -d d:/results testsuite/Beijing/OMC
...  robot -t OMC -L TRACE --variable CONFIGURATION:testsuite.config.bj_10 -d d:/results testsuite/Beijing/OMC/report_object_add_delete
...  robot -t report_object_add_del_Device_DeviceInfo_MUSlot --variable CONFIGURATION:testsuite.config.bj_10 -d d:/results testsuite/Beijing/OMC/report_object_add_delete/device_info_cases.robot


Resource          ./case_keyword.robot

Force Tags          BJ    OMC    DeviceInfo

Suite Setup         Run keywords     Suite Setup
...                 AND              OMC Login    ${True}
...                 AND              OMC Open Parameter Query
...                 AND              OMC Select TestLine for Parameter Query
...                 AND              Create BBU Server Ssh Connection
Test Setup          Run Keywords     TestCase Setup
Test Teardown       Run keywords     TestCase Teardown
Suite Teardown      Run keywords     Suite Teardown
...                 AND              OMC Close Browser

Test Template        object_Change


*** Variables ***
${wireshark_name_add}       wireshark_omc_add
${wireshark_name_del}       wireshark_omc_del
${wireshark_filter}     "http and xml"

*** Test Cases ***
report_object_add_del_Device_DeviceInfo_MUSlot		Device.DeviceInfo.MU.1.Slot.
...			                                        flexoran-5gnr device-manager slot
...			                                        59    # max 59
report_object_add_del_Device_DeviceInfo_MUSlotEU		Device.DeviceInfo.MU.1.Slot.1.EU.
...			                                            flexoran-5gnr device-manager slot 0 oran-device-topology o-eu-topology
...			                                            99
report_object_add_del_Device_DeviceInfo_MUSlotEURU		Device.DeviceInfo.MU.1.Slot.1.EU.1.RU.
...			                                            flexoran-5gnr device-manager slot 0 oran-device-topology o-eu-topology 0 o-ru-topology
...			                                            99
report_object_add_del_Device_FaultMgmt_SupportedAlarm		Device.FaultMgmt.SupportedAlarm.
...				                                            flexoran-5gnr alarm-manager SupportedAlarms alarms
...				                                            101
#report_object_add_del_Device_FaultMgmt_CurrentAlarm		Device.FaultMgmt.CurrentAlarm.{i}.
#...				                                         flexoran-5gnr mr-manager mr-mgmt mr-mgmt-instance
#...				                                         1
#report_object_add_del_Device_FaultMgmt_HistoryEvent		Device.FaultMgmt.HistoryEvent.{i}.
#...
#...
#report_object_add_del_Device_FaultMgmt_ExpeditedEvent		Device.FaultMgmt.ExpeditedEvent.{i}.
#...
#...
#report_object_add_del_Device_FaultMgmt_QueuedEvent		Device.FaultMgmt.QueuedEvent.{i}
#...
#...
report_object_add_del_Device_FAP_MRMgmt_Config    Device.FAP.MRMgmt.Config.
...				                                  flexoran-5gnr mr-manager mr-mgmt mr-mgmt-instance
...				                                  99
report_object_add_del_Device_FAP_PerfMgmt_Config		     Device.FAP.PerfMgmt.Config.
...				                                             flexoran-5gnr pm-manager pm-mgmt pm-mgmt-instance
...				                                              99
#confd下没有该节点
#report_object_add_del_Device_Services_FAPService_1_		Device.Services.FAPService.1.
#...
#...
report_object_add_del_Device_Services_FAPService_1_FAPControl_NR_AMFPoolConfigParam		   Device.Services.FAPService.1.FAPControl.NR.AMFPoolConfigParam.
...				                                                                           CU ITFAPUP NGITF
...				                                                                           35    # max=35
#xpath空
#report_object_add_del_Device_Services_FAPService_1_FAPControl_NR_AMFPoolConfigParamGUAMI		Device.Services.FAPService.1.FAPControl.NR.AMFPoolConfigParam.{i}.GUAMI.
#...
#...
report_object_add_del_Device_Services_FAPService_1_FAPControl_NR_XnIpAddrMapInfo		Device.Services.FAPService.1.FAPControl.NR.XnIpAddrMapInfo.
...			                                                                            CU ITFAPUP XNITF
...			                                                                            59    # max=59
#breakout不支持
#report_object_add_del_Device_Services_FAPService_1_FAPControl_LocalBreakout_IpRules_RuleList		Device.Services.FAPService.1.FAPControl.LocalBreakout.IpRules.RuleList.{i}.
#...
#...
#report_object_add_del_Device_Services_FAPService_1_FAPControl_LocalBreakout_DnsRules_RuleList		Device.Services.FAPService.1.FAPControl.LocalBreakout.DnsRules.RuleList.{i}.
#...
#...
#report_object_add_del_Device_Services_FAPService_1_FAPControl_LocalBreakout_DnsRules_RuleListDomainIpList		Device.Services.FAPService.1.FAPControl.LocalBreakout.DnsRules.RuleList.{i}.DomainIpList.{i}.
#...
#...
#report_object_add_del_Device_Services_FAPService_1_FAPControl_LocalBreakout_PlmnRules_RuleList		Device.Services.FAPService.1.FAPControl.LocalBreakout.PlmnRules.RuleList.{i}.
#...
#...
#report_object_add_del_Device_Services_FAPService_1_FAPControl_LocalBreakout_NssaiRules_RuleList		Device.Services.FAPService.1.FAPControl.LocalBreakout.NssaiRules.RuleList.{i}.
#...
#...
#report_object_add_del_Device_Services_FAPService_1_FAPControl_LocalBreakout_TrafficRules_RuleList		Device.Services.FAPService.1.FAPControl.LocalBreakout.TrafficRules.RuleList.{i}.
#...
#...
#report_object_add_del_Device_Services_FAPService_1_FAPControl_LocalBreakout_TrafficStatistics_IP		Device.Services.FAPService.1.FAPControl.LocalBreakout.TrafficStatistics.IP.{i}.
#...
#...
#report_object_add_del_Device_Services_FAPService_1_FAPControl_LocalBreakout_TrafficStatistics_Dns		Device.Services.FAPService.1.FAPControl.LocalBreakout.TrafficStatistics.Dns.{i}.
#...
#...
#report_object_add_del_Device_Services_FAPService_1_FAPControl_LocalBreakout_TrafficStatistics_Plmn		Device.Services.FAPService.1.FAPControl.LocalBreakout.TrafficStatistics.Plmn.{i}.
#...
#...
#report_object_add_del_Device_Services_FAPService_1_FAPControl_LocalBreakout_TrafficStatistics_Nssai		Device.Services.FAPService.1.FAPControl.LocalBreakout.TrafficStatistics.Nssai.{i}.
#...
#...
#report_object_add_del_Device_Services_FAPService_1_CellConfig		Device.Services.FAPService.1.CellConfig.
#...			                                                        CU CELLCFG CELL
#...			                                                        2
#修改完不上报103 add
#report_object_add_del_Device_Services_FAPService_1_CellConfigNR_VoNR_PdcpInitParam		Device.Services.FAPService.1.CellConfig.1.NR.VoNR.PdcpInitParam.
#...			                                                                            CU CELLCFG CELL 0 VONR 0 PDCPINITPARAM
#...			                                                                             2
#xpath查不到这个节点NGC,SharedCell_EquipList
#report_object_add_del_Device_Services_FAPService_1_CellConfigNR_NGC_TA		Device.Services.FAPService.1.CellConfig.1.NR.NGC.TA.{i}.
#...
#...
#report_object_add_del_Device_Services_FAPService_1_CellConfigNR_NGC_TAPLMNList		Device.Services.FAPService.1.CellConfig.1.NR.NGC.TA.{i}.PLMNList.{i}.
#...
#...
#report_object_add_del_Device_Services_FAPService_1_CellConfigNR_NGC_TAPLMNList_SliceList		Device.Services.FAPService.1.CellConfig.1.NR.NGC.TA.{i}.PLMNList.{i}.SliceList.{i}.
#...
#...
#report_object_add_del_Device_Services_FAPService_1_CellConfigNR_RAN_SharedCell_EquipList		Device.Services.FAPService.1.CellConfig.1.NR.RAN.SharedCell.EquipList.{i}.
#...
#...
#report_object_add_del_Device_Services_FAPService_1_CellConfigNR_RAN_PHY_FrequencyInfoDLSIB_MultiFrequencyBandListNRSIB		Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.FrequencyInfoDLSIB.MultiFrequencyBandListNRSIB.
#...			                                                                                                                 DU CELLCFG CELL 0
#...			                                                                                                                 1
report_object_add_del_Device_Services_FAPService_1_CellConfigNR_RAN_PHY_FrequencyInfoDLSIB_ScsSpecificCarrierList		Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.FrequencyInfoDLSIB.ScsSpecificCarrierList.
...			                                                                                                            DU CELLCFG CELL 0 CELLDLSCS
...			                                                                                                            4     # max=4
report_object_add_del_Device_Services_FAPService_1_CellConfigNR_RAN_PHY_BWP_BWPDL		Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.
...			                                                                            DU CELLCFG CELL 0 CELLDLBWP
...			                                                                            4    # max=4
report_object_add_del_Device_Services_FAPService_1_CellConfigNR_RAN_PHY_BWP_BWPUL		Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.
...			                                                                            DU CELLCFG CELL 0 CELLULBWP
...			                                                                            4    # max=4
report_object_add_del_Device_Services_FAPService_1_CellConfigNR_RAN_PHY_BWP_BWPULPUSCHTimeDomainAllocationList		Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUSCHTimeDomainAllocationList.
...			                                                                                                        DU CELLCFG CELL 0 CELLULBWP 0 PUSCHTIMEDOMAINCFG
...			                                                                                                        15    # max=15
report_object_add_del_Device_Services_FAPService_1_CellConfigNR_RAN_PHY_BWP_BWPDLPDCCH_CommonSearchSpaceList		Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDCCH.CommonSearchSpaceList.
...			                                                                                                        DU CELLCFG CELL 0 CELLDLBWP 0 PDCCHCMNSSCFG
...			                                                                                                        39    # max=39
report_object_add_del_Device_Services_FAPService_1_CellConfigNR_RAN_PHY_BWP_BWPDLPDSCH_PDSCHTimeDomainResourceAllocationList		Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDSCH.PDSCHTimeDomainResourceAllocationList.
...			                                                                                                                         DU CELLCFG CELL 0 CELLDLBWP 0 PDSCHTIMEDOMAINCFG
...			                                                                                                                         15    # max=16
report_object_add_del_Device_Services_FAPService_1_CellConfigNR_RAN_NeighborList_NRCell		Device.Services.FAPService.1.CellConfig.1.NR.RAN.NeighborList.NRCell.
...			                                                                                CU CELLCFG CELL 0 NEIGHBORCELL
...			                                                                                99
report_object_add_del_Device_Services_FAPService_1_CellConfigNR_RAN_NeighborList_LTECell		Device.Services.FAPService.1.CellConfig.1.NR.RAN.NeighborList.LTECell.
...			                                                                                     CU CELLCFG CELL 0 EUTRANEIGHBORCELL
...			                                                                                     99
report_object_add_del_Device_Services_FAPService_1_CellConfigNR_RAN_Mobility_ConnMode_NR_A1MeasureCtrl		Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.NR.A1MeasureCtrl.
...			                                                                                                CU CELLCFG CELL 0 A1MEASURECFG
...			                                                                                                19     # max = 19
report_object_add_del_Device_Services_FAPService_1_CellConfigNR_RAN_Mobility_ConnMode_NR_A2MeasureCtrl		Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.NR.A2MeasureCtrl.
...			                                                                                                CU CELLCFG CELL 0 A2MEASURECFG
...			                                                                                                19    # max=19
report_object_add_del_Device_Services_FAPService_1_CellConfigNR_RAN_Mobility_ConnMode_NR_A3MeasureCtrl		Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.NR.A3MeasureCtrl.
...			                                                                                                CU CELLCFG CELL 0 A3MEASURECFG
...			                                                                                                19    # max=19
report_object_add_del_Device_Services_FAPService_1_CellConfigNR_RAN_Mobility_ConnMode_NR_A4MeasureCtrl		Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.NR.A4MeasureCtrl.
...			                                                                                                CU CELLCFG CELL 0 A4MEASURECFG
...			                                                                                                19    # max=19
report_object_add_del_Device_Services_FAPService_1_CellConfigNR_RAN_Mobility_ConnMode_NR_A5MeasureCtrl		Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.NR.A5MeasureCtrl.
...			                                                                                                CU CELLCFG CELL 0 A5MEASURECFG
...			                                                                                                19    # max=19
report_object_add_del_Device_Services_FAPService_1_CellConfigNR_RAN_Mobility_ConnMode_IRAT_B1MeasureCtrl		Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.IRAT.B1MeasureCtrl.
...			                                                                                                    CU CELLCFG CELL 0 B1MEASURECFG
...			                                                                                                    19    # max=19
report_object_add_del_Device_Services_FAPService_1_CellConfigNR_RAN_Mobility_ConnMode_IRAT_B2MeasureCtrl		Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.IRAT.B2MeasureCtrl.
...			                                                                                                    CU CELLCFG CELL 0 B2MEASURECFG
...			                                                                                                    19    # max=19
report_object_add_del_Device_Services_FAPService_1_CellConfigNR_RAN_Mobility_IdleMode_InterFreq_Carrier		Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.IdleMode.InterFreq.Carrier.
...			                                                                                                CU CELLCFG CELL 0 MEASOBJECT
...			                                                                                                99
report_object_add_del_Device_Services_FAPService_1_CellConfigNR_RAN_Mobility_ConnMode_NR_PeriodMeasCtrl		Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.NR.PeriodMeasCtrl.
...			                                                                                                CU CELLCFG CELL 0 PERIODICALREPORTCFG
...			                                                                                                3    # max = 3
#CGI Xpath空
#report_object_add_del_Device_Services_FAPService_1_CellConfigNR_RAN_Mobility_ConnMode_NR_ReportCGI		Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.NR.ReportCGI.{i}.
#...
#...
#Interface添加不了，提示expecting
#report_object_add_del_Device_Ethernet_Interface		Device.Ethernet.Interface.{i}.
#...
#...
report_object_add_del_Device_Ethernet_InterfaceIPv4Address		Device.Ethernet.Interface.21.IPv4Address.
...			                                                    flexoran-5gnr device-manager interfaces interface 20 ipv4-list
...			                                                    99
report_object_add_del_Device_Ethernet_InterfaceIPv6Address		Device.Ethernet.Interface.21.IPv6Address.
...			                                                    flexoran-5gnr device-manager interfaces interface 20 ipv6-list
...			                                                    99
report_object_add_del_Device_Ethernet_InterfaceVlanInterface		Device.Ethernet.Interface.21.VlanInterface.
...			                                                        flexoran-5gnr device-manager interfaces interface 20 vlan-list
...			                                                        99
report_object_add_del_Device_Ethernet_IpRoute		Device.Ethernet.IpRoute.
...			                                        flexoran-5gnr device-manager routes route
...			                                        99
#confd不支持这个节点
#report_object_add_del_Device_FAP_SCMgmt_Config		Device.FAP.SCMgmt.Config.{i}.
# RU.2 锐捷不适用20240115
#report_object_add_del_Device_DeviceInfo_MU_1_Slot_1_EU_1_RU_2_RFChannel    Device.DeviceInfo.MU.1.Slot.1.EU.1.RU.2.RFChannel.
#...                                                                        flexoran-5gnr device-manager slot 0 oran-device-topology o-eu-topology 0 o-ru-topology 1 ru-channel-list
#...                                                                        99
# 无法配置
#report_object_add_del_Device_Services_FAPService_1_CellConfig_1_NR_CN_TA    Device.Services.FAPService.1.CellConfig.1.NR.CN.TA.
#...                                                                         CU CELLCFG CELL 0 CELLOP
#...                                                                         5    # max=5
report_object_add_del_Device_Services_FAPService_1_CellConfig_1_NR_RAN_Drx    Device.Services.FAPService.1.CellConfig.1.NR.RAN.Drx.
...                                                                           DU CELLCFG CELL 0 DRXCFG
...                                                                           4    # max =4
report_object_add_del_Device_Services_FAPService_1_CellConfig_1_NR_RAN_Drx_1_PLMNList    Device.Services.FAPService.1.CellConfig.1.NR.RAN.Drx.1.PLMNList.
...                                                                                      DU CELLCFG CELL 0 DRXCFG 0 DRXPLMNID
...																						 5    # max = 5
# report_object_add_del_Device_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_IdleMode_EUTRA_Carrier    Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.IdleMode.EUTRA.Carrier.
# ...                                                                                                       CU CELLCFG CELL 0 EUTRAMEASOBJECT
# ...                                                                                                       99
report_object_add_del_Device_Services_FAPService_1_CellConfig_1_NR_RAN_PDCP    Device.Services.FAPService.1.CellConfig.1.NR.RAN.PDCP.
...                                                                            CU CELLCFG CELL 0 FIVEQICFG
...                                                                            99
report_object_add_del_Device_Services_FAPService_1_CellConfig_1_NR_RAN_PHY_FrequencyInfoULSIB_ScsSpecificCarrierList    Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.FrequencyInfoULSIB.ScsSpecificCarrierList.
...                                                                                                                     DU CELLCFG CELL 0 CELLULSCS
...                                                                                                                     4    # max=4
report_object_add_del_Device_Services_FAPService_1_CellConfig_1_NR_RAN_RLC    Device.Services.FAPService.1.CellConfig.1.NR.RAN.RLC.
...                                                                           DU CELLCFG CELL 0 RLCCMNCFG
...                                                                           32    # max =32
#report_object_add_del_Device_Services_FAPService_1_CellConfig_1_NR_RAN_SysInfoCtrlParam_IdleModeRATMobile                                         Device.Services.FAPService.1.CellConfig.1.NR.RAN.SysInfoCtrlParam.IdleModeRATMobile.
#                                                                                                                                                  CU CELLCFG CELL 0 EUTRAMEASOBJECT
#																															                      2


# mixed
report_object_add_del_Device_DeviceInfo_MUSlot_mix		Device.DeviceInfo.MU.1.Slot.|Device.DeviceInfo.MU.1.Slot.
...			                                            flexoran-5gnr device-manager slot|flexoran-5gnr device-manager slot
...			                                            58|59    # max 59
report_object_add_del_Device_DeviceInfo_MUSlotEU_mix		Device.DeviceInfo.MU.1.Slot.|Device.DeviceInfo.MU.1.Slot.1.EU.|Device.DeviceInfo.MU.1.Slot.1.EU.1.RU.
...			                                                flexoran-5gnr device-manager slot|flexoran-5gnr device-manager slot 0 oran-device-topology o-eu-topology|flexoran-5gnr device-manager slot 0 oran-device-topology o-eu-topology 0 o-ru-topology
...			                                                59|99|99
report_object_add_del_Device_Services_FAPService_1_FAPControl_CellConfigNR_mix		   Device.Services.FAPService.1.FAPControl.NR.XnIpAddrMapInfo.|Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDCCH.CommonSearchSpaceList.
...			                                                                            CU ITFAPUP XNITF|DU CELLCFG CELL 0 CELLDLBWP 0 PDCCHCMNSSCFG
...			                                                                            59|39    # max=59

report_object_add_del_Device_Services_FAPService_1_CellConfigNR_RAN_Mobility_mix		Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.IRAT.B2MeasureCtrl.|Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.IdleMode.InterFreq.Carrier.
...			                                                                            CU CELLCFG CELL 0 B2MEASURECFG|CU CELLCFG CELL 0 MEASOBJECT
...			                                                                            19|99    # max=19
report_object_add_del_Device_Services_FAPService_1_CellConfig_1_NR_RAN_mix     Device.Services.FAPService.1.CellConfig.1.NR.RAN.PDCP.|Device.Services.FAPService.1.CellConfig.1.NR.RAN.RLC.
...                                                                            CU CELLCFG CELL 0 FIVEQICFG|DU CELLCFG CELL 0 RLCCMNCFG
...                                                                            99|32
