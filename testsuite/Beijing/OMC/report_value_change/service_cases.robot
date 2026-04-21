*** Settings ***
Documentation
...  Case name: Query Value -> DeviceInfo
...  Author: chuj@certusnet.com.cn
...  *How To execute test case:*
...  - cd d:/robot5g
...  debug the logical OK or Not
...  robot -t test_tl_info --dryrun --variable CONFIGURATION:testsuite.config.bj_10 -b log -d d:/results testsuite/Beijing/OMC
...  Run the case command:
...  robot -t test_tl_info --variable CONFIGURATION:testsuite.config.bj_10 -b log -L TRACE -d d:/results testsuite/Beijing/OMC
...  robot -t test_tl_info -L TRACE --variable CONFIGURATION:testsuite.config.bj_10 -d d:/results testsuite/Beijing/OMC
...  robot -i OMC -L TRACE --variable CONFIGURATION:testsuite.config.bj_10 -d d:/results testsuite/Beijing/OMC/query_value

Resource          ./case_keyword.robot

Force Tags          BJ    OMC    DeviceInfo

Suite Setup         Run keywords     Suite Setup
...                 AND              add_check_nodes_service
...                 AND              suite_setup_add
Test Setup          Run Keywords     TestCase Setup
Test Teardown       Run keywords     TestCase Teardown
Suite Teardown      Run keywords     Suite Teardown
...                 AND              OMC Close Browser

Test Template        Value_Change


*** Variables ***
${wireshark_name}       wireshark_omc
${wireshark_filter}     "http and xml"

*** Test Cases ***
Value_Change_Services_FAPService_1_Capabilities_NR_NNSFSupported                    Device.Services.FAPService.1.Capabilities.NR.NNSFSupported
...                                                                              CU COMMON GNBALGOCFG MlbEnable
...                                                                              false
...                                                                              true
Value_Change_Services_FAPService_1_CellConfig_1_NR_CN_CellReservedForOtherUse      Device.Services.FAPService.1.CellConfig.1.NR.CN.CellReservedForOtherUse
...                                                                                DU CELLCFG CELL 0 CellReservedForOtherUse
...                                                                                false
...                                                                                true
Value_Change_Services_FAPService_1_CellConfig_1_NR_CN_EmergencyAreaID1               Device.Services.FAPService.1.CellConfig.1.NR.CN.EmergencyAreaID
...                                                                                  CU CELLCFG CELL 0 EmergencyAreaID
...                                                                                   0
...                                                                                   1
#Value_Change_Services_FAPService_1_CellConfig_1_NR_CN_PLMNList_1_CellReservedForOperatorUse      Device.Services.FAPService.1.CellConfig.1.NR.CN.PLMNList.1.CellReservedForOperatorUse
#...                                                                                              CU CELLCFG CELL 0 CELLOP 0 CellReservedForOp
#...                                                                                              CELL_NOT_RESERVED_FOR_OP
#...                                                                                              CELL_RESERVED_FOR_OP
Value_Change_Services_FAPService_1_CellConfig_1_NR_CN_TA_1_CellReservedForOperatorUse           Device.Services.FAPService.1.CellConfig.1.NR.CN.TA.1.CellReservedForOperatorUse
...                                                                                             CU CELLCFG CELL 0 CELLOP 0 CellReservedForOp
...                                                                                             CELL_NOT_RESERVED_FOR_OP
...                                                                                             CELL_RESERVED_FOR_OP
#Value_Change_Services_FAPService_1_CellConfig_1_NR_CN_TA_1_NrcellIdentity                   Device.Services.FAPService.1.CellConfig.1.NR.CN.TA.6.NrcellIdentity
#...                                                                                         CU CN TA NRCellId
#...                                                                                         1294336
#...                                                                                         1294112
#Value_Change_Services_FAPService_1_CellConfig_1_NR_CN_TA_1_Ranac                        Device.Services.FAPService.1.CellConfig.1.NR.CN.TA.1.Ranac
#...                                                                                     CU CN TA 6 RANAC
#...                                                                                     56
#...                                                                                     55
#Value_Change_Services_FAPService_1_CellConfig_1_NR_CN_TA_1_TAC                      Device.Services.FAPService.1.CellConfig.1.NR.CN.TA.1.TAC
#...                                                                                 CU CN TA 6 Tac
#...                                                                                 1
#...                                                                                 0
#Value_Change_Services_FAPService_1_CellConfig_1_NR_CN_TA_1_PLMNList_46001_PLMNID              Device.Services.FAPService.1.CellConfig.1.NR.CN.TA.1.PLMNList.1.PLMNID
#...                                                                                        CU CN TA 6 PLMNSLICE 0 MCCMNC
#...                                                                                        46000
#...                                                                                        46007
#Value_Change_Services_FAPService_1_CellConfig_1_NR_CN_TA_1_PLMNList_46001_SliceList_1_SNSSAI      Device.Services.FAPService.1.CellConfig.1.NR.CN.TA.1.PLMNList.1.SliceList.1.SNSSAI
#...                                                                                               CU CN TA 6 PLMNSLICE 46000 SNSSAI 0 SNSSAI
#...                                                                                               1
#...                                                                                              2
Value_Change_Services_FAPService_1_CellConfig_1_NR_Capabilities_PRBNum                       Device.Services.FAPService.1.CellConfig.1.NR.Capabilities.PRBNum
...                                                                                       flexoran-5gnr cell-manager localcell-config 0 capabilities PrbNum
...                                                                                       {0..272}
...                                                                                       {0..100}
Value_Change_Services_FAPService_1_CellConfig_1_NR_Capabilities_UeInactiveTimer             Device.Services.FAPService.1.CellConfig.1.NR.Capabilities.UeInactiveTimer
...                                                                                         DU CELLCFG CELL 0 CELLMACCFG DataInactivityTimer
...                                                                                         TMR_S80
...                                                                                         TMR_S15
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_CellEnable_AdminState              Device.Services.FAPService.1.CellConfig.1.NR.RAN.CellEnable.AdminState
...                                                                                    flexoran-5gnr cell-manager localcell-config 0 AdminState
...                                                                                    false
...                                                                                    true
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_CellRestriction_CellBarred      Device.Services.FAPService.1.CellConfig.1.NR.RAN.CellRestriction.CellBarred
...                                                                                    DU CELLCFG CELL 0 MIBCFG CellBarred
...                                                                                    CELL_BARRED
...                                                                                    CELL_NOT_BARRED
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_CipheringAlgorithm_Nea0Enable       Device.Services.FAPService.1.CellConfig.1.NR.RAN.CipheringAlgorithm.Nea0Enable
...                                                                                       CU CELLCFG CELL 0 CELLSECURITYALGOCFG Nea0Enable
...                                                                                       false
...                                                                                       true
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Drx_1_DrxAlgoSwitch                 Device.Services.FAPService.1.CellConfig.1.NR.RAN.Drx.1.DrxAlgoSwitch
...                                                                                       DU CELLCFG CELL 0 DRXCFG 0 DrxEnable
...                                                                                       false
...                                                                                       true
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Drx_1_DrxInactivityTimer           Device.Services.FAPService.1.CellConfig.1.NR.RAN.Drx.1.DrxInactivityTimer
...                                                                                       DU CELLCFG CELL 0 DRXCFG 0 DrxInactivityTimer
...                                                                                       DRX_TIMER_PRD_4MS
...                                                                                       DRX_TIMER_PRD_8MS
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Drx_1_DrxLongCycle                 Device.Services.FAPService.1.CellConfig.1.NR.RAN.Drx.1.DrxLongCycle
...                                                                                       DU CELLCFG CELL 0 DRXCFG 0 DrxLongCycle
...                                                                                       DRX_LONG_CYCLE_MS10
...                                                                                       DRX_LONG_CYCLE_MS32
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Drx_1_DrxonDurationTimer            Device.Services.FAPService.1.CellConfig.1.NR.RAN.Drx.1.DrxonDurationTimer
...                                                                                        DU CELLCFG CELL 0 DRXCFG 0 DrxOnDurationTimer
...                                                                                        DRX_ON_DURATION_TIMER_PRD_60MS
...                                                                                        DRX_ON_DURATION_TIMER_PRD_8MS
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Drx_1_QCI1                          Device.Services.FAPService.1.CellConfig.1.NR.RAN.Drx.1.QCI
...                                                                                     DU CELLCFG CELL 0 DRXCFG 0 QCI
...                                                                                      1
...                                                                                      9
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_EnergySaveParam_EnergySavingDelayTime     Device.Services.FAPService.1.CellConfig.1.NR.RAN.EnergySaveParam.EnergySavingDelayTime
...                                                                                           CU CELLCFG CELL 0 DEEPSLEEPCFG DeepSleepJudgeDuration
...                                                                                           DEEP_SLEEP_JUDEGE_DURATION_5MIN
...                                                                                           DEEP_SLEEP_JUDEGE_DURATION_15MIN
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_EnergySaveParam_EnergySavingTime          Device.Services.FAPService.1.CellConfig.1.NR.RAN.EnergySaveParam.EnergySavingTime
...                                                                                           flexoran-5gnr cell-manager localcell-config 0 cell-config energy-saving-manager energy-saving-time
...                                                                                           01:00:00-06:00:00
...                                                                                           01:00:00-07:00:00
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_EnergySaveParam_EnergySavingType           Device.Services.FAPService.1.CellConfig.1.NR.RAN.EnergySaveParam.EnergySavingType
...                                                                                            flexoran-5gnr cell-manager localcell-config 0 cell-config energy-saving-manager energy-saving-type
...                                                                                            NOT_SAVING
...                                                                                            DEEP_SAVING
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_EnergySaveParam_PrbLowThreshold            Device.Services.FAPService.1.CellConfig.1.NR.RAN.EnergySaveParam.PrbLowThreshold
...                                                                                             CU CELLCFG CELL 0 DEEPSLEEPCFG DeepSleepDLDrbThreshold
...                                                                                            11
...                                                                                            12
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_EnergySaveParam_PrbLowThresholdUL         Device.Services.FAPService.1.CellConfig.1.NR.RAN.EnergySaveParam.PrbLowThresholdUL
...                                                                                           CU CELLCFG CELL 0 DEEPSLEEPCFG DeepSleepULDrbThreshold
...                                                                                           15
...                                                                                           20
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_EnergySaveParam_RRCLowThreshold           Device.Services.FAPService.1.CellConfig.1.NR.RAN.EnergySaveParam.RRCLowThreshold
...                                                                                           CU CELLCFG CELL 0 DEEPSLEEPCFG DeepSleepConnUeThresNum
...                                                                                           3
...                                                                                           4
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_IntegrityProtAlgorithm_Nia0Enable      Device.Services.FAPService.1.CellConfig.1.NR.RAN.IntegrityProtAlgorithm.Nia0Enable
...                                                                                         CU CELLCFG CELL 0 CELLSECURITYALGOCFG Nia0Enable
...                                                                                        false
...                                                                                        true
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_IntegrityProtAlgorithm_Nia1Enable      Device.Services.FAPService.1.CellConfig.1.NR.RAN.IntegrityProtAlgorithm.Nia1Enable
...                                                                                         CU CELLCFG CELL 0 CELLSECURITYALGOCFG Nia1Enable
...                                                                                        false
...                                                                                        true
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_IntegrityProtAlgorithm_Nia2Enable      Device.Services.FAPService.1.CellConfig.1.NR.RAN.IntegrityProtAlgorithm.Nia2Enable
...                                                                                        CU CELLCFG CELL 0 CELLSECURITYALGOCFG Nia2Enable
...                                                                                        false
...                                                                                        true
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_IntegrityProtAlgorithm_Nia3Enable      Device.Services.FAPService.1.CellConfig.1.NR.RAN.IntegrityProtAlgorithm.Nia3Enable
...                                                                                        CU CELLCFG CELL 0 CELLSECURITYALGOCFG Nia3Enable
...                                                                                        false
...                                                                                        true
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_MaxTxPower                             Device.Services.FAPService.1.CellConfig.1.NR.RAN.MaxTxPower
...                                                                                        DU CELLCFG CELL 0 ULCOMCFG PMax
...                                                                                        24
...                                                                                        25
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_IRAT_B1MeasureCtrl_1_B1ThresholdEUTRARsrp     Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.IRAT.B1MeasureCtrl.1.B1ThresholdEUTRARsrp
...                                                                                                                    CU CELLCFG CELL 0 B1MEASURECFG 0 B1ThresholdRSRPEUTRA
...                                                                                                                    76
...                                                                                                                    75
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_IRAT_B1MeasureCtrl_1_Enable                  Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.IRAT.B1MeasureCtrl.1.Enable
...                                                                                                                 CU CELLCFG CELL 0 B1MEASURECFG 0 Enable
...                                                                                                                 false
...                                                                                                                 true
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_IRAT_B1MeasureCtrl_1_Hysteresis             Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.IRAT.B1MeasureCtrl.1.Hysteresis
...                                                                                                               CU CELLCFG CELL 0 B1MEASURECFG 0 Hysteresis
...                                                                                                                15
...                                                                                                                20
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_IRAT_B1MeasureCtrl_1_MaxReportCells         Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.IRAT.B1MeasureCtrl.1.MaxReportCells
...                                                                                                                  CU CELLCFG CELL 0 B1MEASURECFG 0 MaxReportCells
...                                                                                                                  4
...                                                                                                                  8
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_IRAT_B1MeasureCtrl_1_ReportAmount          Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.IRAT.B1MeasureCtrl.1.ReportAmount
...                                                                                                                 CU CELLCFG CELL 0 B1MEASURECFG 0 ReportAmount
...                                                                                                                RPRT_AMT_R1
...                                                                                                                RPRT_AMT_R8
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_IRAT_B1MeasureCtrl_1_ReportOnLeave         Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.IRAT.B1MeasureCtrl.1.ReportOnLeave
...                                                                                                              CU CELLCFG CELL 0 B1MEASURECFG 0 ReportOnLeave
...                                                                                                              false
...                                                                                                              true
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_IRAT_B1MeasureCtrl_1_ReportQuantity     Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.IRAT.B1MeasureCtrl.1.ReportQuantity
...                                                                                                              CU CELLCFG CELL 0 B1MEASURECFG 0 ReportQuantityCell
...                                                                                                              100
...                                                                                                              010
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_IRAT_B1MeasureCtrl_1_TimeToTrigger       Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.IRAT.B1MeasureCtrl.1.TimeToTrigger
...                                                                                                               CU CELLCFG CELL 0 B1MEASURECFG 0 TimeToTrigger
...                                                                                                               TIME_T_TRG_MS40
...                                                                                                               TIME_T_TRG_MS64
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_IRAT_B1MeasureCtrl_2_B1ThresholdEUTRARsrq    Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.IRAT.B1MeasureCtrl.2.B1ThresholdEUTRARsrq
...                                                                                                                   CU CELLCFG CELL 0 B1MEASURECFG 1 B1ThresholdRSRQEUTRA
...                                                                                                                   31
...                                                                                                                   32
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_IRAT_B1MeasureCtrl_2_ReportQuantity          Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.IRAT.B1MeasureCtrl.2.ReportQuantity
...                                                                                                                   CU CELLCFG CELL 0 B1MEASURECFG 1 ReportQuantityCell
...                                                                                                                   100
...                                                                                                                   010
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_IRAT_B1MeasureCtrl_3_B1ThresholdEUTRASinr    Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.IRAT.B1MeasureCtrl.3.B1ThresholdEUTRASinr
...                                                                                                                   CU CELLCFG CELL 0 B1MEASURECFG 2 B1ThresholdSINREUTRA
...                                                                                                                   52
...                                                                                                                   51
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_IRAT_B1MeasureCtrl_3_ReportQuantity    Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.IRAT.B1MeasureCtrl.3.ReportQuantity
...                                                                                                             CU CELLCFG CELL 0 B1MEASURECFG 2 ReportQuantityCell
...                                                                                                               001
...                                                                                                               100
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_IRAT_B2MeasureCtrl_1_B2Threshold1RSRP     Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.IRAT.B2MeasureCtrl.1.B2Threshold1RSRP
...                                                                                                                CU CELLCFG CELL 0 B2MEASURECFG 0 B2ThresholdRSRP
...                                                                                                                47
...                                                                                                                50
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_IRAT_B2MeasureCtrl_1_B2Threshold2EUTRARSRP     Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.IRAT.B2MeasureCtrl.1.B2Threshold2EUTRARSRP
...                                                                                                                     CU CELLCFG CELL 0 B2MEASURECFG 0 B2ThresholdRSRPEUTRA
...                                                                                                                     65
...                                                                                                                     66
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_IRAT_B2MeasureCtrl_1_Enable     Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.IRAT.B2MeasureCtrl.1.Enable
...                                                                                                      CU CELLCFG CELL 0 B2MEASURECFG 0 Enable
...                                                                                                      false
...                                                                                                      true
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_IRAT_B2MeasureCtrl_1_Hysteresis     Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.IRAT.B2MeasureCtrl.1.Hysteresis
...                                                                                                          CU CELLCFG CELL 0 B2MEASURECFG 0 Hysteresis
...                                                                                                           2
...                                                                                                           3
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_IRAT_B2MeasureCtrl_1_MaxReportCells     Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.IRAT.B2MeasureCtrl.1.MaxReportCells
...                                                                                                              CU CELLCFG CELL 0 B2MEASURECFG 0 MaxReportCells
...                                                                                                               5
...                                                                                                               8
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_IRAT_B2MeasureCtrl_1_ReportAmount    Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.IRAT.B2MeasureCtrl.1.ReportAmount
...                                                                                                           CU CELLCFG CELL 0 B2MEASURECFG 0 ReportAmount
...                                                                                                            RPRT_AMT_R2
...                                                                                                            RPRT_AMT_R32
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_IRAT_B2MeasureCtrl_1_TimeToTrigger    Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.IRAT.B2MeasureCtrl.1.TimeToTrigger
...                                                                                                            CU CELLCFG CELL 0 B2MEASURECFG 0 TimeToTrigger
...                                                                                                            TIME_T_TRG_MS256
...                                                                                                            TIME_T_TRG_MS640
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_IRAT_B2MeasureCtrl_2_B2Threshold1RSRQ     Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.IRAT.B2MeasureCtrl.2.B2Threshold1RSRQ
...                                                                                                                CU CELLCFG CELL 0 B2MEASURECFG 1 B2ThresholdRSRQ
...                                                                                                                47
...                                                                                                                48
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_IRAT_B2MeasureCtrl_2_B2Threshold2EUTRARSRQ    Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.IRAT.B2MeasureCtrl.2.B2Threshold2EUTRARSRQ
...                                                                                                                    CU CELLCFG CELL 0 B2MEASURECFG 1 B2ThresholdRSRQEUTRA
...                                                                                                                    28
...                                                                                                                    29
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_IRAT_B2MeasureCtrl_3_B2Threshold1SINR         Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.IRAT.B2MeasureCtrl.3.B2Threshold1SINR
...                                                                                                                    CU CELLCFG CELL 0 B2MEASURECFG 2 B2ThresholdSINR
...                                                                                                                    48
...                                                                                                                    49
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_IRAT_B2MeasureCtrl_3_B2Threshold2EUTRASINR    Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.IRAT.B2MeasureCtrl.3.B2Threshold2EUTRASINR
...                                                                                                                    CU CELLCFG CELL 0 B2MEASURECFG 2 B2ThresholdSINREUTRA
...                                                                                                                     31
...                                                                                                                     32
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_NR_A1MeasureCtrl_1_A1ThresholdRSRP    Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.NR.A1MeasureCtrl.1.A1ThresholdRSRP
...                                                                                                             CU CELLCFG CELL 0 A1MEASURECFG 0 A1ThresholdRSRP
...                                                                                                             65
...                                                                                                             66
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_NR_A1MeasureCtrl_1_Enable1    Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.NR.A1MeasureCtrl.1.Enable
...                                                                                                    CU CELLCFG CELL 0 A1MEASURECFG 0 Enable
...                                                                                                    false
...                                                                                                    true
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_NR_A1MeasureCtrl_1_Hysteresis    Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.NR.A1MeasureCtrl.1.Hysteresis
...                                                                                                       CU CELLCFG CELL 0 A1MEASURECFG 0 Hysteresis
...                                                                                                        0
...                                                                                                        22
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_NR_A1MeasureCtrl_1_IncludeBeamMeasurements    Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.NR.A1MeasureCtrl.1.IncludeBeamMeasurements
...                                                                                                                    CU CELLCFG CELL 0 A1MEASURECFG 0 IncludeBeamMeasurements
...                                                                                                                    false
...                                                                                                                    true
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_NR_A1MeasureCtrl_1_MaxNrofRSIndexToReport    Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.NR.A1MeasureCtrl.1.MaxNrofRSIndexToReport
...                                                                                                                   CU CELLCFG CELL 0 A1MEASURECFG 0 MaxNrofRSIndexToReport
...                                                                                                                   22
...                                                                                                                   32
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_NR_A1MeasureCtrl_1_MaxReportCells    Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.NR.A1MeasureCtrl.1.MaxReportCells
...                                                                                                           CU CELLCFG CELL 0 A1MEASURECFG 0 MaxReportCells
...                                                                                                           6
...                                                                                                           7
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_NR_A1MeasureCtrl_1_ReportAmount    Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.NR.A1MeasureCtrl.1.ReportAmount
...                                                                                                          CU CELLCFG CELL 0 A1MEASURECFG 0 ReportAmount
...                                                                                                          RPRT_AMT_R2
...                                                                                                          RPRT_AMT_R32
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_NR_A1MeasureCtrl_1_ReportOnLeave    Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.NR.A1MeasureCtrl.1.ReportOnLeave
...                                                                                                          CU CELLCFG CELL 0 A1MEASURECFG 0 ReportOnLeave
...                                                                                                           false
...                                                                                                           true
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_NR_A1MeasureCtrl_1_ReportQuantityCell    Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.NR.A1MeasureCtrl.1.ReportQuantityCell
...                                                                                                               CU CELLCFG CELL 0 A1MEASURECFG 0 ReportQuantityCell
...                                                                                                               100
...                                                                                                               010
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_NR_A1MeasureCtrl_1_RptQuantityRsIndex    Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.NR.A1MeasureCtrl.1.RptQuantityRsIndex
...                                                                                                               CU CELLCFG CELL 0 A1MEASURECFG 0 ReportQuantityRSIndexes
...                                                                                                               2
...                                                                                                               4
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_NR_A1MeasureCtrl_1_RsType1    Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.NR.A1MeasureCtrl.1.RsType
...                                                                                                    CU CELLCFG CELL 0 A1MEASURECFG 0 RsType
...                                                                                                     RS_SSB
...                                                                                                     RS_CSI_RS
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_NR_A1MeasureCtrl_1_TimeToTrigger1     Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.NR.A1MeasureCtrl.1.TimeToTrigger
...                                                                                                            CU CELLCFG CELL 0 A1MEASURECFG 0 TimeToTrigger
...                                                                                                             TIME_T_TRG_MS80
...                                                                                                             TIME_T_TRG_MS100
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_NR_A1MeasureCtrl_2_A1ThresholdRSRQ    Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.NR.A1MeasureCtrl.2.A1ThresholdRSRQ
...                                                                                                            CU CELLCFG CELL 0 A1MEASURECFG 1 A1ThresholdRSRQ
...                                                                                                            90
...                                                                                                            91
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_NR_A1MeasureCtrl_2_ReportQuantityCell    Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.NR.A1MeasureCtrl.2.ReportQuantityCell
...                                                                                                               CU CELLCFG CELL 0 A1MEASURECFG 1 ReportQuantityCell
...                                                                                                             100
...                                                                                                             010
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_NR_A1MeasureCtrl_2_RptQuantityRsIndex    Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.NR.A1MeasureCtrl.2.RptQuantityRsIndex
...                                                                                                               CU CELLCFG CELL 0 A1MEASURECFG 1 ReportQuantityRSIndexes
...                                                                                                             2
...                                                                                                             4
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_NR_A1MeasureCtrl_3_A1ThresholdSINR     Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.NR.A1MeasureCtrl.3.A1ThresholdSINR
...                                                                                                             CU CELLCFG CELL 0 A1MEASURECFG 2 A1ThresholdSINR
...                                                                                                             50
...                                                                                                             55
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_NR_A1MeasureCtrl_3_ReportQuantityCell    Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.NR.A1MeasureCtrl.3.ReportQuantityCell
...                                                                                                               CU CELLCFG CELL 0 A1MEASURECFG 2 ReportQuantityCell
...                                                                                                               100
...                                                                                                               010
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_NR_A1MeasureCtrl_3_RptQuantityRsIndex    Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.NR.A1MeasureCtrl.3.RptQuantityRsIndex
...                                                                                                               CU CELLCFG CELL 0 A1MEASURECFG 2 ReportQuantityRSIndexes
...                                                                                                             2
...                                                                                                             4
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_NR_A2MeasureCtrl_1_A2ThresholdRSRP    Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.NR.A2MeasureCtrl.1.A2ThresholdRSRP
...                                                                                                            CU CELLCFG CELL 0 A2MEASURECFG 0 A2ThresholdRSRP
...                                                                                                            68
...                                                                                                            69
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_NR_A2MeasureCtrl_1_Enable    Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.NR.A2MeasureCtrl.1.Enable
...                                                                                                   CU CELLCFG CELL 0 A2MEASURECFG 0 Enable
...                                                                                                    false
...                                                                                                    true
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_NR_A2MeasureCtrl_1_Hysteresis    Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.NR.A2MeasureCtrl.1.Hysteresis
...                                                                                                       CU CELLCFG CELL 0 A2MEASURECFG 0 Hysteresis
...                                                                                                       3
...                                                                                                       4
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_NR_A2MeasureCtrl_1_IncludeBeamMeasurements    Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.NR.A2MeasureCtrl.1.IncludeBeamMeasurements
...                                                                                                                    CU CELLCFG CELL 0 A2MEASURECFG 0 IncludeBeamMeasurements
...                                                                                                                    false
...                                                                                                                    true
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_NR_A2MeasureCtrl_1_MaxNrofRSIndexToReport    Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.NR.A2MeasureCtrl.1.MaxNrofRSIndexToReport
...                                                                                                                    CU CELLCFG CELL 0 A2MEASURECFG 0 MaxNrofRSIndexToReport
...                                                                                                                    4
...                                                                                                                    8
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_NR_A2MeasureCtrl_1_MaxReportCells    Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.NR.A2MeasureCtrl.1.MaxReportCells
...                                                                                                            CU CELLCFG CELL 0 A2MEASURECFG 0 MaxReportCells
...                                                                                                             3
...                                                                                                             8
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_NR_A2MeasureCtrl_1_ReportAmount    Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.NR.A2MeasureCtrl.1.ReportAmount
...                                                                                                          CU CELLCFG CELL 0 A2MEASURECFG 0 ReportAmount
...                                                                                                          RPRT_AMT_R2
...                                                                                                          RPRT_AMT_R32
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_NR_A2MeasureCtrl_1_ReportOnLeave    Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.NR.A2MeasureCtrl.1.ReportOnLeave
...                                                                                                          CU CELLCFG CELL 0 A2MEASURECFG 0 ReportOnLeave
...                                                                                                          false
...                                                                                                          true
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_NR_A2MeasureCtrl_1_ReportQuantityCell    Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.NR.A2MeasureCtrl.1.ReportQuantityCell
...                                                                                                               CU CELLCFG CELL 0 A2MEASURECFG 0 ReportQuantityCell
...                                                                                                                100
...                                                                                                                010
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_NR_A2MeasureCtrl_1_RptQuantityRsIndex    Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.NR.A2MeasureCtrl.1.RptQuantityRsIndex
...                                                                                                               CU CELLCFG CELL 0 A2MEASURECFG 0 ReportQuantityRSIndexes
...                                                                                                              2
...                                                                                                              4
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_NR_A2MeasureCtrl_1_RsType1    Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.NR.A2MeasureCtrl.1.RsType
...                                                                                                    CU CELLCFG CELL 0 A2MEASURECFG 0 RsType
...                                                                                                    RS_CSI_RS
...                                                                                                    RS_SSB
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_NR_A2MeasureCtrl_1_TimeToTrigger1     Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.NR.A2MeasureCtrl.1.TimeToTrigger
...                                                                                                            CU CELLCFG CELL 0 A2MEASURECFG 0 TimeToTrigger
...                                                                                                           TIME_T_TRG_MS80
...                                                                                                           TIME_T_TRG_MS160
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_NR_A2MeasureCtrl_2_A2ThresholdRSRQ1      Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.NR.A2MeasureCtrl.2.A2ThresholdRSRQ
...                                                                                                               CU CELLCFG CELL 0 A2MEASURECFG 1 A2ThresholdRSRQ
...                                                                                                               70
...                                                                                                               80
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_NR_A2MeasureCtrl_2_ReportQuantityCell    Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.NR.A2MeasureCtrl.2.ReportQuantityCell
...                                                                                                               CU CELLCFG CELL 0 A2MEASURECFG 1 ReportQuantityCell
...                                                                                                               100
...                                                                                                               010
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_NR_A2MeasureCtrl_2_RptQuantityRsIndex    Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.NR.A2MeasureCtrl.2.RptQuantityRsIndex
...                                                                                                               CU CELLCFG CELL 0 A2MEASURECFG 1 ReportQuantityRSIndexes
...                                                                                                                2
...                                                                                                                4
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_NR_A2MeasureCtrl_3_A2ThresholdSINR1     Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.NR.A2MeasureCtrl.3.A2ThresholdSINR
...                                                                                                              CU CELLCFG CELL 0 A2MEASURECFG 2 A2ThresholdSINR
...                                                                                                              30
...                                                                                                              31
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_NR_A2MeasureCtrl_3_ReportQuantityCell    Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.NR.A2MeasureCtrl.3.ReportQuantityCell
...                                                                                                               CU CELLCFG CELL 0 A2MEASURECFG 2 ReportQuantityCell
...                                                                                                               100
...                                                                                                               010
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_NR_A2MeasureCtrl_3_RptQuantityRsIndex    Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.NR.A2MeasureCtrl.3.RptQuantityRsIndex
...                                                                                                                CU CELLCFG CELL 0 A2MEASURECFG 2 ReportQuantityRSIndexes
...                                                                                                                2
...                                                                                                                4
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_NR_A3MeasureCtrl_1_A3OffsetRSRP       Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.NR.A3MeasureCtrl.1.A3OffsetRSRP
...                                                                                                            CU CELLCFG CELL 0 A3MEASURECFG 0 A3OffsetRSRP
...                                                                                                                2
...                                                                                                                4
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_NR_A3MeasureCtrl_1_enable             Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.NR.A3MeasureCtrl.1.Enable
...                                                                                                            CU CELLCFG CELL 0 A3MEASURECFG 0 Enable
...                                                                                                            false
...                                                                                                            true
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_NR_A3MeasureCtrl_1_Hysteresis         Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.NR.A3MeasureCtrl.1.Hysteresis
...                                                                                                            CU CELLCFG CELL 0 A3MEASURECFG 0 Hysteresis
...                                                                                                            2
...                                                                                                            4
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_NR_A3MeasureCtrl_1_IncludeBeamMeasurements    Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.NR.A3MeasureCtrl.1.IncludeBeamMeasurements
...                                                                                                                    CU CELLCFG CELL 0 A3MEASURECFG 0 IncludeBeamMeasurements
...                                                                                                                    false
...                                                                                                                    true
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_NR_A3MeasureCtrl_1_MaxNrofRSIndexToReport1    Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.NR.A3MeasureCtrl.1.MaxNrofRSIndexToReport
...                                                                                                                    CU CELLCFG CELL 0 A3MEASURECFG 0 MaxNrofRSIndexToReport
...                                                                                                                   4
...                                                                                                                    16
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_NR_A3MeasureCtrl_1_MaxReportCells1     Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.NR.A3MeasureCtrl.1.MaxReportCells
...                                                                                                             CU CELLCFG CELL 0 A3MEASURECFG 0 MaxReportCells
...                                                                                                             2
...                                                                                                             4
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_NR_A3MeasureCtrl_1_ReportAmount        Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.NR.A3MeasureCtrl.1.ReportAmount
...                                                                                                             CU CELLCFG CELL 0 A3MEASURECFG 0 ReportAmount
...                                                                                                             RPRT_AMT_R2
...                                                                                                             RPRT_AMT_R32
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_NR_A3MeasureCtrl_1_ReportOnLeave1      Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.NR.A3MeasureCtrl.1.ReportOnLeave
...                                                                                                             CU CELLCFG CELL 0 A3MEASURECFG 0 ReportOnLeave
...                                                                                                             false
...                                                                                                             true
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_NR_A3MeasureCtrl_1_ReportQuantityCell     Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.NR.A3MeasureCtrl.1.ReportQuantityCell
...                                                                                                                 CU CELLCFG CELL 0 A3MEASURECFG 0 ReportQuantityCell
...                                                                                                                 100
...                                                                                                                 010
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_NR_A3MeasureCtrl_1_RptQuantityRsIndex     Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.NR.A3MeasureCtrl.1.RptQuantityRsIndex
...                                                                                                                CU CELLCFG CELL 0 A3MEASURECFG 0 ReportQuantityRSIndexes
...                                                                                                                2
...                                                                                                                4
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_NR_A3MeasureCtrl_1_RsType               Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.NR.A3MeasureCtrl.1.RsType
...                                                                                                               CU CELLCFG CELL 0 A3MEASURECFG 0 RsType
...                                                                                                               RS_CSI_RS
...                                                                                                               RS_SSB
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_NR_A3MeasureCtrl_1_TimeToTrigger       Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.NR.A3MeasureCtrl.1.TimeToTrigger
...                                                                                                              CU CELLCFG CELL 0 A3MEASURECFG 0 TimeToTrigger
...                                                                                                              TIME_T_TRG_MS80
...                                                                                                              TIME_T_TRG_MS128
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_NR_A3MeasureCtrl_1_UseWhiteCellList     Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.NR.A3MeasureCtrl.1.UseWhiteCellList
...                                                                                                               CU CELLCFG CELL 0 A3MEASURECFG 0 UseWhiteCellList
...                                                                                                                false
...                                                                                                                true
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_NR_A3MeasureCtrl_2_A3OffsetRSRQ          Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.NR.A3MeasureCtrl.2.A3OffsetRSRQ
...                                                                                                               CU CELLCFG CELL 0 A3MEASURECFG 1 A3OffsetRSRQ
...                                                                                                                2
...                                                                                                                4
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_NR_A3MeasureCtrl_2_ReportQuantityCell     Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.NR.A3MeasureCtrl.2.ReportQuantityCell
...                                                                                                                CU CELLCFG CELL 0 A3MEASURECFG 1 ReportQuantityCell
...                                                                                                                100
...                                                                                                                010
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_NR_A3MeasureCtrl_2_RptQuantityRsIndex     Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.NR.A3MeasureCtrl.2.RptQuantityRsIndex
...                                                                                                                CU CELLCFG CELL 0 A3MEASURECFG 1 ReportQuantityRSIndexes
...                                                                                                                2
...                                                                                                                4
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_NR_A3MeasureCtrl_3_A3OffsetSINR1         Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.NR.A3MeasureCtrl.3.A3OffsetSINR
...                                                                                                              CU CELLCFG CELL 0 A3MEASURECFG 2 A3OffsetSINR
...                                                                                                                2
...                                                                                                                4
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_NR_A3MeasureCtrl_3_ReportQuantityCell    Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.NR.A3MeasureCtrl.3.ReportQuantityCell
...                                                                                                               CU CELLCFG CELL 0 A3MEASURECFG 2 ReportQuantityCell
...                                                                                                               100
...                                                                                                               010
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_NR_A3MeasureCtrl_3_RptQuantityRsIndex    Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.NR.A3MeasureCtrl.3.RptQuantityRsIndex
...                                                                                                               CU CELLCFG CELL 0 A3MEASURECFG 2 ReportQuantityRSIndexes
...                                                                                                                2
...                                                                                                                4
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_NR_A4MeasureCtrl_1_A4ThresholdRSRP1      Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.NR.A4MeasureCtrl.1.A4ThresholdRSRP
...                                                                                                               CU CELLCFG CELL 0 A4MEASURECFG 0 A4ThresholdRSRP
...                                                                                                               65
...                                                                                                               68
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_NR_A4MeasureCtrl_1_Enable1              Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.NR.A4MeasureCtrl.1.Enable
...                                                                                                              CU CELLCFG CELL 0 A4MEASURECFG 0 Enable
...                                                                                                              false
...                                                                                                               true
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_NR_A4MeasureCtrl_1_Hysteresis1          Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.NR.A4MeasureCtrl.1.Hysteresis
...                                                                                                              CU CELLCFG CELL 0 A4MEASURECFG 0 Hysteresis
...                                                                                                               22
...                                                                                                               30
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_NR_A4MeasureCtrl_1_IncludeBeamMeasurements     Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.NR.A4MeasureCtrl.1.IncludeBeamMeasurements
...                                                                                                                     CU CELLCFG CELL 0 A4MEASURECFG 0 IncludeBeamMeasurements
...                                                                                                                     false
...                                                                                                                      true
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_NR_A4MeasureCtrl_1_MaxNrofRSIndexToReport1     Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.NR.A4MeasureCtrl.1.MaxNrofRSIndexToReport
...                                                                                                                     CU CELLCFG CELL 0 A4MEASURECFG 0 MaxNrofRSIndexToReport
...                                                                                                                      22
...                                                                                                                       32
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_NR_A4MeasureCtrl_1_MaxReportCells             Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.NR.A4MeasureCtrl.1.MaxReportCells
...                                                                                                                     CU CELLCFG CELL 0 A4MEASURECFG 0 MaxReportCells
...                                                                                                                      2
...                                                                                                                      4
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_NR_A4MeasureCtrl_1_ReportAmount1              Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.NR.A4MeasureCtrl.1.ReportAmount
...                                                                                                                    CU CELLCFG CELL 0 A4MEASURECFG 0 ReportAmount
...                                                                                                                    RPRT_AMT_R2
...                                                                                                                    RPRT_AMT_R32
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_NR_A4MeasureCtrl_1_ReportOnLeave             Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.NR.A4MeasureCtrl.1.ReportOnLeave
...                                                                                                                   CU CELLCFG CELL 0 A4MEASURECFG 0 ReportOnLeave
...                                                                                                                   false
...                                                                                                                   true
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_NR_A4MeasureCtrl_1_ReportQuantityCell        Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.NR.A4MeasureCtrl.1.ReportQuantityCell
...                                                                                                                   CU CELLCFG CELL 0 A4MEASURECFG 0 ReportQuantityCell
...                                                                                                                   100
...                                                                                                                   010
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_NR_A4MeasureCtrl_1_RptQuantityRsIndex        Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.NR.A4MeasureCtrl.1.RptQuantityRsIndex
...                                                                                                                   CU CELLCFG CELL 0 A4MEASURECFG 0 ReportQuantityRSIndexes
...                                                                                                                   2
...                                                                                                                   4
#Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_NR_A4MeasureCtrl_1_RsType                   Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.NR.A4MeasureCtrl.1.RsType
#...                                                                                                                  CU CELLCFG CELL 0 A4MEASURECFG 0 RsType
#...                                                                                                                   RS_CSI_RS
#...                                                                                                                   RS_SSB
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_NR_A4MeasureCtrl_1_TimeToTrigger          Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.NR.A4MeasureCtrl.1.TimeToTrigger
...                                                                                                                 CU CELLCFG CELL 0 A4MEASURECFG 0 TimeToTrigger
...                                                                                                                 TIME_T_TRG_MS80
...                                                                                                                 TIME_T_TRG_MS160
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_NR_A4MeasureCtrl_1_UseWhiteCellList      Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.NR.A4MeasureCtrl.1.UseWhiteCellList
...                                                                                                                CU CELLCFG CELL 0 A4MEASURECFG 0 UseWhiteCellList
...                                                                                                                false
...                                                                                                                true
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_NR_A4MeasureCtrl_2_A4ThresholdRSRQ       Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.NR.A4MeasureCtrl.2.A4ThresholdRSRQ
...                                                                                                                CU CELLCFG CELL 0 A4MEASURECFG 1 A4ThresholdRSRQ
...                                                                                                                72
...                                                                                                                74
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_NR_A4MeasureCtrl_2_ReportQuantityCell    Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.NR.A4MeasureCtrl.2.ReportQuantityCell
...                                                                                                               CU CELLCFG CELL 0 A4MEASURECFG 1 ReportQuantityCell
...                                                                                                               100
...                                                                                                               010
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_NR_A4MeasureCtrl_2_RptQuantityRsIndex     Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.NR.A4MeasureCtrl.2.RptQuantityRsIndex
...                                                                                                                CU CELLCFG CELL 0 A4MEASURECFG 1 ReportQuantityRSIndexes
...                                                                                                                2
...                                                                                                                4
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_NR_A4MeasureCtrl_3_A4ThresholdSINR      Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.NR.A4MeasureCtrl.3.A4ThresholdSINR
...                                                                                                              CU CELLCFG CELL 0 A4MEASURECFG 2 A4ThresholdSINR
...                                                                                                              30
...                                                                                                              33
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_NR_A4MeasureCtrl_3_ReportQuantityCell    Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.NR.A4MeasureCtrl.3.ReportQuantityCell
...                                                                                                               CU CELLCFG CELL 0 A4MEASURECFG 2 ReportQuantityCell
...                                                                                                                100
...                                                                                                                010
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_NR_A4MeasureCtrl_3_RptQuantityRsIndex    Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.NR.A4MeasureCtrl.3.RptQuantityRsIndex
...                                                                                                               CU CELLCFG CELL 0 A4MEASURECFG 2 ReportQuantityRSIndexes
...                                                                                                               2
...                                                                                                               4
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_NR_A5MeasureCtrl_1_A5Threshold1RSRP1     Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.NR.A5MeasureCtrl.1.A5Threshold1RSRP
...                                                                                                               CU CELLCFG CELL 0 A5MEASURECFG 0 A5Threshold1RSRP
...                                                                                                               67
...                                                                                                               68
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_NR_A5MeasureCtrl_1_Enable1              Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.NR.A5MeasureCtrl.1.Enable
...                                                                                                              CU CELLCFG CELL 0 A5MEASURECFG 0 Enable
...                                                                                                              false
...                                                                                                              true
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_NR_A5MeasureCtrl_1_Hysteresis1          Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.NR.A5MeasureCtrl.1.Hysteresis
...                                                                                                              CU CELLCFG CELL 0 A5MEASURECFG 0 Hysteresis
...                                                                                                              2
...                                                                                                              4
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_NR_A5MeasureCtrl_1_IncludeBeamMeasurements    Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.NR.A5MeasureCtrl.1.IncludeBeamMeasurements
...                                                                                                                    CU CELLCFG CELL 0 A5MEASURECFG 0 IncludeBeamMeasurements
...                                                                                                                     false
...                                                                                                                     true
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_NR_A5MeasureCtrl_1_MaxNrofRSIndexToReport    Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.NR.A5MeasureCtrl.1.MaxNrofRSIndexToReport
...                                                                                                                    CU CELLCFG CELL 0 A5MEASURECFG 0 MaxNrofRSIndexToReport
...                                                                                                                    22
...                                                                                                                    32
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_NR_A5MeasureCtrl_1_MaxReportCells            Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.NR.A5MeasureCtrl.1.MaxReportCells
...                                                                                                                    CU CELLCFG CELL 0 A5MEASURECFG 0 MaxReportCells
...                                                                                                                    2
...                                                                                                                    4
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_NR_A5MeasureCtrl_1_ReportAmount              Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.NR.A5MeasureCtrl.1.ReportAmount
...                                                                                                                   CU CELLCFG CELL 0 A5MEASURECFG 0 ReportAmount
...                                                                                                                   RPRT_AMT_R2
...                                                                                                                   RPRT_AMT_R32
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_NR_A5MeasureCtrl_1_ReportOnLeave            Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.NR.A5MeasureCtrl.1.ReportOnLeave
...                                                                                                                  CU CELLCFG CELL 0 A5MEASURECFG 0 ReportOnLeave
...                                                                                                                 false
...                                                                                                                 true
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_NR_A5MeasureCtrl_1_ReportQuantityCell      Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.NR.A5MeasureCtrl.1.ReportQuantityCell
...                                                                                                                 CU CELLCFG CELL 0 A5MEASURECFG 0 ReportQuantityCell
...                                                                                                                 100
...                                                                                                                 010
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_NR_A5MeasureCtrl_1_RptQuantityRsIndex     Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.NR.A5MeasureCtrl.1.RptQuantityRsIndex
...                                                                                                                CU CELLCFG CELL 0 A5MEASURECFG 0 ReportQuantityRSIndexes
...                                                                                                                 2
...                                                                                                                 4
#Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_NR_A5MeasureCtrl_1_RsType                Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.NR.A5MeasureCtrl.1.RsType
#...                                                                                                               CU CELLCFG CELL 0 A5MEASURECFG 0 RsType
#...                                                                                                               RS_CSI_RS
#...                                                                                                               RS_SSB
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_NR_A5MeasureCtrl_1_TimeToTrigger        Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.NR.A5MeasureCtrl.1.TimeToTrigger
...                                                                                                               CU CELLCFG CELL 0 A5MEASURECFG 0 TimeToTrigger
...                                                                                                               TIME_T_TRG_MS80
...                                                                                                               TIME_T_TRG_MS160
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_NR_A5MeasureCtrl_1_UseWhiteCellList     Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.NR.A5MeasureCtrl.1.UseWhiteCellList
...                                                                                                               CU CELLCFG CELL 0 A5MEASURECFG 0 UseWhiteCellList
...                                                                                                               false
...                                                                                                               true
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_NR_A5MeasureCtrl_2_A5Threshold1RSRQ    Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.NR.A5MeasureCtrl.2.A5Threshold1RSRQ
...                                                                                                              CU CELLCFG CELL 0 A5MEASURECFG 1 A5Threshold1RSRQ
...                                                                                                               70
...                                                                                                               72
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_NR_A5MeasureCtrl_2_A5Threshold2RSRQ1    Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.NR.A5MeasureCtrl.2.A5Threshold2RSRQ
...                                                                                                              CU CELLCFG CELL 0 A5MEASURECFG 1 A5Threshold2RSRQ
...                                                                                                              68
...                                                                                                              72
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_NR_A5MeasureCtrl_2_ReportQuantityCell    Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.NR.A5MeasureCtrl.2.ReportQuantityCell
...                                                                                                               CU CELLCFG CELL 0 A5MEASURECFG 1 ReportQuantityCell
...                                                                                                               010
...                                                                                                               100
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_NR_A5MeasureCtrl_2_RptQuantityRsIndex    Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.NR.A5MeasureCtrl.2.RptQuantityRsIndex
...                                                                                                               CU CELLCFG CELL 0 A5MEASURECFG 1 ReportQuantityRSIndexes
...                                                                                                               2
...                                                                                                               4
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_NR_A5MeasureCtrl_3_A5Threshold1SINR     Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.NR.A5MeasureCtrl.3.A5Threshold1SINR
...                                                                                                               CU CELLCFG CELL 0 A5MEASURECFG 2 A5Threshold1SINR
...                                                                                                               28
...                                                                                                               30
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_NR_A5MeasureCtrl_3_A5Threshold2SINR     Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.NR.A5MeasureCtrl.3.A5Threshold2SINR
...                                                                                                              CU CELLCFG CELL 0 A5MEASURECFG 2 A5Threshold2SINR
...                                                                                                              28
...                                                                                                              32
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_NR_A5MeasureCtrl_3_ReportQuantityCell     Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.NR.A5MeasureCtrl.3.ReportQuantityCell
...                                                                                                                CU CELLCFG CELL 0 A5MEASURECFG 2 ReportQuantityCell
...                                                                                                                001
...                                                                                                                100
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_NR_A5MeasureCtrl_3_RptQuantityRsIndex    Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.NR.A5MeasureCtrl.3.RptQuantityRsIndex
...                                                                                                                CU CELLCFG CELL 0 A5MEASURECFG 2 ReportQuantityRSIndexes
...                                                                                                                2
...                                                                                                                4
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_NR_MeasureCtrl_Smeasure1               Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.NR.MeasureCtrl.Smeasure
...                                                                                                             CU CELLCFG CELL 0 MEASCOMMCFG SMeasConfigSSB
...                                                                                                              128
...                                                                                                              64
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_NR_PeriodMeasCtrl_1_MaxReportCells     Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.NR.PeriodMeasCtrl.1.MaxReportCells
...                                                                                                              CU CELLCFG CELL 0 PERIODICALREPORTCFG 0 maxReportCells
...                                                                                                              1
...                                                                                                              8
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_NR_PeriodMeasCtrl_1_ReportAmount      Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.NR.PeriodMeasCtrl.1.ReportAmount
...                                                                                                            CU CELLCFG CELL 0 PERIODICALREPORTCFG 0 ReportAmount
...                                                                                                            RPRT_AMT_R1
...                                                                                                            RPRT_AMT_R4
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_NR_PeriodMeasCtrl_1_ReportQuantity      Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.NR.PeriodMeasCtrl.1.ReportQuantity
...                                                                                                              CU CELLCFG CELL 0 PERIODICALREPORTCFG 0 ReportQuantityCell
...                                                                                                              010
...                                                                                                              100
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_IdleMode_Common_IntraFreqReselection            Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.IdleMode.Common.IntraFreqReselection
...                                                                                                             DU CELLCFG CELL 0 MIBCFG IntraFreqReselction
...                                                                                                             CELL_INTRA_FREQ_RES_ALLOWED
...                                                                                                             CELL_INTRA_FREQ_RES_NOT_ALLOWED
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_IdleMode_Common_NrofSSBlocksToAverage          Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.IdleMode.Common.NrofSSBlocksToAverage
...                                                                                                             CU CELLCFG CELL 0 CELLRESELECTIONCFG SSBlocksToAverage
...                                                                                                              7
...                                                                                                              8
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_IdleMode_Common_Qhyst                         Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.IdleMode.Common.Qhyst
...                                                                                                            CU CELLCFG CELL 0 CELLRESELECTIONCFG QHyst
...                                                                                                            HYSTERESIS_VALUE_DB1
...                                                                                                            HYSTERESIS_VALUE_DB2
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_IdleMode_Common_TEvaluation                   Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.IdleMode.Common.TEvaluation
...                                                                                                            CU CELLCFG CELL 0 CELLRESELECTIONCFG TEvaluation
...                                                                                                            TIME_DURATION_S60
...                                                                                                            TIME_DURATION_S120
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_IdleMode_Common_ThresholdRSRP                Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.IdleMode.Common.ThresholdRSRP
...                                                                                                           CU CELLCFG CELL 0 CELLRESELECTIONCFG SSBlocksConsolidationRSRP
...                                                                                                            71
...                                                                                                            72
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_IdleMode_EUTRA_Carrier_1_AllowedMeasBandwidth     Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.IdleMode.EUTRA.Carrier.1.AllowedMeasBandwidth
...                                                                                                               CU CELLCFG CELL 0 EUTRAMEASOBJECT 0 MeasBandwidth
...                                                                                                              EUTRA_MEAS_BAND_WIDTH100
...                                                                                                              EUTRA_MEAS_BAND_WIDTH75
#Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_IdleMode_EUTRA_Carrier_1_BlackPhysCellIdRange1    Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.IdleMode.EUTRA.Carrier.1.BlackPhysCellIdRange
#...                                                                                                               CU CELLCFG CELL 0 EUTRAMEASOBJECT 0 EUTRAPCIRange
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_IdleMode_EUTRA_Carrier_1_BlackPhysCellIdStart    Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.IdleMode.EUTRA.Carrier.1.BlackPhysCellIdStart
...                                                                                                              CU CELLCFG CELL 0 EUTRAMEASOBJECT 0 EUTRAStartPCI
...                                                                                                              503
...                                                                                                              504
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_IdleMode_EUTRA_Carrier_1_CellReselectionPriority    Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.IdleMode.EUTRA.Carrier.1.CellReselectionPriority
...                                                                                                                  CU CELLCFG CELL 0 EUTRAMEASOBJECT 0 CellReselectionPriority
...                                                                                                                   6
...                                                                                                                   5
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_IdleMode_EUTRA_Carrier_1_EUTRACarrierARFCN    Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.IdleMode.EUTRA.Carrier.1.EUTRACarrierARFCN
...                                                                                                            CU CELLCFG CELL 0 EUTRAMEASOBJECT 0 CarrierFreq
...                                                                                                            1300
...                                                                                                            1350
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_IdleMode_EUTRA_Carrier_1_PMaxEUTRA1          Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.IdleMode.EUTRA.Carrier.1.PMaxEUTRA
...                                                                                                          CU CELLCFG CELL 0 EUTRAMEASOBJECT 0 PMaxEUTRA
...                                                                                                          28
...                                                                                                          29
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_IdleMode_EUTRA_Carrier_1_PresenceAntennaPort11    Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.IdleMode.EUTRA.Carrier.1.PresenceAntennaPort1
...                                                                                                               CU CELLCFG CELL 0 EUTRAMEASOBJECT 0 PresenceAntennaPort1
...                                                                                                               false
...                                                                                                               true
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_IdleMode_EUTRA_Carrier_1_QQualMin1               Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.IdleMode.EUTRA.Carrier.1.QQualMin
...                                                                                                              CU CELLCFG CELL 0 EUTRAMEASOBJECT 0 QQualMin
...                                                                                                              -12
...                                                                                                              -11
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_IdleMode_EUTRA_Carrier_1_QRxLevMin1             Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.IdleMode.EUTRA.Carrier.1.QRxLevMin
...                                                                                                             CU CELLCFG CELL 0 EUTRAMEASOBJECT 0 QRxLevMin
...                                                                                                              -64
...                                                                                                              -63
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_IdleMode_EUTRA_Carrier_1_TReselectionEUTRA     Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.IdleMode.EUTRA.Carrier.1.TReselectionEUTRA
...                                                                                                              CU CELLCFG CELL 0 CELLRESELECTIONCFG TReselectionEUTRA
...                                                                                                             1
...                                                                                                             2
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_IdleMode_EUTRA_Carrier_1_ThreshXHigh         Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.IdleMode.EUTRA.Carrier.1.ThreshXHigh
...                                                                                                           CU CELLCFG CELL 0 EUTRAMEASOBJECT 0 ThreshXHighP
...                                                                                                           6
...                                                                                                           20
#Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_IdleMode_EUTRA_Carrier_1_ThreshXHighQ1      Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.IdleMode.EUTRA.Carrier.1.ThreshXHighQ
#...                                                                                                         CU CELLCFG CELL 0 EUTRAMEASOBJECT 0 ThreshXHighP
#...                                                                                                          5
#...                                                                                                          6
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_IdleMode_EUTRA_Carrier_1_ThreshXLow1       Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.IdleMode.EUTRA.Carrier.1.ThreshXLow
...                                                                                                        CU CELLCFG CELL 0 EUTRAMEASOBJECT 0 ThreshXLowP
...                                                                                                          5
...                                                                                                          6
#Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_IdleMode_EUTRA_Carrier_1_ThreshXLowQ1     Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.IdleMode.EUTRA.Carrier.1.ThreshXLowQ
#...                                                                                                       CU CELLCFG CELL 0 EUTRAMEASOBJECT 0 ThreshXLowP
#...                                                                                                          5
#...                                                                                                          6
#Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_IdleMode_IntraFreq_BlackPhysCellIdRange     Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.IdleMode.IntraFreq.BlackPhysCellIdRange
#...                                                                                                          CU CELLCFG CELL 0 CELLRESELECTIONCFG PCIRange
#...                                                                                                          5
#...                                                                                                          6
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_IdleMode_IntraFreq_BlackPhysCellIdStart     Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.IdleMode.IntraFreq.BlackPhysCellIdStart
...                                                                                                          CU CELLCFG CELL 0 CELLRESELECTIONCFG StartPCI
...                                                                                                          5
...                                                                                                          6
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_IdleMode_IntraFreq_CellReselectionPriority       Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.IdleMode.IntraFreq.CellReselectionPriority
...                                                                                                               CU CELLCFG CELL 0 CELLRESELECTIONCFG CellReselectionPriority
...                                                                                                                5
...                                                                                                                6
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_IdleMode_IntraFreq_CellReselectionSubPriority        Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.IdleMode.IntraFreq.CellReselectionSubPriority
...                                                                                                                   CU CELLCFG CELL 0 CELLRESELECTIONCFG CellReselectionSubPriority
...                                                                                                                   ODOT2
...                                                                                                                   ODOT4
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_IdleMode_IntraFreq_DeriveSSBIndexFromCell    Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.IdleMode.IntraFreq.DeriveSSBIndexFromCell
...                                                                                                           CU CELLCFG CELL 0 CELLRESELECTIONCFG DeriveSsbIdxFromCell
...                                                                                                            false
...                                                                                                            true
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_IdleMode_IntraFreq_Pmax                     Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.IdleMode.IntraFreq.Pmax
...                                                                                                         CU CELLCFG CELL 0 CELLRESELECTIONCFG Pmax
...                                                                                                          23
...                                                                                                          22
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_IdleMode_IntraFreq_QQualMinSIB1              Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.IdleMode.IntraFreq.QQualMinSIB1
...                                                                                                          DU CELLCFG CELL 0 CELLRESCFG QQualMin
...                                                                                                          -29
...                                                                                                          -28
#Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_IdleMode_IntraFreq_QRxLevMinOffset       Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.IdleMode.IntraFreq.QRxLevMinOffset
#...                                                                                                      DU CELLCFG CELL 0 CELLRESCFG QRxLevMinOffset
#...                                                                                                       9
#...                                                                                                       7
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_IdleMode_IntraFreq_QRxLevMinSIB1        Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.IdleMode.IntraFreq.QRxLevMinSIB1
...                                                                                                      DU CELLCFG CELL 0 CELLRESCFG QRxLevMin
...                                                                                                       -60
...                                                                                                       -58
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_IdleMode_IntraFreq_QRxLevMinSIB21      Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.IdleMode.IntraFreq.QRxLevMinSIB2
...                                                                                                    CU CELLCFG CELL 0 CELLRESELECTIONCFG QRxLevMin
...                                                                                                     -60
...                                                                                                     -58
##Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_IdleMode_IntraFreq_Qoffsettemp      Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.IdleMode.IntraFreq.Qoffsettemp
#...                                                                                                    DU CELLCFG CELL 0 CELLRESCFG Qoffsettemp
#...                                                                                                    15
#...                                                                                                    16
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_IdleMode_IntraFreq_SIntraSearchP      Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.IdleMode.IntraFreq.SIntraSearchP
...                                                                                                   CU CELLCFG CELL 0 CELLRESELECTIONCFG SIntraSearchP
...                                                                                                   27
...                                                                                                   28
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_IdleMode_IntraFreq_SIntraSearchQ     Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.IdleMode.IntraFreq.SIntraSearchQ
...                                                                                                   CU CELLCFG CELL 0 CELLRESELECTIONCFG SIntraSearchQ
...                                                                                                   31
...                                                                                                   30
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_IdleMode_IntraFreq_SNonIntraSearchP     Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.IdleMode.IntraFreq.SNonIntraSearchP
...                                                                                                     CU CELLCFG CELL 0 CELLRESELECTIONCFG SNonIntraSearchP
...                                                                                                     6
...                                                                                                     7
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_IdleMode_IntraFreq_SNonIntraSearchQ     Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.IdleMode.IntraFreq.SNonIntraSearchQ
...                                                                                                      CU CELLCFG CELL 0 CELLRESELECTIONCFG SNonIntraSearchQ
...                                                                                                     31
...                                                                                                     30
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_IdleMode_IntraFreq_TReselectionNR         Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.IdleMode.IntraFreq.TReselectionNR
...                                                                                                        CU CELLCFG CELL 0 CELLRESELECTIONCFG TReselectionNr
...                                                                                                        1
...                                                                                                        2
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_IdleMode_IntraFreq_ThreshServingLowP     Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.IdleMode.IntraFreq.ThreshServingLowP
...                                                                                                       CU CELLCFG CELL 0 CELLRESELECTIONCFG ThreshServingLowP
...                                                                                                        31
...                                                                                                       30
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_IdleMode_IntraFreq_ThreshServingLowQ     Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.IdleMode.IntraFreq.ThreshServingLowQ
...                                                                                                      CU CELLCFG CELL 0 CELLRESELECTIONCFG ThreshServingLowQ
...                                                                                                   31
...                                                                                                   30
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_NeighborList_LTECell_1_Blacklisted           Device.Services.FAPService.1.CellConfig.1.NR.RAN.NeighborList.LTECell.1.Blacklisted
...                                                                                                    CU CELLCFG CELL 0 EUTRANEIGHBORCELL 0 Blacklisted
...                                                                                                   false
...                                                                                                   true
#Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_NeighborList_LTECell_1_CID1                  Device.Services.FAPService.1.CellConfig.1.NR.RAN.NeighborList.LTECell.1.CID
#...                                                                                                 CU CELLCFG CELL 0 EUTRANEIGHBORCELL 0 CID
#...                                                                                                   31
#...                                                                                                   30
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_NeighborList_LTECell_1_CIO1                 Device.Services.FAPService.1.CellConfig.1.NR.RAN.NeighborList.LTECell.1.CIO
...                                                                                                CU CELLCFG CELL 0 EUTRANEIGHBORCELL 0 CellIndividualOffset
...                                                                                                EUTRA_Q_OFFSET_DB_24
...                                                                                                EUTRA_Q_OFFSET_DB0
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_NeighborList_LTECell_1_EUTRACarrierARFCN1    Device.Services.FAPService.1.CellConfig.1.NR.RAN.NeighborList.LTECell.1.EUTRACarrierARFCN
...                                                                                                  CU CELLCFG CELL 0 EUTRANEIGHBORCELL 0 CarrierFreq
...                                                                                                262141
...                                                                                                262144
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_NeighborList_LTECell_1_EnbType           Device.Services.FAPService.1.CellConfig.1.NR.RAN.NeighborList.LTECell.1.EnbType
...                                                                                              CU CELLCFG CELL 0 EUTRANEIGHBORCELL 0 ENBIDChoice
...                                                                                               HOME_ENB_ID
...                                                                                               MACRO_ENB_ID
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_NeighborList_LTECell_1_NoHOEnable      Device.Services.FAPService.1.CellConfig.1.NR.RAN.NeighborList.LTECell.1.NoHOEnable
...                                                                                            CU CELLCFG CELL 0 EUTRANEIGHBORCELL 0 NoHo
...                                                                                            false
...                                                                                             true
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_NeighborList_LTECell_1_NoRemoveEnable    Device.Services.FAPService.1.CellConfig.1.NR.RAN.NeighborList.LTECell.1.NoRemoveEnable
...                                                                                              CU CELLCFG CELL 0 EUTRANEIGHBORCELL 0 NoRemove
...                                                                                            false
...                                                                                             true
#Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_NeighborList_LTECell_1_PLMNID          Device.Services.FAPService.1.CellConfig.1.NR.RAN.NeighborList.LTECell.1.PLMNID
#...                                                                                           CU CELLCFG CELL 0 EUTRANEIGHBORCELL 0 MCCMNC
#...                                                                                           46001
#...                                                                                           46007
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_NeighborList_LTECell_1_PhyCellID      Device.Services.FAPService.1.CellConfig.1.NR.RAN.NeighborList.LTECell.1.PhyCellID
...                                                                                           CU CELLCFG CELL 0 EUTRANEIGHBORCELL 0 EUTRAPCI
...                                                                                           120
...                                                                                           119
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_NeighborList_LTECell_1_QQualMinOffsetCell1    Device.Services.FAPService.1.CellConfig.1.NR.RAN.NeighborList.LTECell.1.QQualMinOffsetCell
...                                                                                                  CU CELLCFG CELL 0 EUTRANEIGHBORCELL 0 QQualMinOffsetCell
...                                                                                                  1
...                                                                                                  8
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_NeighborList_LTECell_1_Qoffset1             Device.Services.FAPService.1.CellConfig.1.NR.RAN.NeighborList.LTECell.1.Qoffset
...                                                                                                CU CELLCFG CELL 0 EUTRANEIGHBORCELL 0 Qoffset
...                                                                                                EUTRA_Q_OFFSET_DB_24
...                                                                                                EUTRA_Q_OFFSET_DB_1
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_NeighborList_LTECell_1_TAC                Device.Services.FAPService.1.CellConfig.1.NR.RAN.NeighborList.LTECell.1.TAC
...                                                                                               CU CELLCFG CELL 0 EUTRANEIGHBORCELL 0 EUTRATac
...                                                                                               12933
...                                                                                                12596
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_NeighborList_LTECell_1_TcRAT1              Device.Services.FAPService.1.CellConfig.1.NR.RAN.NeighborList.LTECell.1.TcRAT
...                                                                                               CU CELLCFG CELL 0 EUTRANEIGHBORCELL 0 TcRAT
...                                                                                               1
...                                                                                               2
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_NeighborList_NRCell_1_Blacklisted        Device.Services.FAPService.1.CellConfig.1.NR.RAN.NeighborList.NRCell.1.Blacklisted
...                                                                                              CU CELLCFG CELL 0 NEIGHBORCELL 0 Blacklisted
...                                                                                              false
...                                                                                              true
##Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_NeighborList_NRCell_1_CID1             Device.Services.FAPService.1.CellConfig.1.NR.RAN.NeighborList.NRCell.1.CID
#...                                                                                           CU CELLCFG CELL 0 NEIGHBORCELL 0 NeighborCellId
#...                                                                                            0
#...                                                                                            2
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_NeighborList_NRCell_1_NRCarrierARFCN    Device.Services.FAPService.1.CellConfig.1.NR.RAN.NeighborList.NRCell.1.NRCarrierARFCN
...                                                                                             CU CELLCFG CELL 0 NEIGHBORCELL 0 NRCarrierARFCN
...                                                                                             504990
...                                                                                             3279166
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_NeighborList_NRCell_1_NoHOEnable      Device.Services.FAPService.1.CellConfig.1.NR.RAN.NeighborList.NRCell.1.NoHOEnable
...                                                                                           CU CELLCFG CELL 0 NEIGHBORCELL 0 NoHo
...                                                                                           false
...                                                                                            true
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_NeighborList_NRCell_1_NoRemoveEnable1     Device.Services.FAPService.1.CellConfig.1.NR.RAN.NeighborList.NRCell.1.NoRemoveEnable
...                                                                                              CU CELLCFG CELL 0 NEIGHBORCELL 0 NoRemove
...                                                                                              false
...                                                                                              true
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_NeighborList_NRCell_1_NoXnEnable1     Device.Services.FAPService.1.CellConfig.1.NR.RAN.NeighborList.NRCell.1.NoXnEnable
...                                                                                          CU CELLCFG CELL 0 NEIGHBORCELL 0 NoXN
...                                                                                           false
...                                                                                            true
#Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_NeighborList_NRCell_1_PLMNID1       Device.Services.FAPService.1.CellConfig.1.NR.RAN.NeighborList.NRCell.1.PLMNID
#...                                                                                        CU CELLCFG CELL 0 NEIGHBORCELL 0 MCCMNC
#...                                                                                         46001
#...                                                                                         46000
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_NeighborList_NRCell_1_PhyCellID1    Device.Services.FAPService.1.CellConfig.1.NR.RAN.NeighborList.NRCell.1.PhyCellID
...                                                                                        CU CELLCFG CELL 0 NEIGHBORCELL 0 PCI
...                                                                                         79
...                                                                                         80
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_NeighborList_NRCell_1_QQualMinOffsetCell1    Device.Services.FAPService.1.CellConfig.1.NR.RAN.NeighborList.NRCell.1.QQualMinOffsetCell
...                                                                                                 CU CELLCFG CELL 0 NEIGHBORCELL 0 QQualMinOffsetCell
...                                                                                                 1
...                                                                                                 2
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_NeighborList_NRCell_1_QRxLevMinOffsetCell1    Device.Services.FAPService.1.CellConfig.1.NR.RAN.NeighborList.NRCell.1.QRxLevMinOffsetCell
...                                                                                                   CU CELLCFG CELL 0 NEIGHBORCELL 0 QRxLevMinOffsetCell
...                                                                                                   1
...                                                                                                   2
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_NeighborList_NRCell_1_Qoffset               Device.Services.FAPService.1.CellConfig.1.NR.RAN.NeighborList.NRCell.1.Qoffset
...                                                                                                 CU CELLCFG CELL 0 NEIGHBORCELL 0 Qoffset
...                                                                                                 QOFFSET_DB1
...                                                                                                 QOFFSET_DB2
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_NeighborList_NRCell_1_TAC1    Device.Services.FAPService.1.CellConfig.1.NR.RAN.NeighborList.NRCell.1.TAC
...                                                                                  CU CELLCFG CELL 0 NEIGHBORCELL 0 Tac
...                                                                                                 1
...                                                                                                 2
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_NeighborList_NRCell_1_ssbFrequency1    Device.Services.FAPService.1.CellConfig.1.NR.RAN.NeighborList.NRCell.1.ssbFrequency
...                                                                                            CU CELLCFG CELL 0 NEIGHBORCELL 0 SSBARFCN
...                                                                                            505710
...                                                                                            506990
#Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_NeighborList_NRCell_1_ssbSubcarrierSpacing     Device.Services.FAPService.1.CellConfig.1.NR.RAN.NeighborList.NRCell.1.ssbSubcarrierSpacing
#...                                                                                                    CU CELLCFG CELL 0 MEASOBJECT 0 SsbSubcarrierSpacing
#...                                                                                                   SPACING_30K
#...                                                                                                  SPACING_15K
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUSCHPowerControl_Msg3Alpha		Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUSCHPowerControl.Msg3Alpha
...                                                                                                     DU CELLCFG CELL 0 CELLULBWP 0 PUSCHCFG Msg3Alpha
...                                                                                                      alpha1
...                                                                                                      alpha09
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PCCHConfig_DefaultPagingCycle                     Device.Services.FAPService.1.CellConfig.1.NR.RAN.PCCHConfig.DefaultPagingCycle
...                                                                                                      DU CELLCFG CELL 0 PAGINGCFG DefaultPagingCycle
...                                                                                                       DEFAULT_PAGING_CYCLE_RF256
...                                                                                                        DEFAULT_PAGING_CYCLE_RF128
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PCCHConfig_N		                                 Device.Services.FAPService.1.CellConfig.1.NR.RAN.PCCHConfig.N
...                                                                                                       DU CELLCFG CELL 0 PAGINGCFG PagingValueN
...                                                                                                        PAGING_DURATION_ONE_T
...                                                                                                        PAGING_DURATION_HALF_T
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PCCHConfig_Ns		                               Device.Services.FAPService.1.CellConfig.1.NR.RAN.PCCHConfig.Ns
...                                                                                                        DU CELLCFG CELL 0 PAGINGCFG Ns
...                                                                                                        NS_ONE
...                                                                                                        NS_FOUR
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PCCHConfig_PagingFrameOffset		                 Device.Services.FAPService.1.CellConfig.1.NR.RAN.PCCHConfig.PagingFrameOffset
...                                                                                                       DU CELLCFG CELL 0 PAGINGCFG PagingFrameOffset
...                                                                                                        1
...                                                                                                       2
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PDCP_1_DiscardTimer1		                          Device.Services.FAPService.1.CellConfig.1.NR.RAN.PDCP.1.DiscardTimer
...                                                                                                       CU CELLCFG CELL 0 CELLUPCFG 0 DiscardTimer
...                                                                                                        DISC_TMR_MS1500
...                                                                                                        DISC_TMR_MS100
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PDCP_1_PdcpSnSizeDL1		                          Device.Services.FAPService.1.CellConfig.1.NR.RAN.PDCP.1.PdcpSnSizeDL
...                                                                                                        CU CELLCFG CELL 0 CELLUPCFG 0 SnSizeDL
...                                                                                                        PDCP_SN_SIZE_18BITS
...                                                                                                   	   PDCP_SN_SIZE_12BITS
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PDCP_1_PdcpSnSizeUL1		                         Device.Services.FAPService.1.CellConfig.1.NR.RAN.PDCP.1.PdcpSnSizeUL
...                                                                                                        CU CELLCFG CELL 0 CELLUPCFG 0 SnSizeUL
...                                                                                                       PDCP_SN_SIZE_12BITS
...                                                                                                        PDCP_SN_SIZE_18BITS
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PDCP_1_QCI		                                 Device.Services.FAPService.1.CellConfig.1.NR.RAN.PDCP.1.QCI
...                                                                                                       CU CELLCFG CELL 0 SERVICEINTERFREQHOCFG 0 FiveQI
...                                                                                                        9
...                                                                                                        	5
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PHY_Antenna_NumOfRxAntenna		                Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.Antenna.NumOfRxAntenna
...                                                                                                      DU CELLCFG CELL 0 UlAntPorts
...                                                                                                       ANT_PORTS_2
...                                                                                                       ANT_PORTS_4
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PHY_Antenna_NumOfTxAntenna		                 Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.Antenna.NumOfTxAntenna
...                                                                                                       DU CELLCFG CELL 0 DlAntPorts
...                                                                                                        ANT_PORTS_2
...                                                                                                        	ANT_PORTS_4
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_Bandwidth 		                Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.Bandwidth
...                                                                                                      DU CELLCFG CELL 0 CELLDLBWP 0 NumRb
...                                                                                                       273
...                                                                                                       102
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDCCH_CommonControlResourceSet_CceRegMappingType_InterleaverSize		Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDCCH.CommonControlResourceSet.CceRegMappingType.InterleaverSize
...                                                                                                                                          DU CELLCFG CELL 0 CELLDLBWP 0 PDCCHCMNCSCFG intrlvrRows
...                                                                                                                                           N2
...                                                                                                        	                                  N6
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDCCH_CommonControlResourceSet_CceRegMappingType_RegBundleSize		Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDCCH.CommonControlResourceSet.CceRegMappingType.RegBundleSize
...                                                                                                                                          DU CELLCFG CELL 0 CELLDLBWP 0 PDCCHCMNCSCFG regBndlSz
...                                                                                                                                           N2
...                                                                                                        	                                  N6
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDCCH_CommonControlResourceSet_CceRegMappingType_RegType		Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDCCH.CommonControlResourceSet.CceRegMappingType.RegType
...                                                                                                                                  DU CELLCFG CELL 0 CELLDLBWP 0 PDCCHCMNCSCFG cce2RegMapTyp
...                                                                                                                                   NONINTRLVD
...                                                                                                        	                           INTRLVD
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDCCH_CommonControlResourceSet_CceRegMappingType_ShiftIndex		Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDCCH.CommonControlResourceSet.CceRegMappingType.ShiftIndex
...                                                                                                                                      DU CELLCFG CELL 0 CELLDLBWP 0 PDCCHCMNCSCFG shiftIndex
...                                                                                                                                       0
...                                                                                                        	                               1
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDCCH_CommonControlResourceSet_ControlResourceSetId		Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDCCH.CommonControlResourceSet.ControlResourceSetId
...                                                                                                                              DU CELLCFG CELL 0 CELLDLBWP 0 PDCCHCMNCSCFG CSIdentify
...                                                                                                                               0
...                                                                                                        	                      1
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDCCH_CommonControlResourceSet_Duration		Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDCCH.CommonControlResourceSet.Duration
...                                                                                                                  DU CELLCFG CELL 0 CELLDLBWP 0 PDCCHCMNCSCFG duration
...                                                                                                                  1
...                                                                                                        	          2
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDCCH_CommonControlResourceSet_FrequencyDomainResources		Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDCCH.CommonControlResourceSet.FrequencyDomainResources
...                                                                                                                                  DU CELLCFG CELL 0 CELLDLBWP 0 PDCCHCMNCSCFG FrequencyDomainResources
...                                                                                                                                   1FFFFFFFFE00
...                                                                                                        	                           1FFFFFFFFEE0
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDCCH_CommonControlResourceSet_PdcchDMRSScramblingID		Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDCCH.CommonControlResourceSet.PdcchDMRSScramblingID
...                                                                                                                               DU CELLCFG CELL 0 CELLDLBWP 0 PDCCHCMNCSCFG PdcchDMRSScramblingID
...                                                                                                                                1
...                                                                                                        	                       0
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDCCH_CommonControlResourceSet_PrecoderGranularity		Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDCCH.CommonControlResourceSet.PrecoderGranularity
...                                                                                                                              DU CELLCFG CELL 0 CELLDLBWP 0 PDCCHCMNCSCFG precdrGranlrty
...                                                                                                                               SAMEASREGBUNDLE
...                                                                                                        	                       ALLCONTIGUOUSRBS
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDCCH_CommonSearchSpaceList_2_ControlResourceSetId		Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDCCH.CommonSearchSpaceList.2.ControlResourceSetId
...                                                                                                                              DU CELLCFG CELL 0 CELLDLBWP 0 PDCCHCMNSSCFG 1 CSIdentify
...                                                                                                                               0
...                                                                                                        	                       1
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDCCH_CommonSearchSpaceList_2_DciFormat00And10En		Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDCCH.CommonSearchSpaceList.2.DciFormat00And10En
...                                                                                                                          DU CELLCFG CELL 0 CELLDLBWP 0 PDCCHCMNSSCFG 1 DciFormat00And10En
...                                                                                                                           true
...                                                                                                        	                   false
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDCCH_CommonSearchSpaceList_2_Duration		Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDCCH.CommonSearchSpaceList.2.Duration
...                                                                                                                      DU CELLCFG CELL 0 CELLDLBWP 0 PDCCHCMNSSCFG 1 duration
...                                                                                                                       2560
...                                                                                                        	              1280
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDCCH_CommonSearchSpaceList_2_MonitoringSlotOffset		Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDCCH.CommonSearchSpaceList.2.MonitoringSlotOffset
...                                                                                                                                 DU CELLCFG CELL 0 CELLDLBWP 0 PDCCHCMNSSCFG 1 SlotOffset
...                                                                                                                                0
...                                                                                                        	                        1
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDCCH_CommonSearchSpaceList_2_MonitoringSlotPeriodicity		Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDCCH.CommonSearchSpaceList.2.MonitoringSlotPeriodicity
...                                                                                                                                   DU CELLCFG CELL 0 CELLDLBWP 0 PDCCHCMNSSCFG 1 MonSlotPeriod
...                                                                                                                                    sl1
...                                                                                                        	                           sl2
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDCCH_CommonSearchSpaceList_2_MonitoringSymbolsWithinSlot		Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDCCH.CommonSearchSpaceList.2.MonitoringSymbolsWithinSlot
...                                                                                                                                      DU CELLCFG CELL 0 CELLDLBWP 0 PDCCHCMNSSCFG 1 MonitoringSymbolsWithinSlot
...                                                                                                                                       8192
...                                                                                                        	                              4096
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDCCH_CommonSearchSpaceList_2_SearchSpaceId		Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDCCH.CommonSearchSpaceList.2.SearchSpaceId
...                                                                                                                      DU CELLCFG CELL 0 CELLDLBWP 0 PDCCHCMNSSCFG 1 SSIdentify
...                                                                                                                       1
...                                                                                                        	               2
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDCCH_CommonSearchSpaceList_2_SearchSpaceType		Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDCCH.CommonSearchSpaceList.2.SearchSpaceType
...                                                                                                                          DU CELLCFG CELL 0 CELLDLBWP 0 PDCCHCMNSSCFG 1 SearchSpaceType
...                                                                                                                           RGR_USS
...                                                                                                        	                  RGR_CSS
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDCCH_CommonSearchSpaceList_2_UeSpecificDciFormats		Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDCCH.CommonSearchSpaceList.2.UeSpecificDciFormats
...                                                                                                                              DU CELLCFG CELL 0 CELLDLBWP 0 PDCCHCMNSSCFG 1 UeSpecificDciFormats
...                                                                                                                              RGR_SS_DED_DCI_FRMT_0_0_AND_1_0
...                                                                                                        	                      RGR_SS_DED_DCI_FRMT_0_1_AND_1_1
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDCCH_CommonSearchSpaceList_2_nrofCandidates_AggregationLevel1		Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDCCH.CommonSearchSpaceList.2.nrofCandidates.AggregationLevel1
...                                                                                                                                          DU CELLCFG CELL 0 CELLDLBWP 0 PDCCHCMNSSCFG 1 aggregationLevel1
...                                                                                                                                           n0
...                                                                                                        	                                  n1
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDCCH_CommonSearchSpaceList_2_nrofCandidates_AggregationLevel16		Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDCCH.CommonSearchSpaceList.2.nrofCandidates.AggregationLevel16
...                                                                                                                                          DU CELLCFG CELL 0 CELLDLBWP 0 PDCCHCMNSSCFG 1 aggregationLevel16
...                                                                                                                                           n0
...                                                                                                        	                                  n1
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDCCH_CommonSearchSpaceList_2_nrofCandidates_AggregationLevel2		Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDCCH.CommonSearchSpaceList.2.nrofCandidates.AggregationLevel2
...                                                                                                                                          DU CELLCFG CELL 0 CELLDLBWP 0 PDCCHCMNSSCFG 1 aggregationLevel2
...                                                                                                                                           n0
...                                                                                                        	                                  n1
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDCCH_CommonSearchSpaceList_2_nrofCandidates_AggregationLevel4		Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDCCH.CommonSearchSpaceList.2.nrofCandidates.AggregationLevel4
...                                                                                                                                          DU CELLCFG CELL 0 CELLDLBWP 0 PDCCHCMNSSCFG 1 aggregationLevel4
...                                                                                                                                           n0
...                                                                                                        	                                  n1
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDCCH_CommonSearchSpaceList_2_nrofCandidates_AggregationLevel8		Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDCCH.CommonSearchSpaceList.2.nrofCandidates.AggregationLevel8
...                                                                                                                                          DU CELLCFG CELL 0 CELLDLBWP 0 PDCCHCMNSSCFG 1 aggregationLevel8
...                                                                                                                                           n0
...                                                                                                        	                                  n1
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDCCH_PDCCHConfigCommon_RaSearchSpace		Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDCCH.PDCCHConfigCommon.RaSearchSpace
...                                                                                                                  DU CELLCFG CELL 0 CELLDLBWP 0 PDCCHCMNCFG RaSearchSpace
...                                                                                                                  1
...                                                                                                        	         2
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PHY_FrequencyInfoDLSIB_OffsetToPointA		Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.FrequencyInfoDLSIB.OffsetToPointA
...                                                                                                  DU CELLCFG CELL 0 OffsetToPointA
...                                                                                                   40
...                                                                                                    52
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PHY_FrequencyInfoDLSIB_MultiFrequencyBandListNRSIB_1_FreqBandIndicatorNR		Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.FrequencyInfoDLSIB.MultiFrequencyBandListNRSIB.1.FreqBandIndicatorNR
...                                                                                                                                  DU CELLCFG CELL 0 FreqBand
...                                                                                                                                  NR_N41
...                                                                                                        	                          NR_N78
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PHY_FrequencyInfoDLSIB_ScsSpecificCarrierList_1_SCSSpecificCarrier_OffsetToCarrier		Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.FrequencyInfoDLSIB.ScsSpecificCarrierList.1.SCSSpecificCarrier.OffsetToCarrier
...                                                                                                                                             DU CELLCFG CELL 0 CELLDLSCS 0 OffSetToCarrier
...                                                                                                                                             40
...                                                                                                        	                                  	0
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PHY_FrequencyInfoDLSIB_ScsSpecificCarrierList_1_SCSSpecificCarrier_SubcarrierSpacing		Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.FrequencyInfoDLSIB.ScsSpecificCarrierList.1.SCSSpecificCarrier.SubcarrierSpacing
...                                                                                                                                              DU CELLCFG CELL 0 CELLDLSCS 0 SCS
...                                                                                                                                             SCS_30KHZ
...                                                                                                        	                                  	SCS_15KHZ
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PHY_FrequencyInfoDLSIB_ScsSpecificCarrierList_1_SCSSpecificCarrier_CarrierBandwidth		Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.FrequencyInfoDLSIB.ScsSpecificCarrierList.1.SCSSpecificCarrier.CarrierBandwidth
...                                                                                                                                              DU CELLCFG CELL 0 CELLDLSCS 0 CarrierBandwidth
...                                                                                                                                             100
...                                                                                                        	                                  	273
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PHY_FrequencyInfoULSIB_ScsSpecificCarrierList_1_SCSSpecificCarrier_OffsetToCarrier		Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.FrequencyInfoULSIB.ScsSpecificCarrierList.1.SCSSpecificCarrier.OffsetToCarrier
...                                                                                                                                             DU CELLCFG CELL 0 CELLULSCS 0 OffSetToCarrier
...                                                                                                                                            40
...                                                                                                        	                                  	0
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PHY_FrequencyInfoULSIB_ScsSpecificCarrierList_1_SCSSpecificCarrier_SubcarrierSpacing		Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.FrequencyInfoULSIB.ScsSpecificCarrierList.1.SCSSpecificCarrier.SubcarrierSpacing
...                                                                                                                                             DU CELLCFG CELL 0 CELLULSCS 0 SCS
...                                                                                                                                             SCS_30KHZ
...                                                                                                        	                                  	SCS_15KHZ
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PHY_FrequencyInfoULSIB_ScsSpecificCarrierList_1_SCSSpecificCarrier_CarrierBandwidth		Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.FrequencyInfoULSIB.ScsSpecificCarrierList.1.SCSSpecificCarrier.CarrierBandwidth
...                                                                                                                                             DU CELLCFG CELL 0 CELLULSCS 0 CarrierBandwidth
...                                                                                                                                             100
...                                                                                                        	                                  	273
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PHY_SSB_SsbPositionsInBurst_InOneGroup		Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.SSB.SsbPositionsInBurst.InOneGroup
...                                                                                                  DU CELLCFG CELL 0 SSBCFG SsbBitOneGroup
...                                                                                                   128
...                                                                                                   64
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PHY_SSB_SsbPeriodicityServingCell		Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.SSB.SsbPeriodicityServingCell
...                                                                                              DU CELLCFG CELL 0 SSBCFG SSBSerCellPeriod
...                                                                                               SSB_SERV_CELL_PRD_MS20
...                                                                                                SSB_SERV_CELL_PRD_MS80
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PHY_SSB_SsbSubcarrierOffset		Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.SSB.SsbSubcarrierOffset
...                                                                                      DU CELLCFG CELL 0 SSBCFG SSBPrbOffset
...                                                                                      1
...                                                                                      0
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PHY_SubCarrierSpacingCommon		Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.SubCarrierSpacingCommon
...                                                                                      DU CELLCFG CELL 0 MIBCFG SubCarrierSpaceCommon
...                                                                                       SCS_30KHZ
...                                                                                        SCS_15KHZ
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PHY_DmrsTypeAPosition		Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.DmrsTypeAPosition
...                                                                                  DU CELLCFG CELL 0 MIBCFG DmrsTypeAPos
...                                                                                   DMRS_TYPEA_POS3
...                                                                                    DMRS_TYPEA_POS2
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PHY_TimeAlignmentTimerCommon		Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.TimeAlignmentTimerCommon
...                                                                                      DU CELLCFG CELL 0 CELLMACCFG TimeAlignmentTimer
...                                                                                      ms1280
...                                                                                      ms10240
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PHY_TddULDLConfigurationCommon_ReferenceSubcarrierSpacing		Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.TddULDLConfigurationCommon.ReferenceSubcarrierSpacing
...                                                                                                                     DU CELLCFG CELL 0 MIBCFG SubCarrierSpaceCommon
...                                                                                                                      SCS_30KHZ
...                                                                                                        	              SCS_15KHZ
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PHY_TddULDLConfigurationCommon_pattern1_DlULTransmissionPeriodicity		Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.TddULDLConfigurationCommon.pattern1.DlULTransmissionPeriodicity
...                                                                                                                              DU CELLCFG CELL 0 PATTERN1 dlULTransmissionPeriodicity1
...                                                                                                                              CELL_MS5
...                                                                                                        	                      CELL_MS10
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PHY_TddULDLConfigurationCommon_pattern1_NrofDownlinkSlots		Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.TddULDLConfigurationCommon.pattern1.NrofDownlinkSlots
...                                                                                                                      DU CELLCFG CELL 0 PATTERN1 nrofDownlinkSlots
...                                                                                                                       7
...                                                                                                        	              6
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PHY_TddULDLConfigurationCommon_pattern1_NrofDownlinkSymbols		Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.TddULDLConfigurationCommon.pattern1.NrofDownlinkSymbols
...                                                                                                                      DU CELLCFG CELL 0 PATTERN1 nrofDownlinkSymbols
...                                                                                                                      6
...                                                                                                        	             7
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PHY_TddULDLConfigurationCommon_pattern1_NrofUplinkSlots		Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.TddULDLConfigurationCommon.pattern1.NrofUplinkSlots
...                                                                                                                  DU CELLCFG CELL 0 PATTERN1 nrofUplinkSlots
...                                                                                                                   2
...                                                                                                        	           3
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PHY_TddULDLConfigurationCommon_pattern1_NrofUplinkSymbols		Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.TddULDLConfigurationCommon.pattern1.NrofUplinkSymbols
...                                                                                                                      DU CELLCFG CELL 0 PATTERN1 nrofUplinkSymbols
...                                                                                                                       4
...                                                                                                        	              5
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PHY_TddULDLConfigurationCommon_pattern2_DlULTransmissionPeriodicity		Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.TddULDLConfigurationCommon.pattern2.DlULTransmissionPeriodicity
...                                                                                                                             DU CELLCFG CELL 0 PATTERN1 dlULTransmissionPeriodicity1
...                                                                                                                             CELL_MS5
...                                                                                                        	                    CELL_MS2.5
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PHY_TddULDLConfigurationCommon_pattern2_NrofDownlinkSlots		Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.TddULDLConfigurationCommon.pattern2.NrofDownlinkSlots
...                                                                                                                      DU CELLCFG CELL 0 PATTERN1 nrofDownlinkSlots
...                                                                                                                       7
...                                                                                                        	              6
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PHY_TddULDLConfigurationCommon_pattern2_NrofDownlinkSymbols		Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.TddULDLConfigurationCommon.pattern2.NrofDownlinkSymbols
...                                                                                                                      DU CELLCFG CELL 0 PATTERN1 nrofDownlinkSymbols
...                                                                                                                       7
...                                                                                                        	              6
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PHY_TddULDLConfigurationCommon_pattern2_NrofUplinkSlots		Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.TddULDLConfigurationCommon.pattern2.NrofUplinkSlots
...                                                                                                                  DU CELLCFG CELL 0 PATTERN1 nrofUplinkSlots
...                                                                                                                   3
...                                                                                                        	           2
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PHY_TddULDLConfigurationCommon_pattern2_NrofUplinkSymbols		Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.TddULDLConfigurationCommon.pattern2.NrofUplinkSymbols
...                                                                                                                     DU CELLCFG CELL 0 PATTERN2 nrofUplinkSymbols
...                                                                                                                      4
...                                                                                                        	             3
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PHY_PUSCH_PuschTpcAccumulation		                         Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.PUSCH.PuschTpcAccumulation
...                                                                                                                   DU CELLCFG CELL 0 PCCFG pcPuschAccTpcEnable
...                                                                                                                   false
...                                                                                                        	           true
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_DlBWPId		                             Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.DlBWPId
...                                                                                                               DU CELLCFG CELL 0 CELLDLBWP 0 BWPIdentify
...                                                                                                                0
...                                                                                                        	       1
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_UlBWPId 		Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.UlBWPId
...                                                                                  DU CELLCFG CELL 0 CELLULBWP 0 BWPIdentify
...                                                                                   0
...                                                                                   1
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_StartPrbPosition		Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.StartPrbPosition
...                                                                                          DU CELLCFG CELL 0 CELLDLBWP 0 StartRb
...                                                                                           0
...                                                                                           1
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_SubcarrierSpacing		Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.SubcarrierSpacing
...                                                                                              DU CELLCFG CELL 0 MIBCFG SubCarrierSpaceCommon
...                                                                                              SCS_30KHZ
...                                                                                              SCS_15KHZ
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_CyclicPrefix		Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.CyclicPrefix
...                                                                                     DU CELLCFG CELL 0 DlCyclicPrefix
...                                                                                     NORMAL_CP
...                                                                                     EXTENDED_CP
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_StartPrbPosition		Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.StartPrbPosition
...                                                                                          DU CELLCFG CELL 0 CELLDLBWP 0 StartRb
...                                                                                           0
...                                                                                           10
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_Bandwidth		Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.Bandwidth
...                                                                                     DU CELLCFG CELL 0 CELLULBWP 0 NumRb
...                                                                                      273
...                                                                                      100
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_SrsPowerControlAdjustmentStates		Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.SrsPowerControlAdjustmentStates
...                                                                                                          DU CELLCFG CELL 0 CELLULBWP 0 SRSCFG SrsPowerControlAdjustmentStates
...                                                                                                          sameAsFci2
...                                                                                                        	 sameAsFci1
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_SrsAlpha		Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.SrsAlpha
...                                                                                   DU CELLCFG CELL 0 CELLULBWP 0 SRSCFG Alpha
...                                                                                    alpha07
...                                                                                    alpha04
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_SrsP0		Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.SrsP0
...                                                                                  DU CELLCFG CELL 0 CELLULBWP 0 SRSCFG SRSP0
...                                                                                   -75
...                                                                                    -76
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_SubcarrierSpacing		Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.SubcarrierSpacing
...                                                                                              DU CELLCFG CELL 0 MIBCFG SubCarrierSpaceCommon
...                                                                                              SCS_30KHZ
...                                                                                               SCS_15KHZ
#Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_CyclicPrefix		Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.CyclicPrefix
#...                                                                                      DU CELLCFG CELL 0 DlCyclicPrefix
#...                                                                                      NORMAL_CP
#...                                                                                      EXTENDED_CP
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_ConfiguredGrantConfig_PowerControlLoopToUse		Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.ConfiguredGrantConfig.PowerControlLoopToUse
...                                                                                                                      DU CELLCFG CELL 0 CELLULBWP 0 PUSCHCFG PowerControlLoopToUse
...                                                                                                                       1
...                                                                                                        	              0
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_RACHConfigGeneric_PrachConfigurationIndex		Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.RACHConfigGeneric.PrachConfigurationIndex
...                                                                                                                      DU CELLCFG CELL 0 CELLULBWP 0 PRACHCFG PrachCfgIndex
...                                                                                                                       159
...                                                                                                        	               160
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_RACHConfigGeneric_Msg1FDM 		Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.RACHConfigGeneric.Msg1FDM
...                                                                                                      DU CELLCFG CELL 0 CELLULBWP 0 PRACHCFG Msg1Fdm
...                                                                                                      MSG1_FDM_ONE
...                                                                                                      MSG1_FDM_FOUR
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_RACHConfigGeneric_Msg1FrequencyStart		Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.RACHConfigGeneric.Msg1FrequencyStart
...                                                                                                             DU CELLCFG CELL 0 CELLULBWP 0 PRACHCFG Msg1FreqStart
...                                                                                                             251
...                                                                                                        	     254
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_RACHConfigGeneric_ZeroCorrelationZoneConfig		Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.RACHConfigGeneric.ZeroCorrelationZoneConfig
...                                                                                                                     DU CELLCFG CELL 0 CELLULBWP 0 PRACHCFG ZeroCorrelationZoneCfg
...                                                                                                                      6
...                                                                                                        	              8
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_RACHConfigGeneric_PreambleReceivedTargetPower		Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.RACHConfigGeneric.PreambleReceivedTargetPower
...                                                                                                                          DU CELLCFG CELL 0 CELLULBWP 0 PRACHCFG PreambleRcvdTgtPwr
...                                                                                                                           -75
...                                                                                                        	                   -76
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_RACHConfigGeneric_PreambleTransMax		Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.RACHConfigGeneric.PreambleTransMax
...                                                                                                              DU CELLCFG CELL 0 CELLULBWP 0 PRACHCFG PreambleTransMax
...                                                                                                               PREAMBLE_TRANS_MAX_N7
...                                                                                                        	      PREAMBLE_TRANS_MAX_N6
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_RACHConfigGeneric_PowerRampingStep		Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.RACHConfigGeneric.PowerRampingStep
...                                                                                                               DU CELLCFG CELL 0 CELLULBWP 0 PRACHCFG PowerRampingStep
...                                                                                                               RAMPING_STEP_DB4
...                                                                                                        	      RAMPING_STEP_DB6
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_RACHConfigGeneric_RaResponseWindow		Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.RACHConfigGeneric.RaResponseWindow
...                                                                                                              DU CELLCFG CELL 0 CELLULBWP 0 PRACHCFG RaRspWin
...                                                                                                               RA_RSP_WIN_SL20
...                                                                                                        	      RA_RSP_WIN_SL4
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_RACHConfigCommon_TotalNumberOfRAPreambles		Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.RACHConfigCommon.TotalNumberOfRAPreambles
...                                                                                                                     DU CELLCFG CELL 0 CELLULBWP 0 PRACHCFG TotNumOfRaPlmbs
...                                                                                                                      63
...                                                                                                        	             60
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_RACHConfigCommon_SSBPerRACHOccasionChoice		Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.RACHConfigCommon.SSBPerRACHOccasionChoice
...                                                                                                                     DU CELLCFG CELL 0 CELLULBWP 0 PRACHCFG SsbsPerRach
...                                                                                                                      SSB_ONE_EIGHT
...                                                                                                        	              SSB_ONE_FOURTH
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_RACHConfigCommon_CBPreamblesPerSSB		Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.RACHConfigCommon.CBPreamblesPerSSB
...                                                                                                              DU CELLCFG CELL 0 CELLULBWP 0 PRACHCFG CbPreamblePerSsb
...                                                                                                              12
...                                                                                                        	     8
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_RACHConfigCommon_RaMsg3SizeGroupA		Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.RACHConfigCommon.RaMsg3SizeGroupA
...                                                                                                             DU CELLCFG CELL 0 CELLULBWP 0 PRACHCFG Msg3SizeGroupA
...                                                                                                             MSG3_SIZE_GROUPA_B56
...                                                                                                        	    MSG3_SIZE_GROUPA_B48
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_RACHConfigCommon_MessagePowerOffsetGroupB		Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.RACHConfigCommon.MessagePowerOffsetGroupB
...                                                                                                                     DU CELLCFG CELL 0 CELLULBWP 0 PRACHCFG MessagePowerOffsetGroupB
...                                                                                                                     1
...                                                                                                        	             0
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_RACHConfigCommon_NumberOfRAPreamblesGroupA		Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.RACHConfigCommon.NumberOfRAPreamblesGroupA
...                                                                                                                      DU CELLCFG CELL 0 CELLULBWP 0 PRACHCFG NumOfRaPreambleGrpA
...                                                                                                                      2
...                                                                                                        	             1
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_RACHConfigCommon_RaContentionResolutionTimer		Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.RACHConfigCommon.RaContentionResolutionTimer
...                                                                                                                     DU CELLCFG CELL 0 CELLULBWP 0 PRACHCFG ContResTimer
...                                                                                                                      CONT_RES_TIMER_SF16
...                                                                                                        	             CONT_RES_TIMER_SF24
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_RACHConfigCommon_RsrpThresholdSSB		Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.RACHConfigCommon.RsrpThresholdSSB
...                                                                                                              DU CELLCFG CELL 0 CELLULBWP 0 PRACHCFG RsrpThresholdSsb
...                                                                                                               63
...                                                                                                        	      62
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_RACHConfigCommon_RootType		Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.RACHConfigCommon.RootType
...                                                                                                      DU CELLCFG CELL 0 CELLULBWP 0 PRACHCFG RootType
...                                                                                                       1
...                                                                                                        0
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_RACHConfigCommon_RootSequenceIndex		Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.RACHConfigCommon.RootSequenceIndex
...                                                                                                              DU CELLCFG CELL 0 CELLULBWP 0 PRACHCFG RootSequenceIndex
...                                                                                                              11
...                                                                                                        	     120
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_RACHConfigCommon_Msg1SubcarrierSpacing		Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.RACHConfigCommon.Msg1SubcarrierSpacing
...                                                                                                                 DU CELLCFG CELL 0 CELLULBWP 0 PRACHCFG Msg1SubcarrierSpacing
...                                                                                                                 SCS_30KHZ
...                                                                                                        	        SCS_15KHZ
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_RACHConfigCommon_RestrictedSetConfig		Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.RACHConfigCommon.RestrictedSetConfig
...                                                                                                             DU CELLCFG CELL 0 CELLULBWP 0 PRACHCFG RestrictedSetCfg
...                                                                                                             RACH_REST_TYPE_A
...                                                                                                        	     RACH_UNREST
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_RACHConfigCommon_Msg3TransformPrecoder		Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.RACHConfigCommon.Msg3TransformPrecoder
...                                                                                                                 DU CELLCFG CELL 0 CELLULBWP 0 PRACHCFG Msg3TranPrecoding
...                                                                                                                 true
...                                                                                                        	        false
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUSCH_UlDmrsMaxLength   		Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUSCH.UlDmrsMaxLength
...                                                                                                  DU CELLCFG CELL 0 RSCFG dmrsMaxLenA
...                                                                                                   DMRS_MAX_LEN1
...                                                                                                   DMRS_MAX_LEN2
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUSCH_UlAdditionalDmrsPos   		Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUSCH.UlAdditionalDmrsPos
...                                                                                                     DU CELLCFG CELL 0 CELLMACCFG PusDmrsAdditional
...                                                                                                     1
...                                                                                                     2
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUSCH_UlTimeAlignmentTimer		Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUSCH.UlTimeAlignmentTimer
...                                                                                                      DU CELLCFG CELL 0 CELLMACCFG TimeAlignmentTimer
...                                                                                                      ms10240
...                                                                                                      ms1280
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUSCHConfigCommon_GroupHoppingEnabledTransformPrecoding		Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUSCHConfigCommon.GroupHoppingEnabledTransformPrecoding
...                                                                                                                                  DU CELLCFG CELL 0 CELLULBWP 0 PUSCHCFG GroupHoppingEnabledTransformPrecoding
...                                                                                                                                  true
...                                                                                                        	                          false
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUSCHTimeDomainAllocationList_1_K2		Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUSCHTimeDomainAllocationList.1.K2
...                                                                                                              DU CELLCFG CELL 0 CELLULBWP 0 PUSCHTIMEDOMAINCFG 0 K2
...                                                                                                              2
...                                                                                                        	      1
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUSCHTimeDomainAllocationList_1_MappingType		Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUSCHTimeDomainAllocationList.1.MappingType
...                                                                                                                     DU CELLCFG CELL 0 CELLULBWP 0 PUSCHTIMEDOMAINCFG 0 MappingType
...                                                                                                                      1
...                                                                                                        	             0
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUSCHTimeDomainAllocationList_1_StartSymbolAndLength		Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUSCHTimeDomainAllocationList.1.StartSymbolAndLength
...                                                                                                                             DU CELLCFG CELL 0 CELLULBWP 0 PUSCHTIMEDOMAINCFG 0 StartSymbolAndLength
...                                                                                                                             41
...                                                                                                        	                    27
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUSCHConfigCommon_Msg3DeltaPreamble		Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUSCHConfigCommon.Msg3DeltaPreamble
...                                                                                                              DU CELLCFG CELL 0 CELLULBWP 0 PUSCHCFG Msg3DeltaPreamble
...                                                                                                               1
...                                                                                                        	      2
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUSCHConfigCommon_P0NominalWithGrant		Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUSCHConfigCommon.P0NominalWithGrant
...                                                                                                             DU CELLCFG CELL 0 CELLULBWP 0 PUSCHCFG P0NominalWithGrant
...                                                                                                              -59
...                                                                                                        	      -52
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUSCHPowerControl_P0NominalWithoutGrant		Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUSCHPowerControl.P0NominalWithoutGrant
...                                                                                                                 DU CELLCFG CELL 0 CELLULBWP 0 PUSCHCFG P0NominalWithoutGrant
...                                                                                                                 -78
...                                                                                                        	        -82
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUSCHPowerControl_TwoPUSCHPCAdjustmentStates		Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUSCHPowerControl.TwoPUSCHPCAdjustmentStates
...                                                                                                                      DU CELLCFG CELL 0 CELLULBWP 0 PUSCHCFG TwoPUSCHPCAdjustmentStates
...                                                                                                                      1
...                                                                                                        	              0
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUSCHPowerControl_DeltaMCS		Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUSCHPowerControl.DeltaMCS
...                                                                                                      DU CELLCFG CELL 0 CELLULBWP 0 PUSCHCFG DeltaMCS
...                                                                                                       true
...                                                                                                        false
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUSCHPowerControl_PuschPcSwitch		Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUSCHPowerControl.PuschPcSwitch
...                                                                                                         DU CELLCFG CELL 0 PCCFG pcPuschSwitch
...                                                                                                         false
...                                                                                                        	true
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUCCHConfigCommon_PucchResourceCommon		Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUCCHConfigCommon.PucchResourceCommon
...                                                                                                                  DU CELLCFG CELL 0 CELLULBWP 0 PUCCHCFG PucchResourceCommon
...                                                                                                                   11
...                                                                                                        	          10
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUCCHConfigCommon_PucchGroupHopping		Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUCCHConfigCommon.PucchGroupHopping
...                                                                                                              DU CELLCFG CELL 0 CELLULBWP 0 PUCCHCFG PucchGroupHopping
...                                                                                                              PUCCH_GROUP_HOPPING_NEITHER
...                                                                                                        	     PUCCH_GROUP_HOPPING_ENABLE
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUCCHConfigCommon_HoppingId		Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUCCHConfigCommon.HoppingId
...                                                                                                     DU CELLCFG CELL 0 CELLULBWP 0 PUCCHCFG PucchHoppingId
...                                                                                                     1024
...                                                                                                      1023
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUCCHConfigCommon_P0nominal		Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUCCHConfigCommon.P0nominal
...                                                                                                     DU CELLCFG CELL 0 CELLULBWP 0 PUCCHCFG PucchP0Nominal
...                                                                                                      -80
...                                                                                                      -79
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUCCHPowerControl_DeltaFPUCCHf0		Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUCCHPowerControl.DeltaFPUCCHf0
...                                                                                                          DU CELLCFG CELL 0 CELLULBWP 0 PUCCHCFG DeltaFPUCCHf0
...                                                                                                           0
...                                                                                                        	   1
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUCCHPowerControl_DeltaFPUCCHf1		Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUCCHPowerControl.DeltaFPUCCHf1
...                                                                                                         DU CELLCFG CELL 0 CELLULBWP 0 PUCCHCFG DeltaFPUCCHf1
...                                                                                                          1
...                                                                                                        	  0
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUCCHPowerControl_DeltaFPUCCHf2		Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUCCHPowerControl.DeltaFPUCCHf2
...                                                                                                         DU CELLCFG CELL 0 CELLULBWP 0 PUCCHCFG DeltaFPUCCHf1
...                                                                                                         1
...                                                                                                        	0
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUCCHPowerControl_DeltaFPUCCHf3		Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUCCHPowerControl.DeltaFPUCCHf3
...                                                                                                         DU CELLCFG CELL 0 CELLULBWP 0 PUCCHCFG DeltaFPUCCHf1
...                                                                                                         1
...                                                                                                        	0
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUCCHPowerControl_DeltaFPUCCHf4		Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUCCHPowerControl.DeltaFPUCCHf4
...                                                                                                         DU CELLCFG CELL 0 CELLULBWP 0 PUCCHCFG DeltaFPUCCHf4
...                                                                                                         1
...                                                                                                        	0
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUCCHPowerControl_PucchPcSwitch		Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUCCHPowerControl.PucchPcSwitch
...                                                                                                         DU CELLCFG CELL 0 PCCFG pcPucchSwitch
...                                                                                                         false
...                                                                                                        	true
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUCCH_PucchRBNum		Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUCCH.PucchRBNum
...                                                                                          DU CELLCFG CELL 0 CELLULBWP 0 PUCCHCFG PucchRBNum
...                                                                                          1
...                                                                                          0
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDCCH_PDCCHConfigCommon_ControlResourceSetZero		Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDCCH.PDCCHConfigCommon.ControlResourceSetZero
...                                                                                                                          DU CELLCFG CELL 0 CELLDLBWP 0 PDCCHCMNCFG ControlResourceSetZero
...                                                                                                                          11
...                                                                                                        	                 10
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDCCH_PDCCHConfigCommon_SearchSpaceZero		Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDCCH.PDCCHConfigCommon.SearchSpaceZero
...                                                                                                                 DU CELLCFG CELL 0 CELLDLBWP 0 PDCCHCMNCFG SearchSpaceZero
...                                                                                                                 4
...                                                                                                        	         3
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDCCH_PDCCHConfigCommon_SearchSpaceSIB1		Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDCCH.PDCCHConfigCommon.SearchSpaceSIB1
...                                                                                                                 DU CELLCFG CELL 0 CELLDLBWP 0 PDCCHCMNCFG SearchSpaceSIB1
...                                                                                                                 0
...                                                                                                        	         1
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDCCH_PDCCHConfigCommon_SearchSpaceOtherSystemInformation		Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDCCH.PDCCHConfigCommon.SearchSpaceOtherSystemInformation
...                                                                                                                                     DU CELLCFG CELL 0 CELLDLBWP 0 PDCCHCMNCFG SearchSpaceOtherSystemInformation
...                                                                                                                                      3
...                                                                                                        	                             2
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDCCH_PDCCHConfigCommon_PagingSearchSpace		Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDCCH.PDCCHConfigCommon.PagingSearchSpace
...                                                                                                                      DU CELLCFG CELL 0 CELLDLBWP 0 PDCCHCMNCFG PagingSearchSpace
...                                                                                                                       2
...                                                                                                        	              1
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDSCH_PDSCHTimeDomainResourceAllocationList_1_K0		Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDSCH.PDSCHTimeDomainResourceAllocationList.1.K0
...                                                                                                                          DU CELLCFG CELL 0 CELLDLBWP 0 PDSCHTIMEDOMAINCFG 0 K0
...                                                                                                                           0
...                                                                                                        	                   2
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDSCH_PDSCHTimeDomainResourceAllocationList_1_MappingType		Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDSCH.PDSCHTimeDomainResourceAllocationList.1.MappingType
...                                                                                                                                      DU CELLCFG CELL 0 CELLDLBWP 0 PDSCHTIMEDOMAINCFG 0 MappingType
...                                                                                                                                      1
...                                                                                                        	                             0
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDSCH_PDSCHTimeDomainResourceAllocationList_1_StartSymbolAndLength		Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDSCH.PDSCHTimeDomainResourceAllocationList.1.StartSymbolAndLength
...                                                                                                                                             DU CELLCFG CELL 0 CELLDLBWP 0 PDSCHTIMEDOMAINCFG 0 StartSymbolAndLength
...                                                                                                                                             27
...                                                                                                        	                                  	40
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDSCH_DlDmrsMaxLength 		Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDSCH.DlDmrsMaxLength
...                                                                                                  DU CELLCFG CELL 0 RSCFG dmrsMaxLenA
...                                                                                                   DMRS_MAX_LEN2
...                                                                                                   DMRS_MAX_LEN1
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDSCH_DlAdditionalDmrsPos 		Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDSCH.DlAdditionalDmrsPos
...                                                                                                      DU CELLCFG CELL 0 CELLMACCFG PdsDmrsAdditional
...                                                                                                       2
...                                                                                                       1
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_RF_gNBDUId		Device.Services.FAPService.1.CellConfig.1.NR.RAN.RF.gNBDUId
...                                                                      DU COMMON DUCFG DUID
...                                                                       2
...                                                                        1
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_RF_NRARFCNDL		Device.Services.FAPService.1.CellConfig.1.NR.RAN.RF.NRARFCNDL
...                                                                      DU CELLCFG CELL 0 DlNRARFCN
...                                                                      513378
...                                                                       504990
#Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_RF_PhyCellID		Device.Services.FAPService.1.CellConfig.1.NR.RAN.RF.PhyCellID
#...                                                                      DU CELLCFG CELL 0 PCI
#...                                                                      214
#...                                                                      213
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_RF_DLBandwidth		Device.Services.FAPService.1.CellConfig.1.NR.RAN.RF.DLBandwidth
...                                                                         DU CELLCFG CELL 0 DlBandWidth
...                                                                         BW_100MHZ
...                                                                          BW_10MHZ
##Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_RF_ULBandwidth		Device.Services.FAPService.1.CellConfig.1.NR.RAN.RF.ULBandwidth
#...
#...
#...
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_RF_PSCHPowerOffset		Device.Services.FAPService.1.CellConfig.1.NR.RAN.RF.PSCHPowerOffset
...                                                                              DU CELLCFG CELL 0 PCCFG powerCntrlOffsetSs
...                                                                               DB0
...                                                                               DB1
##Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_RF_NRARFCNUL		Device.Services.FAPService.1.CellConfig.1.NR.RAN.RF.NRARFCNUL
#...
#...
#...
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_RF_FreqBandIndicator		Device.Services.FAPService.1.CellConfig.1.NR.RAN.RF.FreqBandIndicator
...                                                                             DU CELLCFG CELL 0 FreqBand
...                                                                             NR_N41
...                                                                             NR_N78
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_RF_SsbFrequency		Device.Services.FAPService.1.CellConfig.1.NR.RAN.RF.SsbFrequency
...                                                                          DU CELLCFG CELL 0 SSBARFCN
...                                                                           505710
...                                                                            506990
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_RF_SsPBCHBlockPower		Device.Services.FAPService.1.CellConfig.1.NR.RAN.RF.SsPBCHBlockPower
...                                                                             DU CELLCFG CELL 0 SSBCFG SSBPower
...                                                                              -11
...                                                                               -8
#Value_Change_Services_FAPService_1_CellConfig_1_NR_VoNR_VoSupport		Device.Services.FAPService.1.CellConfig.1.NR.VoNR.VoSupport
#...                                                                      CU CELLCFG CELL 0 VONR 0 VoSupport
#...                                                                       false
#...                                                                       true
#Value_Change_Services_FAPService_1_CellConfig_1_NR_VoNR_VoNRSwitch		Device.Services.FAPService.1.CellConfig.1.NR.VoNR.VoNRSwitch
#...                                                                      CU CELLCFG CELL 0 VONR 0 VoNRSwitch
#...                                                                       false
#...                                                                       true
#Value_Change_Services_FAPService_1_CellConfig_1_NR_VoNR_PdcpInitParam_1_RohcEn		Device.Services.FAPService.1.CellConfig.1.NR.VoNR.PdcpInitParam.1.RohcEn
#...                                                                                  CU CELLCFG CELL 0 VONR 0 PDCPINITPARAM 1 RohcEn
#...                                                                                   ROHC_NA
#...                                                                                   ROHC_OFF
#Value_Change_Services_FAPService_1_CellConfig_1_NR_VoNR_SPSSwitchQCI1Ul		Device.Services.FAPService.1.CellConfig.1.NR.VoNR.SPSSwitchQCI1Ul
#...
#...
#...
#Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_RLC_2_QCI		Device.Services.FAPService.1.CellConfig.1.NR.RAN.RLC.2.QCI
#...
#...
#...
#Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_RLC_2_RlcMode		Device.Services.FAPService.1.CellConfig.1.NR.RAN.RLC.1.RlcMode
#...                                                                         CU CELLCFG CELL 0 CELLUPCFG 0 RlcMode
#...                                                                           RLCMODE_AM
#...                                                                           RLCMODE_TM
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_RLC_2_DlRlcSnSize		Device.Services.FAPService.1.CellConfig.1.NR.RAN.RLC.2.DlRlcSnSize
...                                                                              DU CELLCFG CELL 0 RLCCMNCFG 1 DlRlcSnSize
...                                                                              len18bits
...                                                                               len12bits
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_RLC_2_UlRlcSnSize		Device.Services.FAPService.1.CellConfig.1.NR.RAN.RLC.2.UlRlcSnSize
...                                                                              DU CELLCFG CELL 0 RLCCMNCFG 1 UlRlcSnSize
...                                                                              len18bits
...                                                                              len12bits
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_RLC_2_GNBRlcReassemblyTimer		Device.Services.FAPService.1.CellConfig.1.NR.RAN.RLC.2.GNBRlcReassemblyTimer
...                                                                                      DU CELLCFG CELL 0 RLCCMNCFG 1 GNBRlcReassemblyTimer
...                                                                                      ms10
...                                                                                      ms100
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_RRCTimers_T300		Device.Services.FAPService.1.CellConfig.1.NR.RAN.RRCTimers.T300
...                                                                          DU CELLCFG CELL 0 RRCTIMERCFG T300
...                                                                           T300_MS100
...                                                                           T300_MS1000
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_RRCTimers_T301		Device.Services.FAPService.1.CellConfig.1.NR.RAN.RRCTimers.T301
...                                                                         DU CELLCFG CELL 0 RRCTIMERCFG T301
...                                                                         T301_MS100
...                                                                         T301_MS1000
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_RRCTimers_T302		Device.Services.FAPService.1.CellConfig.1.NR.RAN.RRCTimers.T302
...                                                                         CU CELLCFG CELL 0 CELLALGOCFG T302
...                                                                         17
...                                                                         16
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_RRCTimers_T304		Device.Services.FAPService.1.CellConfig.1.NR.RAN.RRCTimers.T304
...                                                                         DU CELLCFG CELL 0 RRCTIMERCFG T304
...                                                                         T304_MS10000
...                                                                         T304_MS150
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_RRCTimers_T310		Device.Services.FAPService.1.CellConfig.1.NR.RAN.RRCTimers.T310
...                                                                         DU CELLCFG CELL 0 RRCTIMERCFG T310
...                                                                          T310_MS100
...                                                                           T310_MS1000
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_RRCTimers_T311		Device.Services.FAPService.1.CellConfig.1.NR.RAN.RRCTimers.T311
...                                                                           DU CELLCFG CELL 0 RRCTIMERCFG T311
...                                                                           T311_MS1000
...                                                                            T311_MS10000
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_RRCTimers_T320		Device.Services.FAPService.1.CellConfig.1.NR.RAN.RRCTimers.T320
...                                                                          CU CELLCFG CELL 0 CELLALGOCFG T320
...                                                                           MIN10
...                                                                           MIN120
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_RRCTimers_N310		Device.Services.FAPService.1.CellConfig.1.NR.RAN.RRCTimers.N310
...                                                                          DU CELLCFG CELL 0 RRCTIMERCFG N310
...                                                                          N310_N1
...                                                                           N310_N10
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_RRCTimers_N311		Device.Services.FAPService.1.CellConfig.1.NR.RAN.RRCTimers.N311
...                                                                         DU CELLCFG CELL 0 RRCTIMERCFG N311
...                                                                         N311_N1
...                                                                         N311_N10
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_RRCTimers_T319		Device.Services.FAPService.1.CellConfig.1.NR.RAN.RRCTimers.T319
...                                                                          DU CELLCFG CELL 0 RRCTIMERCFG T319
...                                                                           T319_MS100
...                                                                           T319_MS1000
##Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_SysInfoCtrlParam_MultiBandInfoListSIB1		Device.Services.FAPService.1.CellConfig.1.NR.RAN.SysInfoCtrlParam.MultiBandInfoListSIB1
#...
#...
#...
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_SysInfoCtrlParam_IdleModeRATMobile_1_MultiBandInfoListSIB5		Device.Services.FAPService.1.CellConfig.1.NR.RAN.SysInfoCtrlParam.IdleModeRATMobile.1.MultiBandInfoListSIB5
...                                                                                                                     CU CELLCFG CELL 0 EUTRAMEASOBJECT 0 EutraFreqBand
...                                                                                                                     3
...                                                                                                        	            1
##Value_Change_Services_FAPService_1_FAPControl_NR_AMFPoolConfigParam_2_AmfName		Device.Services.FAPService.1.FAPControl.NR.AMFPoolConfigParam.2.AmfName
#...
#...
#...
Value_Change_Services_FAPService_1_FAPControl_NR_AMFPoolConfigParam_2_PLMNID		Device.Services.FAPService.1.FAPControl.NR.AMFPoolConfigParam.2.PLMNID
...                                                                                  CU ITFAPUP NGITF 1 MCCMNC
...                                                                                   46001
...                                                                                   46000
##Value_Change_Services_FAPService_1_FAPControl_NR_AMFPoolConfigParam_2_GUAMI_1_AmfRegionID		Device.Services.FAPService.1.FAPControl.NR.AMFPoolConfigParam.2.GUAMI.1.AmfRegionID
#...
#...
#...
##Value_Change_Services_FAPService_1_FAPControl_NR_AMFPoolConfigParam_2_GUAMI_1_AmfSetID		Device.Services.FAPService.1.FAPControl.NR.AMFPoolConfigParam.2.GUAMI.1.AmfSetID
#...
#...
#...
##Value_Change_Services_FAPService_1_FAPControl_NR_AMFPoolConfigParam_2_GUAMI_1_AmfPointer		Device.Services.FAPService.1.FAPControl.NR.AMFPoolConfigParam.2.GUAMI.1.AmfPointer
#...
#...
#...
##Value_Change_Services_FAPService_1_FAPControl_NR_AMFPoolConfigParam_2_RelativeAmfCapacity		Device.Services.FAPService.1.FAPControl.NR.AMFPoolConfigParam.2.RelativeAmfCapacity
#...
#...
#...
Value_Change_Services_FAPService_1_FAPControl_NR_AMFPoolConfigParam_2_AmfIP1		Device.Services.FAPService.1.FAPControl.NR.AMFPoolConfigParam.2.AmfIP1
...                                                                                  CU TNL SCTPLINK 1 IPVersion
...                                                                                   IPV4
...                                                                                   IPV6
##Value_Change_Services_FAPService_1_FAPControl_NR_AMFPoolConfigParam_2_AmfIP2		Device.Services.FAPService.1.FAPControl.NR.AMFPoolConfigParam.2.AmfIP2
#...
#...
#...
##Value_Change_Services_FAPService_1_FAPControl_NR_XnIpAddrMapInfo_1_TAISupportList_1_TAC		Device.Services.FAPService.1.FAPControl.NR.XnIpAddrMapInfo.1.TAISupportList.1.TAC
#...
#...
#...
##Value_Change_Services_FAPService_1_FAPControl_NR_XnIpAddrMapInfo_1_TAISupportList_1_BroadcastPLMNs_1_PLMNID		Device.Services.FAPService.1.FAPControl.NR.XnIpAddrMapInfo.1.TAISupportList.1.BroadcastPLMNs.1.PLMNID
#...
#...
#...
Value_Change_Services_FAPService_1_FAPControl_NR_XnIpAddrMapInfo_1_gNBID		Device.Services.FAPService.1.FAPControl.NR.XnIpAddrMapInfo.1.gNBID
...                                                                              CU ITFAPUP XNITF 0 XNITFOP GNBID
...                                                                               214
...                                                                               215
Value_Change_Services_FAPService_1_FAPControl_NR_XnIpAddrMapInfo_1_RemoteAddress		Device.Services.FAPService.1.FAPControl.NR.XnIpAddrMapInfo.1.RemoteAddress
...                                                                                      CU TNL SCTPLINK 3 PeerIP
...                                                                                       192.168.0.1
...                                                                                        10.10.8.12
##Value_Change_Services_FAPService_1_FAPControl_NR_XnIpAddrMapInfo_1_SubnetMask		Device.Services.FAPService.1.FAPControl.NR.XnIpAddrMapInfo.1.SubnetMask
#...
#...
#...
Value_Change_Services_FAPService_1_FAPControl_NR_XnIpAddrMapInfo_2_LocalAddress		Device.Services.FAPService.1.FAPControl.NR.XnIpAddrMapInfo.2.LocalAddress
...                                                                                  CU TNL SCTPLINK 3 LocIP
...                                                                                   10.10.8.37
...                                                                                   10.10.8.38
Value_Change_Services_FAPService_1_FAPControl_NR_RAN_Common_gNBIdLength		Device.Services.FAPService.1.FAPControl.NR.RAN.Common.gNBIdLength
...                                                                          CU CN CNOPERATOR 0 GNBIDLength
...                                                                           22
...                                                                           24
Value_Change_Services_FAPService_1_FAPControl_NR_RAN_Common_gNBId		Device.Services.FAPService.1.FAPControl.NR.RAN.Common.gNBId
...                                                                      CU CN CNOPERATOR 0 GNBID
...                                                                      213
...                                                                      214
Value_Change_Services_FAPService_1_FAPControl_NR_RAN_Common_gNBName		Device.Services.FAPService.1.FAPControl.NR.RAN.Common.gNBName
...                                                                      CU CN CNOPERATOR 0 CNOperatorName
...                                                                       CMCC
...                                                                        cnop1
#Value_Change_Services_FAPService_1_FAPControl_NR_RAN_Common_AdminState		Device.Services.FAPService.1.FAPControl.NR.RAN.Common.AdminState
#...
#...
#...
Value_Change_Services_FAPService_1_FAPControl_NR_SelfConfig_SONConfigParam_SONSysMode		Device.Services.FAPService.1.FAPControl.NR.SelfConfig.SONConfigParam.SONSysMode
...                                                                                         flexoran-5gnr son-manager SONConfigParam SONSysMode
...                                                                                         Distributed
...                                                                                         Centralized
Value_Change_Services_FAPService_1_FAPControl_NR_SelfConfig_SONConfigParam_SONWorkMode		Device.Services.FAPService.1.FAPControl.NR.SelfConfig.SONConfigParam.SONWorkMode
...                                                                                         flexoran-5gnr son-manager SONConfigParam SONWorkMode
...                                                                                         Free
...                                                                                         Control
Value_Change_Services_FAPService_1_FAPControl_NR_SelfConfig_SONConfigParam_PCI_Enable		Device.Services.FAPService.1.FAPControl.NR.SelfConfig.SONConfigParam.PCI.Enable
...                                                                                         flexoran-5gnr son-manager SONConfigParam PCICheckEnable
...                                                                                         false
...                                                                                         true
Value_Change_Services_FAPService_1_FAPControl_NR_SelfConfig_SONConfigParam_PCIOptEnable		Device.Services.FAPService.1.FAPControl.NR.SelfConfig.SONConfigParam.PCIOptEnable
...                                                                                         CU COMMON PCISELFOPTCFG PCIAutoOptimizeSwitch
...                                                                                         false
...                                                                                         true
Value_Change_Services_FAPService_1_FAPControl_NR_SelfConfig_SONConfigParam_PCIReconfigWaitTime		Device.Services.FAPService.1.FAPControl.NR.SelfConfig.SONConfigParam.PCIReconfigWaitTime
...                                                                                                 CU COMMON PCISELFOPTCFG PCIReconfigWaitTime
...                                                                                                 false
...                                                                                                 true
Value_Change_Services_FAPService_1_FAPControl_NR_SelfConfig_SONConfigParam_CandidateARFCNList		Device.Services.FAPService.1.FAPControl.NR.SelfConfig.SONConfigParam.CandidateARFCNList
...                                                                                                 flexoran-5gnr son-manager SONConfigParam CandidateARFCNList
...                                                                                                 1
...                                                                                                 2
Value_Change_Services_FAPService_1_FAPControl_NR_SelfConfig_SONConfigParam_CandidatePCIList		Device.Services.FAPService.1.FAPControl.NR.SelfConfig.SONConfigParam.CandidatePCIList
...                                                                                             flexoran-5gnr son-manager SONConfigParam CandidatePCIList
...                                                                                               1
...                                                                                               2
Value_Change_Services_FAPService_1_FAPControl_NR_SelfConfig_SONConfigParam_ANR_Enable		   Device.Services.FAPService.1.FAPControl.NR.SelfConfig.SONConfigParam.ANR.Enable
...                                                                                             CU COMMON ANRCFG ANREnable
...                                                                                              false
...                                                                                              true
Value_Change_Services_FAPService_1_FAPControl_NR_SelfConfig_SONConfigParam_ANR_InterFeqEnable		Device.Services.FAPService.1.FAPControl.NR.SelfConfig.SONConfigParam.ANR.InterFeqEnable
...                                                                                                 CU COMMON ANRCFG ANRAddInterFreqEnable
...                                                                                                 false
...                                                                                                 true
Value_Change_Services_FAPService_1_FAPControl_NR_SelfConfig_SONConfigParam_ANR_InterFeqCandidateARFCNList		Device.Services.FAPService.1.FAPControl.NR.SelfConfig.SONConfigParam.ANR.InterFeqCandidateARFCNList
...                                                                                                              flexoran-5gnr son-manager SONConfigParam InterFeqCandidateARFCNList
...                                                                                                              1
...                                                                                                              2
Value_Change_Services_FAPService_1_FAPControl_NR_SelfConfig_SONConfigParam_ANR_EUTRANEnable		Device.Services.FAPService.1.FAPControl.NR.SelfConfig.SONConfigParam.ANR.EUTRANEnable
...                                                                                              CU COMMON ANRCFG ANRAddLTEEnable
...                                                                                               false
...                                                                                               true
Value_Change_Services_FAPService_1_FAPControl_NR_SelfConfig_SONConfigParam_ANR_BiNRCellEnable		Device.Services.FAPService.1.FAPControl.NR.SelfConfig.SONConfigParam.ANR.BiNRCellEnable
...                                                                                                 CU COMMON ANRCFG BiCellANRAddEnable
...                                                                                                  false
...                                                                                                  true
Value_Change_Services_FAPService_1_FAPControl_NR_SelfConfig_SONConfigParam_ANR_RSRPReferenceEnable		Device.Services.FAPService.1.FAPControl.NR.SelfConfig.SONConfigParam.ANR.RSRPReferenceEnable
...                                                                                                      flexoran-5gnr son-manager SONConfigParam RSRPReferenceEnable
...                                                                                                      true
...                                                                                                      false
Value_Change_Services_FAPService_1_FAPControl_NR_SelfConfig_SONConfigParam_ANR_A3RSRPOffset		Device.Services.FAPService.1.FAPControl.NR.SelfConfig.SONConfigParam.ANR.A3RSRPOffset
...                                                                                              flexoran-5gnr son-manager SONConfigParam A3RSRPOffset
...                                                                                              1
...                                                                                              0
Value_Change_Services_FAPService_1_FAPControl_NR_SelfConfig_SONConfigParam_ANR_RSRPThreshold		Device.Services.FAPService.1.FAPControl.NR.SelfConfig.SONConfigParam.ANR.RSRPThreshold
...                                                                                                  flexoran-5gnr son-manager SONConfigParam RSRPThreshold
...                                                                                                  1
...                                                                                                   0
Value_Change_Services_FAPService_1_FAPControl_NR_SelfConfig_SONConfigParam_ANR_KPIPeriod		Device.Services.FAPService.1.FAPControl.NR.SelfConfig.SONConfigParam.ANR.KPIPeriod
...                                                                                             flexoran-5gnr son-manager SONConfigParam KPIPeriod
...                                                                                             1
...                                                                                             0
Value_Change_Services_FAPService_1_FAPControl_NR_SelfConfig_SONConfigParam_ANR_AutoAdjustEnable		Device.Services.FAPService.1.FAPControl.NR.SelfConfig.SONConfigParam.ANR.AutoAdjustEnable
...                                                                                                 CU COMMON ANRCFG ANROptEnable
...                                                                                                  true
...                                                                                                  false
#Value_Change_Services_FAPService_1_FAPControl_NR_SelfConfig_SONConfigParam_ANR_BlackList_NoHOThreshold		Device.Services.FAPService.1.FAPControl.NR.SelfConfig.SONConfigParam.ANR.BlackList.NoHOThreshold
#...
#...
#...
#Value_Change_Services_FAPService_1_FAPControl_NR_SelfConfig_SONConfigParam_ANR_BlackList_HOSuccessThreshold		Device.Services.FAPService.1.FAPControl.NR.SelfConfig.SONConfigParam.ANR.BlackList.HOSuccessThreshold
#...
#...
#...
Value_Change_Services_FAPService_1_FAPControl_NR_SelfConfig_SONConfigParam_ANR_AutoRemoveEnable		Device.Services.FAPService.1.FAPControl.NR.SelfConfig.SONConfigParam.ANR.AutoRemoveEnable
...                                                                                                 CU COMMON ANRCFG ANRRMVEnable
...                                                                                                 true
...                                                                                                 false
Value_Change_Services_FAPService_1_FAPControl_NR_SelfConfig_SONConfigParam_ANR_AutoRemovePeriod		Device.Services.FAPService.1.FAPControl.NR.SelfConfig.SONConfigParam.ANR.AutoRemovePeriod
...                                                                                                 flexoran-5gnr son-manager SONConfigParam AutoRemovePeriod
...                                                                                                 1
...                                                                                                 0
#Value_Change_Services_FAPService_1_FAPControl_NR_SelfConfig_SONConfigParam_ANR_AutoRemoveMaxCell		Device.Services.FAPService.1.FAPControl.NR.SelfConfig.SONConfigParam.ANR.AutoRemoveMaxCell
#...                                                                                                     CU COMMON ANRCFG ANRRMVMaxCell
#...                                                                                                     9
#...                                                                                                      10
Value_Change_Services_FAPService_1_FAPControl_NR_SelfConfig_SONConfigParam_ARFCNEnable		Device.Services.FAPService.1.FAPControl.NR.SelfConfig.SONConfigParam.ARFCNEnable
...                                                                                          DU COMMON DUCFG SulHarmonic
...                                                                                          false
...                                                                                           true
Value_Change_Services_FAPService_1_FAPControl_NR_SelfConfig_SONConfigParam_MaxNRNeighbourCellNum		Device.Services.FAPService.1.FAPControl.NR.SelfConfig.SONConfigParam.MaxNRNeighbourCellNum
...                                                                                                     CU COMMON ANRCFG MaxIntraFreqNCellNum
...                                                                                                      63
...                                                                                                      64
Value_Change_Services_FAPService_1_FAPControl_NR_SelfConfig_SONConfigParam_MaxLTENeighbourCellNum		Device.Services.FAPService.1.FAPControl.NR.SelfConfig.SONConfigParam.MaxLTENeighbourCellNum
...                                                                                                     CU COMMON ANRCFG MaxLTENCellNum
...                                                                                                     63
...                                                                                                     64
Value_Change_Services_FAPService_1_FAPControl_NR_SelfConfig_SONConfigParam_ReSynCellEnable		Device.Services.FAPService.1.FAPControl.NR.SelfConfig.SONConfigParam.ReSynCellEnable
...                                                                                              CU COMMON CUCFG CAEnable
...                                                                                              false
...                                                                                              true
#Value_Change_Services_FAPService_1_FAPControl_NR_SelfConfig_SONConfigParam_PowerEnable		Device.Services.FAPService.1.FAPControl.NR.SelfConfig.SONConfigParam.PowerEnable
#...
#...
#...
Value_Change_Services_FAPService_1_FAPControl_NR_SelfConfig_SONConfigParam_NRSnifferFreqBandList		Device.Services.FAPService.1.FAPControl.NR.SelfConfig.SONConfigParam.NRSnifferFreqBandList
...                                                                                                      flexoran-5gnr son-manager SONConfigParam NRSnifferFreqBandList
...                                                                                                      2
...                                                                                                      1
Value_Change_Services_FAPService_1_FAPControl_NR_SelfConfig_SONConfigParam_NRSnifferChannelList		Device.Services.FAPService.1.FAPControl.NR.SelfConfig.SONConfigParam.NRSnifferChannelList
...                                                                                                 flexoran-5gnr son-manager SONConfigParam NRSnifferChannelList
...                                                                                                  1
...                                                                                                  2
#Value_Change_Services_FAPService_1_FAPControl_NR_SelfConfig_SONConfigParam_LTESnifferFreqBandList		Device.Services.FAPService.1.FAPControl.NR.SelfConfig.SONConfigParam.LTESnifferFreqBandList
#...
#...
#...
#Value_Change_Services_FAPService_1_FAPControl_NR_SelfConfig_SONConfigParam_LTESnifferChannelList		Device.Services.FAPService.1.FAPControl.NR.SelfConfig.SONConfigParam.LTESnifferChannelList
Value_Change_Services_FAPService_1_FAPControl_NR_SelfConfig_SONConfigParam_MROEnable		Device.Services.FAPService.1.FAPControl.NR.SelfConfig.SONConfigParam.MROEnable
...                                                                                          CU COMMON CUCFG CryptoInitSwitch
...                                                                                           false
...                                                                                           true
Value_Change_Services_FAPService_1_FAPControl_NR_SelfConfig_SONConfigParam_SHEnable		Device.Services.FAPService.1.FAPControl.NR.SelfConfig.SONConfigParam.SHEnable
...                                                                                     DU COMMON DUCFG FronthaulEN
...                                                                                     false
...                                                                                     true
#Value_Change_Services_FAPService_1_FAPControl_NR_SelfConfig_SONConfigParam_SyncMode		Device.Services.FAPService.1.FAPControl.NR.SelfConfig.SONConfigParam.SyncMode
#...
#...
#...
Value_Change_Services_FAPService_1_FAPControl_SelfConfig_Startup_Stage		Device.Services.FAPService.1.FAPControl.SelfConfig.Startup.Stage
...                                                                            flexoran-5gnr selfConfig-manager selfConfig StartupStage
...                                                                            ACTIVE_CELL
...                                                                            PARA_CONFIG
Value_Change_Services_FAPService_1_FAPControl_SelfConfig_Startup_Status		Device.Services.FAPService.1.FAPControl.SelfConfig.Startup.Status
...                                                                         flexoran-5gnr selfConfig-manager selfConfig StartupStatus
...                                                                          STATRTUP_FAILED
...                                                                          STATRTUP_SUCESS
#Value_Change_Services_FAPService_1_FAPControl_SelfConfig_Startup_FailureCause		Device.Services.FAPService.1.FAPControl.SelfConfig.Startup.FailureCause
#...
#...
#...
Value_Change_Services_FAPService_1_Transport_SCTP_Enable		Device.Services.FAPService.1.Transport.SCTP.Enable
...                                                             flexoran-5gnr device-manager Transport SCTP Enable
...                                                              false
...                                                              true
Value_Change_Services_FAPService_1_Transport_SCTP_RTOInitial		Device.Services.FAPService.1.Transport.SCTP.RTOInitial
...                                                                  CU TNL SCTPLINK 3 RTOInitial
...                                                                  6000
...                                                                   3000
Value_Change_Services_FAPService_1_Transport_SCTP_RTOMin		Device.Services.FAPService.1.Transport.SCTP.RTOMin
...                                                              CU TNL SCTPLINK 3 RTOMin
...                                                              2000
...                                                              1000
Value_Change_Services_FAPService_1_Transport_SCTP_RTOMax		Device.Services.FAPService.1.Transport.SCTP.RTOMax
...                                                              CU TNL SCTPLINK 3 RTOMax
...                                                              2000
...                                                              1000
Value_Change_Services_FAPService_1_Transport_SCTP_MaxInitRetransmits		Device.Services.FAPService.1.Transport.SCTP.MaxInitRetransmits
...                                                                          CU TNL SCTPLINK 3 MaxInitAttempt
...                                                                          4
...                                                                          5
Value_Change_Services_FAPService_1_Transport_SCTP_HBInterval		Device.Services.FAPService.1.Transport.SCTP.HBInterval
...                                                                 CU TNL SCTPLINK 3 HbInter
...                                                                  600
...                                                                   500
Value_Change_Services_FAPService_1_Transport_SCTP_MaxPathRetransmits		Device.Services.FAPService.1.Transport.SCTP.MaxPathRetransmits
...                                                                         CU TNL SCTPLINK 3 MaxPathRetr
...                                                                         2
...                                                                         1
Value_Change_Services_FAPService_1_Transport_SCTP_MaxAssociationRetransmits		Device.Services.FAPService.1.Transport.SCTP.MaxAssociationRetransmits
...                                                                             CU TNL SCTPLINK 3 MaxAssociationRetransmits
...                                                                             8
...                                                                             10
Value_Change_Services_FAPService_1_Transport_SCTP_ValCookieLife		Device.Services.FAPService.1.Transport.SCTP.ValCookieLife
...                                                                 CU TNL SCTPLINK 3 ValCookieLife
...                                                                 50000
...                                                                 60000