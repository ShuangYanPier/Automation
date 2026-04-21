*** Settings ***
Documentation
...  Case name: Query Name -> Service
...  Author: chuj@certusnet.com.cn
...  *How To execute test case:*
...  - cd d:/robot5g
...  debug the logical OK or Not
...  robot -t test_tl_info --dryrun --variable CONFIGURATION:testsuite.config.bj_10 -b log -d d:/results testsuite/Beijing/OMC
...  Run the case command:
...  robot -t test_tl_info --variable CONFIGURATION:testsuite.config.bj_10 -b log -L TRACE -d d:/results testsuite/Beijing/OMC
...  robot -t test_tl_info -L TRACE --variable CONFIGURATION:testsuite.config.bj_10 -d d:/results testsuite/Beijing/OMC
...  robot -i Service -L TRACE --variable CONFIGURATION:testsuite.config.bj_10 -d d:/results testsuite/Beijing/OMC/Query_Name

Resource          ./case_keyword.robot

Force Tags          BJ    OMC    Service    nextLevelFalse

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
#Query_Name_FAPService                                                               Device.Services.FAPService                                                                752
#Query_Name_FAPService_1                                                             Device.Services.FAPService.1                                                              752
Query_Name_FAPService1                                                              Device.Services.FAPService.                                                               751
Query_Name_FAPService_11                                                            Device.Services.FAPService.1.                                                             751
#Query_Name_FAPService_1_Capabilities                                                Device.Services.FAPService.1.Capabilities                                                 4
#Query_Name_FAPService_1_Capabilities_NR                                             Device.Services.FAPService.1.Capabilities.NR                                              3
Query_Name_FAPService_1_Capabilities1                                               Device.Services.FAPService.1.Capabilities.                                                3
Query_Name_FAPService_1_Capabilities_NR1                                            Device.Services.FAPService.1.Capabilities.NR.                                             2
Query_Name_FAPService_1_Capabilities_NR_NNSFSupported                               Device.Services.FAPService.1.Capabilities.NR.NNSFSupported                                1

#Query_Name_FAPService_1_CellConfig                                                  Device.Services.FAPService.1.CellConfig                                                   582
#Query_Name_FAPService_1_CellConfig_1                                                Device.Services.FAPService.1.CellConfig.1                                                 581
#Query_Name_FAPService_1_CellConfig_1_NR                                             Device.Services.FAPService.1.CellConfig.1.NR                                              580
#Query_Name_FAPService_1_CellConfig_1_NR_CN                                          Device.Services.FAPService.1.CellConfig.1.NR.CN                                           18
Query_Name_FAPService_1_CellConfig1                                                 Device.Services.FAPService.1.CellConfig.                                                  582
Query_Name_FAPService_1_CellConfig_11                                               Device.Services.FAPService.1.CellConfig.1.                                                581
Query_Name_FAPService_1_CellConfig_1_NR1                                            Device.Services.FAPService.1.CellConfig.1.NR.                                             580
Query_Name_FAPService_1_CellConfig_1_NR_CN1                                         Device.Services.FAPService.1.CellConfig.1.NR.CN.                                          18
Query_Name_FAPService_1_CellConfig_1_NR_CN_CellReservedForOtherUse                  Device.Services.FAPService.1.CellConfig.1.NR.CN.CellReservedForOtherUse                   1
Query_Name_FAPService_1_CellConfig_1_NR_CN_EmergencyAreaID                          Device.Services.FAPService.1.CellConfig.1.NR.CN.EmergencyAreaID                           1

#Query_Name_FAPService_1_CellConfig_1_NR_CN_PLMNLis    Device.Services.FAPService.1.CellConfig.1.NR.CN.PLMNList    3
Query_Name_FAPService_1_CellConfig_1_NR_CN_PLMNLis1    Device.Services.FAPService.1.CellConfig.1.NR.CN.PLMNList.    3
#Query_Name_FAPService_1_CellConfig_1_NR_CN_PLMNLis_1    Device.Services.FAPService.1.CellConfig.1.NR.CN.PLMNList.1    2
Query_Name_FAPService_1_CellConfig_1_NR_CN_PLMNLis_11    Device.Services.FAPService.1.CellConfig.1.NR.CN.PLMNList.1.    2
Query_Name_FAPService_1_CellConfig_1_NR_CN_PLMNList_1_CellReservedForOperatorUse    Device.Services.FAPService.1.CellConfig.1.NR.CN.PLMNList.1.CellReservedForOperatorUse     1
Query_Name_FAPService_1_CellConfig_1_NR_CN_TA_1_CellReservedForOperatorUse          Device.Services.FAPService.1.CellConfig.1.NR.CN.PLMNList.1.CellReservedForOperatorUse     1

#Query_Name_FAPService_1_CellConfig_1_NR_CN_TA    Device.Services.FAPService.1.CellConfig.1.NR.CN.TA    12
Query_Name_FAPService_1_CellConfig_1_NR_CN_TA1    Device.Services.FAPService.1.CellConfig.1.NR.CN.TA.    12
#Query_Name_FAPService_1_CellConfig_1_NR_CN_TA_1    Device.Services.FAPService.1.CellConfig.1.NR.CN.TA.1    11
Query_Name_FAPService_1_CellConfig_1_NR_CN_TA_11    Device.Services.FAPService.1.CellConfig.1.NR.CN.TA.1.    11
Query_Name_FAPService_1_CellConfig_1_NR_CN_TA_1_NrcellIdentity                      Device.Services.FAPService.1.CellConfig.1.NR.CN.TA.1.NrcellIdentity                       1
Query_Name_FAPService_1_CellConfig_1_NR_CN_TA_1_Ranac                               Device.Services.FAPService.1.CellConfig.1.NR.CN.TA.1.Ranac                                1
Query_Name_FAPService_1_CellConfig_1_NR_CN_TA_1_TAC                                 Device.Services.FAPService.1.CellConfig.1.NR.CN.TA.1.TAC                                  1
#Query_Name_FAPService_1_CellConfig_1_NR_CN_TA_1_PLMNList    Device.Services.FAPService.1.CellConfig.1.NR.CN.TA.1.PLMNList    6
Query_Name_FAPService_1_CellConfig_1_NR_CN_TA_1_PLMNList1    Device.Services.FAPService.1.CellConfig.1.NR.CN.TA.1.PLMNList.    6
#Query_Name_FAPService_1_CellConfig_1_NR_CN_TA_1_PLMNList_1    Device.Services.FAPService.1.CellConfig.1.NR.CN.TA.1.PLMNList.1    5
Query_Name_FAPService_1_CellConfig_1_NR_CN_TA_1_PLMNList1_11    Device.Services.FAPService.1.CellConfig.1.NR.CN.TA.1.PLMNList.1.    5
Query_Name_FAPService_1_CellConfig_1_NR_CN_TA_1_PLMNList_1_PLMNID    Device.Services.FAPService.1.CellConfig.1.NR.CN.TA.1.PLMNList.1.PLMNID    1
#Query_Name_FAPService_1_CellConfig_1_NR_CN_TA_1_PLMNList_1_SliceList    Device.Services.FAPService.1.CellConfig.1.NR.CN.TA.1.PLMNList.1.SliceList    3
Query_Name_FAPService_1_CellConfig_1_NR_CN_TA_1_PLMNList_1_SliceList1    Device.Services.FAPService.1.CellConfig.1.NR.CN.TA.1.PLMNList.1.SliceList.    3
#Query_Name_FAPService_1_CellConfig_1_NR_CN_TA_1_PLMNList_1_SliceList_1    Device.Services.FAPService.1.CellConfig.1.NR.CN.TA.1.PLMNList.1.SliceList.1    2
Query_Name_FAPService_1_CellConfig_1_NR_CN_TA_1_PLMNList_1_SliceList_11    Device.Services.FAPService.1.CellConfig.1.NR.CN.TA.1.PLMNList.1.SliceList.1.    2
Query_Name_FAPService_1_CellConfig_1_NR_CN_TA_1_PLMNList_1_SliceList_1_SNSSAI    Device.Services.FAPService.1.CellConfig.1.NR.CN.TA.1.PLMNList.1.SliceList.1.SNSSAI    1

#Query_Name_FAPService_1_CellConfig_1_Capabilities    Device.Services.FAPService.1.CellConfig.1.NR.Capabilities    6
Query_Name_FAPService_1_CellConfig_1_Capabilities1    Device.Services.FAPService.1.CellConfig.1.NR.Capabilities.    6
Query_Name_FAPService_1_CellConfig_1_Capabilities_MaxUEsServed                      Device.Services.FAPService.1.CellConfig.1.NR.Capabilities.MaxUEsServed                           1
Query_Name_FAPService_1_CellConfig_1_Capabilities_NoisePwdBm                        Device.Services.FAPService.1.CellConfig.1.NR.Capabilities.NoisePwdBm                             1
Query_Name_FAPService_1_CellConfig_1_Capabilities_PRBNum                            Device.Services.FAPService.1.CellConfig.1.NR.Capabilities.PRBNum                                 1
Query_Name_FAPService_1_CellConfig_1_Capabilities_SupportActiveRRCNumbers           Device.Services.FAPService.1.CellConfig.1.NR.Capabilities.SupportActiveRRCNumbers                1
Query_Name_FAPService_1_CellConfig_1_Capabilities_UeInactiveTimer                   Device.Services.FAPService.1.CellConfig.1.NR.Capabilities.UeInactiveTimer                        1

#Query_Name_FAPService_1_CellConfig_1_NR_RAN    Device.Services.FAPService.1.CellConfig.1.NR.RAN    861
Query_Name_FAPService_1_CellConfig_1_NR_RAN1    Device.Services.FAPService.1.CellConfig.1.NR.RAN.    861
Query_Name_FAPService_1_CellConfig_1_NR_RAN_MaxTxPower                                 Device.Services.FAPService.1.CellConfig.1.NR.RAN.MaxTxPower                                      1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_OpState                                    Device.Services.FAPService.1.CellConfig.1.NR.RAN.OpState                                         1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_RouteIndexList                             Device.Services.FAPService.1.CellConfig.1.NR.RAN.RouteIndexList                                  1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_RuList                                     Device.Services.FAPService.1.CellConfig.1.NR.RAN.RuList                                          1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_UserLabel                                  Device.Services.FAPService.1.CellConfig.1.NR.RAN.UserLabel                                       1

#Query_Name_FAPService_1_CellConfig_1_NR_RAN_CellEnable    Device.Services.FAPService.1.CellConfig.1.NR.RAN.CellEnable    2
Query_Name_FAPService_1_CellConfig_1_NR_RAN_CellEnable1    Device.Services.FAPService.1.CellConfig.1.NR.RAN.CellEnable.    2
Query_Name_FAPService_1_CellConfig_1_NR_RAN_CellEnable_AdminState                      Device.Services.FAPService.1.CellConfig.1.NR.RAN.CellEnable.AdminState                           1

#Query_Name_FAPService_1_CellConfig_1_NR_RAN_CellRestriction    Device.Services.FAPService.1.CellConfig.1.NR.RAN.CellRestriction    2
Query_Name_FAPService_1_CellConfig_1_NR_RAN_CellRestriction1    Device.Services.FAPService.1.CellConfig.1.NR.RAN.CellRestriction.    2
Query_Name_FAPService_1_CellConfig_1_NR_RAN_CellRestriction_CellBarred                 Device.Services.FAPService.1.CellConfig.1.NR.RAN.CellRestriction.CellBarred                      1

#Query_Name_FAPService_1_CellConfig_1_NR_RAN_CipheringAlgorithm_Nea0Enable    Device.Services.FAPService.1.CellConfig.1.NR.RAN.CipheringAlgorithm    5
Query_Name_FAPService_1_CellConfig_1_NR_RAN_CipheringAlgorithm_Nea0Enable1    Device.Services.FAPService.1.CellConfig.1.NR.RAN.CipheringAlgorithm.    5
Query_Name_FAPService_1_CellConfig_1_NR_RAN_CipheringAlgorithm_Nea0Enable              Device.Services.FAPService.1.CellConfig.1.NR.RAN.CipheringAlgorithm.Nea0Enable                   1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_CipheringAlgorithm_Nea1Enable              Device.Services.FAPService.1.CellConfig.1.NR.RAN.CipheringAlgorithm.Nea1Enable                   1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_CipheringAlgorithm_Nea2Enable              Device.Services.FAPService.1.CellConfig.1.NR.RAN.CipheringAlgorithm.Nea2Enable                   1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_CipheringAlgorithm_Nea3Enable              Device.Services.FAPService.1.CellConfig.1.NR.RAN.CipheringAlgorithm.Nea3Enable                   1

#Query_Name_FAPService_1_CellConfig_1_NR_RAN_Common     Device.Services.FAPService.1.CellConfig.1.NR.RAN.Common    2
Query_Name_FAPService_1_CellConfig_1_NR_RAN_Common     Device.Services.FAPService.1.CellConfig.1.NR.RAN.Common.    2
Query_Name_FAPService_1_CellConfig_1_NR_RAN_Common_cellType                            Device.Services.FAPService.1.CellConfig.1.NR.RAN.Common.cellType                                 1

#Query_Name_FAPService_1_CellConfig_1_NR_RAN_Drx    Device.Services.FAPService.1.CellConfig.1.NR.RAN.Drx    8
Query_Name_FAPService_1_CellConfig_1_NR_RAN_Drx1    Device.Services.FAPService.1.CellConfig.1.NR.RAN.Drx.    8
#Query_Name_FAPService_1_CellConfig_1_NR_RAN_Drx_1    Device.Services.FAPService.1.CellConfig.1.NR.RAN.Drx.1    7
Query_Name_FAPService_1_CellConfig_1_NR_RAN_Drx_11    Device.Services.FAPService.1.CellConfig.1.NR.RAN.Drx.1.    7
Query_Name_FAPService_1_CellConfig_1_NR_RAN_Drx_1_DrxAlgoSwitch                        Device.Services.FAPService.1.CellConfig.1.NR.RAN.Drx.1.DrxAlgoSwitch                             1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_Drx_1_DrxInactivityTimer                   Device.Services.FAPService.1.CellConfig.1.NR.RAN.Drx.1.DrxInactivityTimer                        1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_Drx_1_DrxLongCycle                         Device.Services.FAPService.1.CellConfig.1.NR.RAN.Drx.1.DrxLongCycle                              1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_Drx_1_DrxonDurationTimer                   Device.Services.FAPService.1.CellConfig.1.NR.RAN.Drx.1.DrxonDurationTimer                        1
#Query_Name_FAPService_1_CellConfig__NR1_RAN_Drx_1_PLMNList                             Device.Services.FAPService.1.CellConfig.1.NR.RAN.Drx.1.PLMNList.                                1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_Drx_1_QCI                                  Device.Services.FAPService.1.CellConfig.1.NR.RAN.Drx.1.QCI                                       1

#Query_Name_FAPService_1_CellConfig_1_NR_RAN_EnergySaveParam      Device.Services.FAPService.1.CellConfig.1.NR.RAN.EnergySaveParam    8
Query_Name_FAPService_1_CellConfig_1_NR_RAN_EnergySaveParam1      Device.Services.FAPService.1.CellConfig.1.NR.RAN.EnergySaveParam.    8
Query_Name_FAPService_1_CellConfig_1_NR_RAN_EnergySaveParam_EnergySavingDelayTime      Device.Services.FAPService.1.CellConfig.1.NR.RAN.EnergySaveParam.EnergySavingDelayTime           1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_EnergySaveParam_EnergySavingStage          Device.Services.FAPService.1.CellConfig.1.NR.RAN.EnergySaveParam.EnergySavingStage               1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_EnergySaveParam_EnergySavingTime           Device.Services.FAPService.1.CellConfig.1.NR.RAN.EnergySaveParam.EnergySavingTime                1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_EnergySaveParam_EnergySavingType           Device.Services.FAPService.1.CellConfig.1.NR.RAN.EnergySaveParam.EnergySavingType                1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_EnergySaveParam_PrbLowThreshold            Device.Services.FAPService.1.CellConfig.1.NR.RAN.EnergySaveParam.PrbLowThreshold                 1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_EnergySaveParam_PrbLowThresholdUL          Device.Services.FAPService.1.CellConfig.1.NR.RAN.EnergySaveParam.PrbLowThresholdUL               1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_EnergySaveParam_RRCLowThreshold            Device.Services.FAPService.1.CellConfig.1.NR.RAN.EnergySaveParam.RRCLowThreshold                 1

#Query_Name_FAPService_1_CellConfig_1_NR_RAN_IntegrityProtAlgorithm          Device.Services.FAPService.1.CellConfig.1.NR.RAN.IntegrityProtAlgorithm    5
Query_Name_FAPService_1_CellConfig_1_NR_RAN_IntegrityProtAlgorithm1          Device.Services.FAPService.1.CellConfig.1.NR.RAN.IntegrityProtAlgorithm.    5
Query_Name_FAPService_1_CellConfig_1_NR_RAN_IntegrityProtAlgorithm_Nia0Enable          Device.Services.FAPService.1.CellConfig.1.NR.RAN.IntegrityProtAlgorithm.Nia0Enable               1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_IntegrityProtAlgorithm_Nia1Enable          Device.Services.FAPService.1.CellConfig.1.NR.RAN.IntegrityProtAlgorithm.Nia1Enable               1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_IntegrityProtAlgorithm_Nia2Enable          Device.Services.FAPService.1.CellConfig.1.NR.RAN.IntegrityProtAlgorithm.Nia2Enable               1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_IntegrityProtAlgorithm_Nia3Enable          Device.Services.FAPService.1.CellConfig.1.NR.RAN.IntegrityProtAlgorithm.Nia3Enable               1

#Query_Name_FAPService_1_CellConfig_1_NR_RAN_Mobility     Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility    451
Query_Name_FAPService_1_CellConfig_1_NR_RAN_Mobility1     Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.    451
#Query_Name_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode    Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode    400
Query_Name_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode1    Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.    380
#Query_Name_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_IRAT    Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.IRAT    90
Query_Name_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_IRAT1    Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.IRAT.    90
#Query_Name_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_IRAT_B1MeasureCtrl    Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.IRAT.B1MeasureCtrl     40
Query_Name_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_IRAT_B1MeasureCtrl1    Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.IRAT.B1MeasureCtrl.     40
#Query_Name_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_IRAT_B1MeasureCtrl_1    Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.IRAT.B1MeasureCtrl     39
Query_Name_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_IRAT_B1MeasureCtrl_11    Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.IRAT.B1MeasureCtrl.     39
Query_Name_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_IRAT_B1MeasureCtrl_1_B1ThresholdEUTRARsrp    Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.IRAT.B1MeasureCtrl.1.B1ThresholdEUTRARsrp                             1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_IRAT_B1MeasureCtrl_1_B1ThresholdEUTRARsrq    Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.IRAT.B1MeasureCtrl.1.B1ThresholdEUTRARsrq                             1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_IRAT_B1MeasureCtrl_1_B1ThresholdEUTRASinr    Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.IRAT.B1MeasureCtrl.1.B1ThresholdEUTRASinr                             1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_IRAT_B1MeasureCtrl_1_Enable                  Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.IRAT.B1MeasureCtrl.1.Enable                                           1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_IRAT_B1MeasureCtrl_1_Hysteresis              Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.IRAT.B1MeasureCtrl.1.Hysteresis                                       1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_IRAT_B1MeasureCtrl_1_MaxReportCells          Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.IRAT.B1MeasureCtrl.1.MaxReportCells                                   1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_IRAT_B1MeasureCtrl_1_MeasurePurpose          Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.IRAT.B1MeasureCtrl.1.MeasurePurpose                                   1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_IRAT_B1MeasureCtrl_1_ReportAmount            Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.IRAT.B1MeasureCtrl.1.ReportAmount                                     1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_IRAT_B1MeasureCtrl_1_ReportInterval          Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.IRAT.B1MeasureCtrl.1.ReportInterval                                   1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_IRAT_B1MeasureCtrl_1_ReportOnLeave           Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.IRAT.B1MeasureCtrl.1.ReportOnLeave                                    1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_IRAT_B1MeasureCtrl_1_ReportQuantity          Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.IRAT.B1MeasureCtrl.1.ReportQuantity                                   1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_IRAT_B1MeasureCtrl_1_TimeToTrigger           Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.IRAT.B1MeasureCtrl.1.TimeToTrigger                                    1

#Query_Name_FAPService_1_CellConfig_1_NR_RAN      Device.Services.FAPService.1.CellConfig.1.NR.RAN.PCCHConfig     5
Query_Name_FAPService_1_CellConfig_1_NR_RAN1      Device.Services.FAPService.1.CellConfig.1.NR.RAN.PCCHConfig.     5
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PCCHConfig                                                     Device.Services.FAPService.1.CellConfig.1.NR.RAN.PCCHConfig.DefaultPagingCycle                                                           1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_N                                                              Device.Services.FAPService.1.CellConfig.1.NR.RAN.PCCHConfig.N                                                                            2
Query_Name_FAPService_1_CellConfig_1_NR_RAN_Ns                                                             Device.Services.FAPService.1.CellConfig.1.NR.RAN.PCCHConfig.Ns                                                                           1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PagingFrameOffset                                              Device.Services.FAPService.1.CellConfig.1.NR.RAN.PCCHConfig.PagingFrameOffset                                                            1

#Query_Name_FAPService_1_CellConfig_1_NR_RAN_PDCP    Device.Services.FAPService.1.CellConfig.1.NR.RAN.PDCP    5
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PDCP1    Device.Services.FAPService.1.CellConfig.1.NR.RAN.PDCP.    5
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PDCP_1_DiscardTimer                                            Device.Services.FAPService.1.CellConfig.1.NR.RAN.PDCP.1.DiscardTimer                                                                     1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PDCP_1_PdcpSnSizeDL                                            Device.Services.FAPService.1.CellConfig.1.NR.RAN.PDCP.1.PdcpSnSizeDL                                                                     1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PDCP_1_PdcpSnSizeUL                                            Device.Services.FAPService.1.CellConfig.1.NR.RAN.PDCP.1.PdcpSnSizeUL                                                                     1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PDCP_1_QCI                                                     Device.Services.FAPService.1.CellConfig.1.NR.RAN.PDCP.1.QCI                                                                              1

Query_Name_FAPService_1_CellConfig_1_NR_RAN_PDCP_2_DiscardTimer                                            Device.Services.FAPService.1.CellConfig.1.NR.RAN.PDCP.2.DiscardTimer                                                                     1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PDCP_2_PdcpSnSizeDL                                            Device.Services.FAPService.1.CellConfig.1.NR.RAN.PDCP.2.PdcpSnSizeDL                                                                     1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PDCP_2_PdcpSnSizeUL                                            Device.Services.FAPService.1.CellConfig.1.NR.RAN.PDCP.2.PdcpSnSizeUL                                                                     1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PDCP_2_QCI                                                     Device.Services.FAPService.1.CellConfig.1.NR.RAN.PDCP.2.QCI                                                                              1

Query_Name_FAPService_1_CellConfig_1_NR_RAN_PDCP_3_DiscardTimer                                            Device.Services.FAPService.1.CellConfig.1.NR.RAN.PDCP.3.DiscardTimer                                                                     1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PDCP_3_PdcpSnSizeDL                                            Device.Services.FAPService.1.CellConfig.1.NR.RAN.PDCP.3.PdcpSnSizeDL                                                                     1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PDCP_3_PdcpSnSizeUL                                            Device.Services.FAPService.1.CellConfig.1.NR.RAN.PDCP.3.PdcpSnSizeUL                                                                     1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PDCP_3_QCI                                                     Device.Services.FAPService.1.CellConfig.1.NR.RAN.PDCP.3.QCI                                                                              1

Query_Name_FAPService_1_CellConfig_1_NR_RAN_PDCP_4_DiscardTimer                                            Device.Services.FAPService.1.CellConfig.1.NR.RAN.PDCP.4.DiscardTimer                                                                     1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PDCP_4_PdcpSnSizeDL                                            Device.Services.FAPService.1.CellConfig.1.NR.RAN.PDCP.4.PdcpSnSizeDL                                                                     1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PDCP_4_PdcpSnSizeUL                                            Device.Services.FAPService.1.CellConfig.1.NR.RAN.PDCP.4.PdcpSnSizeUL                                                                     1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PDCP_4_QCI                                                     Device.Services.FAPService.1.CellConfig.1.NR.RAN.PDCP.4.QCI                                                                              1

#Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY    Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY    212
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY1    Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.    212
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_DmrsTypeAPosition                                              Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.DmrsTypeAPosition                                                            1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_SubCarrierSpacingCommon                                        Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.SubCarrierSpacingCommon                                                      1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_TimeAlignmentTimerCommon                                       Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.TimeAlignmentTimerCommon                                                     1

#Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_Antenna    Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.Antenna    3
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_Antenna1    Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.Antenna.    3
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_Antenna_NumOfRxAntenna                                         Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.Antenna.NumOfRxAntenna                                                       1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_Antenna_NumOfTxAntenna                                         Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.Antenna.NumOfTxAntenna                                                       1

#Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP    Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP    176
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP1    Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.    176
#Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL    Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL    79
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL1    Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.    79
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_Bandwidth                                          Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.Bandwidth                                                        1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_CyclicPrefix                                       Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.CyclicPrefix                                                     1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_DlBWPId                                            Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.DlBWPId                                                          1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_StartPrbPosition                                   Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.StartPrbPosition                                                 1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_SubcarrierSpacing                                  Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.SubcarrierSpacing                                                1

#Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDCCH    Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDCCH    52
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDCCH1    Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDCCH.    52
#Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDCCH_CommonControlResourceSet    Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDCCH.CommonControlResourceSet    11
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDCCH_CommonControlResourceSet1    Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDCCH.CommonControlResourceSet.    11
#Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDCCH_CommonControlResourceSet_CceRegMappingType    Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDCCH.CommonControlResourceSet.CceRegMappingType    5
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDCCH_CommonControlResourceSet_CceRegMappingType1    Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDCCH.CommonControlResourceSet.CceRegMappingType.     5
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDCCH_CommonControlResourceSet_CceRegMappingType_InterleaverSize    Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDCCH.CommonControlResourceSet.CceRegMappingType.InterleaverSize                  1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDCCH_CommonControlResourceSet_CceRegMappingType_RegBundleSize      Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDCCH.CommonControlResourceSet.CceRegMappingType.RegBundleSize                    1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDCCH_CommonControlResourceSet_CceRegMappingType_RegType            Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDCCH.CommonControlResourceSet.CceRegMappingType.RegType                          1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDCCH_CommonControlResourceSet_CceRegMappingType_ShiftIndex         Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDCCH.CommonControlResourceSet.CceRegMappingType.ShiftIndex                       1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDCCH_CommonControlResourceSet_ControlResourceSetId                 Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDCCH.CommonControlResourceSet.ControlResourceSetId                               1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDCCH_CommonControlResourceSet_Duration                             Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDCCH.CommonControlResourceSet.Duration                                           1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDCCH_CommonControlResourceSet_FrequencyDomainResources             Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDCCH.CommonControlResourceSet.FrequencyDomainResources                           1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDCCH_CommonControlResourceSet_PdcchDMRSScramblingID                Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDCCH.CommonControlResourceSet.PdcchDMRSScramblingID                              1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDCCH_CommonControlResourceSet_PrecoderGranularity                  Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDCCH.CommonControlResourceSet.PrecoderGranularity                                1

#Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDCCH_CommonSearchSpaceList    Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDCCH.CommonSearchSpaceList    17
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDCCH_CommonSearchSpaceList1    Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDCCH.CommonSearchSpaceList.    17
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDCCH_CommonSearchSpaceList_2_ControlResourceSetId                 Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDCCH.CommonSearchSpaceList.2.ControlResourceSetId                                 1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDCCH_CommonSearchSpaceList_2_DciFormat00And10En                   Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDCCH.CommonSearchSpaceList.2.DciFormat00And10En                                   1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDCCH_CommonSearchSpaceList_2_Duration                             Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDCCH.CommonSearchSpaceList.2.Duration                                             1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDCCH_CommonSearchSpaceList_2_MonitoringSlotOffset                 Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDCCH.CommonSearchSpaceList.2.MonitoringSlotOffset                                 1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDCCH_CommonSearchSpaceList_2_MonitoringSlotPeriodicity            Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDCCH.CommonSearchSpaceList.2.MonitoringSlotPeriodicity                            1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDCCH_CommonSearchSpaceList_2_MonitoringSymbolsWithinSlot          Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDCCH.CommonSearchSpaceList.2.MonitoringSymbolsWithinSlot                          1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDCCH_CommonSearchSpaceList_2_SearchSpaceId                        Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDCCH.CommonSearchSpaceList.2.SearchSpaceId                                        1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDCCH_CommonSearchSpaceList_2_SearchSpaceType                      Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDCCH.CommonSearchSpaceList.2.SearchSpaceType                                      1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDCCH_CommonSearchSpaceList_2_UeSpecificDciFormats                 Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDCCH.CommonSearchSpaceList.2.UeSpecificDciFormats                                 1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDCCH_CommonSearchSpaceList_2_nrofCandidates_AggregationLevel1     Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDCCH.CommonSearchSpaceList.2.nrofCandidates.AggregationLevel1                     2
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDCCH_CommonSearchSpaceList_2_nrofCandidates_AggregationLevel16    Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDCCH.CommonSearchSpaceList.2.nrofCandidates.AggregationLevel16                    1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDCCH_CommonSearchSpaceList_2_nrofCandidates_AggregationLevel2     Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDCCH.CommonSearchSpaceList.2.nrofCandidates.AggregationLevel2                     1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDCCH_CommonSearchSpaceList_2_nrofCandidates_AggregationLevel4     Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDCCH.CommonSearchSpaceList.2.nrofCandidates.AggregationLevel4                     1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDCCH_CommonSearchSpaceList_2_nrofCandidates_AggregationLevel8     Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDCCH.CommonSearchSpaceList.2.nrofCandidates.AggregationLevel8                     1

#Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDCCH_PDCCHConfigCommon    Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDCCH.PDCCHConfigCommon    7
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDCCH_PDCCHConfigCommon1    Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDCCH.PDCCHConfigCommon.    7
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDCCH_PDCCHConfigCommon_ControlResourceSetZero                     Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDCCH.PDCCHConfigCommon.ControlResourceSetZero                                     1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDCCH_PDCCHConfigCommon_PagingSearchSpace                          Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDCCH.PDCCHConfigCommon.PagingSearchSpace                                          1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDCCH_PDCCHConfigCommon_RaSearchSpace                              Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDCCH.PDCCHConfigCommon.RaSearchSpace                                              1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDCCH_PDCCHConfigCommon_SearchSpaceOtherSystemInformation          Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDCCH.PDCCHConfigCommon.SearchSpaceOtherSystemInformation                          1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDCCH_PDCCHConfigCommon_SearchSpaceSIB1                            Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDCCH.PDCCHConfigCommon.SearchSpaceSIB1                                            1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDCCH_PDCCHConfigCommon_SearchSpaceZero                            Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDCCH.PDCCHConfigCommon.SearchSpaceZero                                            1

#Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDSCH    Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDSCH     20
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDSCH1    Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDSCH.     20
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDSCH_DlAdditionalDmrsPos                                          Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDSCH.DlAdditionalDmrsPos                                                          1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDSCH_DlDmrsMaxLength                                              Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDSCH.DlDmrsMaxLength                                                              1

#Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDSCH_PDSCHTimeDomainResourceAllocationList    Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDSCH.PDSCHTimeDomainResourceAllocationList    5
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDSCH_PDSCHTimeDomainResourceAllocationList1    Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDSCH.PDSCHTimeDomainResourceAllocationList.    5
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDSCH_PDSCHTimeDomainResourceAllocationList_1_k0                   Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDSCH.PDSCHTimeDomainResourceAllocationList.1.K0                                   1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDSCH_PDSCHTimeDomainResourceAllocationList_1_MappingType          Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDSCH.PDSCHTimeDomainResourceAllocationList.1.MappingType                          1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDSCH_PDSCHTimeDomainResourceAllocationList_1_StartSymbolAndLength    Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDSCH.PDSCHTimeDomainResourceAllocationList.1.StartSymbolAndLength              1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDSCH_PDSCHTimeDomainResourceAllocationList_2_k0                   Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDSCH.PDSCHTimeDomainResourceAllocationList.2.K0                                   1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDSCH_PDSCHTimeDomainResourceAllocationList_2_MappingType          Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDSCH.PDSCHTimeDomainResourceAllocationList.2.MappingType                          1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDSCH_PDSCHTimeDomainResourceAllocationList_2_StartSymbolAndLength    Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDSCH.PDSCHTimeDomainResourceAllocationList.2.StartSymbolAndLength              1

#Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL    Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL    96
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL1    Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.    96
#Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1    Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1    95
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_11    Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.    95
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_Bandwidth                                                          Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.Bandwidth                                                                          1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_CyclicPrefix                                                       Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.CyclicPrefix                                                                       1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_SrsAlpha                                                           Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.SrsAlpha                                                                           1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_SrsP0                                                              Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.SrsP0                                                                              1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_SrsPowerControlAdjustmentStates                                    Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.SrsPowerControlAdjustmentStates                                                    1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_StartPrbPosition                                                   Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.StartPrbPosition                                                                   1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_SubcarrierSpacing                                                  Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.SubcarrierSpacing                                                                  1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_UlBWPId                                                            Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.UlBWPId                                                                            1

#Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_ConfiguredGrantConfig    Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.ConfiguredGrantConfig    2
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_ConfiguredGrantConfig1    Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.ConfiguredGrantConfig.    2
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_ConfiguredGrantConfig_PowerControlLoopToUse                        Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.ConfiguredGrantConfig.PowerControlLoopToUse                                        1

#Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUCCH    Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUCCH    2
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUCCH1    Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUCCH.    2
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUCCH_PucchRBNum                                                   Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUCCH.PucchRBNum                                                                   1

#Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUCCHConfigCommon    Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUCCHConfigCommon    5
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUCCHConfigCommon1    Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUCCHConfigCommon.    5
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUCCHConfigCommon_HoppingId                                        Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUCCHConfigCommon.HoppingId                                                        1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUCCHConfigCommon_P0nominal                                        Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUCCHConfigCommon.P0nominal                                                        1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUCCHConfigCommon_PucchGroupHopping                                Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUCCHConfigCommon.PucchGroupHopping                                                1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUCCHConfigCommon_PucchResourceCommon                              Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUCCHConfigCommon.PucchResourceCommon                                              1

#Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUCCHPowerControl    Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUCCHPowerControl    7
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUCCHPowerControl1    Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUCCHPowerControl.    7
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUCCHPowerControl_DeltaFPUCCHf0                                    Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUCCHPowerControl.DeltaFPUCCHf0                                                    1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUCCHPowerControl_DeltaFPUCCHf1                                    Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUCCHPowerControl.DeltaFPUCCHf1                                                    1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUCCHPowerControl_DeltaFPUCCHf2                                    Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUCCHPowerControl.DeltaFPUCCHf2                                                    1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUCCHPowerControl_DeltaFPUCCHf3                                    Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUCCHPowerControl.DeltaFPUCCHf3                                                    1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUCCHPowerControl_DeltaFPUCCHf4                                    Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUCCHPowerControl.DeltaFPUCCHf4                                                    1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUCCHPowerControl_PucchPcSwitch                                    Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUCCHPowerControl.PucchPcSwitch                                                    1

#Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUSCH    Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUSCH    4
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUSCH1    Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUSCH.    4
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUSCH_UlAdditionalDmrsPos                                          Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUSCH.UlAdditionalDmrsPos                                                          1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUSCH_UlDmrsMaxLength                                              Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUSCH.UlDmrsMaxLength                                                              1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUSCH_UlTimeAlignmentTimer                                         Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUSCH.UlTimeAlignmentTimer                                                         1

#Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUSCHConfigCommon    Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUSCHConfigCommon    4
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUSCHConfigCommon1    Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUSCHConfigCommon.    4
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUSCHConfigCommon_GroupHoppingEnabledTransformPrecoding            Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUSCHConfigCommon.GroupHoppingEnabledTransformPrecoding                            1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUSCHConfigCommon_Msg3DeltaPreamble                                Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUSCHConfigCommon.Msg3DeltaPreamble                                                1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUSCHConfigCommon_P0NominalWithGrant                               Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUSCHConfigCommon.P0NominalWithGrant                                               1

#Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUSCHPowerControl    Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUSCHPowerControl    6
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUSCHPowerControl1    Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUSCHPowerControl.    6
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUSCHPowerControl_DeltaMCS                                         Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUSCHPowerControl.DeltaMCS                                                         1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUSCHPowerControl_Msg3Alpha                                        Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUSCHPowerControl.Msg3Alpha                                                        1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUSCHPowerControl_P0NominalWithoutGrant                            Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUSCHPowerControl.P0NominalWithoutGrant                                            1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUSCHPowerControl_PuschPcSwitch                                    Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUSCHPowerControl.PuschPcSwitch                                                    1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUSCHPowerControl_TwoPUSCHPCAdjustmentStates                       Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUSCHPowerControl.TwoPUSCHPCAdjustmentStates                                       1

#Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUSCHTimeDomainAllocationList    Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUSCHTimeDomainAllocationList    5
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUSCHTimeDomainAllocationList1    Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUSCHTimeDomainAllocationList.    5
#Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUSCHTimeDomainAllocationList_1    Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUSCHTimeDomainAllocationList.1    4
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUSCHTimeDomainAllocationList_11    Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUSCHTimeDomainAllocationList.1.    4
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUSCHTimeDomainAllocationList_1_K2                                 Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUSCHTimeDomainAllocationList.1.K2                                                 1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUSCHTimeDomainAllocationList_1_MappingType                        Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUSCHTimeDomainAllocationList.1.MappingType                                        1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUSCHTimeDomainAllocationList_1_StartSymbolAndLength               Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUSCHTimeDomainAllocationList.1.StartSymbolAndLength                               1

Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUSCHTimeDomainAllocationList_2_K2                                 Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUSCHTimeDomainAllocationList.2.K2                                                 1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUSCHTimeDomainAllocationList_2_MappingType                        Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUSCHTimeDomainAllocationList.2.MappingType                                        1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUSCHTimeDomainAllocationList_2_StartSymbolAndLength               Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUSCHTimeDomainAllocationList.2.StartSymbolAndLength                               1

#Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_RACHConfigCommon    Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.RACHConfigCommon    14
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_RACHConfigCommon1    Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.RACHConfigCommon.    14
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_RACHConfigCommon_CBPreamblesPerSSB                                 Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.RACHConfigCommon.CBPreamblesPerSSB                                                 1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_RACHConfigCommon_MessagePowerOffsetGroupB                          Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.RACHConfigCommon.MessagePowerOffsetGroupB                                          1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_RACHConfigCommon_Msg1SubcarrierSpacing                             Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.RACHConfigCommon.Msg1SubcarrierSpacing                                             1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_RACHConfigCommon_Msg3TransformPrecoder                             Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.RACHConfigCommon.Msg3TransformPrecoder                                             1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_RACHConfigCommon_NumberOfRAPreamblesGroupA                         Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.RACHConfigCommon.NumberOfRAPreamblesGroupA                                         1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_RACHConfigCommon_RaContentionResolutionTimer                       Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.RACHConfigCommon.RaContentionResolutionTimer                                       1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_RACHConfigCommon_RaMsg3SizeGroupA                                  Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.RACHConfigCommon.RaMsg3SizeGroupA                                                  1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_RACHConfigCommon_RestrictedSetConfig                               Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.RACHConfigCommon.RestrictedSetConfig                                               1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_RACHConfigCommon_RootSequenceIndex                                 Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.RACHConfigCommon.RootSequenceIndex                                                 1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_RACHConfigCommon_RootType                                          Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.RACHConfigCommon.RootType                                                          1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_RACHConfigCommon_RsrpThresholdSSB                                  Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.RACHConfigCommon.RsrpThresholdSSB                                                  1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_RACHConfigCommon_SSBPerRACHOccasionChoice                          Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.RACHConfigCommon.SSBPerRACHOccasionChoice                                          1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_RACHConfigCommon_TotalNumberOfRAPreambles                          Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.RACHConfigCommon.TotalNumberOfRAPreambles                                          1

#Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_RACHConfigGeneric    Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.RACHConfigGeneric    9
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_RACHConfigGeneric    Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.RACHConfigGeneric.    9
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_RACHConfigGeneric_Msg1FDM                                          Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.RACHConfigGeneric.Msg1FDM                                                          1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_RACHConfigGeneric_Msg1FrequencyStart                               Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.RACHConfigGeneric.Msg1FrequencyStart                                               1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_RACHConfigGeneric_PowerRampingStep                                 Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.RACHConfigGeneric.PowerRampingStep                                                 1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_RACHConfigGeneric_PrachConfigurationIndex                          Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.RACHConfigGeneric.PrachConfigurationIndex                                          1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_RACHConfigGeneric_PreambleReceivedTargetPower                      Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.RACHConfigGeneric.PreambleReceivedTargetPower                                      1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_RACHConfigGeneric_PreambleTransMax                                 Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.RACHConfigGeneric.PreambleTransMax                                                 1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_RACHConfigGeneric_RaResponseWindow                                 Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.RACHConfigGeneric.RaResponseWindow                                                 1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_RACHConfigGeneric_ZeroCorrelationZoneConfig                        Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.RACHConfigGeneric.ZeroCorrelationZoneConfig                                        1

#Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_FrequencyInfoDLSIB    Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.FrequencyInfoDLSIB    4
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_FrequencyInfoDLSIB1    Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.FrequencyInfoDLSIB.    4
#Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_FrequencyInfoDLSIB_MultiFrequencyBandListNRSIB    Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.FrequencyInfoDLSIB.MultiFrequencyBandListNRSIB    3
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_FrequencyInfoDLSIB_MultiFrequencyBandListNRSIB1    Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.FrequencyInfoDLSIB.MultiFrequencyBandListNRSIB.    3
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_FrequencyInfoDLSIB_MultiFrequencyBandListNRSIB_1    Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.FrequencyInfoDLSIB.MultiFrequencyBandListNRSIB.1    2
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_FrequencyInfoDLSIB_MultiFrequencyBandListNRSIB_11    Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.FrequencyInfoDLSIB.MultiFrequencyBandListNRSIB.1.    2
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_FrequencyInfoDLSIB_MultiFrequencyBandListNRSIB_1_FreqBandIndicatorNR           Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.FrequencyInfoDLSIB.MultiFrequencyBandListNRSIB.1.FreqBandIndicatorNR                           1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_FrequencyInfoDLSIB_OffsetToPointA                                              Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.FrequencyInfoDLSIB.OffsetToPointA                                                              1
#Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_FrequencyInfoDLSIB    Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.FrequencyInfoULSIB    2
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_FrequencyInfoDLSIB1    Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.FrequencyInfoULSIB.    2
#Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_FrequencyInfoDLSIB_ScsSpecificCarrierList                                      Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.FrequencyInfoDLSIB.ScsSpecificCarrierList                                                    1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_FrequencyInfoULSIB_ScsSpecificCarrierList                                      Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.FrequencyInfoULSIB.ScsSpecificCarrierList.                                                    1

#Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_PUSCH    Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.PUSCH    2
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_PUSCH1    Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.PUSCH.    2
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_PUSCH_PuschTpcAccumulation                                                     Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.PUSCH.PuschTpcAccumulation                                                                     1

#Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_SSB     Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.SSB     5
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_SSB1     Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.SSB.     5
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_SSB_SsbPeriodicityServingCell                                                  Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.SSB.SsbPeriodicityServingCell                                                                  1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_SSB_SsbSubcarrierOffset                                                        Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.SSB.SsbSubcarrierOffset                                                                        1

#Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_SSB_SsbPositionsInBurst     Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.SSB.SsbPositionsInBurst     2
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_SSB_SsbPositionsInBurst1     Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.SSB.SsbPositionsInBurst.     2
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_SSB_SsbPositionsInBurst_InOneGroup                                             Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.SSB.SsbPositionsInBurst.InOneGroup                                                             1

#Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_TddULDLConfigurationCommon    Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.TddULDLConfigurationCommon    14
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_TddULDLConfigurationCommon1    Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.TddULDLConfigurationCommon.    14
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_TddULDLConfigurationCommon_ReferenceSubcarrierSpacing                          Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.TddULDLConfigurationCommon.ReferenceSubcarrierSpacing                                          1

#Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_TddULDLConfigurationCommon_pattern1    Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.TddULDLConfigurationCommon.pattern1    6
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_TddULDLConfigurationCommon_pattern11    Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.TddULDLConfigurationCommon.pattern1.    6
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_TddULDLConfigurationCommon_pattern1_DlULTransmissionPeriodicity                Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.TddULDLConfigurationCommon.pattern1.DlULTransmissionPeriodicity                                1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_TddULDLConfigurationCommon_pattern1_NrofDownlinkSlots                          Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.TddULDLConfigurationCommon.pattern1.NrofDownlinkSlots                                          1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_TddULDLConfigurationCommon_pattern1_NrofDownlinkSymbols                        Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.TddULDLConfigurationCommon.pattern1.NrofDownlinkSymbols                                        1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_TddULDLConfigurationCommon_pattern1_NrofUplinkSlots                            Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.TddULDLConfigurationCommon.pattern1.NrofUplinkSlots                                            1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_TddULDLConfigurationCommon_pattern1_NrofUplinkSymbols                          Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.TddULDLConfigurationCommon.pattern1.NrofUplinkSymbols                                          1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_TddULDLConfigurationCommon_pattern2_DlULTransmissionPeriodicity                Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.TddULDLConfigurationCommon.pattern2.DlULTransmissionPeriodicity                                1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_TddULDLConfigurationCommon_pattern2_NrofDownlinkSlots                          Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.TddULDLConfigurationCommon.pattern2.NrofDownlinkSlots                                          1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_TddULDLConfigurationCommon_pattern2_NrofDownlinkSymbols                        Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.TddULDLConfigurationCommon.pattern2.NrofDownlinkSymbols                                        1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_TddULDLConfigurationCommon_pattern2_NrofUplinkSlots                            Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.TddULDLConfigurationCommon.pattern2.NrofUplinkSlots                                            1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_PHY_TddULDLConfigurationCommon_pattern2_NrofUplinkSymbols                          Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.TddULDLConfigurationCommon.pattern2.NrofUplinkSymbols                                          1

#Query_Name_FAPService_1_CellConfig_1_NR_RAN_RF    Device.Services.FAPService.1.CellConfig.1.NR.RAN.RF    11
Query_Name_FAPService_1_CellConfig_1_NR_RAN_RF1    Device.Services.FAPService.1.CellConfig.1.NR.RAN.RF.    11
Query_Name_FAPService_1_CellConfig_1_NR_RAN_RF_DLBandwidth                                                                     Device.Services.FAPService.1.CellConfig.1.NR.RAN.RF.DLBandwidth                                                                                     1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_RF_FreqBandIndicator                                                               Device.Services.FAPService.1.CellConfig.1.NR.RAN.RF.FreqBandIndicator                                                                               1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_RF_NRARFCNDL                                                                       Device.Services.FAPService.1.CellConfig.1.NR.RAN.RF.NRARFCNDL                                                                                       1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_RF_NRARFCNUL                                                                       Device.Services.FAPService.1.CellConfig.1.NR.RAN.RF.NRARFCNUL                                                                                       1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_RF_PSCHPowerOffset                                                                 Device.Services.FAPService.1.CellConfig.1.NR.RAN.RF.PSCHPowerOffset                                                                                 1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_RF_PhyCellID                                                                       Device.Services.FAPService.1.CellConfig.1.NR.RAN.RF.PhyCellID                                                                                       1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_RF_SsPBCHBlockPower                                                                Device.Services.FAPService.1.CellConfig.1.NR.RAN.RF.SsPBCHBlockPower                                                                                1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_RF_SsbFrequency                                                                    Device.Services.FAPService.1.CellConfig.1.NR.RAN.RF.SsbFrequency                                                                                    1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_RF_ULBandwidth                                                                     Device.Services.FAPService.1.CellConfig.1.NR.RAN.RF.ULBandwidth                                                                                     1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_RF_gNBDUId                                                                         Device.Services.FAPService.1.CellConfig.1.NR.RAN.RF.gNBDUId                                                                                         1

#Query_Name_FAPService_1_CellConfig_1_NR_RAN_RLC_1_DlRlcSnSize                                                                  Device.Services.FAPService.1.CellConfig.1.NR.RAN.RLC.1.DlRlcSnSize                                                                                  1
#Query_Name_FAPService_1_CellConfig_1_NR_RAN_RLC_1_GNBRlcReassemblyTimer                                                        Device.Services.FAPService.1.CellConfig.1.NR.RAN.RLC.1.GNBRlcReassemblyTimer                                                                        1
#Query_Name_FAPService_1_CellConfig_1_NR_RAN_RLC_1_QCI                                                                          Device.Services.FAPService.1.CellConfig.1.NR.RAN.RLC.1.QCI                                                                                          1
#Query_Name_FAPService_1_CellConfig_1_NR_RAN_RLC_1_RlcMode                                                                      Device.Services.FAPService.1.CellConfig.1.NR.RAN.RLC.1.RlcMode                                                                                      1
#Query_Name_FAPService_1_CellConfig_1_NR_RAN_RLC_1_UlRlcSnSize                                                                  Device.Services.FAPService.1.CellConfig.1.NR.RAN.RLC.1.UlRlcSnSize                                                                                  1
#Query_Name_FAPService_1_CellConfig_1_NR_RAN_RLC    Device.Services.FAPService.1.CellConfig.1.NR.RAN.RLC    6
Query_Name_FAPService_1_CellConfig_1_NR_RAN_RLC1    Device.Services.FAPService.1.CellConfig.1.NR.RAN.RLC.    6
Query_Name_FAPService_1_CellConfig_1_NR_RAN_RLC_2_DlRlcSnSize                                                                  Device.Services.FAPService.1.CellConfig.1.NR.RAN.RLC.2.DlRlcSnSize                                                                                  1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_RLC_2_GNBRlcReassemblyTimer                                                        Device.Services.FAPService.1.CellConfig.1.NR.RAN.RLC.2.GNBRlcReassemblyTimer                                                                        1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_RLC_2_QCI                                                                          Device.Services.FAPService.1.CellConfig.1.NR.RAN.RLC.2.QCI                                                                                          1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_RLC_2_RlcMode                                                                      Device.Services.FAPService.1.CellConfig.1.NR.RAN.RLC.2.RlcMode                                                                                      1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_RLC_2_UlRlcSnSize                                                                  Device.Services.FAPService.1.CellConfig.1.NR.RAN.RLC.2.UlRlcSnSize                                                                                  1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_RLC_3_DlRlcSnSize                                                                  Device.Services.FAPService.1.CellConfig.1.NR.RAN.RLC.3.DlRlcSnSize                                                                                  1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_RLC_3_GNBRlcReassemblyTimer                                                        Device.Services.FAPService.1.CellConfig.1.NR.RAN.RLC.3.GNBRlcReassemblyTimer                                                                        1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_RLC_3_QCI                                                                          Device.Services.FAPService.1.CellConfig.1.NR.RAN.RLC.3.QCI                                                                                          1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_RLC_3_RlcMode                                                                      Device.Services.FAPService.1.CellConfig.1.NR.RAN.RLC.3.RlcMode                                                                                      1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_RLC_3_UlRlcSnSize                                                                  Device.Services.FAPService.1.CellConfig.1.NR.RAN.RLC.3.UlRlcSnSize                                                                                  1

#Query_Name_FAPService_1_CellConfig_1_NR_RAN_RRCTimers   Device.Services.FAPService.1.CellConfig.1.NR.RAN.RRCTimers    12
Query_Name_FAPService_1_CellConfig_1_NR_RAN_RRCTimers1   Device.Services.FAPService.1.CellConfig.1.NR.RAN.RRCTimers.    12
Query_Name_FAPService_1_CellConfig_1_NR_RAN_RRCTimers_N310                                                                     Device.Services.FAPService.1.CellConfig.1.NR.RAN.RRCTimers.N310                                                                                     1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_RRCTimers_N311                                                                     Device.Services.FAPService.1.CellConfig.1.NR.RAN.RRCTimers.N311                                                                                     1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_RRCTimers_T300                                                                     Device.Services.FAPService.1.CellConfig.1.NR.RAN.RRCTimers.T300                                                                                     1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_RRCTimers_T301                                                                     Device.Services.FAPService.1.CellConfig.1.NR.RAN.RRCTimers.T301                                                                                     1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_RRCTimers_T302                                                                     Device.Services.FAPService.1.CellConfig.1.NR.RAN.RRCTimers.T302                                                                                     1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_RRCTimers_T304                                                                     Device.Services.FAPService.1.CellConfig.1.NR.RAN.RRCTimers.T304                                                                                     1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_RRCTimers_T310                                                                     Device.Services.FAPService.1.CellConfig.1.NR.RAN.RRCTimers.T310                                                                                     1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_RRCTimers_T311                                                                     Device.Services.FAPService.1.CellConfig.1.NR.RAN.RRCTimers.T311                                                                                     1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_RRCTimers_T319                                                                     Device.Services.FAPService.1.CellConfig.1.NR.RAN.RRCTimers.T319                                                                                     1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_RRCTimers_T320                                                                     Device.Services.FAPService.1.CellConfig.1.NR.RAN.RRCTimers.T320                                                                                     1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_RRCTimers_T380                                                                     Device.Services.FAPService.1.CellConfig.1.NR.RAN.RRCTimers.T380                                                                                     1

#Query_Name_FAPService_1_CellConfig_1_NR_RAN_SysInfoCtrlParam    Device.Services.FAPService.1.CellConfig.1.NR.RAN.SysInfoCtrlParam    2
Query_Name_FAPService_1_CellConfig_1_NR_RAN_SysInfoCtrlParam1    Device.Services.FAPService.1.CellConfig.1.NR.RAN.SysInfoCtrlParam.    2
Query_Name_FAPService_1_CellConfig_1_NR_RAN_SysInfoCtrlParam_MultiBandInfoListSIB1                                             Device.Services.FAPService.1.CellConfig.1.NR.RAN.SysInfoCtrlParam.MultiBandInfoListSIB1                                                             1

#Query_Name_FAPService_1_CellConfig_1_NR_RAN_SysInfoCtrlParam_IdleModeRATMobile     Device.Services.FAPService.1.CellConfig.1.NR.RAN.SysInfoCtrlParam.IdleModeRATMobile      1
Query_Name_FAPService_1_CellConfig_1_NR_RAN_SysInfoCtrlParam_IdleModeRATMobile1     Device.Services.FAPService.1.CellConfig.1.NR.RAN.SysInfoCtrlParam.IdleModeRATMobile.      1

#Query_Name_FAPService_1_CellConfig_1_NR_VoNR    Device.Services.FAPService.1.CellConfig.1.NR.VoNR    6
Query_Name_FAPService_1_CellConfig_1_NR_VoNR1    Device.Services.FAPService.1.CellConfig.1.NR.VoNR.    6
Query_Name_FAPService_1_CellConfig_1_NR_VoNR_PdcpInitParam                                                                     Device.Services.FAPService.1.CellConfig.1.NR.VoNR.PdcpInitParam.                                                                                    1
#Query_Name_FAPService_1_CellConfig_1_NR_VoNR_PdcpInitParam_1_RohcEn                                                            Device.Services.FAPService.1.CellConfig.1.NR.VoNR.PdcpInitParam.1.RohcEn                                                                            1
Query_Name_FAPService_1_CellConfig_1_NR_VoNR_SPSSwitchQCI1Ul                                                                   Device.Services.FAPService.1.CellConfig.1.NR.VoNR.SPSSwitchQCI1Ul                                                                                   1
Query_Name_FAPService_1_CellConfig_1_NR_VoNR_VoNRSwitch                                                                        Device.Services.FAPService.1.CellConfig.1.NR.VoNR.VoNRSwitch                                                                                        1
Query_Name_FAPService_1_CellConfig_1_NR_VoNR_VoSupport                                                                         Device.Services.FAPService.1.CellConfig.1.NR.VoNR.VoSupport                                                                                         1


#Query_Name_FAPService_1_FAPControl                                                                                             Device.Services.FAPService.1.FAPControl     132
Query_Name_FAPService_1_FAPControl1                                                                                            Device.Services.FAPService.1.FAPControl.     132
#Query_Name_FAPService_1_FAPControl_LocalBreakout                                                                               Device.Services.FAPService.1.FAPControl.LocalBreakout    65
Query_Name_FAPService_1_FAPControl_LocalBreakout1                                                                              Device.Services.FAPService.1.FAPControl.LocalBreakout.    65
Query_Name_FAPService_1_FAPControl_LocalBreakout_Enable                                                                        Device.Services.FAPService.1.FAPControl.LocalBreakout.Enable                                                                                        1

#Query_Name_FAPService_1_FAPControl_LocalBreakout_DnsRules                                                                      Device.Services.FAPService.1.FAPControl.LocalBreakout.DnsRules    8
Query_Name_FAPService_1_FAPControl_LocalBreakout_DnsRules1                                                                     Device.Services.FAPService.1.FAPControl.LocalBreakout.DnsRules.    8
Query_Name_FAPService_1_FAPControl_LocalBreakout_DnsRules_Enable                                                               Device.Services.FAPService.1.FAPControl.LocalBreakout.DnsRules.Enable                                                                               1

#Query_Name_FAPService_1_FAPControl_LocalBreakout_DnsRules_RuleList    Device.Services.FAPService.1.FAPControl.LocalBreakout.DnsRules.RuleList    6
Query_Name_FAPService_1_FAPControl_LocalBreakout_DnsRules_RuleList1    Device.Services.FAPService.1.FAPControl.LocalBreakout.DnsRules.RuleList.    6
Query_Name_FAPService_1_FAPControl_LocalBreakout_DnsRules_RuleList_1_DomainName                                                Device.Services.FAPService.1.FAPControl.LocalBreakout.DnsRules.RuleList.1.DomainName                                                                1

Query_Name_FAPService_1_FAPControl_LocalBreakout_DnsRules_RuleList_1    Device.Services.FAPService.1.FAPControl.LocalBreakout.DnsRules.RuleList.1.     5
Query_Name_FAPService_1_FAPControl_LocalBreakout_DnsRules_RuleList_1_DomainIpList    Device.Services.FAPService.1.FAPControl.LocalBreakout.DnsRules.RuleList.1.DomainIpList.     2
Query_Name_FAPService_1_FAPControl_LocalBreakout_DnsRules_RuleList_1_DomainIpList_1    Device.Services.FAPService.1.FAPControl.LocalBreakout.DnsRules.RuleList.1.DomainIpList.1.     1

Query_Name_FAPService_1_FAPControl_LocalBreakout_DnsRules_RuleList_1_DomainIpList_1_DomainIp                                   Device.Services.FAPService.1.FAPControl.LocalBreakout.DnsRules.RuleList.1.DomainIpList.1.DomainIp                                                   1

#Query_Name_FAPService_1_FAPControl_LocalBreakout_IpRules     Device.Services.FAPService.1.FAPControl.LocalBreakout.IpRules    16
Query_Name_FAPService_1_FAPControl_LocalBreakout_IpRules1     Device.Services.FAPService.1.FAPControl.LocalBreakout.IpRules.    16
Query_Name_FAPService_1_FAPControl_LocalBreakout_IpRules_Enable                                                                Device.Services.FAPService.1.FAPControl.LocalBreakout.IpRules.Enable                                                                                1

#Query_Name_FAPService_1_FAPControl_LocalBreakout_IpRules_RuleList    Device.Services.FAPService.1.FAPControl.LocalBreakout.IpRules.RuleList    14
Query_Name_FAPService_1_FAPControl_LocalBreakout_IpRules_RuleList1    Device.Services.FAPService.1.FAPControl.LocalBreakout.IpRules.RuleList.    14
#Query_Name_FAPService_1_FAPControl_LocalBreakout_IpRules_RuleList_1    Device.Services.FAPService.1.FAPControl.LocalBreakout.IpRules.RuleList.1    13
Query_Name_FAPService_1_FAPControl_LocalBreakout_IpRules_RuleList_11    Device.Services.FAPService.1.FAPControl.LocalBreakout.IpRules.RuleList.1.    13
Query_Name_FAPService_1_FAPControl_LocalBreakout_IpRules_RuleList_1_IPversion                                                  Device.Services.FAPService.1.FAPControl.LocalBreakout.IpRules.RuleList.1.IPversion                                                                  1
Query_Name_FAPService_1_FAPControl_LocalBreakout_IpRules_RuleList_1_ProtocolType                                               Device.Services.FAPService.1.FAPControl.LocalBreakout.IpRules.RuleList.1.ProtocolType                                                               1
Query_Name_FAPService_1_FAPControl_LocalBreakout_IpRules_RuleList_1_SourceIP                                                   Device.Services.FAPService.1.FAPControl.LocalBreakout.IpRules.RuleList.1.SourceIP                                                                   2
Query_Name_FAPService_1_FAPControl_LocalBreakout_IpRules_RuleList_1_SourceIPv6                                                 Device.Services.FAPService.1.FAPControl.LocalBreakout.IpRules.RuleList.1.SourceIPv6                                                                 1
Query_Name_FAPService_1_FAPControl_LocalBreakout_IpRules_RuleList_1_SourceMask                                                 Device.Services.FAPService.1.FAPControl.LocalBreakout.IpRules.RuleList.1.SourceMask                                                                 1
Query_Name_FAPService_1_FAPControl_LocalBreakout_IpRules_RuleList_1_SourcePort                                                 Device.Services.FAPService.1.FAPControl.LocalBreakout.IpRules.RuleList.1.SourcePort                                                                 1
Query_Name_FAPService_1_FAPControl_LocalBreakout_IpRules_RuleList_1_SourcePrefixLength                                         Device.Services.FAPService.1.FAPControl.LocalBreakout.IpRules.RuleList.1.SourcePrefixLength                                                         1
Query_Name_FAPService_1_FAPControl_LocalBreakout_IpRules_RuleList_1_TargetIP                                                   Device.Services.FAPService.1.FAPControl.LocalBreakout.IpRules.RuleList.1.TargetIP                                                                   2
Query_Name_FAPService_1_FAPControl_LocalBreakout_IpRules_RuleList_1_TargetIPv6                                                 Device.Services.FAPService.1.FAPControl.LocalBreakout.IpRules.RuleList.1.TargetIPv6                                                                 1
Query_Name_FAPService_1_FAPControl_LocalBreakout_IpRules_RuleList_1_TargetMask                                                 Device.Services.FAPService.1.FAPControl.LocalBreakout.IpRules.RuleList.1.TargetMask                                                                 1
Query_Name_FAPService_1_FAPControl_LocalBreakout_IpRules_RuleList_1_TargetPort                                                 Device.Services.FAPService.1.FAPControl.LocalBreakout.IpRules.RuleList.1.TargetPort                                                                 1
Query_Name_FAPService_1_FAPControl_LocalBreakout_IpRules_RuleList_1_TargetPrefixLength                                         Device.Services.FAPService.1.FAPControl.LocalBreakout.IpRules.RuleList.1.TargetPrefixLength                                                         1

#Query_Name_FAPService_1_FAPControl_LocalBreakout_NssaiRules    Device.Services.FAPService.1.FAPControl.LocalBreakout.NssaiRules    5
Query_Name_FAPService_1_FAPControl_LocalBreakout_NssaiRules1    Device.Services.FAPService.1.FAPControl.LocalBreakout.NssaiRules.    5
Query_Name_FAPService_1_FAPControl_LocalBreakout_NssaiRules_Enable                                                             Device.Services.FAPService.1.FAPControl.LocalBreakout.NssaiRules.Enable                                                                             1

#Query_Name_FAPService_1_FAPControl_LocalBreakout_NssaiRules_RuleList    Device.Services.FAPService.1.FAPControl.LocalBreakout.NssaiRules.RuleList    3
Query_Name_FAPService_1_FAPControl_LocalBreakout_NssaiRules_RuleList1    Device.Services.FAPService.1.FAPControl.LocalBreakout.NssaiRules.RuleList.    3
#Query_Name_FAPService_1_FAPControl_LocalBreakout_NssaiRules_RuleList_1    Device.Services.FAPService.1.FAPControl.LocalBreakout.NssaiRules.RuleList.1    2
Query_Name_FAPService_1_FAPControl_LocalBreakout_NssaiRules_RuleList_11    Device.Services.FAPService.1.FAPControl.LocalBreakout.NssaiRules.RuleList.1.    2
Query_Name_FAPService_1_FAPControl_LocalBreakout_NssaiRules_RuleList_1_SNSSAI                                                  Device.Services.FAPService.1.FAPControl.LocalBreakout.NssaiRules.RuleList.1.SNSSAI                                                                  1

#Query_Name_FAPService_1_FAPControl_LocalBreakout_PlmnRules    Device.Services.FAPService.1.FAPControl.LocalBreakout.PlmnRules    5
Query_Name_FAPService_1_FAPControl_LocalBreakout_PlmnRules1    Device.Services.FAPService.1.FAPControl.LocalBreakout.PlmnRules.    5
Query_Name_FAPService_1_FAPControl_LocalBreakout_PlmnRules_Enable                                                              Device.Services.FAPService.1.FAPControl.LocalBreakout.PlmnRules.Enable                                                                              1

#Query_Name_FAPService_1_FAPControl_LocalBreakout_PlmnRules_RuleList    Device.Services.FAPService.1.FAPControl.LocalBreakout.PlmnRules.RuleList    3
Query_Name_FAPService_1_FAPControl_LocalBreakout_PlmnRules_RuleList1    Device.Services.FAPService.1.FAPControl.LocalBreakout.PlmnRules.RuleList.    3
#Query_Name_FAPService_1_FAPControl_LocalBreakout_PlmnRules_RuleList_1    Device.Services.FAPService.1.FAPControl.LocalBreakout.PlmnRules.RuleList.1    2
Query_Name_FAPService_1_FAPControl_LocalBreakout_PlmnRules_RuleList_11    Device.Services.FAPService.1.FAPControl.LocalBreakout.PlmnRules.RuleList.1.    2
Query_Name_FAPService_1_FAPControl_LocalBreakout_PlmnRules_RuleList_1_PLMNID                                                   Device.Services.FAPService.1.FAPControl.LocalBreakout.PlmnRules.RuleList.1.PLMNID                                                                   1

#Query_Name_FAPService_1_FAPControl_LocalBreakout_TrafficRules    Device.Services.FAPService.1.FAPControl.LocalBreakout.TrafficRules    9
Query_Name_FAPService_1_FAPControl_LocalBreakout_TrafficRules1    Device.Services.FAPService.1.FAPControl.LocalBreakout.TrafficRules.    9
#Query_Name_FAPService_1_FAPControl_LocalBreakout_TrafficRules_RuleList    Device.Services.FAPService.1.FAPControl.LocalBreakout.TrafficRules.RuleList    8
Query_Name_FAPService_1_FAPControl_LocalBreakout_TrafficRules_RuleList1    Device.Services.FAPService.1.FAPControl.LocalBreakout.TrafficRules.RuleList.    8
#Query_Name_FAPService_1_FAPControl_LocalBreakout_TrafficRules_RuleList_1    Device.Services.FAPService.1.FAPControl.LocalBreakout.TrafficRules.RuleList.1    7
Query_Name_FAPService_1_FAPControl_LocalBreakout_TrafficRules_RuleList_1    Device.Services.FAPService.1.FAPControl.LocalBreakout.TrafficRules.RuleList.1.    7
Query_Name_FAPService_1_FAPControl_LocalBreakout_TrafficRules_RuleList_1_CycleFrom                                             Device.Services.FAPService.1.FAPControl.LocalBreakout.TrafficRules.RuleList.1.CycleFrom                                                             1
Query_Name_FAPService_1_FAPControl_LocalBreakout_TrafficRules_RuleList_1_CycleTo                                               Device.Services.FAPService.1.FAPControl.LocalBreakout.TrafficRules.RuleList.1.CycleTo                                                               1
Query_Name_FAPService_1_FAPControl_LocalBreakout_TrafficRules_RuleList_1_DLRateLimit                                           Device.Services.FAPService.1.FAPControl.LocalBreakout.TrafficRules.RuleList.1.DLRateLimit                                                           1
Query_Name_FAPService_1_FAPControl_LocalBreakout_TrafficRules_RuleList_1_ServerIP                                              Device.Services.FAPService.1.FAPControl.LocalBreakout.TrafficRules.RuleList.1.ServerIP                                                              1
Query_Name_FAPService_1_FAPControl_LocalBreakout_TrafficRules_RuleList_1_TrafficLimit                                          Device.Services.FAPService.1.FAPControl.LocalBreakout.TrafficRules.RuleList.1.TrafficLimit                                                          1
Query_Name_FAPService_1_FAPControl_LocalBreakout_TrafficRules_RuleList_1_ULRateLimit                                           Device.Services.FAPService.1.FAPControl.LocalBreakout.TrafficRules.RuleList.1.ULRateLimit                                                           1

#Query_Name_FAPService_1_FAPControl_LocalBreakout_TrafficStatistics    Device.Services.FAPService.1.FAPControl.LocalBreakout.TrafficStatistics    20
Query_Name_FAPService_1_FAPControl_LocalBreakout_TrafficStatistics1    Device.Services.FAPService.1.FAPControl.LocalBreakout.TrafficStatistics.    20
#Query_Name_FAPService_1_FAPControl_LocalBreakout_TrafficStatistics_Dns    Device.Services.FAPService.1.FAPControl.LocalBreakout.TrafficStatistics.Dns    7
Query_Name_FAPService_1_FAPControl_LocalBreakout_TrafficStatistics_Dns1    Device.Services.FAPService.1.FAPControl.LocalBreakout.TrafficStatistics.Dns.    7
Query_Name_FAPService_1_FAPControl_LocalBreakout_TrafficStatistics_Dns_1   Device.Services.FAPService.1.FAPControl.LocalBreakout.TrafficStatistics.Dns.1.   6
Query_Name_FAPService_1_FAPControl_LocalBreakout_TrafficStatistics_Dns_1_DomainName                                            Device.Services.FAPService.1.FAPControl.LocalBreakout.TrafficStatistics.Dns.1.DomainName                                                            1
Query_Name_FAPService_1_FAPControl_LocalBreakout_TrafficStatistics_Dns_1_Throughput                                            Device.Services.FAPService.1.FAPControl.LocalBreakout.TrafficStatistics.Dns.1.Throughput                                                            1

#Query_Name_FAPService_1_FAPControl_LocalBreakout_TrafficStatistics_Dns_1_DomainIpList   Device.Services.FAPService.1.FAPControl.LocalBreakout.TrafficStatistics.Dns.1.DomainIpList   3
Query_Name_FAPService_1_FAPControl_LocalBreakout_TrafficStatistics_Dns_1_DomainIpList    Device.Services.FAPService.1.FAPControl.LocalBreakout.TrafficStatistics.Dns.1.DomainIpList.   3
#Query_Name_FAPService_1_FAPControl_LocalBreakout_TrafficStatistics_Dns_1_DomainIpList_1    Device.Services.FAPService.1.FAPControl.LocalBreakout.TrafficStatistics.Dns.1.DomainIpList.1    2
Query_Name_FAPService_1_FAPControl_LocalBreakout_TrafficStatistics_Dns_1_DomainIpList_11    Device.Services.FAPService.1.FAPControl.LocalBreakout.TrafficStatistics.Dns.1.DomainIpList.1.    2
Query_Name_FAPService_1_FAPControl_LocalBreakout_TrafficStatistics_Dns_1_DomainIpList_1_DomainIp                               Device.Services.FAPService.1.FAPControl.LocalBreakout.TrafficStatistics.Dns.1.DomainIpList.1.DomainIp                                               1

#Query_Name_FAPService_1_FAPControl_LocalBreakout_TrafficStatistics_IP    Device.Services.FAPService.1.FAPControl.LocalBreakout.TrafficStatistics.IP    4
Query_Name_FAPService_1_FAPControl_LocalBreakout_TrafficStatistics_IP1    Device.Services.FAPService.1.FAPControl.LocalBreakout.TrafficStatistics.IP.    4
#Query_Name_FAPService_1_FAPControl_LocalBreakout_TrafficStatistics_IP_1    Device.Services.FAPService.1.FAPControl.LocalBreakout.TrafficStatistics.IP.1    3
Query_Name_FAPService_1_FAPControl_LocalBreakout_TrafficStatistics_IP_11    Device.Services.FAPService.1.FAPControl.LocalBreakout.TrafficStatistics.IP.1.    3
Query_Name_FAPService_1_FAPControl_LocalBreakout_TrafficStatistics_IP_1_IPAddress    Device.Services.FAPService.1.FAPControl.LocalBreakout.TrafficStatistics.IP.1.IPAddress    1
Query_Name_FAPService_1_FAPControl_LocalBreakout_TrafficStatistics_IP_1_Throughput    Device.Services.FAPService.1.FAPControl.LocalBreakout.TrafficStatistics.IP.1.Throughput    1

#Query_Name_FAPService_1_FAPControl_LocalBreakout_TrafficStatistics_Nssai    Device.Services.FAPService.1.FAPControl.LocalBreakout.TrafficStatistics.Nssai    4
Query_Name_FAPService_1_FAPControl_LocalBreakout_TrafficStatistics_Nssai1    Device.Services.FAPService.1.FAPControl.LocalBreakout.TrafficStatistics.Nssai.    4
#Query_Name_FAPService_1_FAPControl_LocalBreakout_TrafficStatistics_Nssai_1    Device.Services.FAPService.1.FAPControl.LocalBreakout.TrafficStatistics.Nssai.1    3
Query_Name_FAPService_1_FAPControl_LocalBreakout_TrafficStatistics_Nssai_11    Device.Services.FAPService.1.FAPControl.LocalBreakout.TrafficStatistics.Nssai.1.    3
Query_Name_FAPService_1_FAPControl_LocalBreakout_TrafficStatistics_Nssai_1_SNSSAI    Device.Services.FAPService.1.FAPControl.LocalBreakout.TrafficStatistics.Nssai.1.SNSSAI    1
Query_Name_FAPService_1_FAPControl_LocalBreakout_TrafficStatistics_Nssai_1_Throughput     Device.Services.FAPService.1.FAPControl.LocalBreakout.TrafficStatistics.Nssai.1.Throughput    1

#Query_Name_FAPService_1_FAPControl_LocalBreakout_TrafficStatistics_Plmn    Device.Services.FAPService.1.FAPControl.LocalBreakout.TrafficStatistics.Plmn    4
Query_Name_FAPService_1_FAPControl_LocalBreakout_TrafficStatistics_Plmn1    Device.Services.FAPService.1.FAPControl.LocalBreakout.TrafficStatistics.Plmn.    4
#Query_Name_FAPService_1_FAPControl_LocalBreakout_TrafficStatistics_Plmn_1    Device.Services.FAPService.1.FAPControl.LocalBreakout.TrafficStatistics.Plmn.1    3
Query_Name_FAPService_1_FAPControl_LocalBreakout_TrafficStatistics_Plmn_11    Device.Services.FAPService.1.FAPControl.LocalBreakout.TrafficStatistics.Plmn.1.    3
Query_Name_FAPService_1_FAPControl_LocalBreakout_TrafficStatistics_Plmn_1_PLMNID    Device.Services.FAPService.1.FAPControl.LocalBreakout.TrafficStatistics.Plmn.1.PLMNID    1
Query_Name_FAPService_1_FAPControl_LocalBreakout_TrafficStatistics_Plmn_1_Throughput    Device.Services.FAPService.1.FAPControl.LocalBreakout.TrafficStatistics.Plmn.1.Throughput    1

#Query_Name_FAPService_1_FAPControl_NR    Device.Services.FAPService.1.FAPControl.NR    61
Query_Name_FAPService_1_FAPControl_NR1    Device.Services.FAPService.1.FAPControl.NR.    61
#Query_Name_FAPService_1_FAPControl_NR_AMFPoolConfigParam    Device.Services.FAPService.1.FAPControl.NR.AMFPoolConfigParam    12
Query_Name_FAPService_1_FAPControl_NR_AMFPoolConfigParam1    Device.Services.FAPService.1.FAPControl.NR.AMFPoolConfigParam.    12
#Query_Name_FAPService_1_FAPControl_NR_AMFPoolConfigParam_1    Device.Services.FAPService.1.FAPControl.NR.AMFPoolConfigParam.1    12
Query_Name_FAPService_1_FAPControl_NR_AMFPoolConfigParam_11    Device.Services.FAPService.1.FAPControl.NR.AMFPoolConfigParam.1.    11
Query_Name_FAPService_1_FAPControl_NR_AMFPoolConfigParam_1_AmfIP1                                                              Device.Services.FAPService.1.FAPControl.NR.AMFPoolConfigParam.1.AmfIP1                                                                              1
Query_Name_FAPService_1_FAPControl_NR_AMFPoolConfigParam_1_AmfIP2                                                              Device.Services.FAPService.1.FAPControl.NR.AMFPoolConfigParam.1.AmfIP2                                                                              1
Query_Name_FAPService_1_FAPControl_NR_AMFPoolConfigParam_1_AmfName                                                             Device.Services.FAPService.1.FAPControl.NR.AMFPoolConfigParam.1.AmfName                                                                             1
Query_Name_FAPService_1_FAPControl_NR_AMFPoolConfigParam_1_PLMNID                                                              Device.Services.FAPService.1.FAPControl.NR.AMFPoolConfigParam.1.PLMNID                                                                              1
Query_Name_FAPService_1_FAPControl_NR_AMFPoolConfigParam_1_RelativeAmfCapacity                                                 Device.Services.FAPService.1.FAPControl.NR.AMFPoolConfigParam.1.RelativeAmfCapacity                                                                 1
#Query_Name_FAPService_1_FAPControl_NR_AMFPoolConfigParam_1_GUAMI    Device.Services.FAPService.1.FAPControl.NR.AMFPoolConfigParam.1.GUAMI    5
Query_Name_FAPService_1_FAPControl_NR_AMFPoolConfigParam_1_GUAMI1    Device.Services.FAPService.1.FAPControl.NR.AMFPoolConfigParam.1.GUAMI.    5
#Query_Name_FAPService_1_FAPControl_NR_AMFPoolConfigParam_1_GUAMI_1    Device.Services.FAPService.1.FAPControl.NR.AMFPoolConfigParam.1.GUAMI.1    4
Query_Name_FAPService_1_FAPControl_NR_AMFPoolConfigParam_1_GUAMI_11    Device.Services.FAPService.1.FAPControl.NR.AMFPoolConfigParam.1.GUAMI.1.    4
Query_Name_FAPService_1_FAPControl_NR_AMFPoolConfigParam_1_GUAMI_1_AmfPointer                                                  Device.Services.FAPService.1.FAPControl.NR.AMFPoolConfigParam.1.GUAMI.1.AmfPointer                                                                  1
Query_Name_FAPService_1_FAPControl_NR_AMFPoolConfigParam_1_GUAMI_1_AmfRegionID                                                 Device.Services.FAPService.1.FAPControl.NR.AMFPoolConfigParam.1.GUAMI.1.AmfRegionID                                                                 1
Query_Name_FAPService_1_FAPControl_NR_AMFPoolConfigParam_1_GUAMI_1_AmfSetID                                                    Device.Services.FAPService.1.FAPControl.NR.AMFPoolConfigParam.1.GUAMI.1.AmfSetID                                                                    1

#Query_Name_FAPService_1_FAPControl_NR_RAN    Device.Services.FAPService.1.FAPControl.NR.RAN     6
Query_Name_FAPService_1_FAPControl_NR_RAN1    Device.Services.FAPService.1.FAPControl.NR.RAN.     6
#Query_Name_FAPService_1_FAPControl_NR_RAN_Common    Device.Services.FAPService.1.FAPControl.NR.RAN.Common    5
Query_Name_FAPService_1_FAPControl_NR_RAN_Common1    Device.Services.FAPService.1.FAPControl.NR.RAN.Common.    5
Query_Name_FAPService_1_FAPControl_NR_RAN_Common_AdminState    Device.Services.FAPService.1.FAPControl.NR.RAN.Common.AdminState    1
Query_Name_FAPService_1_FAPControl_NR_RAN_Common_gNBId    Device.Services.FAPService.1.FAPControl.NR.RAN.Common.gNBId    1
Query_Name_FAPService_1_FAPControl_NR_RAN_Common_gNBIdLength    Device.Services.FAPService.1.FAPControl.NR.RAN.Common.gNBIdLength    1
Query_Name_FAPService_1_FAPControl_NR_RAN_Common_gNBName    Device.Services.FAPService.1.FAPControl.NR.RAN.Common.gNBName    1

#Query_Name_FAPService_1_FAPControl_NR_SelfConfig    Device.Services.FAPService.1.FAPControl.NR.SelfConfig     41
Query_Name_FAPService_1_FAPControl_NR_SelfConfig1    Device.Services.FAPService.1.FAPControl.NR.SelfConfig.     41
Query_Name_FAPService_1_FAPControl_NR_XnIpAddrMapInfo    Device.Services.FAPService.1.FAPControl.NR.XnIpAddrMapInfo.    1

#Query_Name_FAPService_1_FAPControl_NR_SelfConfig_SONConfigParam    Device.Services.FAPService.1.FAPControl.NR.SelfConfig.SONConfigParam    40
Query_Name_FAPService_1_FAPControl_NR_SelfConfig_SONConfigParam1    Device.Services.FAPService.1.FAPControl.NR.SelfConfig.SONConfigParam.    40
Query_Name_FAPService_1_FAPControl_NR_SelfConfig_SONConfigParam_ARFCNEnable     Device.Services.FAPService.1.FAPControl.NR.SelfConfig.SONConfigParam.ARFCNEnable    1
Query_Name_FAPService_1_FAPControl_NR_SelfConfig_SONConfigParam_CandidateARFCNList     Device.Services.FAPService.1.FAPControl.NR.SelfConfig.SONConfigParam.CandidateARFCNList    1
Query_Name_FAPService_1_FAPControl_NR_SelfConfig_SONConfigParam_CandidatePCIList     Device.Services.FAPService.1.FAPControl.NR.SelfConfig.SONConfigParam.CandidatePCIList    1
#Query_Name_FAPService_1_FAPControl_NR_SelfConfig_SONConfigParam_LTESnifferChannelList     Device.Services.FAPService.1.FAPControl.NR.SelfConfig.SONConfigParam.LTESnifferChannelList    1
Query_Name_FAPService_1_FAPControl_NR_SelfConfig_SONConfigParam_LTESnifferFreqBandList     Device.Services.FAPService.1.FAPControl.NR.SelfConfig.SONConfigParam.LTESnifferFreqBandList    1
Query_Name_FAPService_1_FAPControl_NR_SelfConfig_SONConfigParam_MROEnable     Device.Services.FAPService.1.FAPControl.NR.SelfConfig.SONConfigParam.MROEnable    1
Query_Name_FAPService_1_FAPControl_NR_SelfConfig_SONConfigParam_MaxLTENeighbourCellNum     Device.Services.FAPService.1.FAPControl.NR.SelfConfig.SONConfigParam.MaxLTENeighbourCellNum    1
Query_Name_FAPService_1_FAPControl_NR_SelfConfig_SONConfigParam_MaxNRNeighbourCellNum     Device.Services.FAPService.1.FAPControl.NR.SelfConfig.SONConfigParam.MaxNRNeighbourCellNum    1
Query_Name_FAPService_1_FAPControl_NR_SelfConfig_SONConfigParam_NRSnifferChannelList     Device.Services.FAPService.1.FAPControl.NR.SelfConfig.SONConfigParam.NRSnifferChannelList    1
Query_Name_FAPService_1_FAPControl_NR_SelfConfig_SONConfigParam_NRSnifferFreqBandList     Device.Services.FAPService.1.FAPControl.NR.SelfConfig.SONConfigParam.NRSnifferFreqBandList    1
Query_Name_FAPService_1_FAPControl_NR_SelfConfig_SONConfigParam_PCIOptEnable     Device.Services.FAPService.1.FAPControl.NR.SelfConfig.SONConfigParam.PCIOptEnable    1
Query_Name_FAPService_1_FAPControl_NR_SelfConfig_SONConfigParam_PCIReconfigWaitTime     Device.Services.FAPService.1.FAPControl.NR.SelfConfig.SONConfigParam.PCIReconfigWaitTime    1
Query_Name_FAPService_1_FAPControl_NR_SelfConfig_SONConfigParam_PowerEnable     Device.Services.FAPService.1.FAPControl.NR.SelfConfig.SONConfigParam.PowerEnable    1
Query_Name_FAPService_1_FAPControl_NR_SelfConfig_SONConfigParam_ReSynCellEnable     Device.Services.FAPService.1.FAPControl.NR.SelfConfig.SONConfigParam.ReSynCellEnable    1
Query_Name_FAPService_1_FAPControl_NR_SelfConfig_SONConfigParam_SHEnable     Device.Services.FAPService.1.FAPControl.NR.SelfConfig.SONConfigParam.SHEnable    1
Query_Name_FAPService_1_FAPControl_NR_SelfConfig_SONConfigParam_SONSysMode     Device.Services.FAPService.1.FAPControl.NR.SelfConfig.SONConfigParam.SONSysMode    1
Query_Name_FAPService_1_FAPControl_NR_SelfConfig_SONConfigParam_SONWorkMode     Device.Services.FAPService.1.FAPControl.NR.SelfConfig.SONConfigParam.SONWorkMode    1

#Query_Name_FAPService_1_FAPControl_NR_SelfConfig_SONConfigParam_ANR    Device.Services.FAPService.1.FAPControl.NR.SelfConfig.SONConfigParam.ANR    19
Query_Name_FAPService_1_FAPControl_NR_SelfConfig_SONConfigParam_ANR1    Device.Services.FAPService.1.FAPControl.NR.SelfConfig.SONConfigParam.ANR.    19
Query_Name_FAPService_1_FAPControl_NR_SelfConfig_SONConfigParam_ANR_A3RSRPOffset    Device.Services.FAPService.1.FAPControl.NR.SelfConfig.SONConfigParam.ANR.A3RSRPOffset    1
Query_Name_FAPService_1_FAPControl_NR_SelfConfig_SONConfigParam_ANR_ANROptInterFreqEnable    Device.Services.FAPService.1.FAPControl.NR.SelfConfig.SONConfigParam.ANR.ANROptInterFreqEnable    1
Query_Name_FAPService_1_FAPControl_NR_SelfConfig_SONConfigParam_ANR_ANROptLTEEnable    Device.Services.FAPService.1.FAPControl.NR.SelfConfig.SONConfigParam.ANR.ANROptLTEEnable    1
Query_Name_FAPService_1_FAPControl_NR_SelfConfig_SONConfigParam_ANR_AutoAdjustEnable    Device.Services.FAPService.1.FAPControl.NR.SelfConfig.SONConfigParam.ANR.AutoAdjustEnable    1
Query_Name_FAPService_1_FAPControl_NR_SelfConfig_SONConfigParam_ANR_AutoRemoveEnable    Device.Services.FAPService.1.FAPControl.NR.SelfConfig.SONConfigParam.ANR.AutoRemoveEnable    1
Query_Name_FAPService_1_FAPControl_NR_SelfConfig_SONConfigParam_ANR_AutoRemoveMaxCell    Device.Services.FAPService.1.FAPControl.NR.SelfConfig.SONConfigParam.ANR.AutoRemoveMaxCell    1
Query_Name_FAPService_1_FAPControl_NR_SelfConfig_SONConfigParam_ANR_AutoRemovePeriod    Device.Services.FAPService.1.FAPControl.NR.SelfConfig.SONConfigParam.ANR.AutoRemovePeriod    1
Query_Name_FAPService_1_FAPControl_NR_SelfConfig_SONConfigParam_ANR_BiNRCellEnable    Device.Services.FAPService.1.FAPControl.NR.SelfConfig.SONConfigParam.ANR.BiNRCellEnable    1
Query_Name_FAPService_1_FAPControl_NR_SelfConfig_SONConfigParam_ANR_Enable    Device.Services.FAPService.1.FAPControl.NR.SelfConfig.SONConfigParam.ANR.Enable    1
Query_Name_FAPService_1_FAPControl_NR_SelfConfig_SONConfigParam_ANR_InterFeqCandidateARFCNList    Device.Services.FAPService.1.FAPControl.NR.SelfConfig.SONConfigParam.ANR.InterFeqCandidateARFCNList    1
Query_Name_FAPService_1_FAPControl_NR_SelfConfig_SONConfigParam_ANR_InterFeqEnable    Device.Services.FAPService.1.FAPControl.NR.SelfConfig.SONConfigParam.ANR.InterFeqEnable    1
Query_Name_FAPService_1_FAPControl_NR_SelfConfig_SONConfigParam_ANR_KPIPeriod    Device.Services.FAPService.1.FAPControl.NR.SelfConfig.SONConfigParam.ANR.KPIPeriod    1
Query_Name_FAPService_1_FAPControl_NR_SelfConfig_SONConfigParam_ANR_RSRPReferenceEnable    Device.Services.FAPService.1.FAPControl.NR.SelfConfig.SONConfigParam.ANR.RSRPReferenceEnable    1
Query_Name_FAPService_1_FAPControl_NR_SelfConfig_SONConfigParam_ANR_RSRPThreshold    Device.Services.FAPService.1.FAPControl.NR.SelfConfig.SONConfigParam.ANR.RSRPThreshold    1

#Query_Name_FAPService_1_FAPControl_NR_SelfConfig_SONConfigParam_ANR_BlackList    Device.Services.FAPService.1.FAPControl.NR.SelfConfig.SONConfigParam.ANR.BlackList    3
Query_Name_FAPService_1_FAPControl_NR_SelfConfig_SONConfigParam_ANR_BlackList1    Device.Services.FAPService.1.FAPControl.NR.SelfConfig.SONConfigParam.ANR.BlackList.    3
Query_Name_FAPService_1_FAPControl_NR_SelfConfig_SONConfigParam_ANR_BlackList.HOSuccessThreshold  Device.Services.FAPService.1.FAPControl.NR.SelfConfig.SONConfigParam.ANR.BlackList.HOSuccessThreshold    1
Query_Name_FAPService_1_FAPControl_NR_SelfConfig_SONConfigParam_ANR_BlackList.NoHOThreshold  Device.Services.FAPService.1.FAPControl.NR.SelfConfig.SONConfigParam.ANR.BlackList.NoHOThreshold    1

#Query_Name_FAPService_1_FAPControl_NR_SelfConfig_SONConfigParam_PCI    Device.Services.FAPService.1.FAPControl.NR.SelfConfig.SONConfigParam.PCI   2
Query_Name_FAPService_1_FAPControl_NR_SelfConfig_SONConfigParam_PCI1    Device.Services.FAPService.1.FAPControl.NR.SelfConfig.SONConfigParam.PCI.   2
Query_Name_FAPService_1_FAPControl_NR_SelfConfig_SONConfigParam_PCI.Enable    Device.Services.FAPService.1.FAPControl.NR.SelfConfig.SONConfigParam.PCI.Enable    1

#Query_Name_FAPService_1_FAPControl_SelfConfig    Device.Services.FAPService.1.FAPControl.SelfConfig    5
Query_Name_FAPService_1_FAPControl_SelfConfig1    Device.Services.FAPService.1.FAPControl.SelfConfig.    5
#Query_Name_FAPService_1_FAPControl_SelfConfig_Startup    Device.Services.FAPService.1.FAPControl.SelfConfig.Startup    4
Query_Name_FAPService_1_FAPControl_SelfConfig_Startup1    Device.Services.FAPService.1.FAPControl.SelfConfig.Startup.    4
Query_Name_FAPService_1_FAPControl_SelfConfig_Startup_FailureCause                                                             Device.Services.FAPService.1.FAPControl.SelfConfig.Startup.FailureCause                                                                             1
Query_Name_FAPService_1_FAPControl_SelfConfig_Startup_StageStage                                                               Device.Services.FAPService.1.FAPControl.SelfConfig.Startup.Stage                                                                                    1
Query_Name_FAPService_1_FAPControl_SelfConfig_Startup_Status                                                                   Device.Services.FAPService.1.FAPControl.SelfConfig.Startup.Status                                                                                   1

#Query_Name_FAPService_1_Transport    Device.Services.FAPService.1.Transport    11
Query_Name_FAPService_1_Transport1    Device.Services.FAPService.1.Transport.    11
#Query_Name_FAPService_1_Transport_SCTP    Device.Services.FAPService.1.Transport.SCTP.Enable    10
Query_Name_FAPService_1_Transport_SCTP1    Device.Services.FAPService.1.Transport.SCTP.    10
Query_Name_FAPService_1_Transport_SCTP_Enable                                                                                  Device.Services.FAPService.1.Transport.SCTP.Enable                                                                                                  1
Query_Name_FAPService_1_Transport_SCTP_HBInterval                                                                              Device.Services.FAPService.1.Transport.SCTP.HBInterval                                                                                              1
Query_Name_FAPService_1_Transport_SCTP_MaxAssociationRetransmits                                                               Device.Services.FAPService.1.Transport.SCTP.MaxAssociationRetransmits                                                                               1
Query_Name_FAPService_1_Transport_SCTP_MaxInitRetransmits                                                                      Device.Services.FAPService.1.Transport.SCTP.MaxInitRetransmits                                                                                      1
Query_Name_FAPService_1_Transport_SCTP_MaxPathRetransmits                                                                      Device.Services.FAPService.1.Transport.SCTP.MaxPathRetransmits                                                                                      1
Query_Name_FAPService_1_Transport_SCTP_RTOInitial                                                                              Device.Services.FAPService.1.Transport.SCTP.RTOInitial                                                                                              1
Query_Name_FAPService_1_Transport_SCTP_RTOMax                                                                                  Device.Services.FAPService.1.Transport.SCTP.RTOMax                                                                                                  1
Query_Name_FAPService_1_Transport_SCTP_RTOMin                                                                                  Device.Services.FAPService.1.Transport.SCTP.RTOMin                                                                                                  1
Query_Name_FAPService_1_Transport_SCTP_ValCookieLife                                                                           Device.Services.FAPService.1.Transport.SCTP.ValCookieLife                                                                                           1



