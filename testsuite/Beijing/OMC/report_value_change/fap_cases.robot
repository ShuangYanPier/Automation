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

Value_Change_MRMgmt_Config_1_MRNCGIList1           Device.FAP.MRMgmt.Config.1.MRNCGIList
...                                                flexoran-5gnr mr-manager mr-mgmt mr-mgmt-instance 0 MRNCGIList
...                                                46000-1294337
...                                                all
Value_Change_MRMgmt_Config_1_MeasureType           Device.FAP.MRMgmt.Config.1.MeasureType
...                                                flexoran-5gnr mr-manager mr-mgmt mr-mgmt-instance 0 MeasureType
...                                                MRO
...                                                MRO,MRE
Value_Change_MRMgmt_Config_1_MrEnable              Device.FAP.MRMgmt.Config.1.MrEnable
...                                                flexoran-5gnr mr-manager mr-mgmt mr-mgmt-instance 0 MrEnable
...                                                false
...                                                true
Value_Change_MRMgmt_Config_1_MrPassword            Device.FAP.MRMgmt.Config.1.MrPassword
...                                                flexoran-5gnr mr-manager mr-mgmt mr-mgmt-instance 0 MrPassword
...                                                12345678
...                                                123456
Value_Change_MRMgmt_Config_1_MrUrl                 Device.FAP.MRMgmt.Config.1.MrUrl
...                                                flexoran-5gnr mr-manager mr-mgmt mr-mgmt-instance 0 MrUrl
...                                                http://172.21.6.185:8083/pmService/upload/uploadPostMrfile
...                                                http://172.21.6.215:8083/pmService/upload/uploadPostMrfile
Value_Change_MRMgmt_Config_1_MrUsername            Device.FAP.MRMgmt.Config.1.MrUsername
...                                                flexoran-5gnr mr-manager mr-mgmt mr-mgmt-instance 0 MrUsername
...                                                omctest
...                                                omc
Value_Change_MRMgmt_Config_1_OmcName               Device.FAP.MRMgmt.Config.1.OmcName
...                                                flexoran-5gnr mr-manager mr-mgmt mr-mgmt-instance 0 OmcName
...                                                certusnet1
...                                                CERTUSNET
Value_Change_MRMgmt_Config_1_PrbNum                Device.FAP.MRMgmt.Config.1.PrbNum
...                                                flexoran-5gnr mr-manager mr-mgmt mr-mgmt-instance 0 PrbNum
...                                                0..8,51,98
...                                                0..7,50,99
#Value_Change_MRMgmt_Config_1_SampleBeginTime       Device.FAP.MRMgmt.Config.1.SampleBeginTime
#...                                                flexoran-5gnr mr-manager mr-mgmt mr-mgmt-instance 0 SampleBeginTime
#...                                                0001-01-01T00:00:00-00:00
#...                                                2023-01-01T00:00:00+00:00
#Value_Change_MRMgmt_Config_1_SampleEndTime         Device.FAP.MRMgmt.Config.1.SampleEndTime
#...                                                flexoran-5gnr mr-manager mr-mgmt mr-mgmt-instance 0 SampleEndTime
#...
#...
Value_Change_MRMgmt_Config_1_SamplePeriod           Device.FAP.MRMgmt.Config.1.SamplePeriod
...                                                 flexoran-5gnr mr-manager mr-mgmt mr-mgmt-instance 0 SamplePeriod
...                                                 2048
...                                                 5120
Value_Change_MRMgmt_Config_1_SubFrameNum            Device.FAP.MRMgmt.Config.1.SubFrameNum
...                                                 flexoran-5gnr mr-manager mr-mgmt mr-mgmt-instance 0 SubFrameNum
...                                                 2,3,4
...                                                 2,3,4,7,8,9
Value_Change_MRMgmt_Config_1_UploadPeriod           Device.FAP.MRMgmt.Config.1.UploadPeriod
...                                                 flexoran-5gnr mr-manager mr-mgmt mr-mgmt-instance 0 UploadPeriod
...                                                 30
...                                                 15
Value_Change_MRMgmt_Config_1_UserLabel              Device.FAP.MRMgmt.Config.1.UserLabel
...                                                 flexoran-5gnr mr-manager mr-mgmt mr-mgmt-instance 0 UserLabel
...                                                 1
...                                                 2
Value_Change_PerfMgmt_Config_1_Alias                Device.FAP.PerfMgmt.Config.1.Alias
...                                                 flexoran-5gnr pm-manager pm-mgmt pm-mgmt-instance 0 Alias
...                                                 1
...                                                 2
Value_Change_PerfMgmt_Config_1_Enable               Device.FAP.PerfMgmt.Config.1.Enable
...                                                 flexoran-5gnr pm-manager pm-mgmt pm-mgmt-instance 0 PeriodicUploadEnable
...                                                 true
...                                                 false
Value_Change_PerfMgmt_Config_1_Password             Device.FAP.PerfMgmt.Config.1.Password
...                                                 flexoran-5gnr pm-manager pm-mgmt pm-mgmt-instance 0 Password
...                                                 12345678
...                                                 123456
Value_Change_PerfMgmt_Config_1_PeriodicUploadInterval    Device.FAP.PerfMgmt.Config.1.PeriodicUploadInterval
...                                                      flexoran-5gnr pm-manager pm-mgmt pm-mgmt-instance 0 PeriodicUploadInterval
...                                                       300
...                                                       1800
#Value_Change_PerfMgmt_Config_1_PeriodicUploadTime    Device.FAP.PerfMgmt.Config.1.PeriodicUploadTime
#...                                                   flexoran-5gnr pm-manager pm-mgmt pm-mgmt-instance 0 PeriodicUploadTime
#...                                                   2021-01-01T00:00:00-00:00
#...                                                   2023-01-01T00:00:00-00:00
#Value_Change_PerfMgmt_Config_1_ReplenishEnable        Device.FAP.PerfMgmt.Config.1.ReplenishEnable
#...                                                   flexoran-5gnr pm-manager pm-mgmt pm-mgmt-instance 0 ReplenishEnable
#...                                                   false
#...                                                   false
#Value_Change_PerfMgmt_Config_1_ReplenishEndTime       Device.FAP.PerfMgmt.Config.1.ReplenishEndTime
#...                                                   flexoran-5gnr pm-manager pm-mgmt pm-mgmt-instance 0 ReplenishEndTime
#...                                                   2001-01-01T00:00:00-00:00
#...                                                   2023-01-01T00:00:00-00:00
#Value_Change_PerfMgmt_Config_1_ReplenishStartTime     Device.FAP.PerfMgmt.Config.1.ReplenishStartTime
#...                                                   flexoran-5gnr pm-manager pm-mgmt pm-mgmt-instance 0 ReplenishBeginTime
#...                                                   2001-01-01T00:00:00-00:00
#...                                                   2023-01-01T00:00:00-00:00
Value_Change_PerfMgmt_Config_1_URL                     Device.FAP.PerfMgmt.Config.1.URL
...                                                    flexoran-5gnr pm-manager pm-mgmt pm-mgmt-instance 0 URL
...                                                    http://172.21.6.185:8083/pmService/upload/uploadPostPmfile
...                                                    http://172.21.6.215:8083/pmService/upload/uploadPostPmfiles
Value_Change_PerfMgmt_Config_1_Username                Device.FAP.PerfMgmt.Config.1.Username
...                                                    flexoran-5gnr pm-manager pm-mgmt pm-mgmt-instance 0 Username
...                                                    omc1
...                                                    omc
Value_Change_SCMgmt_Config_1_CUPort                    Device.FAP.SCMgmt.Config.1.CUPort
...                                                    flexoran-5gnr sc-manager BaseParams CUPort
...                                                    20033
...                                                    20032
Value_Change_SCMgmt_Config_1_DUPort                    Device.FAP.SCMgmt.Config.1.DUPort
...                                                    flexoran-5gnr sc-manager BaseParams DUPort
...                                                    20032
...                                                    20033
Value_Change_SCMgmt_Config_1_MaxUEs                    Device.FAP.SCMgmt.Config.1.MaxUEs
...                                                    flexoran-5gnr sc-manager BaseParams MaxUEs
...                                                    99
...                                                    101
Value_Change_SCMgmt_Config_1_P2PNEMode                 Device.FAP.SCMgmt.Config.1.P2PNEMode
...                                                    flexoran-5gnr sc-manager BaseParams P2PNEMode
...                                                    Triggered
...                                                    BothReport
#Value_Change_SCMgmt_Config_1_SCDatePeriod              Device.FAP.SCMgmt.Config.1.SCDatePeriod
#...                                                    flexoran-5gnr sc-manager BaseParams SCDatePeriod
#...                                                    2020/12/21-2020/12/22
#...                                                    2020/12/22-2020/12/23
Value_Change_SCMgmt_Config_1_SCEnable                  Device.FAP.SCMgmt.Config.1.SCEnable
...                                                    flexoran-5gnr sc-manager BaseParams SCEnable
...                                                    true
...                                                    false
Value_Change_SCMgmt_Config_1_SCIPAddress               Device.FAP.SCMgmt.Config.1.SCIPAddress
...                                                    flexoran-5gnr sc-manager BaseParams SCIPAddress
...                                                    172.21.16.96
...                                                    172.21.16.95
Value_Change_SCMgmt_Config_1_SCLoginID                 Device.FAP.SCMgmt.Config.1.SCLoginID
...                                                    flexoran-5gnr sc-manager BaseParams SCGID
...                                                    200075500002
...                                                    200075500001
Value_Change_SCMgmt_Config_1_SCMgrIP                   Device.FAP.SCMgmt.Config.1.SCMgrIP
...                                                    flexoran-5gnr sc-manager BaseParams SCMgrIP
...                                                    127.1.1.0
...                                                    127.0.0.1
Value_Change_SCMgmt_Config_1_SCNCGIList                Device.FAP.SCMgmt.Config.1.SCNCGIList
...                                                    flexoran-5gnr sc-manager BaseParams SCNCGIList
...                                                    1
...                                                    0
Value_Change_SCMgmt_Config_1_SCPassword                Device.FAP.SCMgmt.Config.1.SCPassword
...                                                    flexoran-5gnr sc-manager BaseParams SCPassword
...                                                    123456
...                                                    123abc
Value_Change_SCMgmt_Config_1_SCPort                    Device.FAP.SCMgmt.Config.1.SCPort
...                                                    flexoran-5gnr sc-manager BaseParams SCPort
...                                                    10011
...                                                    10010
#Value_Change_SCMgmt_Config_1_SCSamplingBeginTime       Device.FAP.SCMgmt.Config.1.SCSamplingBeginTime
#...                                                    flexoran-5gnr sc-manager BaseParams SCSamplingBeginTime
#...
#Value_Change_SCMgmt_Config_1_SCSamplingEndTime         Device.FAP.SCMgmt.Config.1.SCSamplingEndTime
#...                                                    flexoran-5gnr sc-manager BaseParams SCSamplingEndTime
#...                                                   2001-01-01T00:00:00-00:00
#...                                                   2023-01-01T00:00:00-00:00
Value_Change_SCMgmt_Config_1_SCSamplingTimeType        Device.FAP.SCMgmt.Config.1.SCSamplingTimeType
...                                                    flexoran-5gnr sc-manager BaseParams SCSamplingTimeType
...                                                    BothSupport
...                                                    Periodic
Value_Change_SCMgmt_Config_1_SCTimePeriod1              Device.FAP.SCMgmt.Config.1.SCTimePeriod1
...                                                    flexoran-5gnr sc-manager BaseParams SCTimePeriod1
...                                                     09:00:00-10:20:00;
...                                                     10:00:00-11:20:00
Value_Change_SCMgmt_Config_1_SCTimePeriod2              Device.FAP.SCMgmt.Config.1.SCTimePeriod2
...                                                    flexoran-5gnr sc-manager BaseParams SCTimePeriod2
...                                                     09:00:00-10:20:00;
...                                                     10:00:00-11:20:00
Value_Change_SCMgmt_Config_1_SCTimePeriod3              Device.FAP.SCMgmt.Config.1.SCTimePeriod3
...                                                    flexoran-5gnr sc-manager BaseParams SCTimePeriod3
...                                                     09:00:00-10:20:00;
...                                                     10:00:00-11:20:00
Value_Change_SCMgmt_Config_1_SCTimePeriod4              Device.FAP.SCMgmt.Config.1.SCTimePeriod4
...                                                    flexoran-5gnr sc-manager BaseParams SCTimePeriod4
...                                                     09:00:00-10:20:00;
...                                                     10:00:00-11:20:00
Value_Change_SCMgmt_Config_1_SCTimePeriod5              Device.FAP.SCMgmt.Config.1.SCTimePeriod5
...                                                    flexoran-5gnr sc-manager BaseParams SCTimePeriod5
...                                                     09:00:00-10:20:00;
...                                                     10:00:00-11:20:00
Value_Change_SCMgmt_Config_1_SamplePeriod              Device.FAP.SCMgmt.Config.1.SamplePeriod
...                                                     flexoran-5gnr sc-manager BaseParams SamplePeriod
...                                                     10
...                                                     5120
Value_Change_SCMgmt_Config_1_UuAllEnable                Device.FAP.SCMgmt.Config.1.UuAllEnable
...                                                     flexoran-5gnr sc-manager BaseParams UuAllEnable
...                                                     true
...                                                     false
Value_Change_SCMgmt_Config_1_UuCounterCheckEnable        Device.FAP.SCMgmt.Config.1.UuCounterCheckEnable
...                                                      flexoran-5gnr sc-manager UuInterface UuCounterCheckEnable
...                                                     true
...                                                     false
Value_Change_SCMgmt_Config_1_UuCounterCheckResponseEnable      Device.FAP.SCMgmt.Config.1.UuCounterCheckResponseEnable
...                                                            flexoran-5gnr sc-manager UuInterface UuCounterCheckResponseEnable
...                                                     true
...                                                     false
Value_Change_SCMgmt_Config_1_UuDLInformationTransferEnable     Device.FAP.SCMgmt.Config.1.UuDLInformationTransferEnable
...                                                            flexoran-5gnr sc-manager UuInterface UuDLInformationTransferEnable
...                                                     true
...                                                     false
Value_Change_SCMgmt_Config_1_UuEnable                   Device.FAP.SCMgmt.Config.1.UuEnable
...                                                     flexoran-5gnr sc-manager BaseParams UuEnable
...                                                     true
...                                                     false
Value_Change_SCMgmt_Config_1_UuExtendAllEnable    Device.FAP.SCMgmt.Config.1.UuExtendAllEnable
...                                                flexoran-5gnr sc-manager BaseParams UuExtendAllEnable
...                                                true
...                                                false
Value_Change_SCMgmt_Config_1_UuExtendCQIEnable   Device.FAP.SCMgmt.Config.1.UuExtendCQIEnable
...                                               flexoran-5gnr sc-manager UuExtendInterface UuExtendCQIEnable
...                                                true
...                                                false
Value_Change_SCMgmt_Config_1_UuExtendDtchPrbAssnUlEnable     Device.FAP.SCMgmt.Config.1.UuExtendDtchPrbAssnUlEnable
...                                                          flexoran-5gnr sc-manager UuExtendInterface UuExtendDtchPrbAssnUlEnable
...                                                          false
...                                                          true
Value_Change_SCMgmt_Config_1_UuExtendDtchPrbTotDlEnable       Device.FAP.SCMgmt.Config.1.UuExtendDtchPrbTotDlEnable
...                                                            flexoran-5gnr sc-manager UuExtendInterface UuExtendDtchPrbTotDlEnable
...                                                            false
...                                                             true
Value_Change_SCMgmt_Config_1_UuExtendDtchPrbTotUlEnable   Device.FAP.SCMgmt.Config.1.UuExtendDtchPrbTotUlEnable
...                                                        flexoran-5gnr sc-manager UuExtendInterface UuExtendDtchPrbTotUlEnable
...                                                        false
...                                                        true
Value_Change_SCMgmt_Config_1_UuExtendEnable                Device.FAP.SCMgmt.Config.1.UuExtendEnable
...                                                         flexoran-5gnr sc-manager BaseParams UuExtendEnable
...                                                         false
...                                                         true
Value_Change_SCMgmt_Config_1_UuExtendgNBReceivedInterfereEnable   Device.FAP.SCMgmt.Config.1.UuExtendgNBReceivedInterfereEnable
...                                                                flexoran-5gnr sc-manager UuExtendInterface UuExtendgNBReceivedInterfereEnable
...                                                                 false
...                                                                  true
Value_Change_SCMgmt_Config_1_UuExtendPHREnable   Device.FAP.SCMgmt.Config.1.UuExtendPHREnable
...                                               flexoran-5gnr sc-manager UuExtendInterface UuExtendPHREnable
...                                               false
...                                               true
Value_Change_SCMgmt_Config_1_UuExtendTAEnable   Device.FAP.SCMgmt.Config.1.UuExtendTAEnable
...                                              flexoran-5gnr sc-manager UuExtendInterface UuExtendTAEnable
...                                                                 false
...                                                                  true
Value_Change_SCMgmt_Config_1_UuExtendULSINREnable     Device.FAP.SCMgmt.Config.1.UuExtendULSINREnable
...                                                    flexoran-5gnr sc-manager UuExtendInterface UuExtendULSINREnable
...                                                                 false
...                                                                  true
Value_Change_SCMgmt_Config_1_UuLocationMeasurementIndicationEnable   Device.FAP.SCMgmt.Config.1.UuLocationMeasurementIndicationEnable
...                                                                   flexoran-5gnr sc-manager UuInterface UuLocationMeasurementIndicationEnable
...                                                                 false
...                                                                  true
Value_Change_SCMgmt_Config_1_UuMeasurementReportEnable   Device.FAP.SCMgmt.Config.1.UuMeasurementReportEnable
...                                                       flexoran-5gnr sc-manager UuInterface UuMeasurementReportEnable
...                                                                 false
...                                                                  true
Value_Change_SCMgmt_Config_1_UuMobilityFromNRCommandEnable   Device.FAP.SCMgmt.Config.1.UuMobilityFromNRCommandEnable
...                                                           flexoran-5gnr sc-manager UuInterface UuMobilityFromNRCommandEnable
...                                                                 false
...                                                                  true
Value_Change_SCMgmt_Config_1_UuRRCReconfigurationCompleteEnable   Device.FAP.SCMgmt.Config.1.UuRRCReconfigurationCompleteEnable
...                                                                flexoran-5gnr sc-manager UuInterface UuRRCReconfigurationCompleteEnable
...                                                                 false
...                                                                  true
Value_Change_SCMgmt_Config_1_UuRRCReconfigurationEnable   Device.FAP.SCMgmt.Config.1.UuRRCReconfigurationEnable
...                                                        flexoran-5gnr sc-manager UuInterface UuRRCReconfigurationEnable
...                                                                 false
...                                                                  true
Value_Change_SCMgmt_Config_1_UuRRCReestablishmentCompleteEnable1   Device.FAP.SCMgmt.Config.1.UuRRCReestablishmentCompleteEnable
...                                                                flexoran-5gnr sc-manager UuInterface UuRRCReestablishmentCompleteEnable
...                                                                 false
...                                                                  true
Value_Change_SCMgmt_Config_1_UuRRCReestablishmentEnable1       Device.FAP.SCMgmt.Config.1.UuRRCReestablishmentEnable
...                                                            flexoran-5gnr sc-manager UuInterface UuRRCReestablishmentEnable
...                                                                 false
...                                                                  true
Value_Change_SCMgmt_Config_1_UuRRCReestablishmentRequestEnable1   Device.FAP.SCMgmt.Config.1.UuRRCReestablishmentRequestEnable
...                                                               flexoran-5gnr sc-manager UuInterface UuRRCReestablishmentRequestEnable
...                                                                 false
...                                                                  true
Value_Change_SCMgmt_Config_1_UuRRCRejectEnable1   Device.FAP.SCMgmt.Config.1.UuRRCRejectEnable
...                                               flexoran-5gnr sc-manager UuInterface UuRRCRejectEnable
...                                                                 false
...                                                                  true
Value_Change_SCMgmt_Config_1_UuRRCReleaseEnable1   Device.FAP.SCMgmt.Config.1.UuRRCReleaseEnable
...                                                flexoran-5gnr sc-manager UuInterface UuRRCReleaseEnable
...                                                                 false
...                                                                  true
Value_Change_SCMgmt_Config_1_UuRRCResumeCompleteEnable1   Device.FAP.SCMgmt.Config.1.UuRRCResumeCompleteEnable
...                                                       flexoran-5gnr sc-manager UuInterface UuRRCResumeCompleteEnable
...                                                                 false
...                                                                  true
Value_Change_SCMgmt_Config_1_UuRRCResumeEnable1   Device.FAP.SCMgmt.Config.1.UuRRCResumeEnable
...                                               flexoran-5gnr sc-manager UuInterface UuRRCResumeEnable
...                                                                 false
...                                                                  true
Value_Change_SCMgmt_Config_1_UuRRCResumeRequestEnable1      Device.FAP.SCMgmt.Config.1.UuRRCResumeRequestEnable
...                                                         flexoran-5gnr sc-manager UuInterface UuRRCResumeRequestEnable
...                                                                 false
...                                                                  true
Value_Change_SCMgmt_Config_1_UuRRCSetupCompleteEnable1   Device.FAP.SCMgmt.Config.1.UuRRCSetupCompleteEnable
...                                                      flexoran-5gnr sc-manager UuInterface UuRRCSetupCompleteEnable
...                                                                 false
...                                                                  true
Value_Change_SCMgmt_Config_1_UuRRCSetupEnable1   Device.FAP.SCMgmt.Config.1.UuRRCSetupEnable
...                                              flexoran-5gnr sc-manager UuInterface UuRRCSetupEnable
...                                                                 false
...                                                                  true
Value_Change_SCMgmt_Config_1_UuRRCSetupRequestEnable1   Device.FAP.SCMgmt.Config.1.UuRRCSetupRequestEnable
...                                                     flexoran-5gnr sc-manager UuInterface UuRRCSetupRequestEnable
...                                                                 false
...                                                                  true
Value_Change_SCMgmt_Config_1_UuSCGFailureInformationNREnable1   Device.FAP.SCMgmt.Config.1.UuSCGFailureInformationNREnable
...                                                             flexoran-5gnr sc-manager UuInterface UuSCGFailureInformationNREnable
...                                                                 false
...                                                                  true
Value_Change_SCMgmt_Config_1_UuSecurityModeCommandEnable1   Device.FAP.SCMgmt.Config.1.UuSecurityModeCommandEnable
...                                                         flexoran-5gnr sc-manager UuInterface UuSecurityModeCommandEnable
...                                                                 false
...                                                                  true
Value_Change_SCMgmt_Config_1_UuSecurityModeCompleteEnable1   Device.FAP.SCMgmt.Config.1.UuSecurityModeCompleteEnable
...                                                          flexoran-5gnr sc-manager UuInterface UuSecurityModeCompleteEnable
...                                                                 false
...                                                                  true
Value_Change_SCMgmt_Config_1_UuSecurityModeFailureEnable1        Device.FAP.SCMgmt.Config.1.UuSecurityModeFailureEnable
...                                                              flexoran-5gnr sc-manager UuInterface UuSecurityModeFailureEnable
...                                                                 false
...                                                                  true
Value_Change_SCMgmt_Config_1_UuUEAssistanceInformationEnable1    Device.FAP.SCMgmt.Config.1.UuUEAssistanceInformationEnable
...                                                              flexoran-5gnr sc-manager UuInterface UuUEAssistanceInformationEnable
...                                                                 false
...                                                                  true
Value_Change_SCMgmt_Config_1_UuUECapabilityEnquiryEnable1     Device.FAP.SCMgmt.Config.1.UuUECapabilityEnquiryEnable
...                                                           flexoran-5gnr sc-manager UuInterface UuUECapabilityEnquiryEnable
...                                                                 false
...                                                                  true
Value_Change_SCMgmt_Config_1_UuUECapabilityInformationEnable         Device.FAP.SCMgmt.Config.1.UuUECapabilityInformationEnable
...                                                                   flexoran-5gnr sc-manager UuInterface UuUECapabilityInformationEnable
...                                                                 false
...                                                                  true
Value_Change_SCMgmt_Config_1_UuULInformationTransferEnable     Device.FAP.SCMgmt.Config.1.UuULInformationTransferEnable
...                                                             flexoran-5gnr sc-manager UuInterface UuULInformationTransferEnable
...                                                                 false
...                                                                  true
Value_Change_SCMgmt_Config_1_X2AllEnable1   Device.FAP.SCMgmt.Config.1.X2AllEnable
...                                         flexoran-5gnr sc-manager BaseParams X2AllEnable
...                                                                 false
...                                                                  true
Value_Change_SCMgmt_Config_1_X2Enable1     Device.FAP.SCMgmt.Config.1.X2Enable
...                                        flexoran-5gnr sc-manager BaseParams X2Enable
...                                                                 false
...                                                                  true
Value_Change_SCMgmt_Config_1_X2EN-DCCELLACTIVATIONFAILUREEnable1     Device.FAP.SCMgmt.Config.1.X2EN-DCCELLACTIVATIONFAILUREEnable
...                                                                  flexoran-5gnr sc-manager X2Interface X2EN-DCCELLACTIVATIONFAILUREEnable
...                                                                 false
...                                                                  true
Value_Change_SCMgmt_Config_1_X2EN-DCCELLACTIVATIONREQUESTEnable1   Device.FAP.SCMgmt.Config.1.X2EN-DCCELLACTIVATIONREQUESTEnable
...                                                                flexoran-5gnr sc-manager X2Interface X2EN-DCCELLACTIVATIONREQUESTEnable
...                                                                 false
...                                                                  true
Value_Change_SCMgmt_Config_1_X2EN-DCCELLACTIVATIONRESPONSEEnable1       Device.FAP.SCMgmt.Config.1.X2EN-DCCELLACTIVATIONRESPONSEEnable
...                                                                     flexoran-5gnr sc-manager X2Interface X2EN-DCCELLACTIVATIONRESPONSEEnable
...                                                                     false
...                                                                     true
Value_Change_SCMgmt_Config_1_X2EN-DCCONFIGURATIONUPDATEACKNOWLEDGEEnable1      Device.FAP.SCMgmt.Config.1.X2EN-DCCONFIGURATIONUPDATEACKNOWLEDGEEnable
...                                                                            flexoran-5gnr sc-manager X2Interface X2EN-DCCONFIGURATIONUPDATEACKNOWLEDGEEnable
...                                                                             false
...                                                                             true
Value_Change_SCMgmt_Config_1_X2EN-DCCONFIGURATIONUPDATEEnable1      Device.FAP.SCMgmt.Config.1.X2EN-DCCONFIGURATIONUPDATEEnable
...                                                                 flexoran-5gnr sc-manager X2Interface X2EN-DCCONFIGURATIONUPDATEEnable
...                                                                 false
...                                                                  true
#Value_Change_SCMgmt_Config_1_X2EN-DCCONFIGURATIONUPDATEFAILUREEnable1           Device.FAP.SCMgmt.Config.1.X2EN-DCCONFIGURATIONUPDATEFAILUREEnabl
#...                                                                             flexoran-5gnr sc-manager X2Interface X2EN-DCCONFIGURATIONUPDATEFAILUREEnable
#...                                                                 false
#...                                                                  true
Value_Change_SCMgmt_Config_1_X2EN-DCX2SETUPFAILUREEnable1      Device.FAP.SCMgmt.Config.1.X2EN-DCX2SETUPFAILUREEnable
...                                                            flexoran-5gnr sc-manager X2Interface X2EN-DCX2SETUPFAILUREEnable
...                                                                 false
...                                                                  true
Value_Change_SCMgmt_Config_1_X2EN-DCX2SETUPREQUESTEnable1      Device.FAP.SCMgmt.Config.1.X2EN-DCX2SETUPREQUESTEnable
...                                                            flexoran-5gnr sc-manager X2Interface X2EN-DCX2SETUPREQUESTEnable
...                                                                 false
...                                                                  true
Value_Change_SCMgmt_Config_1_X2EN-DCX2SETUPRESPONSEEnable1        Device.FAP.SCMgmt.Config.1.X2EN-DCX2SETUPRESPONSEEnable
...                                                               flexoran-5gnr sc-manager X2Interface X2EN-DCX2SETUPRESPONSEEnable
...                                                                 false
...                                                                  true
Value_Change_SCMgmt_Config_1_X2E-UTRA-NRCELLRESOURCECOORDINATIONREQUESTEnable1         Device.FAP.SCMgmt.Config.1.X2E-UTRA-NRCELLRESOURCECOORDINATIONREQUESTEnable
...                                                                                    flexoran-5gnr sc-manager X2Interface X2E-UTRA-NRCELLRESOURCECOORDINATIONREQUESTEnable
...                                                                                      false
...                                                                                      true
Value_Change_SCMgmt_Config_1_X2E-UTRA-NRCELLRESOURCECOORDINATIONRESPONSEEnable1            Device.FAP.SCMgmt.Config.1.X2E-UTRA-NRCELLRESOURCECOORDINATIONRESPONSEEnable
...                                                                                        flexoran-5gnr sc-manager X2Interface X2E-UTRA-NRCELLRESOURCECOORDINATIONRESPONSEEnable
...                                                                 false
...                                                                  true
Value_Change_SCMgmt_Config_1_X2PARTIALRESETCONFIRMEnable1           Device.FAP.SCMgmt.Config.1.X2PARTIALRESETCONFIRMEnable
...                                                                 flexoran-5gnr sc-manager X2Interface X2PARTIALRESETCONFIRMEnable
...                                                                 false
...                                                                  true
Value_Change_SCMgmt_Config_1_X2PARTIALRESETREQUIREDEnable1           Device.FAP.SCMgmt.Config.1.X2PARTIALRESETREQUIREDEnable
...                                                                  flexoran-5gnr sc-manager X2Interface X2PARTIALRESETREQUIREDEnable
...                                                                 false
...                                                                  true
Value_Change_SCMgmt_Config_1_X2RRCTRANSFEREnable1            Device.FAP.SCMgmt.Config.1.X2RRCTRANSFEREnable
...                                                          flexoran-5gnr sc-manager X2Interface X2RRCTRANSFEREnable
...                                                                 false
...                                                                  true
Value_Change_SCMgmt_Config_1_X2SECONDARYRATDATAUSAGEREPORTEnable1      Device.FAP.SCMgmt.Config.1.X2SECONDARYRATDATAUSAGEREPORTEnable
...                                                                    flexoran-5gnr sc-manager X2Interface X2SECONDARYRATDATAUSAGEREPORTEnable
...                                                                 false
...                                                                  true
Value_Change_SCMgmt_Config_1_X2SGNBACTIVITYNOTIFICATIONEnable1          Device.FAP.SCMgmt.Config.1.X2SGNBACTIVITYNOTIFICATIONEnable
...                                                                     flexoran-5gnr sc-manager X2Interface X2SGNBACTIVITYNOTIFICATIONEnable
...                                                                 false
...                                                                  true
Value_Change_SCMgmt_Config_1_X2SGNBADDITIONREQUESTACKNOWLEDGEEnable1     Device.FAP.SCMgmt.Config.1.X2SGNBADDITIONREQUESTACKNOWLEDGEEnable
...                                                                      flexoran-5gnr sc-manager X2Interface X2SGNBADDITIONREQUESTACKNOWLEDGEEnable
...                                                                 false
...                                                                  true
Value_Change_SCMgmt_Config_1_X2SGNBADDITIONREQUESTEnable1        Device.FAP.SCMgmt.Config.1.X2SGNBADDITIONREQUESTEnable
...                                                              flexoran-5gnr sc-manager X2Interface X2SGNBADDITIONREQUESTEnable
...                                                                 false
...                                                                  true
Value_Change_SCMgmt_Config_1_X2SGNBADDITIONREQUESTREJECTEnable1     Device.FAP.SCMgmt.Config.1.X2SGNBADDITIONREQUESTREJECTEnable
...                                                                 flexoran-5gnr sc-manager X2Interface X2SGNBADDITIONREQUESTREJECTEnable
...                                                                 false
...                                                                  true
Value_Change_SCMgmt_Config_1_X2SGNBCHANGECONFIRMEnable1            Device.FAP.SCMgmt.Config.1.X2SGNBCHANGECONFIRMEnable
...                                                                flexoran-5gnr sc-manager X2Interface X2SGNBCHANGECONFIRMEnable
...                                                                 false
...                                                                  true
Value_Change_SCMgmt_Config_1_X2SGNBCHANGEREFUSEEnable1           Device.FAP.SCMgmt.Config.1.X2SGNBCHANGEREFUSEEnable
...                                                              flexoran-5gnr sc-manager X2Interface X2SGNBCHANGEREFUSEEnable
...                                                                 false
...                                                                  true
Value_Change_SCMgmt_Config_1_X2SGNBCHANGEREQUIREDEnable1          Device.FAP.SCMgmt.Config.1.X2SGNBCHANGEREQUIREDEnable
...                                                               flexoran-5gnr sc-manager X2Interface X2SGNBCHANGEREQUIREDEnable
...                                                                 false
...                                                                  true
Value_Change_SCMgmt_Config_1_X2SGNBCOUNTERCHECKREQUESTEnable1        Device.FAP.SCMgmt.Config.1.X2SGNBCOUNTERCHECKREQUESTEnable
...                                                                  flexoran-5gnr sc-manager X2Interface X2SGNBCOUNTERCHECKREQUESTEnable
...                                                                 false
...                                                                  true
Value_Change_SCMgmt_Config_1_X2SGNBMODIFICATIONCONFIRMEnable1         Device.FAP.SCMgmt.Config.1.X2SGNBMODIFICATIONCONFIRMEnable
...                                                                   flexoran-5gnr sc-manager X2Interface X2SGNBMODIFICATIONCONFIRMEnable
...                                                                 false
...                                                                  true
Value_Change_SCMgmt_Config_1_X2SGNBMODIFICATIONREFUSEEnable1             Device.FAP.SCMgmt.Config.1.X2SGNBMODIFICATIONREFUSEEnable
...                                                                      flexoran-5gnr sc-manager X2Interface X2SGNBMODIFICATIONREFUSEEnable
...                                                                 false
...                                                                  true
Value_Change_SCMgmt_Config_1_X2SGNBMODIFICATIONREQUESTACKNOWLEDGEEnable1      Device.FAP.SCMgmt.Config.1.X2SGNBMODIFICATIONREQUESTACKNOWLEDGEEnable
...                                                                           flexoran-5gnr sc-manager X2Interface X2SGNBMODIFICATIONREQUESTACKNOWLEDGEEnable
...                                                                 false
...                                                                  true
Value_Change_SCMgmt_Config_1_X2SGNBMODIFICATIONREQUESTEnable1       Device.FAP.SCMgmt.Config.1.X2SGNBMODIFICATIONREQUESTEnable
...                                                                 flexoran-5gnr sc-manager X2Interface X2SGNBMODIFICATIONREQUESTEnable
...                                                                 false
...                                                                  true
Value_Change_SCMgmt_Config_1_X2SGNBMODIFICATIONREQUESTREJECTEnable1         Device.FAP.SCMgmt.Config.1.X2SGNBMODIFICATIONREQUESTREJECTEnable
...                                                                         flexoran-5gnr sc-manager X2Interface X2SGNBMODIFICATIONREQUESTREJECTEnable
...                                                                 false
...                                                                  true
Value_Change_SCMgmt_Config_1_X2SGNBMODIFICATIONREQUIREDEnable1          Device.FAP.SCMgmt.Config.1.X2SGNBMODIFICATIONREQUIREDEnable
...                                                                     flexoran-5gnr sc-manager X2Interface X2SGNBMODIFICATIONREQUIREDEnable
...                                                                 false
...                                                                  true
Value_Change_SCMgmt_Config_1_X2SGNBRECONFIGURATIONCOMPLETEEnable1      Device.FAP.SCMgmt.Config.1.X2SGNBRECONFIGURATIONCOMPLETEEnable
...                                                                    flexoran-5gnr sc-manager X2Interface X2SGNBRECONFIGURATIONCOMPLETEEnable
...                                                                 false
...                                                                  true
Value_Change_SCMgmt_Config_1_X2SGNBRELEASECONFIRMEnable1         Device.FAP.SCMgmt.Config.1.X2SGNBRELEASECONFIRMEnable
...                                                              flexoran-5gnr sc-manager X2Interface X2SGNBRELEASECONFIRMEnable
...                                                                 false
...                                                                  true
Value_Change_SCMgmt_Config_1_X2SGNBRELEASEREQUESTACKNOWLEDGEEnable1        Device.FAP.SCMgmt.Config.1.X2SGNBRELEASEREQUESTACKNOWLEDGEEnable
...                                                                        flexoran-5gnr sc-manager X2Interface X2SGNBRELEASEREQUESTACKNOWLEDGEEnable
...                                                                 false
...                                                                  true
Value_Change_SCMgmt_Config_1_X2SGNBRELEASEREQUESTEnable1             Device.FAP.SCMgmt.Config.1.X2SGNBRELEASEREQUESTEnable
...                                                                  flexoran-5gnr sc-manager X2Interface X2SGNBRELEASEREQUESTEnable
...                                                                 false
...                                                                  true
Value_Change_SCMgmt_Config_1_X2SGNBRELEASEREQUESTREJECTEnable1      Device.FAP.SCMgmt.Config.1.X2SGNBRELEASEREQUESTREJECTEnable
...                                                                 flexoran-5gnr sc-manager X2Interface X2SGNBRELEASEREQUESTREJECTEnable
...                                                                 false
...                                                                  true
Value_Change_SCMgmt_Config_1_X2SGNBRELEASEREQUIREDEnable1        Device.FAP.SCMgmt.Config.1.X2SGNBRELEASEREQUIREDEnable
...                                                              flexoran-5gnr sc-manager X2Interface X2SGNBRELEASEREQUIREDEnable
...                                                                 false
...                                                                  true
Value_Change_SCMgmt_Config_1_XnACTIVITYNOTIFICATIONEnable1          Device.FAP.SCMgmt.Config.1.XnACTIVITYNOTIFICATIONEnable
...                                                                 flexoran-5gnr sc-manager XnInterface XnACTIVITYNOTIFICATIONEnable
...                                                                 false
...                                                                  true
Value_Change_SCMgmt_Config_1_XnAllEnable1         Device.FAP.SCMgmt.Config.1.XnAllEnable
...                                               flexoran-5gnr sc-manager BaseParams XnAllEnable
...                                                                 false
...                                                                  true
Value_Change_SCMgmt_Config_1_XnCELLACTIVATIONFAILUREEnable1             Device.FAP.SCMgmt.Config.1.XnCELLACTIVATIONFAILUREEnable
...                                                                      flexoran-5gnr sc-manager XnInterface XnCELLACTIVATIONFAILUREEnable
...                                                                 false
...                                                                  true
Value_Change_SCMgmt_Config_1_XnCELLACTIVATIONREQUESTEnable1      Device.FAP.SCMgmt.Config.1.XnCELLACTIVATIONREQUESTEnable
...                                                               flexoran-5gnr sc-manager XnInterface XnCELLACTIVATIONREQUESTEnable
...                                                                 false
...                                                                  true
Value_Change_SCMgmt_Config_1_XnCELLACTIVATIONRESPONSEEnable1      Device.FAP.SCMgmt.Config.1.XnCELLACTIVATIONRESPONSEEnable
...                                                               flexoran-5gnr sc-manager XnInterface XnCELLACTIVATIONRESPONSEEnable
...                                                                 false
...                                                                  true
Value_Change_SCMgmt_Config_1_XnDATAFORWARDINGADDRESSINDICATIONEnable1   Device.FAP.SCMgmt.Config.1.XnDATAFORWARDINGADDRESSINDICATIONEnable
...                                                                  flexoran-5gnr sc-manager XnInterface XnDATAFORWARDINGADDRESSINDICATIONEnable
...                                                                 false
...                                                                  true
Value_Change_SCMgmt_Config_1_XnEnable1   Device.FAP.SCMgmt.Config.1.XnEnable
...                                                               flexoran-5gnr sc-manager BaseParams XnEnable
...                                                                 false
...                                                                  true
Value_Change_SCMgmt_Config_1_XnERRORINDICATIONEnable1     Device.FAP.SCMgmt.Config.1.XnERRORINDICATIONEnable
...                                                       flexoran-5gnr sc-manager XnInterface XnERRORINDICATIONEnable
...                                                                 false
...                                                                  true
Value_Change_SCMgmt_Config_1_XnETRIEVEUECONTEXTREQUESTEnable1       Device.FAP.SCMgmt.Config.1.XnETRIEVEUECONTEXTREQUESTEnable
...                                                                 flexoran-5gnr sc-manager XnInterface XnETRIEVEUECONTEXTREQUESTEnable
...                                                                 false
...                                                                  true
Value_Change_SCMgmt_Config_1_XnE-UTRA-NRCELLRESOURCECOORDINATIONREQUESTEnable1        Device.FAP.SCMgmt.Config.1.XnE-UTRA-NRCELLRESOURCECOORDINATIONREQUESTEnable
...                                                                                   flexoran-5gnr sc-manager XnInterface XnE-UTRA-NRCELLRESOURCECOORDINATIONREQUESTEnable
...                                                                 false
...                                                                  true
Value_Change_SCMgmt_Config_1_XnE-UTRA-NRCELLRESOURCECOORDINATIONRESPONSEEnable1          Device.FAP.SCMgmt.Config.1.XnE-UTRA-NRCELLRESOURCECOORDINATIONRESPONSEEnable
...                                                                                      flexoran-5gnr sc-manager XnInterface XnE-UTRA-NRCELLRESOURCECOORDINATIONRESPONSEEnable
...                                                                 false
...                                                                  true
Value_Change_SCMgmt_Config_1_XnHANDOVERCANCELEnable1        Device.FAP.SCMgmt.Config.1.XnHANDOVERCANCELEnable
...                                                         flexoran-5gnr sc-manager XnInterface XnHANDOVERCANCELEnable
...                                                                 false
...                                                                  true
Value_Change_SCMgmt_Config_1_XnHANDOVERPREPARATIONFAILUREEnable1         Device.FAP.SCMgmt.Config.1.XnHANDOVERPREPARATIONFAILUREEnable
...                                                                      flexoran-5gnr sc-manager XnInterface XnHANDOVERPREPARATIONFAILUREEnable
...                                                                 false
...                                                                  true
Value_Change_SCMgmt_Config_1_XnHANDOVERREQUESTACKNOWLEDGEEnable1     Device.FAP.SCMgmt.Config.1.XnHANDOVERREQUESTACKNOWLEDGEEnable
...                                                                  flexoran-5gnr sc-manager XnInterface XnHANDOVERREQUESTACKNOWLEDGEEnable
...                                                                 false
...                                                                  true
Value_Change_SCMgmt_Config_1_XnHANDOVERREQUESTEnable1     Device.FAP.SCMgmt.Config.1.XnHANDOVERREQUESTEnable
...                                                        flexoran-5gnr sc-manager XnInterface XnHANDOVERREQUESTEnable
...                                                                 false
...                                                                  true
Value_Change_SCMgmt_Config_1_XnNG-RANNODECONFIGURATIONUPDATEACKNOWLEDGEEnable1      Device.FAP.SCMgmt.Config.1.XnNG-RANNODECONFIGURATIONUPDATEACKNOWLEDGEEnable
...                                                                                  flexoran-5gnr sc-manager XnInterface XnNG-RANNODECONFIGURATIONUPDATEACKNOWLEDGEEnable
...                                                                 false
...                                                                  true
Value_Change_SCMgmt_Config_1_XnNG-RANNODECONFIGURATIONUPDATEEnable1     Device.FAP.SCMgmt.Config.1.XnNG-RANNODECONFIGURATIONUPDATEEnable
...                                                                     flexoran-5gnr sc-manager XnInterface XnNG-RANNODECONFIGURATIONUPDATEEnable
...                                                                 false
...                                                                  true
Value_Change_SCMgmt_Config_1_XnNG-RANNODECONFIGURATIONUPDATEFAILUREEnable1    Device.FAP.SCMgmt.Config.1.XnNG-RANNODECONFIGURATIONUPDATEFAILUREEnable
...                                                                          flexoran-5gnr sc-manager XnInterface XnNG-RANNODECONFIGURATIONUPDATEFAILUREEnable
...                                                                 false
...                                                                  true
Value_Change_SCMgmt_Config_1_XnNOTIFICATIONCONTROLINDICATIONEnable1     Device.FAP.SCMgmt.Config.1.XnNOTIFICATIONCONTROLINDICATIONEnable
...                                                                      flexoran-5gnr sc-manager XnInterface XnNOTIFICATIONCONTROLINDICATIONEnable
...                                                                 false
...                                                                  true
Value_Change_SCMgmt_Config_1_XnRANPAGINGEnable1     Device.FAP.SCMgmt.Config.1.XnRANPAGINGEnable
...                                                 flexoran-5gnr sc-manager XnInterface XnRANPAGINGEnable
...                                                                 false
...                                                                  true
Value_Change_SCMgmt_Config_1_XnRESETREQUESTEnable1     Device.FAP.SCMgmt.Config.1.XnRESETREQUESTEnable
...                                                    flexoran-5gnr sc-manager XnInterface XnRESETREQUESTEnable
...                                                                 false
...                                                                  true
Value_Change_SCMgmt_Config_1_XnRESETRESPONSEEnable1     Device.FAP.SCMgmt.Config.1.XnRESETRESPONSEEnable
...                                                       flexoran-5gnr sc-manager XnInterface XnRESETRESPONSEEnable
...                                                                 false
...                                                                  true
Value_Change_SCMgmt_Config_1_XnRETRIEVEUECONTEXTFAILUREEnable1     Device.FAP.SCMgmt.Config.1.XnRETRIEVEUECONTEXTFAILUREEnable
...                                                                flexoran-5gnr sc-manager XnInterface XnRETRIEVEUECONTEXTFAILUREEnable
...                                                                 false
...                                                                  true
Value_Change_SCMgmt_Config_1_XnRETRIEVEUECONTEXTREQUESTEnable1     Device.FAP.SCMgmt.Config.1.XnRETRIEVEUECONTEXTREQUESTEnable
...                                                                flexoran-5gnr sc-manager XnInterface XnRETRIEVEUECONTEXTREQUESTEnable
...                                                                 false
...                                                                  true
Value_Change_SCMgmt_Config_1_XnRETRIEVEUECONTEXTRESPONSEEnable1     Device.FAP.SCMgmt.Config.1.XnRETRIEVEUECONTEXTRESPONSEEnable
...                                                                 flexoran-5gnr sc-manager XnInterface XnRETRIEVEUECONTEXTRESPONSEEnable
...                                                                 false
...                                                                  true
Value_Change_SCMgmt_Config_1_XnRRCTRANSFEREnable1     Device.FAP.SCMgmt.Config.1.XnRRCTRANSFEREnable
...                                                   flexoran-5gnr sc-manager XnInterface XnRRCTRANSFEREnable
...                                                                 false
...                                                                  true
Value_Change_SCMgmt_Config_1_XnSENBRECONFIGURATIONCOMPLETEEnable1     Device.FAP.SCMgmt.Config.1.XnSENBRECONFIGURATIONCOMPLETEEnable
...                                                                   flexoran-5gnr sc-manager XnInterface XnSENBRECONFIGURATIONCOMPLETEEnable
...                                                                 false
...                                                                  true
Value_Change_SCMgmt_Config_1_XnS-NODEADDITIONREQUESTACKNOWLEDGEEnable1    Device.FAP.SCMgmt.Config.1.XnS-NODEADDITIONREQUESTACKNOWLEDGEEnable
...                                                                       flexoran-5gnr sc-manager XnInterface XnS-NODEADDITIONREQUESTACKNOWLEDGEEnable
...                                                                 false
...                                                                  true
Value_Change_SCMgmt_Config_1_XnS-NODEADDITIONREQUESTEnable1    Device.FAP.SCMgmt.Config.1.XnS-NODEADDITIONREQUESTEnable
...                                                            flexoran-5gnr sc-manager XnInterface XnS-NODEADDITIONREQUESTEnable
...                                                                 false
...                                                                  true
Value_Change_SCMgmt_Config_1_XnS-NODEADDITIONREQUESTREJECTEnable1    Device.FAP.SCMgmt.Config.1.XnS-NODEADDITIONREQUESTREJECTEnable
...                                                                  flexoran-5gnr sc-manager XnInterface XnS-NODEADDITIONREQUESTREJECTEnable
...                                                                 false
...                                                                  true
Value_Change_SCMgmt_Config_1_XnS-NODECHANGECONFIRMEnable1    Device.FAP.SCMgmt.Config.1.XnS-NODECHANGECONFIRMEnable
...                                                          flexoran-5gnr sc-manager XnInterface XnS-NODECHANGECONFIRMEnable
...                                                                 false
...                                                                  true
Value_Change_SCMgmt_Config_1_XnS-NODECHANGEREFUSEEnable1      Device.FAP.SCMgmt.Config.1.XnS-NODECHANGEREFUSEEnable
...                                                           flexoran-5gnr sc-manager XnInterface XnS-NODECHANGEREFUSEEnable
...                                                                 false
...                                                                  true
Value_Change_SCMgmt_Config_1_XnS-NODECHANGEREQUIREDEnable1     Device.FAP.SCMgmt.Config.1.XnS-NODECHANGEREQUIREDEnable
...                                                            flexoran-5gnr sc-manager XnInterface XnS-NODECHANGEREQUIREDEnable
...                                                                 false
...                                                                  true
Value_Change_SCMgmt_Config_1_XnS-NODECOUNTERCHECKREQUESTEnable1     Device.FAP.SCMgmt.Config.1.XnS-NODECOUNTERCHECKREQUESTEnable
...                                                                 flexoran-5gnr sc-manager XnInterface XnS-NODECOUNTERCHECKREQUESTEnable
...                                                                 false
...                                                                  true
Value_Change_SCMgmt_Config_1_XnS-NODEMODIFICATIONCONFIRMEnable1     Device.FAP.SCMgmt.Config.1.XnS-NODEMODIFICATIONCONFIRMEnable
...                                                                 flexoran-5gnr sc-manager XnInterface XnS-NODEMODIFICATIONCONFIRMEnable
...                                                                 false
...                                                                  true
Value_Change_SCMgmt_Config_1_XnS-NODEMODIFICATIONREFUSEEnable1      Device.FAP.SCMgmt.Config.1.XnS-NODEMODIFICATIONREFUSEEnable
...                                                                 flexoran-5gnr sc-manager XnInterface XnS-NODEMODIFICATIONREFUSEEnable
...                                                                 false
...                                                                  true
Value_Change_SCMgmt_Config_1_XnS-NODEMODIFICATIONREQUESTACKNOWLEDGEEnable1    Device.FAP.SCMgmt.Config.1.XnS-NODEMODIFICATIONREQUESTACKNOWLEDGEEnable
...                                                                           flexoran-5gnr sc-manager XnInterface XnS-NODEMODIFICATIONREQUESTACKNOWLEDGEEnable
...                                                                 false
...                                                                  true
Value_Change_SCMgmt_Config_1_XnS-NODEMODIFICATIONREQUESTEnable1    Device.FAP.SCMgmt.Config.1.XnS-NODEMODIFICATIONREQUESTEnable
...                                                                flexoran-5gnr sc-manager XnInterface XnS-NODEMODIFICATIONREQUESTEnable
...                                                                 false
...                                                                  true
Value_Change_SCMgmt_Config_1_XnS-NODEMODIFICATIONREQUESTREJECTEnable1    Device.FAP.SCMgmt.Config.1.XnS-NODEMODIFICATIONREQUESTREJECTEnable
...                                                                       flexoran-5gnr sc-manager XnInterface XnS-NODEMODIFICATIONREQUESTREJECTEnable
...                                                                 false
...                                                                  true
Value_Change_SCMgmt_Config_1_XnS-NODEMODIFICATIONREQUIREDEnable1      Device.FAP.SCMgmt.Config.1.XnS-NODEMODIFICATIONREQUIREDEnable
...                                                                   flexoran-5gnr sc-manager XnInterface XnS-NODEMODIFICATIONREQUIREDEnable
...                                                                 false
...                                                                  true
Value_Change_SCMgmt_Config_1_XnS-NODERELEASECONFIRMEnable1      Device.FAP.SCMgmt.Config.1.XnS-NODERELEASECONFIRMEnable
...                                                             flexoran-5gnr sc-manager XnInterface XnS-NODERELEASECONFIRMEnable
...                                                                 false
...                                                                  true
Value_Change_SCMgmt_Config_1_XnS-NODERELEASEREJECTEnable1       Device.FAP.SCMgmt.Config.1.XnS-NODERELEASEREJECTEnable
...                                                             flexoran-5gnr sc-manager XnInterface XnS-NODERELEASEREJECTEnable
...                                                                 false
...                                                                  true
Value_Change_SCMgmt_Config_1_XnS-NODERELEASEREQUESTACKNOWLEDGEEnable1     Device.FAP.SCMgmt.Config.1.XnS-NODERELEASEREQUESTACKNOWLEDGEEnable
...                                                                       flexoran-5gnr sc-manager XnInterface XnS-NODERELEASEREQUESTACKNOWLEDGEEnable
...                                                                 false
...                                                                  true
Value_Change_SCMgmt_Config_1_XnS-NODERELEASEREQUESTEnable1     Device.FAP.SCMgmt.Config.1.XnS-NODERELEASEREQUESTEnable
...                                                            flexoran-5gnr sc-manager XnInterface XnS-NODERELEASEREQUESTEnable
...                                                                 false
...                                                                  true
Value_Change_SCMgmt_Config_1_XnS-NODERELEASEREQUIREDEnable1     Device.FAP.SCMgmt.Config.1.XnS-NODERELEASEREQUIREDEnable
...                                                             flexoran-5gnr sc-manager XnInterface XnS-NODERELEASEREQUIREDEnable
...                                                                 false
...                                                                  true
Value_Change_SCMgmt_Config_1_XnSNSTATUSTRANSFEREnable1     Device.FAP.SCMgmt.Config.1.XnSNSTATUSTRANSFEREnable
...                                                        flexoran-5gnr sc-manager XnInterface XnSNSTATUSTRANSFEREnable
...                                                                 false
...                                                                  true
Value_Change_SCMgmt_Config_1_XnUADDRESSINDICATIONEnable1      Device.FAP.SCMgmt.Config.1.XnUADDRESSINDICATIONEnable
...                                                            flexoran-5gnr sc-manager XnInterface XnUADDRESSINDICATIONEnable
...                                                                 false
...                                                                  true
Value_Change_SCMgmt_Config_1_XnUEContextReleaseEnable1      Device.FAP.SCMgmt.Config.1.XnUEContextReleaseEnable
...                                                          flexoran-5gnr sc-manager XnInterface XnUEContextReleaseEnable
...                                                                 false
...                                                                  true
Value_Change_SCMgmt_Config_1_XnXNREMOVALFAILUREEnable1     Device.FAP.SCMgmt.Config.1.XnXNREMOVALFAILUREEnable
...                                                         flexoran-5gnr sc-manager XnInterface XnXNREMOVALFAILUREEnable
...                                                                 false
...                                                                  true
Value_Change_SCMgmt_Config_1_XnXNREMOVALREQUESTEnable1     Device.FAP.SCMgmt.Config.1.XnXNREMOVALREQUESTEnable
...                                                        flexoran-5gnr sc-manager XnInterface XnXNREMOVALREQUESTEnable
...                                                                 false
...                                                                  true
Value_Change_SCMgmt_Config_1_XnXNREMOVALRESPONSEEnable1      Device.FAP.SCMgmt.Config.1.XnXNREMOVALRESPONSEEnable
...                                                          flexoran-5gnr sc-manager XnInterface XnXNREMOVALRESPONSEEnable
...                                                                 false
...                                                                  true
Value_Change_SCMgmt_Config_1_XnXNSETUPFAILUREEnable1      Device.FAP.SCMgmt.Config.1.XnXNSETUPFAILUREEnable
...                                                       flexoran-5gnr sc-manager XnInterface XnXNSETUPFAILUREEnable
...                                                                 false
...                                                                  true
Value_Change_SCMgmt_Config_1_XnXNSETUPREQUESTEnable1      Device.FAP.SCMgmt.Config.1.XnXNSETUPREQUESTEnable
...                                                        flexoran-5gnr sc-manager XnInterface XnXNSETUPREQUESTEnable
...                                                                 false
...                                                                  true
Value_Change_SCMgmt_Config_1_XnXNSETUPRESPONSEEnable1     Device.FAP.SCMgmt.Config.1.XnXNSETUPRESPONSEEnable
...                                                        flexoran-5gnr sc-manager XnInterface XnXNSETUPRESPONSEEnable
...                                                                 false
...                                                                  true
