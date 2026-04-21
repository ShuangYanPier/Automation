*** Settings ***
Documentation
...  Case name: Query Name -> FAP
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

Force Tags          BJ    OMC    FAP    nextLevelFalse

Suite Setup         Run keywords     Suite Setup
...                 AND              suite_setup_add
Test Setup          Run Keywords     TestCase Setup
Test Teardown       Run keywords     TestCase Teardown
Suite Teardown      Run keywords     Suite Teardown
...                 AND              OMC Close Browser

Test Template        OMC_Query


*** Variables ***
${wireshark_name}       wireshark_omc
${wireshark_filter}     "http and xml"

*** Test Cases ***
#OMC_Query_DeviceInfo_3GPPSpecVersion
#    Start Wireshark
#    Query Value        Device.DeviceInfo.3GPPSpecVersion
#    Stop Wireshark
# # FAP
# GPS
#Query_Name_FAP                                                   Device.FAP                                         192
Query_Name_FAP1                                                  Device.FAP.                                        192
#Query_Name_gps                                                   Device.FAP.GPS                                     4
Query_Name_gps1                                                  Device.FAP.GPS.                                    4
Query_Name_gps_LockedLatitude                                    Device.FAP.GPS.LockedLatitude                      1
Query_Name_gps_LockedLongitude                                   Device.FAP.GPS.LockedLongitude                     1
Query_Name_gps_NumberOfSatellites                                Device.FAP.GPS.NumberOfSatellites                  1

#MRMgmt
#Query_Name_MRMgmt                                                Device.FAP.MRMgmt                                                                       19
Query_Name_MRMgmt1                                               Device.FAP.MRMgmt.                                                                      18
#Query_Name_MRMgmt_Config                                         Device.FAP.MRMgmt.Config                                                                18
Query_Name_MRMgmt_Config1                                        Device.FAP.MRMgmt.Config.                                                               17
#Query_Name_MRMgmt_Config_11                                      Device.FAP.MRMgmt.Config.1                                                              17
Query_Name_MRMgmt_Config_1                                       Device.FAP.MRMgmt.Config.1.                                                             16
Query_Name_MRMgmt_Config_1_MRNCGIList                            Device.FAP.MRMgmt.Config.1.MRNCGIList                                                   1
Query_Name_MRMgmt_Config_1_MeasureItems                          Device.FAP.MRMgmt.Config.1.MeasureItems                                                 1
Query_Name_MRMgmt_Config_1_MeasureType                           Device.FAP.MRMgmt.Config.1.MeasureType                                                  1
Query_Name_MRMgmt_Config_1_MrEnable                              Device.FAP.MRMgmt.Config.1.MrEnable                                                     1
Query_Name_MRMgmt_Config_1_MrPassword                            Device.FAP.MRMgmt.Config.1.MrPassword                                                   1
Query_Name_MRMgmt_Config_1_MrUrl                                 Device.FAP.MRMgmt.Config.1.MrUrl                                                        1
Query_Name_MRMgmt_Config_1_MrUsername                            Device.FAP.MRMgmt.Config.1.MrUsername                                                   1
Query_Name_MRMgmt_Config_1_OmcName                               Device.FAP.MRMgmt.Config.1.OmcName                                                      1
Query_Name_MRMgmt_Config_1_PrbNum                                Device.FAP.MRMgmt.Config.1.PrbNum                                                       1
Query_Name_MRMgmt_Config_1_SampleBeginTime                       Device.FAP.MRMgmt.Config.1.SampleBeginTime                                              1
Query_Name_MRMgmt_Config_1_SampleEndTime                         Device.FAP.MRMgmt.Config.1.SampleEndTime                                                1
Query_Name_MRMgmt_Config_1_SamplePeriod                          Device.FAP.MRMgmt.Config.1.SamplePeriod                                                 1
Query_Name_MRMgmt_Config_1_SubFrameNum                           Device.FAP.MRMgmt.Config.1.SubFrameNum                                                  1
Query_Name_MRMgmt_Config_1_UploadPeriod                          Device.FAP.MRMgmt.Config.1.UploadPeriod                                                 1
Query_Name_MRMgmt_Config_1_UserLabel                             Device.FAP.MRMgmt.Config.1.UserLabel                                                    1

# PerfMgmt
#Query_Name_PerfMgmt                                              Device.FAP.PerfMgmt                                                         14
Query_Name_PerfMgmt1                                             Device.FAP.PerfMgmt.                                                        13
#Query_Name_PerfMgmt_Config                                       Device.FAP.PerfMgmt.Config                                                  13
Query_Name_PerfMgmt_Config1                                      Device.FAP.PerfMgmt.Config.                                                 12
#Query_Name_PerfMgmt_Config_1                                     Device.FAP.PerfMgmt.Config.1                                                12
Query_Name_PerfMgmt_Config_11                                    Device.FAP.PerfMgmt.Config.1.                                               11
Query_Name_PerfMgmt_Config_1_Alias                               Device.FAP.PerfMgmt.Config.1.Alias                                          1
Query_Name_PerfMgmt_Config_1_Enable                              Device.FAP.PerfMgmt.Config.1.Enable                                         1
Query_Name_PerfMgmt_Config_1_Password                            Device.FAP.PerfMgmt.Config.1.Password                                       1
Query_Name_PerfMgmt_Config_1_PeriodicUploadInterval              Device.FAP.PerfMgmt.Config.1.PeriodicUploadInterval                         1
Query_Name_PerfMgmt_Config_1_PeriodicUploadTime                  Device.FAP.PerfMgmt.Config.1.PeriodicUploadTime                             1
Query_Name_PerfMgmt_Config_1_ReplenishEnable                     Device.FAP.PerfMgmt.Config.1.ReplenishEnable                                1
Query_Name_PerfMgmt_Config_1_ReplenishEndTime                    Device.FAP.PerfMgmt.Config.1.ReplenishEndTime                               1
Query_Name_PerfMgmt_Config_1_ReplenishStartTime                  Device.FAP.PerfMgmt.Config.1.ReplenishStartTime                             1
Query_Name_PerfMgmt_Config_1_URL                                 Device.FAP.PerfMgmt.Config.1.URL                                            1
Query_Name_PerfMgmt_Config_1_Username                            Device.FAP.PerfMgmt.Config.1.Username                                       1

# SCMgmt
#Query_Name_SCMgmt                                                               Device.FAP.SCMgmt                                                                157
#Query_Name_SCMgmt_Congig                                                        Device.FAP.SCMgmt.Config                                                         156
#Query_Name_SCMgmt_Congig_1                                                      Device.FAP.SCMgmt.Config.1                                                       155
Query_Name_SCMgmt1                                                              Device.FAP.SCMgmt.                                                               156
Query_Name_SCMgmt_Congig1                                                       Device.FAP.SCMgmt.Config.                                                        155
Query_Name_SCMgmt_Congig_11                                                     Device.FAP.SCMgmt.Config.1.                                                      154
Query_Name_SCMgmt_Congig_1_CUPort                                               Device.FAP.SCMgmt.Config.1.CUPort                                                1
Query_Name_SCMgmt_Congig_1_DUPort                                               Device.FAP.SCMgmt.Config.1.DUPort                                                1
Query_Name_SCMgmt_Congig_1_MaxUEs                                               Device.FAP.SCMgmt.Config.1.MaxUEs                                                1
Query_Name_SCMgmt_Congig_1_P2PNEMode                                            Device.FAP.SCMgmt.Config.1.P2PNEMode                                             1
Query_Name_SCMgmt_Congig_1_SCDatePeriod                                         Device.FAP.SCMgmt.Config.1.SCDatePeriod                                          1
Query_Name_SCMgmt_Congig_1_SCEnable                                             Device.FAP.SCMgmt.Config.1.SCEnable                                              1
Query_Name_SCMgmt_Congig_1_SCGID                                                Device.FAP.SCMgmt.Config.1.SCGID                                                 1
Query_Name_SCMgmt_Congig_1_SCIPAddress                                          Device.FAP.SCMgmt.Config.1.SCIPAddress                                           1
Query_Name_SCMgmt_Congig_1_SCLoginID                                            Device.FAP.SCMgmt.Config.1.SCLoginID                                             1
Query_Name_SCMgmt_Congig_1_SCMgrIP                                              Device.FAP.SCMgmt.Config.1.SCMgrIP                                               1
Query_Name_SCMgmt_Congig_1_SCNCGIList                                           Device.FAP.SCMgmt.Config.1.SCNCGIList                                            1
Query_Name_SCMgmt_Congig_1_SCPassword                                           Device.FAP.SCMgmt.Config.1.SCPassword                                            1
Query_Name_SCMgmt_Congig_1_SCPort                                               Device.FAP.SCMgmt.Config.1.SCPort                                                1
Query_Name_SCMgmt_Congig_1_SCSamplingBeginTime                                  Device.FAP.SCMgmt.Config.1.SCSamplingBeginTime                                   1
Query_Name_SCMgmt_Congig_1_SCSamplingEndTime                                    Device.FAP.SCMgmt.Config.1.SCSamplingEndTime                                     1
Query_Name_SCMgmt_Congig_1_SCSamplingTimeType                                   Device.FAP.SCMgmt.Config.1.SCSamplingTimeType                                    1
Query_Name_SCMgmt_Congig_1_SCTimePeriod1                                        Device.FAP.SCMgmt.Config.1.SCTimePeriod1                                         1
Query_Name_SCMgmt_Congig_1_SCTimePeriod2                                        Device.FAP.SCMgmt.Config.1.SCTimePeriod2                                         1
Query_Name_SCMgmt_Congig_1_SCTimePeriod3                                        Device.FAP.SCMgmt.Config.1.SCTimePeriod3                                         1
Query_Name_SCMgmt_Congig_1_SCTimePeriod4                                        Device.FAP.SCMgmt.Config.1.SCTimePeriod4                                         1
Query_Name_SCMgmt_Congig_1_SCTimePeriod5                                        Device.FAP.SCMgmt.Config.1.SCTimePeriod5                                         1
Query_Name_SCMgmt_Congig_1_SamplePeriod                                         Device.FAP.SCMgmt.Config.1.SamplePeriod                                          1
Query_Name_SCMgmt_Congig_1_UuAllEnable                                          Device.FAP.SCMgmt.Config.1.UuAllEnable                                           1
Query_Name_SCMgmt_Congig_1_UuCounterCheckEnable                                 Device.FAP.SCMgmt.Config.1.UuCounterCheckEnable                                  1
Query_Name_SCMgmt_Congig_1_UuCounterCheckResponseEnable                         Device.FAP.SCMgmt.Config.1.UuCounterCheckResponseEnable                          1
Query_Name_SCMgmt_Congig_1_UuDLInformationTransferEnable                        Device.FAP.SCMgmt.Config.1.UuDLInformationTransferEnable                         1
Query_Name_SCMgmt_Congig_1_UuEnable                                             Device.FAP.SCMgmt.Config.1.UuEnable                                              1
Query_Name_SCMgmt_Congig_1_UuExtendAllEnable                                    Device.FAP.SCMgmt.Config.1.UuExtendAllEnable                                     1
Query_Name_SCMgmt_Congig_1_UuExtendCQIEnable                                    Device.FAP.SCMgmt.Config.1.UuExtendCQIEnable                                     1
Query_Name_SCMgmt_Congig_1_UuExtendDtchPrbAssnDlEnable                          Device.FAP.SCMgmt.Config.1.UuExtendDtchPrbAssnDlEnable                           1
Query_Name_SCMgmt_Congig_1_UuExtendDtchPrbAssnUlEnable                          Device.FAP.SCMgmt.Config.1.UuExtendDtchPrbAssnUlEnable                           1
Query_Name_SCMgmt_Congig_1_UuExtendDtchPrbTotDlEnable                           Device.FAP.SCMgmt.Config.1.UuExtendDtchPrbTotDlEnable                            1
Query_Name_SCMgmt_Congig_1_UuExtendDtchPrbTotUlEnable                           Device.FAP.SCMgmt.Config.1.UuExtendDtchPrbTotUlEnable                            1
Query_Name_SCMgmt_Congig_1_UuExtendEnable                                       Device.FAP.SCMgmt.Config.1.UuExtendEnable                                        1
Query_Name_SCMgmt_Congig_1_UuExtendPHREnable                                    Device.FAP.SCMgmt.Config.1.UuExtendPHREnable                                     1
Query_Name_SCMgmt_Congig_1_UuExtendTAEnable                                     Device.FAP.SCMgmt.Config.1.UuExtendTAEnable                                      1
Query_Name_SCMgmt_Congig_1_UuExtendULSINREnable                                 Device.FAP.SCMgmt.Config.1.UuExtendULSINREnable                                  1
Query_Name_SCMgmt_Congig_1_UuExtendgNBReceivedInterfereEnable                   Device.FAP.SCMgmt.Config.1.UuExtendgNBReceivedInterfereEnable                    1
Query_Name_SCMgmt_Congig_1_UuLocationMeasurementIndicationEnable                Device.FAP.SCMgmt.Config.1.UuLocationMeasurementIndicationEnable                 1
Query_Name_SCMgmt_Congig_1_UuMeasurementReportEnable                            Device.FAP.SCMgmt.Config.1.UuMeasurementReportEnable                             1
Query_Name_SCMgmt_Congig_1_UuMobilityFromNRCommandEnable                        Device.FAP.SCMgmt.Config.1.UuMobilityFromNRCommandEnable                         1
Query_Name_SCMgmt_Congig_1_UuRRCReconfigurationCompleteEnable                   Device.FAP.SCMgmt.Config.1.UuRRCReconfigurationCompleteEnable                    1
Query_Name_SCMgmt_Congig_1_UuRRCReconfigurationEnable                           Device.FAP.SCMgmt.Config.1.UuRRCReconfigurationEnable                            1
Query_Name_SCMgmt_Congig_1_UuRRCReestablishmentCompleteEnable                   Device.FAP.SCMgmt.Config.1.UuRRCReestablishmentCompleteEnable                    1
Query_Name_SCMgmt_Congig_1_UuRRCReestablishmentEnable                           Device.FAP.SCMgmt.Config.1.UuRRCReestablishmentEnable                            1
Query_Name_SCMgmt_Congig_1_UuRRCReestablishmentRequestEnable                    Device.FAP.SCMgmt.Config.1.UuRRCReestablishmentRequestEnable                     1
Query_Name_SCMgmt_Congig_1_UuRRCRejectEnable                                    Device.FAP.SCMgmt.Config.1.UuRRCRejectEnable                                     1
Query_Name_SCMgmt_Congig_1_UuRRCReleaseEnable                                   Device.FAP.SCMgmt.Config.1.UuRRCReleaseEnable                                    1
Query_Name_SCMgmt_Congig_1_UuRRCResumeCompleteEnable                            Device.FAP.SCMgmt.Config.1.UuRRCResumeCompleteEnable                             1
Query_Name_SCMgmt_Congig_1_UuRRCResumeEnable                                    Device.FAP.SCMgmt.Config.1.UuRRCResumeEnable                                     1
Query_Name_SCMgmt_Congig_1_UuRRCResumeRequestEnable                             Device.FAP.SCMgmt.Config.1.UuRRCResumeRequestEnable                              1
Query_Name_SCMgmt_Congig_1_UuRRCSetupCompleteEnable                             Device.FAP.SCMgmt.Config.1.UuRRCSetupCompleteEnable                              1
Query_Name_SCMgmt_Congig_1_UuRRCSetupEnable                                     Device.FAP.SCMgmt.Config.1.UuRRCSetupEnable                                      1
Query_Name_SCMgmt_Congig_1_UuRRCSetupRequestEnable                              Device.FAP.SCMgmt.Config.1.UuRRCSetupRequestEnable                               1
Query_Name_SCMgmt_Congig_1_UuSCGFailureInformationNREnable                      Device.FAP.SCMgmt.Config.1.UuSCGFailureInformationNREnable                       1
Query_Name_SCMgmt_Congig_1_UuSecurityModeCommandEnable                          Device.FAP.SCMgmt.Config.1.UuSecurityModeCommandEnable                           1
Query_Name_SCMgmt_Congig_1_UuSecurityModeCompleteEnable                         Device.FAP.SCMgmt.Config.1.UuSecurityModeCompleteEnable                          1
Query_Name_SCMgmt_Congig_1_UuSecurityModeFailureEnable                          Device.FAP.SCMgmt.Config.1.UuSecurityModeFailureEnable                           1
Query_Name_SCMgmt_Congig_1_UuUEAssistanceInformationEnable                      Device.FAP.SCMgmt.Config.1.UuUEAssistanceInformationEnable                       1
Query_Name_SCMgmt_Congig_1_UuUECapabilityEnquiryEnable                          Device.FAP.SCMgmt.Config.1.UuUECapabilityEnquiryEnable                           1
Query_Name_SCMgmt_Congig_1_UuUECapabilityInformationEnable                      Device.FAP.SCMgmt.Config.1.UuUECapabilityInformationEnable                       1
Query_Name_SCMgmt_Congig_1_UuULInformationTransferEnable                        Device.FAP.SCMgmt.Config.1.UuULInformationTransferEnable                         1
Query_Name_SCMgmt_Congig_1_X2AllEnable                                          Device.FAP.SCMgmt.Config.1.X2AllEnable                                           1
Query_Name_SCMgmt_Congig_1_X2E-UTRA-NRCELLRESOURCECOORDINATIONREQUESTEnable     Device.FAP.SCMgmt.Config.1.X2E-UTRA-NRCELLRESOURCECOORDINATIONREQUESTEnable      1
Query_Name_SCMgmt_Congig_1_X2E-UTRA-NRCELLRESOURCECOORDINATIONRESPONSEEnable    Device.FAP.SCMgmt.Config.1.X2E-UTRA-NRCELLRESOURCECOORDINATIONRESPONSEEnable     1
Query_Name_SCMgmt_Congig_1_X2EN-DCCELLACTIVATIONFAILUREEnable                   Device.FAP.SCMgmt.Config.1.X2EN-DCCELLACTIVATIONFAILUREEnable                    1
Query_Name_SCMgmt_Congig_1_X2EN-DCCELLACTIVATIONREQUESTEnable                   Device.FAP.SCMgmt.Config.1.X2EN-DCCELLACTIVATIONREQUESTEnable                    1
Query_Name_SCMgmt_Congig_1_X2EN-DCCELLACTIVATIONRESPONSEEnable                  Device.FAP.SCMgmt.Config.1.X2EN-DCCELLACTIVATIONRESPONSEEnable                   1
Query_Name_SCMgmt_Congig_1_X2EN-DCCONFIGURATIONUPDATEACKNOWLEDGEEnable          Device.FAP.SCMgmt.Config.1.X2EN-DCCONFIGURATIONUPDATEACKNOWLEDGEEnable           1
Query_Name_SCMgmt_Congig_1_X2EN-DCCONFIGURATIONUPDATEEnable                     Device.FAP.SCMgmt.Config.1.X2EN-DCCONFIGURATIONUPDATEEnable                      1
Query_Name_SCMgmt_Congig_1_X2EN-DCCONFIGURATIONUPDATEFAILUREEnable              Device.FAP.SCMgmt.Config.1.X2EN-DCCONFIGURATIONUPDATEFAILUREEnable               1
Query_Name_SCMgmt_Congig_1_X2EN-DCX2SETUPFAILUREEnable                          Device.FAP.SCMgmt.Config.1.X2EN-DCX2SETUPFAILUREEnable                           1
Query_Name_SCMgmt_Congig_1_X2EN-DCX2SETUPREQUESTEnable                          Device.FAP.SCMgmt.Config.1.X2EN-DCX2SETUPREQUESTEnable                           1
Query_Name_SCMgmt_Congig_1_X2EN-DCX2SETUPRESPONSEEnable                         Device.FAP.SCMgmt.Config.1.X2EN-DCX2SETUPRESPONSEEnable                          1
Query_Name_SCMgmt_Congig_1_X2Enable                                             Device.FAP.SCMgmt.Config.1.X2Enable                                              1
Query_Name_SCMgmt_Congig_1_X2PARTIALRESETCONFIRMEnable                          Device.FAP.SCMgmt.Config.1.X2PARTIALRESETCONFIRMEnable                           1
Query_Name_SCMgmt_Congig_1_X2PARTIALRESETREQUIREDEnable                         Device.FAP.SCMgmt.Config.1.X2PARTIALRESETREQUIREDEnable                          1
Query_Name_SCMgmt_Congig_1_X2RRCTRANSFEREnable                                  Device.FAP.SCMgmt.Config.1.X2RRCTRANSFEREnable                                   1
Query_Name_SCMgmt_Congig_1_X2SECONDARYRATDATAUSAGEREPORTEnable                  Device.FAP.SCMgmt.Config.1.X2SECONDARYRATDATAUSAGEREPORTEnable                   1
Query_Name_SCMgmt_Congig_1_X2SGNBACTIVITYNOTIFICATIONEnable                     Device.FAP.SCMgmt.Config.1.X2SGNBACTIVITYNOTIFICATIONEnable                      1
Query_Name_SCMgmt_Congig_1_X2SGNBADDITIONREQUESTACKNOWLEDGEEnable               Device.FAP.SCMgmt.Config.1.X2SGNBADDITIONREQUESTACKNOWLEDGEEnable                1
Query_Name_SCMgmt_Congig_1_X2SGNBADDITIONREQUESTEnable                          Device.FAP.SCMgmt.Config.1.X2SGNBADDITIONREQUESTEnable                           1
Query_Name_SCMgmt_Congig_1_X2SGNBADDITIONREQUESTREJECTEnable                    Device.FAP.SCMgmt.Config.1.X2SGNBADDITIONREQUESTREJECTEnable                     1
Query_Name_SCMgmt_Congig_1_X2SGNBCHANGECONFIRMEnable                            Device.FAP.SCMgmt.Config.1.X2SGNBCHANGECONFIRMEnable                             1
Query_Name_SCMgmt_Congig_1_X2SGNBCHANGEREFUSEEnable                             Device.FAP.SCMgmt.Config.1.X2SGNBCHANGEREFUSEEnable                              1
Query_Name_SCMgmt_Congig_1_X2SGNBCHANGEREQUIREDEnable                           Device.FAP.SCMgmt.Config.1.X2SGNBCHANGEREQUIREDEnable                            1
Query_Name_SCMgmt_Congig_1_X2SGNBCOUNTERCHECKREQUESTEnable                      Device.FAP.SCMgmt.Config.1.X2SGNBCOUNTERCHECKREQUESTEnable                       1
Query_Name_SCMgmt_Congig_1_X2SGNBMODIFICATIONCONFIRMEnable                      Device.FAP.SCMgmt.Config.1.X2SGNBMODIFICATIONCONFIRMEnable                       1
Query_Name_SCMgmt_Congig_1_X2SGNBMODIFICATIONREFUSEEnable                       Device.FAP.SCMgmt.Config.1.X2SGNBMODIFICATIONREFUSEEnable                        1
Query_Name_SCMgmt_Congig_1_X2SGNBMODIFICATIONREQUESTACKNOWLEDGEEnable           Device.FAP.SCMgmt.Config.1.X2SGNBMODIFICATIONREQUESTACKNOWLEDGEEnable            1
Query_Name_SCMgmt_Congig_1_X2SGNBMODIFICATIONREQUESTEnable                      Device.FAP.SCMgmt.Config.1.X2SGNBMODIFICATIONREQUESTEnable                       1
Query_Name_SCMgmt_Congig_1_X2SGNBMODIFICATIONREQUESTREJECTEnable                Device.FAP.SCMgmt.Config.1.X2SGNBMODIFICATIONREQUESTREJECTEnable                 1
Query_Name_SCMgmt_Congig_1_X2SGNBMODIFICATIONREQUIREDEnable                     Device.FAP.SCMgmt.Config.1.X2SGNBMODIFICATIONREQUIREDEnable                      1
Query_Name_SCMgmt_Congig_1_X2SGNBRECONFIGURATIONCOMPLETEEnable                  Device.FAP.SCMgmt.Config.1.X2SGNBRECONFIGURATIONCOMPLETEEnable                   1
Query_Name_SCMgmt_Congig_1_X2SGNBRELEASECONFIRMEnable                           Device.FAP.SCMgmt.Config.1.X2SGNBRELEASECONFIRMEnable                            1
Query_Name_SCMgmt_Congig_1_X2SGNBRELEASEREQUESTACKNOWLEDGEEnable                Device.FAP.SCMgmt.Config.1.X2SGNBRELEASEREQUESTACKNOWLEDGEEnable                 1
Query_Name_SCMgmt_Congig_1_X2SGNBRELEASEREQUESTEnable                           Device.FAP.SCMgmt.Config.1.X2SGNBRELEASEREQUESTEnable                            1
Query_Name_SCMgmt_Congig_1_X2SGNBRELEASEREQUESTREJECTEnable                     Device.FAP.SCMgmt.Config.1.X2SGNBRELEASEREQUESTREJECTEnable                      1
Query_Name_SCMgmt_Congig_1_X2SGNBRELEASEREQUIREDEnable                          Device.FAP.SCMgmt.Config.1.X2SGNBRELEASEREQUIREDEnable                           1
Query_Name_SCMgmt_Congig_1_XnACTIVITYNOTIFICATIONEnable                         Device.FAP.SCMgmt.Config.1.XnACTIVITYNOTIFICATIONEnable                          1
Query_Name_SCMgmt_Congig_1_XnAllEnable                                          Device.FAP.SCMgmt.Config.1.XnAllEnable                                           1
Query_Name_SCMgmt_Congig_1_XnCELLACTIVATIONFAILUREEnable                        Device.FAP.SCMgmt.Config.1.XnCELLACTIVATIONFAILUREEnable                         1
Query_Name_SCMgmt_Congig_1_XnCELLACTIVATIONREQUESTEnable                        Device.FAP.SCMgmt.Config.1.XnCELLACTIVATIONREQUESTEnable                         1
Query_Name_SCMgmt_Congig_1_XnCELLACTIVATIONRESPONSEEnable                       Device.FAP.SCMgmt.Config.1.XnCELLACTIVATIONRESPONSEEnable                        1
Query_Name_SCMgmt_Congig_1_XnDATAFORWARDINGADDRESSINDICATIONEnable              Device.FAP.SCMgmt.Config.1.XnDATAFORWARDINGADDRESSINDICATIONEnable               1
Query_Name_SCMgmt_Congig_1_XnE-UTRA-NRCELLRESOURCECOORDINATIONREQUESTEnable     Device.FAP.SCMgmt.Config.1.XnE-UTRA-NRCELLRESOURCECOORDINATIONREQUESTEnable      1
Query_Name_SCMgmt_Congig_1_XnE-UTRA-NRCELLRESOURCECOORDINATIONRESPONSEEnable    Device.FAP.SCMgmt.Config.1.XnE-UTRA-NRCELLRESOURCECOORDINATIONRESPONSEEnable     1
Query_Name_SCMgmt_Congig_1_XnERRORINDICATIONEnable                              Device.FAP.SCMgmt.Config.1.XnERRORINDICATIONEnable                               1
Query_Name_SCMgmt_Congig_1_XnETRIEVEUECONTEXTREQUESTEnable                      Device.FAP.SCMgmt.Config.1.XnETRIEVEUECONTEXTREQUESTEnable                       1
Query_Name_SCMgmt_Congig_1_XnEnable                                             Device.FAP.SCMgmt.Config.1.XnEnable                                              1
Query_Name_SCMgmt_Congig_1_XnHANDOVERCANCELEnable                               Device.FAP.SCMgmt.Config.1.XnHANDOVERCANCELEnable                                1
Query_Name_SCMgmt_Congig_1_XnHANDOVERPREPARATIONFAILUREEnable                   Device.FAP.SCMgmt.Config.1.XnHANDOVERPREPARATIONFAILUREEnable                    1
Query_Name_SCMgmt_Congig_1_XnHANDOVERREQUESTACKNOWLEDGEEnable                   Device.FAP.SCMgmt.Config.1.XnHANDOVERREQUESTACKNOWLEDGEEnable                    1
Query_Name_SCMgmt_Congig_1_XnHANDOVERREQUESTEnable                              Device.FAP.SCMgmt.Config.1.XnHANDOVERREQUESTEnable                               1
Query_Name_SCMgmt_Congig_1_XnNG-RANNODECONFIGURATIONUPDATEACKNOWLEDGEEnable     Device.FAP.SCMgmt.Config.1.XnNG-RANNODECONFIGURATIONUPDATEACKNOWLEDGEEnable      1
Query_Name_SCMgmt_Congig_1_XnNG-RANNODECONFIGURATIONUPDATEEnable                Device.FAP.SCMgmt.Config.1.XnNG-RANNODECONFIGURATIONUPDATEEnable                 1
Query_Name_SCMgmt_Congig_1_XnNG-RANNODECONFIGURATIONUPDATEFAILUREEnable         Device.FAP.SCMgmt.Config.1.XnNG-RANNODECONFIGURATIONUPDATEFAILUREEnable          1
Query_Name_SCMgmt_Congig_1_XnNOTIFICATIONCONTROLINDICATIONEnable                Device.FAP.SCMgmt.Config.1.XnNOTIFICATIONCONTROLINDICATIONEnable                 1
Query_Name_SCMgmt_Congig_1_XnRANPAGINGEnable                                    Device.FAP.SCMgmt.Config.1.XnRANPAGINGEnable                                     1
Query_Name_SCMgmt_Congig_1_XnRESETREQUESTEnable                                 Device.FAP.SCMgmt.Config.1.XnRESETREQUESTEnable                                  1
Query_Name_SCMgmt_Congig_1_XnRESETRESPONSEEnable                                Device.FAP.SCMgmt.Config.1.XnRESETRESPONSEEnable                                 1
Query_Name_SCMgmt_Congig_1_XnRETRIEVEUECONTEXTFAILUREEnable                     Device.FAP.SCMgmt.Config.1.XnRETRIEVEUECONTEXTFAILUREEnable                      1
Query_Name_SCMgmt_Congig_1_XnRETRIEVEUECONTEXTREQUESTEnable                     Device.FAP.SCMgmt.Config.1.XnRETRIEVEUECONTEXTREQUESTEnable                      1
Query_Name_SCMgmt_Congig_1_XnRETRIEVEUECONTEXTRESPONSEEnable                    Device.FAP.SCMgmt.Config.1.XnRETRIEVEUECONTEXTRESPONSEEnable                     1
Query_Name_SCMgmt_Congig_1_XnRRCTRANSFEREnable                                  Device.FAP.SCMgmt.Config.1.XnRRCTRANSFEREnable                                   1
Query_Name_SCMgmt_Congig_1_XnS-NODEADDITIONREQUESTACKNOWLEDGEEnable             Device.FAP.SCMgmt.Config.1.XnS-NODEADDITIONREQUESTACKNOWLEDGEEnable              1
Query_Name_SCMgmt_Congig_1_XnS-NODEADDITIONREQUESTEnable                        Device.FAP.SCMgmt.Config.1.XnS-NODEADDITIONREQUESTEnable                         1
Query_Name_SCMgmt_Congig_1_XnS-NODEADDITIONREQUESTREJECTEnable                  Device.FAP.SCMgmt.Config.1.XnS-NODEADDITIONREQUESTREJECTEnable                   1
Query_Name_SCMgmt_Congig_1_XnS-NODECHANGECONFIRMEnable                          Device.FAP.SCMgmt.Config.1.XnS-NODECHANGECONFIRMEnable                           1
Query_Name_SCMgmt_Congig_1_XnS-NODECHANGEREFUSEEnable                           Device.FAP.SCMgmt.Config.1.XnS-NODECHANGEREFUSEEnable                            1
Query_Name_SCMgmt_Congig_1_XnS-NODECHANGEREQUIREDEnable                         Device.FAP.SCMgmt.Config.1.XnS-NODECHANGEREQUIREDEnable                          1
Query_Name_SCMgmt_Congig_1_XnS-NODECOUNTERCHECKREQUESTEnable                    Device.FAP.SCMgmt.Config.1.XnS-NODECOUNTERCHECKREQUESTEnable                     1
Query_Name_SCMgmt_Congig_1_XnS-NODEMODIFICATIONCONFIRMEnable                    Device.FAP.SCMgmt.Config.1.XnS-NODEMODIFICATIONCONFIRMEnable                     1
Query_Name_SCMgmt_Congig_1_XnS-NODEMODIFICATIONREFUSEEnable                     Device.FAP.SCMgmt.Config.1.XnS-NODEMODIFICATIONREFUSEEnable                      1
Query_Name_SCMgmt_Congig_1_XnS-NODEMODIFICATIONREQUESTACKNOWLEDGEEnable         Device.FAP.SCMgmt.Config.1.XnS-NODEMODIFICATIONREQUESTACKNOWLEDGEEnable          1
Query_Name_SCMgmt_Congig_1_XnS-NODEMODIFICATIONREQUESTEnable                    Device.FAP.SCMgmt.Config.1.XnS-NODEMODIFICATIONREQUESTEnable                     1
Query_Name_SCMgmt_Congig_1_XnS-NODEMODIFICATIONREQUESTREJECTEnable              Device.FAP.SCMgmt.Config.1.XnS-NODEMODIFICATIONREQUESTREJECTEnable               1
Query_Name_SCMgmt_Congig_1_XnS-NODEMODIFICATIONREQUIREDEnable                   Device.FAP.SCMgmt.Config.1.XnS-NODEMODIFICATIONREQUIREDEnable                    1
Query_Name_SCMgmt_Congig_1_XnS-NODERELEASECONFIRMEnable                         Device.FAP.SCMgmt.Config.1.XnS-NODERELEASECONFIRMEnable                          1
Query_Name_SCMgmt_Congig_1_XnS-NODERELEASEREJECTEnable                          Device.FAP.SCMgmt.Config.1.XnS-NODERELEASEREJECTEnable                           1
Query_Name_SCMgmt_Congig_1_XnS-NODERELEASEREQUESTACKNOWLEDGEEnable              Device.FAP.SCMgmt.Config.1.XnS-NODERELEASEREQUESTACKNOWLEDGEEnable               1
Query_Name_SCMgmt_Congig_1_XnS-NODERELEASEREQUESTEnable                         Device.FAP.SCMgmt.Config.1.XnS-NODERELEASEREQUESTEnable                          1
Query_Name_SCMgmt_Congig_1_XnS-NODERELEASEREQUIREDEnable                        Device.FAP.SCMgmt.Config.1.XnS-NODERELEASEREQUIREDEnable                         1
Query_Name_SCMgmt_Congig_1_XnSENBRECONFIGURATIONCOMPLETEEnable                  Device.FAP.SCMgmt.Config.1.XnSENBRECONFIGURATIONCOMPLETEEnable                   1
Query_Name_SCMgmt_Congig_1_XnSNSTATUSTRANSFEREnable                             Device.FAP.SCMgmt.Config.1.XnSNSTATUSTRANSFEREnable                              1
Query_Name_SCMgmt_Congig_1_XnUADDRESSINDICATIONEnable                           Device.FAP.SCMgmt.Config.1.XnUADDRESSINDICATIONEnable                            1
Query_Name_SCMgmt_Congig_1_XnUEContextReleaseEnable                             Device.FAP.SCMgmt.Config.1.XnUEContextReleaseEnable                              1
Query_Name_SCMgmt_Congig_1_XnXNREMOVALFAILUREEnable                             Device.FAP.SCMgmt.Config.1.XnXNREMOVALFAILUREEnable                              1
Query_Name_SCMgmt_Congig_1_XnXNREMOVALREQUESTEnable                             Device.FAP.SCMgmt.Config.1.XnXNREMOVALREQUESTEnable                              1
Query_Name_SCMgmt_Congig_1_XnXNREMOVALRESPONSEEnable                            Device.FAP.SCMgmt.Config.1.XnXNREMOVALRESPONSEEnable                             1
Query_Name_SCMgmt_Congig_1_XnXNSETUPFAILUREEnable                               Device.FAP.SCMgmt.Config.1.XnXNSETUPFAILUREEnable                                1
Query_Name_SCMgmt_Congig_1_XnXNSETUPREQUESTEnable                               Device.FAP.SCMgmt.Config.1.XnXNSETUPREQUESTEnable                                1
Query_Name_SCMgmt_Congig_1_XnXNSETUPRESPONSEEnable                              Device.FAP.SCMgmt.Config.1.XnXNSETUPRESPONSEEnable                               1
