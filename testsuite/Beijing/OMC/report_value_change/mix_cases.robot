*** Settings ***
Documentation
...  Case name: Query Value -> mix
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
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_NR_PeriodMeasCtrl_1_MaxReportCells_ReportAmount     Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.NR.PeriodMeasCtrl.1.MaxReportCells|Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.NR.PeriodMeasCtrl.1.ReportAmount
...                                                                                                                         CU CELLCFG CELL 0 PERIODICALREPORTCFG 0 maxReportCells|CU CELLCFG CELL 0 PERIODICALREPORTCFG 0 ReportAmount
...                                                                                                                        1|RPRT_AMT_R1
...                                                                                                                        8|RPRT_AMT_R4
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_IdleMode_EUTRA_Carrier_1_QQualMin1_QRxLevMin               Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.IdleMode.EUTRA.Carrier.1.QQualMin|Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.IdleMode.EUTRA.Carrier.1.QRxLevMin
...                                                                                                                         CU CELLCFG CELL 0 EUTRAMEASOBJECT 0 QQualMin|CU CELLCFG CELL 0 EUTRAMEASOBJECT 0 QRxLevMin
...                                                                                                                         -12|-64
...                                                                                                                         -11|-63
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_IdleMode_IntraFreq_DeriveSSBIndexFromCell_Pmax        Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.IdleMode.IntraFreq.DeriveSSBIndexFromCell|Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.IdleMode.IntraFreq.Pmax
...                                                                                                                    CU CELLCFG CELL 0 CELLRESELECTIONCFG DeriveSsbIdxFromCell|CU CELLCFG CELL 0 CELLRESELECTIONCFG Pmax
...                                                                                                                    false|23
...                                                                                                                    true|22
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PCCHConfig_DefaultPagingCycle_PCCHConfig	                     Device.Services.FAPService.1.CellConfig.1.NR.RAN.PCCHConfig.DefaultPagingCycle|Device.Services.FAPService.1.CellConfig.1.NR.RAN.PCCHConfig.N
...                                                                                                                      DU CELLCFG CELL 0 PAGINGCFG DefaultPagingCycle|DU CELLCFG CELL 0 PAGINGCFG PagingValueN
...                                                                                                                      DEFAULT_PAGING_CYCLE_RF256|PAGING_DURATION_ONE_T
...                                                                                                                      DEFAULT_PAGING_CYCLE_RF128|PAGING_DURATION_HALF_T
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PHY_Antenna_NumOfRxAntenna_NumOfTxAntenna		                Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.Antenna.NumOfRxAntenna|Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.Antenna.NumOfTxAntenna
...                                                                                                                     DU CELLCFG CELL 0 DlAntPorts|DU CELLCFG CELL 0 UlAntPorts
...                                                                                                                     ANT_PORTS_2|ANT_PORTS_2
...                                                                                                                     ANT_PORTS_4|ANT_PORTS_4
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDCCH_CommonControlResourceSet_CceRegMappingType_InterleaverSize_RegBundleSize		Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDCCH.CommonControlResourceSet.CceRegMappingType.InterleaverSize|Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDCCH.CommonControlResourceSet.CceRegMappingType.RegBundleSize
...                                                                                                                                                         DU CELLCFG CELL 0 CELLDLBWP 0 PDCCHCMNCSCFG intrlvrRows|DU CELLCFG CELL 0 CELLDLBWP 0 PDCCHCMNCSCFG regBndlSz
...                                                                                                                                                         N2|N2
...                                                                                                        	                                                N6|N6
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDCCH_CommonControlResourceSet_CceRegMappingType_RegBundleSize_FreqBandIndicatorNR			Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDCCH.CommonControlResourceSet.CceRegMappingType.RegBundleSize|Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.FrequencyInfoDLSIB.MultiFrequencyBandListNRSIB.1.FreqBandIndicatorNR
...                                                                                                                                                                  DU CELLCFG CELL 0 CELLDLBWP 0 PDCCHCMNCSCFG regBndlSz|DU CELLCFG CELL 0 FreqBand
...                                                                                                                                                                  N2|NR_N41
...                                                                                                        	                                                        N6|NR_N78
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PHY_SSB_SsbPositionsInBurst_InOneGroup_SsbPeriodicityServingCell		Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.SSB.SsbPositionsInBurst.InOneGroup|Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.SSB.SsbPeriodicityServingCell
...                                                                                                                          DU CELLCFG CELL 0 SSBCFG SsbBitOneGroup|DU CELLCFG CELL 0 SSBCFG SSBSerCellPeriod
...                                                                                                                           128|SSB_SERV_CELL_PRD_MS20
...                                                                                                                           64|SSB_SERV_CELL_PRD_MS80
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PHY_TddULDLConfigurationCommon_ReferenceSubcarrierSpacing_DlULTransmissionPeriodicity		Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.TddULDLConfigurationCommon.ReferenceSubcarrierSpacing|Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.TddULDLConfigurationCommon.pattern1.DlULTransmissionPeriodicity
...                                                                                                                                                DU CELLCFG CELL 0 MIBCFG SubCarrierSpaceCommon|DU CELLCFG CELL 0 PATTERN1 dlULTransmissionPeriodicity1
...                                                                                                                                                 SCS_30KHZ|CELL_MS5
...                                                                                                        	                                        SCS_15KHZ|CELL_MS10
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PHY_PUSCH_PuschTpcAccumulation_SubcarrierSpacing		                         Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.PUSCH.PuschTpcAccumulation|Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.SubcarrierSpacing
...                                                                                                                                 DU CELLCFG CELL 0 PCCFG pcPuschAccTpcEnable|DU CELLCFG CELL 0 MIBCFG SubCarrierSpaceCommon
...                                                                                                                                false|SCS_30KHZ
...                                                                                                        	                       true|SCS_15KHZ
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPUL_1_PUCCHConfigCommon_P0nominal_DeltaFPUCCHf0		Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUCCHConfigCommon.P0nominal|Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPUL.1.PUCCHPowerControl.DeltaFPUCCHf0
...                                                                                                                     DU CELLCFG CELL 0 CELLULBWP 0 PUCCHCFG PucchP0Nominal|DU CELLCFG CELL 0 CELLULBWP 0 PUCCHCFG DeltaFPUCCHf0
...                                                                                                                     -80|0
...                                                                                                                     -79|1
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_RF_DLBandwidth_PSCHPowerOffset		                Device.Services.FAPService.1.CellConfig.1.NR.RAN.RF.DLBandwidth|Device.Services.FAPService.1.CellConfig.1.NR.RAN.RF.PSCHPowerOffset
...                                                                                                         DU CELLCFG CELL 0 DlBandWidth|DU CELLCFG CELL 0 PCCFG powerCntrlOffsetSs
...                                                                                                         BW_100MHZ|DB0
...                                                                                                         BW_10MHZ|DB1
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_RLC_2_DlRlcSnSize_UlRlcSnSize		Device.Services.FAPService.1.CellConfig.1.NR.RAN.RLC.2.DlRlcSnSize|Device.Services.FAPService.1.CellConfig.1.NR.RAN.RLC.2.UlRlcSnSize
...                                                                                         DU CELLCFG CELL 0 RLCCMNCFG 1 DlRlcSnSize|DU CELLCFG CELL 0 RLCCMNCFG 1 UlRlcSnSize
...                                                                                         len18bits|len18bits
...                                                                                          len12bits|len12bits
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_ConnMode_NR_PeriodMeasCtrl_1_MaxReportCells     Device.Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.ConnMode.NR.PeriodMeasCtrl.1.MaxReportCells|Device.Services.FAPService.1.CellConfig.1.NR.RAN.RLC.2.UlRlcSnSize
...                                                                                                              CU CELLCFG CELL 0 PERIODICALREPORTCFG 0 maxReportCells|DU CELLCFG CELL 0 RLCCMNCFG 1 UlRlcSnSize
...                                                                                                              1|len18bits
...                                                                                                              8|len12bits
Value_Change_Services_FAPService_1_CellConfig_1_NR_RAN_PHY_BWP_BWPDL_1_PDCCH_PDCCHConfigCommon_SearchSpaceZero		Device.Services.FAPService.1.CellConfig.1.NR.RAN.PHY.BWP.BWPDL.1.PDCCH.PDCCHConfigCommon.SearchSpaceZero
...                                                                                                                 DU CELLCFG CELL 0 CELLDLBWP 0 PDCCHCMNCFG SearchSpaceZero
...                                                                                                                 4
...                                                                                                        	         3
Value_Change_Services_FAPService_1_CellConfig_1_NR_CN_CellReservedForOtherUse      Device.Services.FAPService.1.CellConfig.1.NR.CN.CellReservedForOtherUse|Device.Services.FAPService.1.CellConfig.1.NR.CN.EmergencyAreaID
...                                                                                DU CELLCFG CELL 1 CellReservedForOtherUse|CU CELLCFG CELL 1 EmergencyAreaID
...                                                                                true|0
...                                                                                false|1
