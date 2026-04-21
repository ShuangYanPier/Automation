*** Settings ***
Documentation
...  Case name: Query attribute -> Service
...  Author: chuj@certusnet.com.cn
...  *How To execute test case:*
...  - cd d:/robot5g
...  debug the logical OK or Not
...  robot -t test_tl_info --dryrun --variable CONFIGURATION:testsuite.config.bj_10 -b log -d d:/results testsuite/Beijing/OMC
...  Run the case command:
...  robot -t test_tl_info --variable CONFIGURATION:testsuite.config.bj_10 -b log -L TRACE -d d:/results testsuite/Beijing/OMC
...  robot -t test_tl_info -L TRACE --variable CONFIGURATION:testsuite.config.bj_10 -d d:/results testsuite/Beijing/OMC
...  robot -i Service -L TRACE --variable CONFIGURATION:testsuite.config.bj_10 -d d:/results testsuite/Beijing/OMC/Query_Attr
...  robot -t Query_Attr_FAPService_1_CellConfig_1_NR_CN_EmergencyAreaID --variable CONFIGURATION:testsuite.config.bj_6_10 -d d:/results testsuite/Beijing/OMC/query_attr/service_cases.robot

Resource          ./case_keyword.robot

Force Tags          BJ    OMC    Service

Suite Setup         Run keywords     Suite Setup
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
Query_Attr_FAPService_1_CellConfig_1_NR_CN_TA_1_NrcellIdentity                      Device.Services.FAPService.1.CellConfig.1.NR.CN.TA.1.NrcellIdentity
#Query_Attr_FAPService_1_CellConfig_1_NR_CN_TA_1_PLMNList                            Device.Services.FAPService.1.CellConfig.1.NR.CN.TA.1.PLMNList.
Query_Attr_FAPService_1_CellConfig_1_NR_CN_TA_1_Ranac                               Device.Services.FAPService.1.CellConfig.1.NR.CN.TA.1.Ranac
Query_Attr_FAPService_1_CellConfig_1_NR_CN_TA_1_TAC                                 Device.Services.FAPService.1.CellConfig.1.NR.CN.TA.1.TAC

Query_Attr_FAPService_1_CellConfig_1_Capabilities                                   Device.Services.FAPService.1.CellConfig.1.NR.Capabilities.      6
Query_Attr_FAPService_1_CellConfig_1_Capabilities_MaxUEsServed                      Device.Services.FAPService.1.CellConfig.1.NR.Capabilities.MaxUEsServed
Query_Attr_FAPService_1_CellConfig_1_Capabilities_NoisePwdBm                        Device.Services.FAPService.1.CellConfig.1.NR.Capabilities.NoisePwdBm
Query_Attr_FAPService_1_CellConfig_1_Capabilities_PRBNum                            Device.Services.FAPService.1.CellConfig.1.NR.Capabilities.PRBNum
Query_Attr_FAPService_1_CellConfig_1_Capabilities_SupportActiveRRCNumbers           Device.Services.FAPService.1.CellConfig.1.NR.Capabilities.SupportActiveRRCNumbers
Query_Attr_FAPService_1_CellConfig_1_Capabilities_UeInactiveTimer                   Device.Services.FAPService.1.CellConfig.1.NR.Capabilities.UeInactiveTimer

Query_Attr_FAPService_1_CellConfig_1_RAN_MaxTxPower                                 Device.Services.FAPService.1.CellConfig.1.NR.RAN.           555
Query_Attr_FAPService_1_CellConfig_1_RAN_MaxTxPower                                 Device.Services.FAPService.1.CellConfig.1.NR.RAN.MaxTxPower
Query_Attr_FAPService_1_CellConfig_1_RAN_OpState                                    Device.Services.FAPService.1.CellConfig.1.NR.RAN.OpState
Query_Attr_FAPService_1_CellConfig_1_RAN_RouteIndexList                             Device.Services.FAPService.1.CellConfig.1.NR.RAN.RouteIndexList
Query_Attr_FAPService_1_CellConfig_1_RAN_RuList                                     Device.Services.FAPService.1.CellConfig.1.NR.RAN.RuList
Query_Attr_FAPService_1_CellConfig_1_RAN_UserLabel                                  Device.Services.FAPService.1.CellConfig.1.NR.RAN.UserLabel

Query_Attr_FAPService_1_CellConfig_1_RAN_CellEnable_AdminState                      Device.Services.FAPService.1.CellConfig.1.NR.RAN.CellEnable.AdminState

Query_Attr_FAPService_1_CellConfig_1_RAN_CellRestriction_CellBarred                 Device.Services.FAPService.1.CellConfig.1.NR.RAN.CellRestriction.CellBarred

Query_Attr_FAPService_1_CellConfig_1_RAN_CipheringAlgorithm_Nea0Enable              Device.Services.FAPService.1.CellConfig.1.NR.RAN.CipheringAlgorithm.Nea0Enable
Query_Attr_FAPService_1_CellConfig_1_RAN_CipheringAlgorithm_Nea1Enable              Device.Services.FAPService.1.CellConfig.1.NR.RAN.CipheringAlgorithm.Nea1Enable
Query_Attr_FAPService_1_CellConfig_1_RAN_CipheringAlgorithm_Nea2Enable              Device.Services.FAPService.1.CellConfig.1.NR.RAN.CipheringAlgorithm.Nea2Enable
Query_Attr_FAPService_1_CellConfig_1_RAN_CipheringAlgorithm_Nea3Enable              Device.Services.FAPService.1.CellConfig.1.NR.RAN.CipheringAlgorithm.Nea3Enable

Query_Attr_FAPService_1_CellConfig_1_RAN_Common_cellType                            Device.Services.FAPService.1.CellConfig.1.NR.RAN.Common.cellType

Query_Attr_FAPService_1_CellConfig_1_RAN_Drx_1                                      Device.Services.FAPService.1.CellConfig.1.NR.RAN.Drx.1.                  7
Query_Attr_FAPService_1_CellConfig_1_RAN_Drx_1_DrxAlgoSwitch                        Device.Services.FAPService.1.CellConfig.1.NR.RAN.Drx.1.DrxAlgoSwitch
Query_Attr_FAPService_1_CellConfig_1_RAN_Drx_1_DrxInactivityTimer                   Device.Services.FAPService.1.CellConfig.1.NR.RAN.Drx.1.DrxInactivityTimer
Query_Attr_FAPService_1_CellConfig_1_RAN_Drx_1_DrxLongCycle                         Device.Services.FAPService.1.CellConfig.1.NR.RAN.Drx.1.DrxLongCycle
Query_Attr_FAPService_1_CellConfig_1_RAN_Drx_1_DrxonDurationTimer                   Device.Services.FAPService.1.CellConfig.1.NR.RAN.Drx.1.DrxonDurationTimer
Query_Attr_FAPService_1_CellConfig_1_RAN_Drx_1_PLMNList                             Device.Services.FAPService.1.CellConfig.1.NR.RAN.Drx.1.PLMNList.          1
Query_Attr_FAPService_1_CellConfig_1_RAN_Drx_1_QCI                                  Device.Services.FAPService.1.CellConfig.1.NR.RAN.Drx.1.QCI

Query_Attr_FAPService_1_CellConfig_1_RAN_EnergySaveParam                            Device.Services.FAPService.1.CellConfig.1.NR.RAN.EnergySaveParam.          8
Query_Attr_FAPService_1_CellConfig_1_RAN_EnergySaveParam_EnergySavingDelayTime      Device.Services.FAPService.1.CellConfig.1.NR.RAN.EnergySaveParam.EnergySavingDelayTime
Query_Attr_FAPService_1_CellConfig_1_RAN_EnergySaveParam_EnergySavingStage          Device.Services.FAPService.1.CellConfig.1.NR.RAN.EnergySaveParam.EnergySavingStage
Query_Attr_FAPService_1_CellConfig_1_RAN_EnergySaveParam_EnergySavingTime           Device.Services.FAPService.1.CellConfig.1.NR.RAN.EnergySaveParam.EnergySavingTime
Query_Attr_FAPService_1_CellConfig_1_RAN_EnergySaveParam_EnergySavingType           Device.Services.FAPService.1.CellConfig.1.NR.RAN.EnergySaveParam.EnergySavingType
Query_Attr_FAPService_1_CellConfig_1_RAN_EnergySaveParam_PrbLowThreshold            Device.Services.FAPService.1.CellConfig.1.NR.RAN.EnergySaveParam.PrbLowThreshold
Query_Attr_FAPService_1_CellConfig_1_RAN_EnergySaveParam_PrbLowThresholdUL          Device.Services.FAPService.1.CellConfig.1.NR.RAN.EnergySaveParam.PrbLowThresholdUL
Query_Attr_FAPService_1_CellConfig_1_RAN_EnergySaveParam_RRCLowThreshold            Device.Services.FAPService.1.CellConfig.1.NR.RAN.EnergySaveParam.RRCLowThreshold

Query_Attr_FAPService_1_CellConfig_1_RAN_IntegrityProtAlgorithm_Nia0Enable          Device.Services.FAPService.1.CellConfig.1.NR.RAN.IntegrityProtAlgorithm.Nia0Enable
Query_Attr_FAPService_1_CellConfig_1_RAN_IntegrityProtAlgorithm_Nia1Enable          Device.Services.FAPService.1.CellConfig.1.NR.RAN.IntegrityProtAlgorithm.Nia1Enable
Query_Attr_FAPService_1_CellConfig_1_RAN_IntegrityProtAlgorithm_Nia2Enable          Device.Services.FAPService.1.CellConfig.1.NR.RAN.IntegrityProtAlgorithm.Nia2Enable
Query_Attr_FAPService_1_CellConfig_1_RAN_IntegrityProtAlgorithm_Nia3Enable          Device.Services.FAPService.1.CellConfig.1.NR.RAN.IntegrityProtAlgorithm.Nia3Enable

Query_Attr_FAPService_1_CellConfig_1_RAN_Mobility_ConnMode_IRAT_B1MeasureCtrl_1                         Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.IRAT.B1MeasureCtrl.1.               13
Query_Attr_FAPService_1_CellConfig_1_RAN_Mobility_ConnMode_IRAT_B1MeasureCtrl_1_B1ThresholdEUTRARsrp    Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.IRAT.B1MeasureCtrl.1.B1ThresholdEUTRARsrp
Query_Attr_FAPService_1_CellConfig_1_RAN_Mobility_ConnMode_IRAT_B1MeasureCtrl_1_B1ThresholdEUTRARsrq    Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.IRAT.B1MeasureCtrl.1.B1ThresholdEUTRARsrq
Query_Attr_FAPService_1_CellConfig_1_RAN_Mobility_ConnMode_IRAT_B1MeasureCtrl_1_B1ThresholdEUTRASinr    Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.IRAT.B1MeasureCtrl.1.B1ThresholdEUTRASinr
Query_Attr_FAPService_1_CellConfig_1_RAN_Mobility_ConnMode_IRAT_B1MeasureCtrl_1_Enable                  Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.IRAT.B1MeasureCtrl.1.Enable
Query_Attr_FAPService_1_CellConfig_1_RAN_Mobility_ConnMode_IRAT_B1MeasureCtrl_1_Hysteresis              Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.IRAT.B1MeasureCtrl.1.Hysteresis
Query_Attr_FAPService_1_CellConfig_1_RAN_Mobility_ConnMode_IRAT_B1MeasureCtrl_1_MaxReportCells          Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.IRAT.B1MeasureCtrl.1.MaxReportCells
Query_Attr_FAPService_1_CellConfig_1_RAN_Mobility_ConnMode_IRAT_B1MeasureCtrl_1_MeasurePurpose          Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.IRAT.B1MeasureCtrl.1.MeasurePurpose
Query_Attr_FAPService_1_CellConfig_1_RAN_Mobility_ConnMode_IRAT_B1MeasureCtrl_1_ReportAmount            Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.IRAT.B1MeasureCtrl.1.ReportAmount
Query_Attr_FAPService_1_CellConfig_1_RAN_Mobility_ConnMode_IRAT_B1MeasureCtrl_1_ReportInterval          Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.IRAT.B1MeasureCtrl.1.ReportInterval
Query_Attr_FAPService_1_CellConfig_1_RAN_Mobility_ConnMode_IRAT_B1MeasureCtrl_1_ReportOnLeave           Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.IRAT.B1MeasureCtrl.1.ReportOnLeave
Query_Attr_FAPService_1_CellConfig_1_RAN_Mobility_ConnMode_IRAT_B1MeasureCtrl_1_ReportQuantity          Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.IRAT.B1MeasureCtrl.1.ReportQuantity
Query_Attr_FAPService_1_CellConfig_1_RAN_Mobility_ConnMode_IRAT_B1MeasureCtrl_1_TimeToTrigger           Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.IRAT.B1MeasureCtrl.1.TimeToTrigger

Query_Attr_FAPService_1_CellConfig_1_RAN_Mobility_ConnMode_IRAT_B1MeasureCtrl_2_B1ThresholdEUTRARsrp    Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.IRAT.B1MeasureCtrl.2.B1ThresholdEUTRARsrp
Query_Attr_FAPService_1_CellConfig_1_RAN_Mobility_ConnMode_IRAT_B1MeasureCtrl_2_B1ThresholdEUTRARsrq    Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.IRAT.B1MeasureCtrl.2.B1ThresholdEUTRARsrq
Query_Attr_FAPService_1_CellConfig_1_RAN_Mobility_ConnMode_IRAT_B1MeasureCtrl_2_B1ThresholdEUTRASinr    Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.IRAT.B1MeasureCtrl.2.B1ThresholdEUTRASinr
Query_Attr_FAPService_1_CellConfig_1_RAN_Mobility_ConnMode_IRAT_B1MeasureCtrl_2_Enable                  Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.IRAT.B1MeasureCtrl.2.Enable
Query_Attr_FAPService_1_CellConfig_1_RAN_Mobility_ConnMode_IRAT_B1MeasureCtrl_2_Hysteresis              Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.IRAT.B1MeasureCtrl.2.Hysteresis
Query_Attr_FAPService_1_CellConfig_1_RAN_Mobility_ConnMode_IRAT_B1MeasureCtrl_2_MaxReportCells          Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.IRAT.B1MeasureCtrl.2.MaxReportCells
Query_Attr_FAPService_1_CellConfig_1_RAN_Mobility_ConnMode_IRAT_B1MeasureCtrl_2_MeasurePurpose          Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.IRAT.B1MeasureCtrl.2.MeasurePurpose
Query_Attr_FAPService_1_CellConfig_1_RAN_Mobility_ConnMode_IRAT_B1MeasureCtrl_2_ReportAmount            Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.IRAT.B1MeasureCtrl.2.ReportAmount
Query_Attr_FAPService_1_CellConfig_1_RAN_Mobility_ConnMode_IRAT_B1MeasureCtrl_2_ReportInterval          Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.IRAT.B1MeasureCtrl.2.ReportInterval
Query_Attr_FAPService_1_CellConfig_1_RAN_Mobility_ConnMode_IRAT_B1MeasureCtrl_2_ReportOnLeave           Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.IRAT.B1MeasureCtrl.2.ReportOnLeave
Query_Attr_FAPService_1_CellConfig_1_RAN_Mobility_ConnMode_IRAT_B1MeasureCtrl_2_ReportQuantity          Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.IRAT.B1MeasureCtrl.2.ReportQuantity
Query_Attr_FAPService_1_CellConfig_1_RAN_Mobility_ConnMode_IRAT_B1MeasureCtrl_2_TimeToTrigger           Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.IRAT.B1MeasureCtrl.2.TimeToTrigger

Query_Attr_FAPService_1_CellConfig_1_RAN_PCCHConfig                                                     Device.Services.FAPService.1.CellConfig.1.NR.RAN.PCCHConfig.DefaultPagingCycle
Query_Attr_FAPService_1_CellConfig_1_RAN_N                                                              Device.Services.FAPService.1.CellConfig.1.NR.RAN.PCCHConfig.N
Query_Attr_FAPService_1_CellConfig_1_RAN_Ns                                                             Device.Services.FAPService.1.CellConfig.1.NR.RAN.PCCHConfig.Ns
Query_Attr_FAPService_1_CellConfig_1_RAN_PagingFrameOffset                                              Device.Services.FAPService.1.CellConfig.1.NR.RAN.PCCHConfig.PagingFrameOffset

Query_Attr_FAPService_1_CellConfig_1_RAN_PDCP_1                                                         Device.Services.FAPService.1.CellConfig.1.NR.RAN.PDCP.1.                5
Query_Attr_FAPService_1_CellConfig_1_RAN_PDCP_1_DiscardTimer                                            Device.Services.FAPService.1.CellConfig.1.NR.RAN.PDCP.1.DiscardTimer
Query_Attr_FAPService_1_CellConfig_1_RAN_PDCP_1_PdcpSnSizeDL                                            Device.Services.FAPService.1.CellConfig.1.NR.RAN.PDCP.1.PdcpSnSizeDL
Query_Attr_FAPService_1_CellConfig_1_RAN_PDCP_1_PdcpSnSizeUL                                            Device.Services.FAPService.1.CellConfig.1.NR.RAN.PDCP.1.PdcpSnSizeUL
Query_Attr_FAPService_1_CellConfig_1_RAN_PDCP_1_QCI                                                     Device.Services.FAPService.1.CellConfig.1.NR.RAN.PDCP.1.QCI

Query_Attr_FAPService_1_CellConfig_1_RAN_PDCP_2_DiscardTimer                                            Device.Services.FAPService.1.CellConfig.1.NR.RAN.PDCP.2.DiscardTimer
Query_Attr_FAPService_1_CellConfig_1_RAN_PDCP_2_PdcpSnSizeDL                                            Device.Services.FAPService.1.CellConfig.1.NR.RAN.PDCP.2.PdcpSnSizeDL
Query_Attr_FAPService_1_CellConfig_1_RAN_PDCP_2_PdcpSnSizeUL                                            Device.Services.FAPService.1.CellConfig.1.NR.RAN.PDCP.2.PdcpSnSizeUL
Query_Attr_FAPService_1_CellConfig_1_RAN_PDCP_2_QCI                                                     Device.Services.FAPService.1.CellConfig.1.NR.RAN.PDCP.2.QCI

Query_Attr_FAPService_1_CellConfig_1_RAN_PDCP_3_DiscardTimer                                            Device.Services.FAPService.1.CellConfig.1.NR.RAN.PDCP.3.DiscardTimer
Query_Attr_FAPService_1_CellConfig_1_RAN_PDCP_3_PdcpSnSizeDL                                            Device.Services.FAPService.1.CellConfig.1.NR.RAN.PDCP.3.PdcpSnSizeDL
Query_Attr_FAPService_1_CellConfig_1_RAN_PDCP_3_PdcpSnSizeUL                                            Device.Services.FAPService.1.CellConfig.1.NR.RAN.PDCP.3.PdcpSnSizeUL
Query_Attr_FAPService_1_CellConfig_1_RAN_PDCP_3_QCI                                                     Device.Services.FAPService.1.CellConfig.1.NR.RAN.PDCP.3.QCI

Query_Attr_FAPService_1_CellConfig_1_RAN_PDCP_4_DiscardTimer                                            Device.Services.FAPService.1.CellConfig.1.NR.RAN.PDCP.4.DiscardTimer
Query_Attr_FAPService_1_CellConfig_1_RAN_PDCP_4_PdcpSnSizeDL                                            Device.Services.FAPService.1.CellConfig.1.NR.RAN.PDCP.4.PdcpSnSizeDL
Query_Attr_FAPService_1_CellConfig_1_RAN_PDCP_4_PdcpSnSizeUL                                            Device.Services.FAPService.1.CellConfig.1.NR.RAN.PDCP.4.PdcpSnSizeUL
Query_Attr_FAPService_1_CellConfig_1_RAN_PDCP_4_QCI                                                     Device.Services.FAPService.1.CellConfig.1.NR.RAN.PDCP.4.QCI


Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_DmrsTypeAPosition                                              Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.DmrsTypeAPosition
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_SubCarrierSpacingCommon                                        Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.SubCarrierSpacingCommon
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_TimeAlignmentTimerCommon                                       Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.TimeAlignmentTimerCommon

Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_Antenna_NumOfRxAntenna                                         Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.Antenna.NumOfRxAntenna
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_Antenna_NumOfTxAntenna                                         Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.Antenna.NumOfTxAntenna

Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_Bandwidth                                          Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.Bandwidth
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_CyclicPrefix                                       Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.CyclicPrefix
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_DlBWPId                                            Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.DlBWPId
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_StartPrbPosition                                   Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.StartPrbPosition
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_SubcarrierSpacing                                  Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.SubcarrierSpacing

Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1                                                                     Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.                      78
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDCCH_CommonControlResourceSet_CceRegMappingType_InterleaverSize    Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDCCH.CommonControlResourceSet.CceRegMappingType.InterleaverSize
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDCCH_CommonControlResourceSet_CceRegMappingType_RegBundleSize      Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDCCH.CommonControlResourceSet.CceRegMappingType.RegBundleSize
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDCCH_CommonControlResourceSet_CceRegMappingType_RegType            Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDCCH.CommonControlResourceSet.CceRegMappingType.RegType
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDCCH_CommonControlResourceSet_CceRegMappingType_ShiftIndex         Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDCCH.CommonControlResourceSet.CceRegMappingType.ShiftIndex
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDCCH_CommonControlResourceSet_ControlResourceSetId                 Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDCCH.CommonControlResourceSet.ControlResourceSetId
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDCCH_CommonControlResourceSet_Duration                             Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDCCH.CommonControlResourceSet.Duration
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDCCH_CommonControlResourceSet_FrequencyDomainResources             Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDCCH.CommonControlResourceSet.FrequencyDomainResources
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDCCH_CommonControlResourceSet_PdcchDMRSScramblingID                Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDCCH.CommonControlResourceSet.PdcchDMRSScramblingID
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDCCH_CommonControlResourceSet_PrecoderGranularity                  Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDCCH.CommonControlResourceSet.PrecoderGranularity

Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDCCH_CommonSearchSpaceList_2_ControlResourceSetId                 Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDCCH.CommonSearchSpaceList.2.ControlResourceSetId
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDCCH_CommonSearchSpaceList_2_DciFormat00And10En                   Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDCCH.CommonSearchSpaceList.2.DciFormat00And10En
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDCCH_CommonSearchSpaceList_2_Duration                             Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDCCH.CommonSearchSpaceList.2.Duration
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDCCH_CommonSearchSpaceList_2_MonitoringSlotOffset                 Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDCCH.CommonSearchSpaceList.2.MonitoringSlotOffset
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDCCH_CommonSearchSpaceList_2_MonitoringSlotPeriodicity            Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDCCH.CommonSearchSpaceList.2.MonitoringSlotPeriodicity
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDCCH_CommonSearchSpaceList_2_MonitoringSymbolsWithinSlot          Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDCCH.CommonSearchSpaceList.2.MonitoringSymbolsWithinSlot
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDCCH_CommonSearchSpaceList_2_SearchSpaceId                        Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDCCH.CommonSearchSpaceList.2.SearchSpaceId
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDCCH_CommonSearchSpaceList_2_SearchSpaceType                      Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDCCH.CommonSearchSpaceList.2.SearchSpaceType
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDCCH_CommonSearchSpaceList_2_UeSpecificDciFormats                 Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDCCH.CommonSearchSpaceList.2.UeSpecificDciFormats
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDCCH_CommonSearchSpaceList_2_nrofCandidates_AggregationLevel1     Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDCCH.CommonSearchSpaceList.2.nrofCandidates.AggregationLevel1
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDCCH_CommonSearchSpaceList_2_nrofCandidates_AggregationLevel16    Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDCCH.CommonSearchSpaceList.2.nrofCandidates.AggregationLevel16
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDCCH_CommonSearchSpaceList_2_nrofCandidates_AggregationLevel2     Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDCCH.CommonSearchSpaceList.2.nrofCandidates.AggregationLevel2
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDCCH_CommonSearchSpaceList_2_nrofCandidates_AggregationLevel4     Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDCCH.CommonSearchSpaceList.2.nrofCandidates.AggregationLevel4
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDCCH_CommonSearchSpaceList_2_nrofCandidates_AggregationLevel8     Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDCCH.CommonSearchSpaceList.2.nrofCandidates.AggregationLevel8

Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDCCH_PDCCHConfigCommon_ControlResourceSetZero                     Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDCCH.PDCCHConfigCommon.ControlResourceSetZero
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDCCH_PDCCHConfigCommon_PagingSearchSpace                          Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDCCH.PDCCHConfigCommon.PagingSearchSpace
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDCCH_PDCCHConfigCommon_RaSearchSpace                              Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDCCH.PDCCHConfigCommon.RaSearchSpace
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDCCH_PDCCHConfigCommon_SearchSpaceOtherSystemInformation          Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDCCH.PDCCHConfigCommon.SearchSpaceOtherSystemInformation
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDCCH_PDCCHConfigCommon_SearchSpaceSIB1                            Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDCCH.PDCCHConfigCommon.SearchSpaceSIB1
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDCCH_PDCCHConfigCommon_SearchSpaceZero                            Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDCCH.PDCCHConfigCommon.SearchSpaceZero

Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDSCH_DlAdditionalDmrsPos                                          Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDSCH.DlAdditionalDmrsPos
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDSCH_DlDmrsMaxLength                                              Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDSCH.DlDmrsMaxLength

Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDSCH_PDSCHTimeDomainResourceAllocationList_1_k0                   Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDSCH.PDSCHTimeDomainResourceAllocationList.1.K0
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDSCH_PDSCHTimeDomainResourceAllocationList_1_MappingType          Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDSCH.PDSCHTimeDomainResourceAllocationList.1.MappingType
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDSCH_PDSCHTimeDomainResourceAllocationList_1_StartSymbolAndLength    Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDSCH.PDSCHTimeDomainResourceAllocationList.1.StartSymbolAndLength
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDSCH_PDSCHTimeDomainResourceAllocationList_2_k0                   Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDSCH.PDSCHTimeDomainResourceAllocationList.2.K0
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDSCH_PDSCHTimeDomainResourceAllocationList_2_MappingType          Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDSCH.PDSCHTimeDomainResourceAllocationList.2.MappingType
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDSCH_PDSCHTimeDomainResourceAllocationList_2_StartSymbolAndLength    Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDSCH.PDSCHTimeDomainResourceAllocationList.2.StartSymbolAndLength

Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1                                                                    Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.                   95
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_Bandwidth                                                          Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.Bandwidth
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_CyclicPrefix                                                       Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.CyclicPrefix
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_SrsAlpha                                                           Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.SrsAlpha
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_SrsP0                                                              Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.SrsP0
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_SrsPowerControlAdjustmentStates                                    Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.SrsPowerControlAdjustmentStates
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_StartPrbPosition                                                   Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.StartPrbPosition
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_SubcarrierSpacing                                                  Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.SubcarrierSpacing
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_UlBWPId                                                            Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.UlBWPId
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_ConfiguredGrantConfig_PowerControlLoopToUse                        Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.ConfiguredGrantConfig.PowerControlLoopToUse
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUCCH_PucchRBNum                                                   Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUCCH.PucchRBNum

Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUCCHConfigCommon_HoppingId                                        Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUCCHConfigCommon.HoppingId
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUCCHConfigCommon_P0nominal                                        Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUCCHConfigCommon.P0nominal
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUCCHConfigCommon_PucchGroupHopping                                Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUCCHConfigCommon.PucchGroupHopping
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUCCHConfigCommon_PucchResourceCommon                              Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUCCHConfigCommon.PucchResourceCommon

Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUCCHPowerControl_DeltaFPUCCHf0                                    Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUCCHPowerControl.DeltaFPUCCHf0
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUCCHPowerControl_DeltaFPUCCHf1                                    Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUCCHPowerControl.DeltaFPUCCHf1
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUCCHPowerControl_DeltaFPUCCHf2                                    Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUCCHPowerControl.DeltaFPUCCHf2
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUCCHPowerControl_DeltaFPUCCHf3                                    Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUCCHPowerControl.DeltaFPUCCHf3
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUCCHPowerControl_DeltaFPUCCHf4                                    Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUCCHPowerControl.DeltaFPUCCHf4
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUCCHPowerControl_PucchPcSwitch                                    Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUCCHPowerControl.PucchPcSwitch

Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUSCH_UlAdditionalDmrsPos                                          Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUSCH.UlAdditionalDmrsPos
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUSCH_UlDmrsMaxLength                                              Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUSCH.UlDmrsMaxLength
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUSCH_UlTimeAlignmentTimer                                         Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUSCH.UlTimeAlignmentTimer

Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUSCHConfigCommon_GroupHoppingEnabledTransformPrecoding            Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUSCHConfigCommon.GroupHoppingEnabledTransformPrecoding
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUSCHConfigCommon_Msg3DeltaPreamble                                Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUSCHConfigCommon.Msg3DeltaPreamble
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUSCHConfigCommon_P0NominalWithGrant                               Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUSCHConfigCommon.P0NominalWithGrant

Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUSCHPowerControl_DeltaMCS                                         Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUSCHPowerControl.DeltaMCS
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUSCHPowerControl_Msg3Alpha                                        Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUSCHPowerControl.Msg3Alpha
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUSCHPowerControl_P0NominalWithoutGrant                            Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUSCHPowerControl.P0NominalWithoutGrant
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUSCHPowerControl_PuschPcSwitch                                    Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUSCHPowerControl.PuschPcSwitch
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUSCHPowerControl_TwoPUSCHPCAdjustmentStates                       Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUSCHPowerControl.TwoPUSCHPCAdjustmentStates

Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUSCHTimeDomainAllocationList_1_K2                                 Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUSCHTimeDomainAllocationList.1.K2
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUSCHTimeDomainAllocationList_1_MappingType                        Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUSCHTimeDomainAllocationList.1.MappingType
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUSCHTimeDomainAllocationList_1_StartSymbolAndLength               Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUSCHTimeDomainAllocationList.1.StartSymbolAndLength

Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUSCHTimeDomainAllocationList_2_K2                                 Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUSCHTimeDomainAllocationList.2.K2
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUSCHTimeDomainAllocationList_2_MappingType                        Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUSCHTimeDomainAllocationList.2.MappingType
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUSCHTimeDomainAllocationList_2_StartSymbolAndLength               Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUSCHTimeDomainAllocationList.2.StartSymbolAndLength

Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_RACHConfigCommon_CBPreamblesPerSSB                                 Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.RACHConfigCommon.CBPreamblesPerSSB
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_RACHConfigCommon_MessagePowerOffsetGroupB                          Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.RACHConfigCommon.MessagePowerOffsetGroupB
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_RACHConfigCommon_Msg1SubcarrierSpacing                             Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.RACHConfigCommon.Msg1SubcarrierSpacing
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_RACHConfigCommon_Msg3TransformPrecoder                             Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.RACHConfigCommon.Msg3TransformPrecoder
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_RACHConfigCommon_NumberOfRAPreamblesGroupA                         Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.RACHConfigCommon.NumberOfRAPreamblesGroupA
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_RACHConfigCommon_RaContentionResolutionTimer                       Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.RACHConfigCommon.RaContentionResolutionTimer
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_RACHConfigCommon_RaMsg3SizeGroupA                                  Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.RACHConfigCommon.RaMsg3SizeGroupA
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_RACHConfigCommon_RestrictedSetConfig                               Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.RACHConfigCommon.RestrictedSetConfig
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_RACHConfigCommon_RootSequenceIndex                                 Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.RACHConfigCommon.RootSequenceIndex
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_RACHConfigCommon_RootType                                          Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.RACHConfigCommon.RootType
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_RACHConfigCommon_RsrpThresholdSSB                                  Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.RACHConfigCommon.RsrpThresholdSSB
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_RACHConfigCommon_SSBPerRACHOccasionChoice                          Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.RACHConfigCommon.SSBPerRACHOccasionChoice
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_RACHConfigCommon_TotalNumberOfRAPreambles                          Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.RACHConfigCommon.TotalNumberOfRAPreambles

Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_RACHConfigGeneric_Msg1FDM                                          Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.RACHConfigGeneric.Msg1FDM
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_RACHConfigGeneric_Msg1FrequencyStart                               Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.RACHConfigGeneric.Msg1FrequencyStart
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_RACHConfigGeneric_PowerRampingStep                                 Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.RACHConfigGeneric.PowerRampingStep
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_RACHConfigGeneric_PrachConfigurationIndex                          Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.RACHConfigGeneric.PrachConfigurationIndex
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_RACHConfigGeneric_PreambleReceivedTargetPower                      Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.RACHConfigGeneric.PreambleReceivedTargetPower
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_RACHConfigGeneric_PreambleTransMax                                 Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.RACHConfigGeneric.PreambleTransMax
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_RACHConfigGeneric_RaResponseWindow                                 Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.RACHConfigGeneric.RaResponseWindow
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_RACHConfigGeneric_ZeroCorrelationZoneConfig                        Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.RACHConfigGeneric.ZeroCorrelationZoneConfig

Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_FrequencyInfoDLSIB_MultiFrequencyBandListNRSIB_1_FreqBandIndicatorNR           Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.FrequencyInfoDLSIB.MultiFrequencyBandListNRSIB.1.FreqBandIndicatorNR
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_FrequencyInfoDLSIB_OffsetToPointA                                              Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.FrequencyInfoDLSIB.OffsetToPointA
#Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_FrequencyInfoDLSIB_ScsSpecificCarrierList                                      Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.FrequencyInfoDLSIB.ScsSpecificCarrierList.
#Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_FrequencyInfoULSIB_ScsSpecificCarrierList                                      Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.FrequencyInfoULSIB.ScsSpecificCarrierList.
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_PUSCH_PuschTpcAccumulation                                                     Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.PUSCH.PuschTpcAccumulation

Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_SSB_SsbPeriodicityServingCell                                                  Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.SSB.SsbPeriodicityServingCell
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_SSB_SsbSubcarrierOffset                                                        Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.SSB.SsbSubcarrierOffset
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_SSB_SsbPositionsInBurst_InOneGroup                                             Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.SSB.SsbPositionsInBurst.InOneGroup

Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_TddULDLConfigurationCommon_ReferenceSubcarrierSpacing                          Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.TddULDLConfigurationCommon.                          14
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_TddULDLConfigurationCommon_ReferenceSubcarrierSpacing                          Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.TddULDLConfigurationCommon.ReferenceSubcarrierSpacing
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_TddULDLConfigurationCommon_pattern1_DlULTransmissionPeriodicity                Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.TddULDLConfigurationCommon.pattern1.DlULTransmissionPeriodicity
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_TddULDLConfigurationCommon_pattern1_NrofDownlinkSlots                          Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.TddULDLConfigurationCommon.pattern1.NrofDownlinkSlots
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_TddULDLConfigurationCommon_pattern1_NrofDownlinkSymbols                        Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.TddULDLConfigurationCommon.pattern1.NrofDownlinkSymbols
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_TddULDLConfigurationCommon_pattern1_NrofUplinkSlots                            Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.TddULDLConfigurationCommon.pattern1.NrofUplinkSlots
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_TddULDLConfigurationCommon_pattern1_NrofUplinkSymbols                          Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.TddULDLConfigurationCommon.pattern1.NrofUplinkSymbols
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_TddULDLConfigurationCommon_pattern2_DlULTransmissionPeriodicity                Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.TddULDLConfigurationCommon.pattern2.DlULTransmissionPeriodicity
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_TddULDLConfigurationCommon_pattern2_NrofDownlinkSlots                          Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.TddULDLConfigurationCommon.pattern2.NrofDownlinkSlots
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_TddULDLConfigurationCommon_pattern2_NrofDownlinkSymbols                        Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.TddULDLConfigurationCommon.pattern2.NrofDownlinkSymbols
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_TddULDLConfigurationCommon_pattern2_NrofUplinkSlots                            Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.TddULDLConfigurationCommon.pattern2.NrofUplinkSlots
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_PHY_TddULDLConfigurationCommon_pattern2_NrofUplinkSymbols                          Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.TddULDLConfigurationCommon.pattern2.NrofUplinkSymbols

Query_Attr_FAPService_1_CellConfig_1_NR_RAN_RF                                                                                 Device.Services.FAPService.1.CellConfig.1.NR.RAN.RF.                    11
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_RF_DLBandwidth                                                                     Device.Services.FAPService.1.CellConfig.1.NR.RAN.RF.DLBandwidth
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_RF_FreqBandIndicator                                                               Device.Services.FAPService.1.CellConfig.1.NR.RAN.RF.FreqBandIndicator
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_RF_NRARFCNDL                                                                       Device.Services.FAPService.1.CellConfig.1.NR.RAN.RF.NRARFCNDL
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_RF_NRARFCNUL                                                                       Device.Services.FAPService.1.CellConfig.1.NR.RAN.RF.NRARFCNUL
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_RF_PSCHPowerOffset                                                                 Device.Services.FAPService.1.CellConfig.1.NR.RAN.RF.PSCHPowerOffset
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_RF_PhyCellID                                                                       Device.Services.FAPService.1.CellConfig.1.NR.RAN.RF.PhyCellID
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_RF_SsPBCHBlockPower                                                                Device.Services.FAPService.1.CellConfig.1.NR.RAN.RF.SsPBCHBlockPower
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_RF_SsbFrequency                                                                    Device.Services.FAPService.1.CellConfig.1.NR.RAN.RF.SsbFrequency
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_RF_ULBandwidth                                                                     Device.Services.FAPService.1.CellConfig.1.NR.RAN.RF.ULBandwidth
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_RF_gNBDUId                                                                         Device.Services.FAPService.1.CellConfig.1.NR.RAN.RF.gNBDUId

# RLC下的数字随机
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_RLC_1                                                                               Device.Services.FAPService.1.CellConfig.1.NR.RAN.RLC.                5
#Query_Attr_FAPService_1_CellConfig_1_NR_RAN_RLC_1                                                                              Device.Services.FAPService.1.CellConfig.1.NR.RAN.RLC.1.
#Query_Attr_FAPService_1_CellConfig_1_NR_RAN_RLC_1_DlRlcSnSize                                                                  Device.Services.FAPService.1.CellConfig.1.NR.RAN.RLC.1.DlRlcSnSize
#Query_Attr_FAPService_1_CellConfig_1_NR_RAN_RLC_1_GNBRlcReassemblyTimer                                                        Device.Services.FAPService.1.CellConfig.1.NR.RAN.RLC.1.GNBRlcReassemblyTimer
#Query_Attr_FAPService_1_CellConfig_1_NR_RAN_RLC_1_QCI                                                                          Device.Services.FAPService.1.CellConfig.1.NR.RAN.RLC.1.QCI
#Query_Attr_FAPService_1_CellConfig_1_NR_RAN_RLC_1_RlcMode                                                                      Device.Services.FAPService.1.CellConfig.1.NR.RAN.RLC.1.RlcMode
#Query_Attr_FAPService_1_CellConfig_1_NR_RAN_RLC_1_UlRlcSnSize                                                                  Device.Services.FAPService.1.CellConfig.1.NR.RAN.RLC.1.UlRlcSnSize
#Query_Attr_FAPService_1_CellConfig_1_NR_RAN_RLC_2_DlRlcSnSize                                                                  Device.Services.FAPService.1.CellConfig.1.NR.RAN.RLC.2.DlRlcSnSize
#Query_Attr_FAPService_1_CellConfig_1_NR_RAN_RLC_2_GNBRlcReassemblyTimer                                                        Device.Services.FAPService.1.CellConfig.1.NR.RAN.RLC.2.GNBRlcReassemblyTimer
#Query_Attr_FAPService_1_CellConfig_1_NR_RAN_RLC_2_QCI                                                                          Device.Services.FAPService.1.CellConfig.1.NR.RAN.RLC.2.QCI
#Query_Attr_FAPService_1_CellConfig_1_NR_RAN_RLC_2_RlcMode                                                                      Device.Services.FAPService.1.CellConfig.1.NR.RAN.RLC.2.RlcMode
#Query_Attr_FAPService_1_CellConfig_1_NR_RAN_RLC_2_UlRlcSnSize                                                                  Device.Services.FAPService.1.CellConfig.1.NR.RAN.RLC.2.UlRlcSnSize
#Query_Attr_FAPService_1_CellConfig_1_NR_RAN_RLC_3_DlRlcSnSize                                                                  Device.Services.FAPService.1.CellConfig.1.NR.RAN.RLC.3.DlRlcSnSize
#Query_Attr_FAPService_1_CellConfig_1_NR_RAN_RLC_3_GNBRlcReassemblyTimer                                                        Device.Services.FAPService.1.CellConfig.1.NR.RAN.RLC.3.GNBRlcReassemblyTimer
#Query_Attr_FAPService_1_CellConfig_1_NR_RAN_RLC_3_QCI                                                                          Device.Services.FAPService.1.CellConfig.1.NR.RAN.RLC.3.QCI
#Query_Attr_FAPService_1_CellConfig_1_NR_RAN_RLC_3_RlcMode                                                                      Device.Services.FAPService.1.CellConfig.1.NR.RAN.RLC.3.RlcMode
#Query_Attr_FAPService_1_CellConfig_1_NR_RAN_RLC_3_UlRlcSnSize                                                                  Device.Services.FAPService.1.CellConfig.1.NR.RAN.RLC.3.UlRlcSnSize

Query_Attr_FAPService_1_CellConfig_1_NR_RAN_RRCTimers_N310                                                                     Device.Services.FAPService.1.CellConfig.1.NR.RAN.RRCTimers.N310
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_RRCTimers_N311                                                                     Device.Services.FAPService.1.CellConfig.1.NR.RAN.RRCTimers.N311
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_RRCTimers_T300                                                                     Device.Services.FAPService.1.CellConfig.1.NR.RAN.RRCTimers.T300
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_RRCTimers_T301                                                                     Device.Services.FAPService.1.CellConfig.1.NR.RAN.RRCTimers.T301
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_RRCTimers_T302                                                                     Device.Services.FAPService.1.CellConfig.1.NR.RAN.RRCTimers.T302
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_RRCTimers_T304                                                                     Device.Services.FAPService.1.CellConfig.1.NR.RAN.RRCTimers.T304
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_RRCTimers_T310                                                                     Device.Services.FAPService.1.CellConfig.1.NR.RAN.RRCTimers.T310
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_RRCTimers_T311                                                                     Device.Services.FAPService.1.CellConfig.1.NR.RAN.RRCTimers.T311
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_RRCTimers_T319                                                                     Device.Services.FAPService.1.CellConfig.1.NR.RAN.RRCTimers.T319
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_RRCTimers_T320                                                                     Device.Services.FAPService.1.CellConfig.1.NR.RAN.RRCTimers.T320
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_RRCTimers_T380                                                                     Device.Services.FAPService.1.CellConfig.1.NR.RAN.RRCTimers.T380

#Query_Attr_FAPService_1_CellConfig_1_NR_RAN_SysInfoCtrlParam_IdleModeRATMobile                                                 Device.Services.FAPService.1.CellConfig.1.NR.RAN.SysInfoCtrlParam.IdleModeRATMobile.
Query_Attr_FAPService_1_CellConfig_1_NR_RAN_SysInfoCtrlParam_MultiBandInfoListSIB1                                             Device.Services.FAPService.1.CellConfig.1.NR.RAN.SysInfoCtrlParam.MultiBandInfoListSIB1

Query_Attr_FAPService_1_CellConfig_1_NR_VoNR_PdcpInitParam_1_RohcEn                                                            Device.Services.FAPService.1.CellConfig.1.NR.VoNR.PdcpInitParam.1.RohcEn
Query_Attr_FAPService_1_CellConfig_1_NR_VoNR_SPSSwitchQCI1Ul                                                                   Device.Services.FAPService.1.CellConfig.1.NR.VoNR.SPSSwitchQCI1Ul
Query_Attr_FAPService_1_CellConfig_1_NR_VoNR_VoNRSwitch                                                                        Device.Services.FAPService.1.CellConfig.1.NR.VoNR.VoNRSwitch
Query_Attr_FAPService_1_CellConfig_1_NR_VoNR_VoSupport                                                                         Device.Services.FAPService.1.CellConfig.1.NR.VoNR.VoSupport

Query_Attr_FAPService_1_FAPControl_LocalBreakout                                                                               Device.Services.FAPService.1.FAPControl.LocalBreakout.                               65
Query_Attr_FAPService_1_FAPControl_LocalBreakout_Enable                                                                        Device.Services.FAPService.1.FAPControl.LocalBreakout.Enable
Query_Attr_FAPService_1_FAPControl_LocalBreakout_DnsRules_Enable                                                               Device.Services.FAPService.1.FAPControl.LocalBreakout.DnsRules.Enable
Query_Attr_FAPService_1_FAPControl_LocalBreakout_DnsRules_RuleList_1_DomainName                                                Device.Services.FAPService.1.FAPControl.LocalBreakout.DnsRules.RuleList.1.DomainName
Query_Attr_FAPService_1_FAPControl_LocalBreakout_DnsRules_RuleList_1_DomainIpList_1_DomainIp                                   Device.Services.FAPService.1.FAPControl.LocalBreakout.DnsRules.RuleList.1.DomainIpList.1.DomainIp
Query_Attr_FAPService_1_FAPControl_LocalBreakout_IpRoute_Enable                                                                Device.Services.FAPService.1.FAPControl.LocalBreakout.IpRules.Enable
Query_Attr_FAPService_1_FAPControl_LocalBreakout_IpRoute_RuleList_1_IPversion                                                  Device.Services.FAPService.1.FAPControl.LocalBreakout.IpRules.RuleList.1.IPversion
Query_Attr_FAPService_1_FAPControl_LocalBreakout_IpRoute_RuleList_1_ProtocolType                                               Device.Services.FAPService.1.FAPControl.LocalBreakout.IpRules.RuleList.1.ProtocolType
Query_Attr_FAPService_1_FAPControl_LocalBreakout_IpRoute_RuleList_1_SourceIP                                                   Device.Services.FAPService.1.FAPControl.LocalBreakout.IpRules.RuleList.1.SourceIP
Query_Attr_FAPService_1_FAPControl_LocalBreakout_IpRoute_RuleList_1_SourceIPv6                                                 Device.Services.FAPService.1.FAPControl.LocalBreakout.IpRules.RuleList.1.SourceIPv6
Query_Attr_FAPService_1_FAPControl_LocalBreakout_IpRoute_RuleList_1_SourceMask                                                 Device.Services.FAPService.1.FAPControl.LocalBreakout.IpRules.RuleList.1.SourceMask
Query_Attr_FAPService_1_FAPControl_LocalBreakout_IpRoute_RuleList_1_SourcePort                                                 Device.Services.FAPService.1.FAPControl.LocalBreakout.IpRules.RuleList.1.SourcePort
Query_Attr_FAPService_1_FAPControl_LocalBreakout_IpRoute_RuleList_1_SourcePrefixLength                                         Device.Services.FAPService.1.FAPControl.LocalBreakout.IpRules.RuleList.1.SourcePrefixLength
Query_Attr_FAPService_1_FAPControl_LocalBreakout_IpRoute_RuleList_1_TargetIP                                                   Device.Services.FAPService.1.FAPControl.LocalBreakout.IpRules.RuleList.1.TargetIP
Query_Attr_FAPService_1_FAPControl_LocalBreakout_IpRoute_RuleList_1_TargetIPv6                                                 Device.Services.FAPService.1.FAPControl.LocalBreakout.IpRules.RuleList.1.TargetIPv6
Query_Attr_FAPService_1_FAPControl_LocalBreakout_IpRoute_RuleList_1_TargetMask                                                 Device.Services.FAPService.1.FAPControl.LocalBreakout.IpRules.RuleList.1.TargetMask
Query_Attr_FAPService_1_FAPControl_LocalBreakout_IpRoute_RuleList_1_TargetPort                                                 Device.Services.FAPService.1.FAPControl.LocalBreakout.IpRules.RuleList.1.TargetPort
Query_Attr_FAPService_1_FAPControl_LocalBreakout_IpRoute_RuleList_1_TargetPrefixLength                                         Device.Services.FAPService.1.FAPControl.LocalBreakout.IpRules.RuleList.1.TargetPrefixLength

Query_Attr_FAPService_1_FAPControl_LocalBreakout_NssaiRules_Enable                                                             Device.Services.FAPService.1.FAPControl.LocalBreakout.NssaiRules.Enable
Query_Attr_FAPService_1_FAPControl_LocalBreakout_NssaiRules_RuleList_1_SNSSAI                                                  Device.Services.FAPService.1.FAPControl.LocalBreakout.NssaiRules.RuleList.1.SNSSAI
Query_Attr_FAPService_1_FAPControl_LocalBreakout_PlmnRules_Enable                                                              Device.Services.FAPService.1.FAPControl.LocalBreakout.PlmnRules.Enable
Query_Attr_FAPService_1_FAPControl_LocalBreakout_PlmnRules_RuleList_1_PLMNID                                                   Device.Services.FAPService.1.FAPControl.LocalBreakout.PlmnRules.RuleList.1.PLMNID

Query_Attr_FAPService_1_FAPControl_LocalBreakout_TrafficRules_RuleList_1_CycleFrom                                             Device.Services.FAPService.1.FAPControl.LocalBreakout.TrafficRules.RuleList.1.CycleFrom
Query_Attr_FAPService_1_FAPControl_LocalBreakout_TrafficRules_RuleList_1_CycleTo                                               Device.Services.FAPService.1.FAPControl.LocalBreakout.TrafficRules.RuleList.1.CycleTo
Query_Attr_FAPService_1_FAPControl_LocalBreakout_TrafficRules_RuleList_1_DLRateLimit                                           Device.Services.FAPService.1.FAPControl.LocalBreakout.TrafficRules.RuleList.1.DLRateLimit
Query_Attr_FAPService_1_FAPControl_LocalBreakout_TrafficRules_RuleList_1_ServerIP                                              Device.Services.FAPService.1.FAPControl.LocalBreakout.TrafficRules.RuleList.1.ServerIP
Query_Attr_FAPService_1_FAPControl_LocalBreakout_TrafficRules_RuleList_1_TrafficLimit                                          Device.Services.FAPService.1.FAPControl.LocalBreakout.TrafficRules.RuleList.1.TrafficLimit
Query_Attr_FAPService_1_FAPControl_LocalBreakout_TrafficRules_RuleList_1_ULRateLimit                                           Device.Services.FAPService.1.FAPControl.LocalBreakout.TrafficRules.RuleList.1.ULRateLimit

Query_Attr_FAPService_1_FAPControl_LocalBreakout_TrafficStatistics_Dns_1_DomainName                                            Device.Services.FAPService.1.FAPControl.LocalBreakout.TrafficStatistics.Dns.1.DomainName
Query_Attr_FAPService_1_FAPControl_LocalBreakout_TrafficStatistics_Dns_1_Throughput                                            Device.Services.FAPService.1.FAPControl.LocalBreakout.TrafficStatistics.Dns.1.Throughput
Query_Attr_FAPService_1_FAPControl_LocalBreakout_TrafficStatistics_Dns_1_DomainIpList_1_DomainIp                               Device.Services.FAPService.1.FAPControl.LocalBreakout.TrafficStatistics.Dns.1.DomainIpList.1.DomainIp

Query_Attr_FAPService_1_FAPControl_NR_AMFPoolConfigParam_1_AmfIP1                                                              Device.Services.FAPService.1.FAPControl.NR.AMFPoolConfigParam.1.AmfIP1
Query_Attr_FAPService_1_FAPControl_NR_AMFPoolConfigParam_1_AmfIP2                                                              Device.Services.FAPService.1.FAPControl.NR.AMFPoolConfigParam.1.AmfIP2
Query_Attr_FAPService_1_FAPControl_NR_AMFPoolConfigParam_1_AmfName                                                             Device.Services.FAPService.1.FAPControl.NR.AMFPoolConfigParam.1.AmfName
Query_Attr_FAPService_1_FAPControl_NR_AMFPoolConfigParam_1_PLMNID                                                              Device.Services.FAPService.1.FAPControl.NR.AMFPoolConfigParam.1.PLMNID
Query_Attr_FAPService_1_FAPControl_NR_AMFPoolConfigParam_1_RelativeAmfCapacity                                                 Device.Services.FAPService.1.FAPControl.NR.AMFPoolConfigParam.1.RelativeAmfCapacity
Query_Attr_FAPService_1_FAPControl_NR_AMFPoolConfigParam_1_GUAMI_1_AmfPointer                                                  Device.Services.FAPService.1.FAPControl.NR.AMFPoolConfigParam.1.GUAMI.1.AmfPointer
Query_Attr_FAPService_1_FAPControl_NR_AMFPoolConfigParam_1_GUAMI_1_AmfRegionID                                                 Device.Services.FAPService.1.FAPControl.NR.AMFPoolConfigParam.1.GUAMI.1.AmfRegionID
Query_Attr_FAPService_1_FAPControl_NR_AMFPoolConfigParam_1_GUAMI_1_AmfSetID                                                    Device.Services.FAPService.1.FAPControl.NR.AMFPoolConfigParam.1.GUAMI.1.AmfSetID

Query_Attr_FAPService_1_FAPControl_SelfConfig_Startup_FailureCause                                                             Device.Services.FAPService.1.FAPControl.SelfConfig.Startup.FailureCause
Query_Attr_FAPService_1_FAPControl_SelfConfig_Startup_StageStage                                                               Device.Services.FAPService.1.FAPControl.SelfConfig.Startup.Stage
Query_Attr_FAPService_1_FAPControl_SelfConfig_Startup_Status                                                                   Device.Services.FAPService.1.FAPControl.SelfConfig.Startup.Status

Query_Attr_FAPService_1_Transport_SCTP                                                                                         Device.Services.FAPService.1.Transport.SCTP.                10
Query_Attr_FAPService_1_Transport_SCTP_Enable                                                                                  Device.Services.FAPService.1.Transport.SCTP.Enable
Query_Attr_FAPService_1_Transport_SCTP_HBInterval                                                                              Device.Services.FAPService.1.Transport.SCTP.HBInterval
Query_Attr_FAPService_1_Transport_SCTP_MaxAssociationRetransmits                                                               Device.Services.FAPService.1.Transport.SCTP.MaxAssociationRetransmits
Query_Attr_FAPService_1_Transport_SCTP_MaxInitRetransmits                                                                      Device.Services.FAPService.1.Transport.SCTP.MaxInitRetransmits
Query_Attr_FAPService_1_Transport_SCTP_MaxPathRetransmits                                                                      Device.Services.FAPService.1.Transport.SCTP.MaxPathRetransmits
Query_Attr_FAPService_1_Transport_SCTP_RTOInitial                                                                              Device.Services.FAPService.1.Transport.SCTP.RTOInitial
Query_Attr_FAPService_1_Transport_SCTP_RTOMax                                                                                  Device.Services.FAPService.1.Transport.SCTP.RTOMax
Query_Attr_FAPService_1_Transport_SCTP_RTOMin                                                                                  Device.Services.FAPService.1.Transport.SCTP.RTOMin
Query_Attr_FAPService_1_Transport_SCTP_ValCookieLife                                                                           Device.Services.FAPService.1.Transport.SCTP.ValCookieLife
























