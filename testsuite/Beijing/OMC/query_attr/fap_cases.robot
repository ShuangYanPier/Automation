*** Settings ***
Documentation
...  Case name: Query attribute -> FAP
...  Author: chuj@certusnet.com.cn
...  *How To execute test case:*
...  - cd d:/robot5g
...  debug the logical OK or Not
...  robot -t test_tl_info --dryrun --variable CONFIGURATION:testsuite.config.bj_10 -b log -d d:/results testsuite/Beijing/OMC
...  Run the case command:
...  robot -t test_tl_info --variable CONFIGURATION:testsuite.config.bj_10 -b log -L TRACE -d d:/results testsuite/Beijing/OMC
...  robot -t test_tl_info -L TRACE --variable CONFIGURATION:testsuite.config.bj_10 -d d:/results testsuite/Beijing/OMC
...  robot -i OMC -L TRACE --variable CONFIGURATION:testsuite.config.bj_10 -d d:/results testsuite/Beijing/OMC/Query_Attr

Resource          ./case_keyword.robot

Force Tags          BJ    OMC    FAP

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
Query_Attr_gps                                                   Device.FAP.GPS.                                       4
Query_Attr_gps_LockedLatitude                                    Device.FAP.GPS.LockedLatitude
Query_Attr_gps_LockedLongitude                                   Device.FAP.GPS.LockedLongitude
Query_Attr_gps_NumberOfSatellites                                Device.FAP.GPS.NumberOfSatellites

#MRMgmt
Query_Attr_MRMgmt_Config_1                                       Device.FAP.MRMgmt.Config.1.                          16
Query_Attr_MRMgmt_Config_1_MRNCGIList                            Device.FAP.MRMgmt.Config.1.MRNCGIList
Query_Attr_MRMgmt_Config_1_MeasureItems                          Device.FAP.MRMgmt.Config.1.MeasureItems
Query_Attr_MRMgmt_Config_1_MeasureType                           Device.FAP.MRMgmt.Config.1.MeasureType
Query_Attr_MRMgmt_Config_1_MrEnable                              Device.FAP.MRMgmt.Config.1.MrEnable
Query_Attr_MRMgmt_Config_1_MrPassword                            Device.FAP.MRMgmt.Config.1.MrPassword
Query_Attr_MRMgmt_Config_1_MrUrl                                 Device.FAP.MRMgmt.Config.1.MrUrl
Query_Attr_MRMgmt_Config_1_MrUsername                            Device.FAP.MRMgmt.Config.1.MrUsername
Query_Attr_MRMgmt_Config_1_OmcName                               Device.FAP.MRMgmt.Config.1.OmcName
Query_Attr_MRMgmt_Config_1_PrbNum                                Device.FAP.MRMgmt.Config.1.PrbNum
Query_Attr_MRMgmt_Config_1_SampleBeginTime                       Device.FAP.MRMgmt.Config.1.SampleBeginTime
Query_Attr_MRMgmt_Config_1_SampleEndTime                         Device.FAP.MRMgmt.Config.1.SampleEndTime
Query_Attr_MRMgmt_Config_1_SamplePeriod                          Device.FAP.MRMgmt.Config.1.SamplePeriod
Query_Attr_MRMgmt_Config_1_SubFrameNum                           Device.FAP.MRMgmt.Config.1.SubFrameNum
Query_Attr_MRMgmt_Config_1_UploadPeriod                          Device.FAP.MRMgmt.Config.1.UploadPeriod
Query_Attr_MRMgmt_Config_1_UserLabel                             Device.FAP.MRMgmt.Config.1.UserLabel

# PerfMgmt
Query_Attr_PerfMgmt_Config_1_Alias                               Device.FAP.PerfMgmt.Config.1.Alias
Query_Attr_PerfMgmt_Config_1_Enable                              Device.FAP.PerfMgmt.Config.1.Enable
Query_Attr_PerfMgmt_Config_1_Password                            Device.FAP.PerfMgmt.Config.1.Password
Query_Attr_PerfMgmt_Config_1_PeriodicUploadInterval              Device.FAP.PerfMgmt.Config.1.PeriodicUploadInterval
Query_Attr_PerfMgmt_Config_1_PeriodicUploadTime                  Device.FAP.PerfMgmt.Config.1.PeriodicUploadTime
Query_Attr_PerfMgmt_Config_1_ReplenishEnable                     Device.FAP.PerfMgmt.Config.1.ReplenishEnable
Query_Attr_PerfMgmt_Config_1_ReplenishEndTime                    Device.FAP.PerfMgmt.Config.1.ReplenishEndTime
Query_Attr_PerfMgmt_Config_1_ReplenishStartTime                  Device.FAP.PerfMgmt.Config.1.ReplenishStartTime
Query_Attr_PerfMgmt_Config_1_URL                                 Device.FAP.PerfMgmt.Config.1.URL
Query_Attr_PerfMgmt_Config_1_Username                            Device.FAP.PerfMgmt.Config.1.Username

# SCMgmt
Query_Attr_SCMgmt_Congig_1                                                      Device.FAP.SCMgmt.Config.1.          154
Query_Attr_SCMgmt_Congig_1_CUPort                                               Device.FAP.SCMgmt.Config.1.CUPort
Query_Attr_SCMgmt_Congig_1_DUPort                                               Device.FAP.SCMgmt.Config.1.DUPort
Query_Attr_SCMgmt_Congig_1_MaxUEs                                               Device.FAP.SCMgmt.Config.1.MaxUEs
Query_Attr_SCMgmt_Congig_1_P2PNEMode                                            Device.FAP.SCMgmt.Config.1.P2PNEMode
Query_Attr_SCMgmt_Congig_1_SCDatePeriod                                         Device.FAP.SCMgmt.Config.1.SCDatePeriod
Query_Attr_SCMgmt_Congig_1_SCEnable                                             Device.FAP.SCMgmt.Config.1.SCEnable
Query_Attr_SCMgmt_Congig_1_SCGID                                                Device.FAP.SCMgmt.Config.1.SCGID
Query_Attr_SCMgmt_Congig_1_SCIPAddress                                          Device.FAP.SCMgmt.Config.1.SCIPAddress
Query_Attr_SCMgmt_Congig_1_SCLoginID                                            Device.FAP.SCMgmt.Config.1.SCLoginID
Query_Attr_SCMgmt_Congig_1_SCMgrIP                                              Device.FAP.SCMgmt.Config.1.SCMgrIP
Query_Attr_SCMgmt_Congig_1_SCNCGIList                                           Device.FAP.SCMgmt.Config.1.SCNCGIList
Query_Attr_SCMgmt_Congig_1_SCPassword                                           Device.FAP.SCMgmt.Config.1.SCPassword
Query_Attr_SCMgmt_Congig_1_SCPort                                               Device.FAP.SCMgmt.Config.1.SCPort
Query_Attr_SCMgmt_Congig_1_SCSamplingBeginTime                                  Device.FAP.SCMgmt.Config.1.SCSamplingBeginTime
Query_Attr_SCMgmt_Congig_1_SCSamplingEndTime                                    Device.FAP.SCMgmt.Config.1.SCSamplingEndTime
Query_Attr_SCMgmt_Congig_1_SCSamplingTimeType                                   Device.FAP.SCMgmt.Config.1.SCSamplingTimeType
Query_Attr_SCMgmt_Congig_1_SCTimePeriod1                                        Device.FAP.SCMgmt.Config.1.SCTimePeriod1
Query_Attr_SCMgmt_Congig_1_SCTimePeriod2                                        Device.FAP.SCMgmt.Config.1.SCTimePeriod2
Query_Attr_SCMgmt_Congig_1_SCTimePeriod3                                        Device.FAP.SCMgmt.Config.1.SCTimePeriod3
Query_Attr_SCMgmt_Congig_1_SCTimePeriod4                                        Device.FAP.SCMgmt.Config.1.SCTimePeriod4
Query_Attr_SCMgmt_Congig_1_SCTimePeriod5                                        Device.FAP.SCMgmt.Config.1.SCTimePeriod5
Query_Attr_SCMgmt_Congig_1_SamplePeriod                                         Device.FAP.SCMgmt.Config.1.SamplePeriod
Query_Attr_SCMgmt_Congig_1_UuAllEnable                                          Device.FAP.SCMgmt.Config.1.UuAllEnable
Query_Attr_SCMgmt_Congig_1_UuCounterCheckEnable                                 Device.FAP.SCMgmt.Config.1.UuCounterCheckEnable
Query_Attr_SCMgmt_Congig_1_UuCounterCheckResponseEnable                         Device.FAP.SCMgmt.Config.1.UuCounterCheckResponseEnable
Query_Attr_SCMgmt_Congig_1_UuDLInformationTransferEnable                        Device.FAP.SCMgmt.Config.1.UuDLInformationTransferEnable
Query_Attr_SCMgmt_Congig_1_UuEnable                                             Device.FAP.SCMgmt.Config.1.UuEnable
Query_Attr_SCMgmt_Congig_1_UuExtendAllEnable                                    Device.FAP.SCMgmt.Config.1.UuExtendAllEnable
Query_Attr_SCMgmt_Congig_1_UuExtendCQIEnable                                    Device.FAP.SCMgmt.Config.1.UuExtendCQIEnable
Query_Attr_SCMgmt_Congig_1_UuExtendDtchPrbAssnDlEnable                          Device.FAP.SCMgmt.Config.1.UuExtendDtchPrbAssnDlEnable
Query_Attr_SCMgmt_Congig_1_UuExtendDtchPrbAssnUlEnable                          Device.FAP.SCMgmt.Config.1.UuExtendDtchPrbAssnUlEnable
Query_Attr_SCMgmt_Congig_1_UuExtendDtchPrbTotDlEnable                           Device.FAP.SCMgmt.Config.1.UuExtendDtchPrbTotDlEnable
Query_Attr_SCMgmt_Congig_1_UuExtendDtchPrbTotUlEnable                           Device.FAP.SCMgmt.Config.1.UuExtendDtchPrbTotUlEnable
Query_Attr_SCMgmt_Congig_1_UuExtendEnable                                       Device.FAP.SCMgmt.Config.1.UuExtendEnable
Query_Attr_SCMgmt_Congig_1_UuExtendPHREnable                                    Device.FAP.SCMgmt.Config.1.UuExtendPHREnable
Query_Attr_SCMgmt_Congig_1_UuExtendTAEnable                                     Device.FAP.SCMgmt.Config.1.UuExtendTAEnable
Query_Attr_SCMgmt_Congig_1_UuExtendULSINREnable                                 Device.FAP.SCMgmt.Config.1.UuExtendULSINREnable
Query_Attr_SCMgmt_Congig_1_UuExtendgNBReceivedInterfereEnable                   Device.FAP.SCMgmt.Config.1.UuExtendgNBReceivedInterfereEnable
Query_Attr_SCMgmt_Congig_1_UuLocationMeasurementIndicationEnable                Device.FAP.SCMgmt.Config.1.UuLocationMeasurementIndicationEnable
Query_Attr_SCMgmt_Congig_1_UuMeasurementReportEnable                            Device.FAP.SCMgmt.Config.1.UuMeasurementReportEnable
Query_Attr_SCMgmt_Congig_1_UuMobilityFromNRCommandEnable                        Device.FAP.SCMgmt.Config.1.UuMobilityFromNRCommandEnable
Query_Attr_SCMgmt_Congig_1_UuRRCReconfigurationCompleteEnable                   Device.FAP.SCMgmt.Config.1.UuRRCReconfigurationCompleteEnable
Query_Attr_SCMgmt_Congig_1_UuRRCReconfigurationEnable                           Device.FAP.SCMgmt.Config.1.UuRRCReconfigurationEnable
Query_Attr_SCMgmt_Congig_1_UuRRCReestablishmentCompleteEnable                   Device.FAP.SCMgmt.Config.1.UuRRCReestablishmentCompleteEnable
Query_Attr_SCMgmt_Congig_1_UuRRCReestablishmentEnable                           Device.FAP.SCMgmt.Config.1.UuRRCReestablishmentEnable
Query_Attr_SCMgmt_Congig_1_UuRRCReestablishmentRequestEnable                    Device.FAP.SCMgmt.Config.1.UuRRCReestablishmentRequestEnable
Query_Attr_SCMgmt_Congig_1_UuRRCRejectEnable                                    Device.FAP.SCMgmt.Config.1.UuRRCRejectEnable
Query_Attr_SCMgmt_Congig_1_UuRRCReleaseEnable                                   Device.FAP.SCMgmt.Config.1.UuRRCReleaseEnable
Query_Attr_SCMgmt_Congig_1_UuRRCResumeCompleteEnable                            Device.FAP.SCMgmt.Config.1.UuRRCResumeCompleteEnable
Query_Attr_SCMgmt_Congig_1_UuRRCResumeEnable                                    Device.FAP.SCMgmt.Config.1.UuRRCResumeEnable
Query_Attr_SCMgmt_Congig_1_UuRRCResumeRequestEnable                             Device.FAP.SCMgmt.Config.1.UuRRCResumeRequestEnable
Query_Attr_SCMgmt_Congig_1_UuRRCSetupCompleteEnable                             Device.FAP.SCMgmt.Config.1.UuRRCSetupCompleteEnable
Query_Attr_SCMgmt_Congig_1_UuRRCSetupEnable                                     Device.FAP.SCMgmt.Config.1.UuRRCSetupEnable
Query_Attr_SCMgmt_Congig_1_UuRRCSetupRequestEnable                              Device.FAP.SCMgmt.Config.1.UuRRCSetupRequestEnable
Query_Attr_SCMgmt_Congig_1_UuSCGFailureInformationNREnable                      Device.FAP.SCMgmt.Config.1.UuSCGFailureInformationNREnable
Query_Attr_SCMgmt_Congig_1_UuSecurityModeCommandEnable                          Device.FAP.SCMgmt.Config.1.UuSecurityModeCommandEnable
Query_Attr_SCMgmt_Congig_1_UuSecurityModeCompleteEnable                         Device.FAP.SCMgmt.Config.1.UuSecurityModeCompleteEnable
Query_Attr_SCMgmt_Congig_1_UuSecurityModeFailureEnable                          Device.FAP.SCMgmt.Config.1.UuSecurityModeFailureEnable
Query_Attr_SCMgmt_Congig_1_UuUEAssistanceInformationEnable                      Device.FAP.SCMgmt.Config.1.UuUEAssistanceInformationEnable
Query_Attr_SCMgmt_Congig_1_UuUECapabilityEnquiryEnable                          Device.FAP.SCMgmt.Config.1.UuUECapabilityEnquiryEnable
Query_Attr_SCMgmt_Congig_1_UuUECapabilityInformationEnable                      Device.FAP.SCMgmt.Config.1.UuUECapabilityInformationEnable
Query_Attr_SCMgmt_Congig_1_UuULInformationTransferEnable                        Device.FAP.SCMgmt.Config.1.UuULInformationTransferEnable
Query_Attr_SCMgmt_Congig_1_X2AllEnable                                          Device.FAP.SCMgmt.Config.1.X2AllEnable
Query_Attr_SCMgmt_Congig_1_X2E-UTRA-NRCELLRESOURCECOORDINATIONREQUESTEnable     Device.FAP.SCMgmt.Config.1.X2E-UTRA-NRCELLRESOURCECOORDINATIONREQUESTEnable
Query_Attr_SCMgmt_Congig_1_X2E-UTRA-NRCELLRESOURCECOORDINATIONRESPONSEEnable    Device.FAP.SCMgmt.Config.1.X2E-UTRA-NRCELLRESOURCECOORDINATIONRESPONSEEnable
Query_Attr_SCMgmt_Congig_1_X2EN-DCCELLACTIVATIONFAILUREEnable                   Device.FAP.SCMgmt.Config.1.X2EN-DCCELLACTIVATIONFAILUREEnable
Query_Attr_SCMgmt_Congig_1_X2EN-DCCELLACTIVATIONREQUESTEnable                   Device.FAP.SCMgmt.Config.1.X2EN-DCCELLACTIVATIONREQUESTEnable
Query_Attr_SCMgmt_Congig_1_X2EN-DCCELLACTIVATIONRESPONSEEnable                  Device.FAP.SCMgmt.Config.1.X2EN-DCCELLACTIVATIONRESPONSEEnable
Query_Attr_SCMgmt_Congig_1_X2EN-DCCONFIGURATIONUPDATEACKNOWLEDGEEnable          Device.FAP.SCMgmt.Config.1.X2EN-DCCONFIGURATIONUPDATEACKNOWLEDGEEnable
Query_Attr_SCMgmt_Congig_1_X2EN-DCCONFIGURATIONUPDATEEnable                     Device.FAP.SCMgmt.Config.1.X2EN-DCCONFIGURATIONUPDATEEnable
Query_Attr_SCMgmt_Congig_1_X2EN-DCCONFIGURATIONUPDATEFAILUREEnable              Device.FAP.SCMgmt.Config.1.X2EN-DCCONFIGURATIONUPDATEFAILUREEnable
Query_Attr_SCMgmt_Congig_1_X2EN-DCX2SETUPFAILUREEnable                          Device.FAP.SCMgmt.Config.1.X2EN-DCX2SETUPFAILUREEnable
Query_Attr_SCMgmt_Congig_1_X2EN-DCX2SETUPREQUESTEnable                          Device.FAP.SCMgmt.Config.1.X2EN-DCX2SETUPREQUESTEnable
Query_Attr_SCMgmt_Congig_1_X2EN-DCX2SETUPRESPONSEEnable                         Device.FAP.SCMgmt.Config.1.X2EN-DCX2SETUPRESPONSEEnable
Query_Attr_SCMgmt_Congig_1_X2Enable                                             Device.FAP.SCMgmt.Config.1.X2Enable
Query_Attr_SCMgmt_Congig_1_X2PARTIALRESETCONFIRMEnable                          Device.FAP.SCMgmt.Config.1.X2PARTIALRESETCONFIRMEnable
Query_Attr_SCMgmt_Congig_1_X2PARTIALRESETREQUIREDEnable                         Device.FAP.SCMgmt.Config.1.X2PARTIALRESETREQUIREDEnable
Query_Attr_SCMgmt_Congig_1_X2RRCTRANSFEREnable                                  Device.FAP.SCMgmt.Config.1.X2RRCTRANSFEREnable
Query_Attr_SCMgmt_Congig_1_X2SECONDARYRATDATAUSAGEREPORTEnable                  Device.FAP.SCMgmt.Config.1.X2SECONDARYRATDATAUSAGEREPORTEnable
Query_Attr_SCMgmt_Congig_1_X2SGNBACTIVITYNOTIFICATIONEnable                     Device.FAP.SCMgmt.Config.1.X2SGNBACTIVITYNOTIFICATIONEnable
Query_Attr_SCMgmt_Congig_1_X2SGNBADDITIONREQUESTACKNOWLEDGEEnable               Device.FAP.SCMgmt.Config.1.X2SGNBADDITIONREQUESTACKNOWLEDGEEnable
Query_Attr_SCMgmt_Congig_1_X2SGNBADDITIONREQUESTEnable                          Device.FAP.SCMgmt.Config.1.X2SGNBADDITIONREQUESTEnable
Query_Attr_SCMgmt_Congig_1_X2SGNBADDITIONREQUESTREJECTEnable                    Device.FAP.SCMgmt.Config.1.X2SGNBADDITIONREQUESTREJECTEnable
Query_Attr_SCMgmt_Congig_1_X2SGNBCHANGECONFIRMEnable                            Device.FAP.SCMgmt.Config.1.X2SGNBCHANGECONFIRMEnable
Query_Attr_SCMgmt_Congig_1_X2SGNBCHANGEREFUSEEnable                             Device.FAP.SCMgmt.Config.1.X2SGNBCHANGEREFUSEEnable
Query_Attr_SCMgmt_Congig_1_X2SGNBCHANGEREQUIREDEnable                           Device.FAP.SCMgmt.Config.1.X2SGNBCHANGEREQUIREDEnable
Query_Attr_SCMgmt_Congig_1_X2SGNBCOUNTERCHECKREQUESTEnable                      Device.FAP.SCMgmt.Config.1.X2SGNBCOUNTERCHECKREQUESTEnable
Query_Attr_SCMgmt_Congig_1_X2SGNBMODIFICATIONCONFIRMEnable                      Device.FAP.SCMgmt.Config.1.X2SGNBMODIFICATIONCONFIRMEnable
Query_Attr_SCMgmt_Congig_1_X2SGNBMODIFICATIONREFUSEEnable                       Device.FAP.SCMgmt.Config.1.X2SGNBMODIFICATIONREFUSEEnable
Query_Attr_SCMgmt_Congig_1_X2SGNBMODIFICATIONREQUESTACKNOWLEDGEEnable           Device.FAP.SCMgmt.Config.1.X2SGNBMODIFICATIONREQUESTACKNOWLEDGEEnable
Query_Attr_SCMgmt_Congig_1_X2SGNBMODIFICATIONREQUESTEnable                      Device.FAP.SCMgmt.Config.1.X2SGNBMODIFICATIONREQUESTEnable
Query_Attr_SCMgmt_Congig_1_X2SGNBMODIFICATIONREQUESTREJECTEnable                Device.FAP.SCMgmt.Config.1.X2SGNBMODIFICATIONREQUESTREJECTEnable
Query_Attr_SCMgmt_Congig_1_X2SGNBMODIFICATIONREQUIREDEnable                     Device.FAP.SCMgmt.Config.1.X2SGNBMODIFICATIONREQUIREDEnable
Query_Attr_SCMgmt_Congig_1_X2SGNBRECONFIGURATIONCOMPLETEEnable                  Device.FAP.SCMgmt.Config.1.X2SGNBRECONFIGURATIONCOMPLETEEnable
Query_Attr_SCMgmt_Congig_1_X2SGNBRELEASECONFIRMEnable                           Device.FAP.SCMgmt.Config.1.X2SGNBRELEASECONFIRMEnable
Query_Attr_SCMgmt_Congig_1_X2SGNBRELEASEREQUESTACKNOWLEDGEEnable                Device.FAP.SCMgmt.Config.1.X2SGNBRELEASEREQUESTACKNOWLEDGEEnable
Query_Attr_SCMgmt_Congig_1_X2SGNBRELEASEREQUESTEnable                           Device.FAP.SCMgmt.Config.1.X2SGNBRELEASEREQUESTEnable
Query_Attr_SCMgmt_Congig_1_X2SGNBRELEASEREQUESTREJECTEnable                     Device.FAP.SCMgmt.Config.1.X2SGNBRELEASEREQUESTREJECTEnable
Query_Attr_SCMgmt_Congig_1_X2SGNBRELEASEREQUIREDEnable                          Device.FAP.SCMgmt.Config.1.X2SGNBRELEASEREQUIREDEnable
Query_Attr_SCMgmt_Congig_1_XnACTIVITYNOTIFICATIONEnable                         Device.FAP.SCMgmt.Config.1.XnACTIVITYNOTIFICATIONEnable
Query_Attr_SCMgmt_Congig_1_XnAllEnable                                          Device.FAP.SCMgmt.Config.1.XnAllEnable
Query_Attr_SCMgmt_Congig_1_XnCELLACTIVATIONFAILUREEnable                        Device.FAP.SCMgmt.Config.1.XnCELLACTIVATIONFAILUREEnable
Query_Attr_SCMgmt_Congig_1_XnCELLACTIVATIONREQUESTEnable                        Device.FAP.SCMgmt.Config.1.XnCELLACTIVATIONREQUESTEnable
Query_Attr_SCMgmt_Congig_1_XnCELLACTIVATIONRESPONSEEnable                       Device.FAP.SCMgmt.Config.1.XnCELLACTIVATIONRESPONSEEnable
Query_Attr_SCMgmt_Congig_1_XnDATAFORWARDINGADDRESSINDICATIONEnable              Device.FAP.SCMgmt.Config.1.XnDATAFORWARDINGADDRESSINDICATIONEnable
Query_Attr_SCMgmt_Congig_1_XnE-UTRA-NRCELLRESOURCECOORDINATIONREQUESTEnable     Device.FAP.SCMgmt.Config.1.XnE-UTRA-NRCELLRESOURCECOORDINATIONREQUESTEnable
Query_Attr_SCMgmt_Congig_1_XnE-UTRA-NRCELLRESOURCECOORDINATIONRESPONSEEnable    Device.FAP.SCMgmt.Config.1.XnE-UTRA-NRCELLRESOURCECOORDINATIONRESPONSEEnable
Query_Attr_SCMgmt_Congig_1_XnERRORINDICATIONEnable                              Device.FAP.SCMgmt.Config.1.XnERRORINDICATIONEnable
Query_Attr_SCMgmt_Congig_1_XnETRIEVEUECONTEXTREQUESTEnable                      Device.FAP.SCMgmt.Config.1.XnETRIEVEUECONTEXTREQUESTEnable
Query_Attr_SCMgmt_Congig_1_XnEnable                                             Device.FAP.SCMgmt.Config.1.XnEnable
Query_Attr_SCMgmt_Congig_1_XnHANDOVERCANCELEnable                               Device.FAP.SCMgmt.Config.1.XnHANDOVERCANCELEnable
Query_Attr_SCMgmt_Congig_1_XnHANDOVERPREPARATIONFAILUREEnable                   Device.FAP.SCMgmt.Config.1.XnHANDOVERPREPARATIONFAILUREEnable
Query_Attr_SCMgmt_Congig_1_XnHANDOVERREQUESTACKNOWLEDGEEnable                   Device.FAP.SCMgmt.Config.1.XnHANDOVERREQUESTACKNOWLEDGEEnable
Query_Attr_SCMgmt_Congig_1_XnHANDOVERREQUESTEnable                              Device.FAP.SCMgmt.Config.1.XnHANDOVERREQUESTEnable
Query_Attr_SCMgmt_Congig_1_XnNG-RANNODECONFIGURATIONUPDATEACKNOWLEDGEEnable     Device.FAP.SCMgmt.Config.1.XnNG-RANNODECONFIGURATIONUPDATEACKNOWLEDGEEnable
Query_Attr_SCMgmt_Congig_1_XnNG-RANNODECONFIGURATIONUPDATEEnable                Device.FAP.SCMgmt.Config.1.XnNG-RANNODECONFIGURATIONUPDATEEnable
Query_Attr_SCMgmt_Congig_1_XnNG-RANNODECONFIGURATIONUPDATEFAILUREEnable         Device.FAP.SCMgmt.Config.1.XnNG-RANNODECONFIGURATIONUPDATEFAILUREEnable
Query_Attr_SCMgmt_Congig_1_XnNOTIFICATIONCONTROLINDICATIONEnable                Device.FAP.SCMgmt.Config.1.XnNOTIFICATIONCONTROLINDICATIONEnable
Query_Attr_SCMgmt_Congig_1_XnRANPAGINGEnable                                    Device.FAP.SCMgmt.Config.1.XnRANPAGINGEnable
Query_Attr_SCMgmt_Congig_1_XnRESETREQUESTEnable                                 Device.FAP.SCMgmt.Config.1.XnRESETREQUESTEnable
Query_Attr_SCMgmt_Congig_1_XnRESETRESPONSEEnable                                Device.FAP.SCMgmt.Config.1.XnRESETRESPONSEEnable
Query_Attr_SCMgmt_Congig_1_XnRETRIEVEUECONTEXTFAILUREEnable                     Device.FAP.SCMgmt.Config.1.XnRETRIEVEUECONTEXTFAILUREEnable
Query_Attr_SCMgmt_Congig_1_XnRETRIEVEUECONTEXTREQUESTEnable                     Device.FAP.SCMgmt.Config.1.XnRETRIEVEUECONTEXTREQUESTEnable
Query_Attr_SCMgmt_Congig_1_XnRETRIEVEUECONTEXTRESPONSEEnable                    Device.FAP.SCMgmt.Config.1.XnRETRIEVEUECONTEXTRESPONSEEnable
Query_Attr_SCMgmt_Congig_1_XnRRCTRANSFEREnable                                  Device.FAP.SCMgmt.Config.1.XnRRCTRANSFEREnable
Query_Attr_SCMgmt_Congig_1_XnS-NODEADDITIONREQUESTACKNOWLEDGEEnable             Device.FAP.SCMgmt.Config.1.XnS-NODEADDITIONREQUESTACKNOWLEDGEEnable
Query_Attr_SCMgmt_Congig_1_XnS-NODEADDITIONREQUESTEnable                        Device.FAP.SCMgmt.Config.1.XnS-NODEADDITIONREQUESTEnable
Query_Attr_SCMgmt_Congig_1_XnS-NODEADDITIONREQUESTREJECTEnable                  Device.FAP.SCMgmt.Config.1.XnS-NODEADDITIONREQUESTREJECTEnable
Query_Attr_SCMgmt_Congig_1_XnS-NODECHANGECONFIRMEnable                          Device.FAP.SCMgmt.Config.1.XnS-NODECHANGECONFIRMEnable
Query_Attr_SCMgmt_Congig_1_XnS-NODECHANGEREFUSEEnable                           Device.FAP.SCMgmt.Config.1.XnS-NODECHANGEREFUSEEnable
Query_Attr_SCMgmt_Congig_1_XnS-NODECHANGEREQUIREDEnable                         Device.FAP.SCMgmt.Config.1.XnS-NODECHANGEREQUIREDEnable
Query_Attr_SCMgmt_Congig_1_XnS-NODECOUNTERCHECKREQUESTEnable                    Device.FAP.SCMgmt.Config.1.XnS-NODECOUNTERCHECKREQUESTEnable
Query_Attr_SCMgmt_Congig_1_XnS-NODEMODIFICATIONCONFIRMEnable                    Device.FAP.SCMgmt.Config.1.XnS-NODEMODIFICATIONCONFIRMEnable
Query_Attr_SCMgmt_Congig_1_XnS-NODEMODIFICATIONREFUSEEnable                     Device.FAP.SCMgmt.Config.1.XnS-NODEMODIFICATIONREFUSEEnable
Query_Attr_SCMgmt_Congig_1_XnS-NODEMODIFICATIONREQUESTACKNOWLEDGEEnable         Device.FAP.SCMgmt.Config.1.XnS-NODEMODIFICATIONREQUESTACKNOWLEDGEEnable
Query_Attr_SCMgmt_Congig_1_XnS-NODEMODIFICATIONREQUESTEnable                    Device.FAP.SCMgmt.Config.1.XnS-NODEMODIFICATIONREQUESTEnable
Query_Attr_SCMgmt_Congig_1_XnS-NODEMODIFICATIONREQUESTREJECTEnable              Device.FAP.SCMgmt.Config.1.XnS-NODEMODIFICATIONREQUESTREJECTEnable
Query_Attr_SCMgmt_Congig_1_XnS-NODEMODIFICATIONREQUIREDEnable                   Device.FAP.SCMgmt.Config.1.XnS-NODEMODIFICATIONREQUIREDEnable
Query_Attr_SCMgmt_Congig_1_XnS-NODERELEASECONFIRMEnable                         Device.FAP.SCMgmt.Config.1.XnS-NODERELEASECONFIRMEnable
Query_Attr_SCMgmt_Congig_1_XnS-NODERELEASEREJECTEnable                          Device.FAP.SCMgmt.Config.1.XnS-NODERELEASEREJECTEnable
Query_Attr_SCMgmt_Congig_1_XnS-NODERELEASEREQUESTACKNOWLEDGEEnable              Device.FAP.SCMgmt.Config.1.XnS-NODERELEASEREQUESTACKNOWLEDGEEnable
Query_Attr_SCMgmt_Congig_1_XnS-NODERELEASEREQUESTEnable                         Device.FAP.SCMgmt.Config.1.XnS-NODERELEASEREQUESTEnable
Query_Attr_SCMgmt_Congig_1_XnS-NODERELEASEREQUIREDEnable                        Device.FAP.SCMgmt.Config.1.XnS-NODERELEASEREQUIREDEnable
Query_Attr_SCMgmt_Congig_1_XnSENBRECONFIGURATIONCOMPLETEEnable                  Device.FAP.SCMgmt.Config.1.XnSENBRECONFIGURATIONCOMPLETEEnable
Query_Attr_SCMgmt_Congig_1_XnSNSTATUSTRANSFEREnable                             Device.FAP.SCMgmt.Config.1.XnSNSTATUSTRANSFEREnable
Query_Attr_SCMgmt_Congig_1_XnUADDRESSINDICATIONEnable                           Device.FAP.SCMgmt.Config.1.XnUADDRESSINDICATIONEnable
Query_Attr_SCMgmt_Congig_1_XnUEContextReleaseEnable                             Device.FAP.SCMgmt.Config.1.XnUEContextReleaseEnable
Query_Attr_SCMgmt_Congig_1_XnXNREMOVALFAILUREEnable                             Device.FAP.SCMgmt.Config.1.XnXNREMOVALFAILUREEnable
Query_Attr_SCMgmt_Congig_1_XnXNREMOVALREQUESTEnable                             Device.FAP.SCMgmt.Config.1.XnXNREMOVALREQUESTEnable
Query_Attr_SCMgmt_Congig_1_XnXNREMOVALRESPONSEEnable                            Device.FAP.SCMgmt.Config.1.XnXNREMOVALRESPONSEEnable
Query_Attr_SCMgmt_Congig_1_XnXNSETUPFAILUREEnable                               Device.FAP.SCMgmt.Config.1.XnXNSETUPFAILUREEnable
Query_Attr_SCMgmt_Congig_1_XnXNSETUPREQUESTEnable                               Device.FAP.SCMgmt.Config.1.XnXNSETUPREQUESTEnable
Query_Attr_SCMgmt_Congig_1_XnXNSETUPRESPONSEEnable                              Device.FAP.SCMgmt.Config.1.XnXNSETUPRESPONSEEnable
