*** Settings ***
Documentation
...  Case name: Query Name -> FaultMgmt: NextLevel
...  Author: chuj@certusnet.com.cn
...  *How To execute test case:*
...  - cd d:/robot5g
...  debug the logical OK or Not
...  robot -t test_tl_info --dryrun --variable CONFIGURATION:testsuite.config.bj_10 -b log -d d:/results testsuite/Beijing/OMC
...  Run the case command:
...  robot -t test_tl_info --variable CONFIGURATION:testsuite.config.bj_10 -b log -L TRACE -d d:/results testsuite/Beijing/OMC
...  robot -t test_tl_info -L TRACE --variable CONFIGURATION:testsuite.config.bj_10 -d d:/results testsuite/Beijing/OMC
...  robot -i OMC -L TRACE --variable CONFIGURATION:testsuite.config.bj_10 -d d:/results testsuite/Beijing/OMC/Query_Name

Resource          ./case_keyword.robot

Force Tags          BJ    OMC    FaultMgmt    nextLevel

Suite Setup         Run keywords     Suite Setup
...                 AND              suite_setup_add
Test Setup          Run Keywords     TestCase Setup
Test Teardown       Run keywords     TestCase Teardown
Suite Teardown      Run keywords     Suite Teardown
...                 AND              OMC Close Browser

Test Template        OMC_Query_NextLevel


*** Variables ***
${wireshark_name}       wireshark_omc
${wireshark_filter}     "http and xml"

*** Test Cases ***
#OMC_Query_DeviceInfo_3GPPSpecVersion
#    Start Wireshark
#    Query Value        Device.DeviceInfo.3GPPSpecVersion
#    Stop Wireshark
# # FaultMgmt
#Query_Name_FaultMgmt                                                   Device.FaultMgmt                                        1
Query_Name_FaultMgmt                                                   Device.FaultMgmt.                                       11
Query_Name_FaultMgmt_CurrentAlarmNumberOfEntries                       Device.FaultMgmt.CurrentAlarmNumberOfEntries            1
Query_Name_FaultMgmt_ExpeditedEventNumberOfEntries                     Device.FaultMgmt.ExpeditedEventNumberOfEntries          1
Query_Name_FaultMgmt_HistoryEventNumberOfEntries                       Device.FaultMgmt.HistoryEventNumberOfEntries            1
Query_Name_FaultMgmt_MaxCurrentAlarmEntries                            Device.FaultMgmt.MaxCurrentAlarmEntries                 1
Query_Name_FaultMgmt_QueuedEvent                                       Device.FaultMgmt.QueuedEvent.                           1
Query_Name_FaultMgmt_QueuedEventNumberOfEntries                        Device.FaultMgmt.QueuedEventNumberOfEntries             1
Query_Name_FaultMgmt_SupportedAlarmNumberOfEntries                     Device.FaultMgmt.SupportedAlarmNumberOfEntries          1

# CurrentAlarm  这个序号是跳变的。
#Query_Name_FaultMgmn_CurrentAlarm                                      Device.FaultMgmt.CurrentAlarm                            1
Query_Name_FaultMgmn_CurrentAlarm1                                     Device.FaultMgmt.CurrentAlarm.                           1
#Query_Name_FaultMgmn_CurrentAlarm_3_AdditionalInformation              Device.FaultMgmt.CurrentAlarm.3.AdditionalInformation    1
#Query_Name_FaultMgmn_CurrentAlarm_3_AdditionalText                     Device.FaultMgmt.CurrentAlarm.3.AdditionalText           1
#Query_Name_FaultMgmn_CurrentAlarm_3_AlarmChangedTime                   Device.FaultMgmt.CurrentAlarm.3.AlarmChangedTime         1
#Query_Name_FaultMgmn_CurrentAlarm_3_AlarmIdentifier                    Device.FaultMgmt.CurrentAlarm.3.AlarmIdentifier          1
#Query_Name_FaultMgmn_CurrentAlarm_3_AlarmRaisedTime                    Device.FaultMgmt.CurrentAlarm.3.AlarmRaisedTime          1
#Query_Name_FaultMgmn_CurrentAlarm_3_EventTime                          Device.FaultMgmt.CurrentAlarm.3.EventTime                1
#Query_Name_FaultMgmn_CurrentAlarm_3_EventType                          Device.FaultMgmt.CurrentAlarm.3.EventType                1
#Query_Name_FaultMgmn_CurrentAlarm_3_FaultLocation                      Device.FaultMgmt.CurrentAlarm.3.FaultLocation            1
#Query_Name_FaultMgmn_CurrentAlarm_3_ManagedObjectInstance              Device.FaultMgmt.CurrentAlarm.3.ManagedObjectInstance    1
#Query_Name_FaultMgmn_CurrentAlarm_3_OUI                                Device.FaultMgmt.CurrentAlarm.3.OUI                      1
#Query_Name_FaultMgmn_CurrentAlarm_3_PerceivedSeverity                  Device.FaultMgmt.CurrentAlarm.3.PerceivedSeverity        1
#Query_Name_FaultMgmn_CurrentAlarm_3_ProbableCause                      Device.FaultMgmt.CurrentAlarm.3.ProbableCause            1
#Query_Name_FaultMgmn_CurrentAlarm_3_SerialNumber                       Device.FaultMgmt.CurrentAlarm.3.SerialNumber             1
#Query_Name_FaultMgmn_CurrentAlarm_3_SpecificProblem                    Device.FaultMgmt.CurrentAlarm.3.SpecificProblem          1

# ExpeditedEvent 这个序号是跳变的。
#Query_Name_FaultMgmn_ExpeditedEvent                                    Device.FaultMgmt.ExpeditedEvent                            1
Query_Name_FaultMgmn_ExpeditedEvent1                                   Device.FaultMgmt.ExpeditedEvent.                           1
#Query_Name_FaultMgmn_ExpeditedEvent_3_AdditionalInformation            Device.FaultMgmt.ExpeditedEvent.3.AdditionalInformation    1
#Query_Name_FaultMgmn_ExpeditedEvent_3_AdditionalText                   Device.FaultMgmt.ExpeditedEvent.3.AdditionalText           1
#Query_Name_FaultMgmn_ExpeditedEvent_3_AlarmIdentifier                  Device.FaultMgmt.ExpeditedEvent.3.AlarmIdentifier          1
#Query_Name_FaultMgmn_ExpeditedEvent_3_EventTime                        Device.FaultMgmt.ExpeditedEvent.3.EventTime                1
#Query_Name_FaultMgmn_ExpeditedEvent_3_EventType                        Device.FaultMgmt.ExpeditedEvent.3.EventType                1
#Query_Name_FaultMgmn_ExpeditedEvent_3_FaultLocation                    Device.FaultMgmt.ExpeditedEvent.3.FaultLocation            1
#Query_Name_FaultMgmn_ExpeditedEvent_3_ManagedObjectInstance            Device.FaultMgmt.ExpeditedEvent.3.ManagedObjectInstance    1
#Query_Name_FaultMgmn_ExpeditedEvent_3_NotificationType                 Device.FaultMgmt.ExpeditedEvent.3.NotificationType         1
#Query_Name_FaultMgmn_ExpeditedEvent_3_OUI                              Device.FaultMgmt.ExpeditedEvent.3.OUI                      1
#Query_Name_FaultMgmn_ExpeditedEvent_3_PerceivedSeverity                Device.FaultMgmt.ExpeditedEvent.3.PerceivedSeverity        1
#Query_Name_FaultMgmn_ExpeditedEvent_3_ProbableCause                    Device.FaultMgmt.ExpeditedEvent.3.ProbableCause            1
#Query_Name_FaultMgmn_ExpeditedEvent_3_SerialNumber                     Device.FaultMgmt.ExpeditedEvent.3.SerialNumber             1
#Query_Name_FaultMgmn_ExpeditedEvent_3_SpecificProblem                  Device.FaultMgmt.ExpeditedEvent.3.SpecificProblem          1
#HistoryEvent
#Query_Name_FaultMgmn_HistoryEvent_1                                    Device.FaultMgmt.HistoryEvent.1                            1
Query_Name_FaultMgmn_HistoryEvent_11                                   Device.FaultMgmt.HistoryEvent.1.                           11
Query_Name_FaultMgmn_HistoryEvent_1_AdditionalInformation              Device.FaultMgmt.HistoryEvent.1.AdditionalInformation      1
Query_Name_FaultMgmn_HistoryEvent_1_AdditionalText                     Device.FaultMgmt.HistoryEvent.1.AdditionalText             1
Query_Name_FaultMgmn_HistoryEvent_1_AlarmIdentifier                    Device.FaultMgmt.HistoryEvent.1.AlarmIdentifier            1
Query_Name_FaultMgmn_HistoryEvent_1_EventTime                          Device.FaultMgmt.HistoryEvent.1.EventTime                  1
Query_Name_FaultMgmn_HistoryEvent_1_EventType                          Device.FaultMgmt.HistoryEvent.1.EventType                  1
Query_Name_FaultMgmn_HistoryEvent_1_FaultLocation                      Device.FaultMgmt.HistoryEvent.1.FaultLocation              1
Query_Name_FaultMgmn_HistoryEvent_1_ManagedObjectInstance              Device.FaultMgmt.HistoryEvent.1.ManagedObjectInstance      1
Query_Name_FaultMgmn_HistoryEvent_1_NotificationType                   Device.FaultMgmt.HistoryEvent.1.NotificationType           1
#Query_Name_FaultMgmn_HistoryEvent_1_OUI                                Device.FaultMgmt.HistoryEvent.1.OUI                        1
Query_Name_FaultMgmn_HistoryEvent_1_PerceivedSeverity                  Device.FaultMgmt.HistoryEvent.1.PerceivedSeverity          1
Query_Name_FaultMgmn_HistoryEvent_1_ProbableCause                      Device.FaultMgmt.HistoryEvent.1.ProbableCause              1
#Query_Name_FaultMgmn_HistoryEvent_1_SerialNumber                       Device.FaultMgmt.HistoryEvent.1.SerialNumber               1
Query_Name_FaultMgmn_HistoryEvent_1_SpecificProblem                    Device.FaultMgmt.HistoryEvent.1.SpecificProblem            1

#Query_Name_FaultMgmn_HistoryEvent_2                                    Device.FaultMgmt.HistoryEvent.2                            1
#Query_Name_FaultMgmn_HistoryEvent_21                                   Device.FaultMgmt.HistoryEvent.2.                           11
#Query_Name_FaultMgmn_HistoryEvent_2_AdditionalInformation              Device.FaultMgmt.HistoryEvent.2.AdditionalInformation      1
#Query_Name_FaultMgmn_HistoryEvent_2_AdditionalText                     Device.FaultMgmt.HistoryEvent.2.AdditionalText             1
#Query_Name_FaultMgmn_HistoryEvent_2_AlarmIdentifier                    Device.FaultMgmt.HistoryEvent.2.AlarmIdentifier            1
#Query_Name_FaultMgmn_HistoryEvent_2_EventTime                          Device.FaultMgmt.HistoryEvent.2.EventTime                  1
#Query_Name_FaultMgmn_HistoryEvent_2_EventType                          Device.FaultMgmt.HistoryEvent.2.EventType                  1
#Query_Name_FaultMgmn_HistoryEvent_2_FaultLocation                      Device.FaultMgmt.HistoryEvent.2.FaultLocation              1
#Query_Name_FaultMgmn_HistoryEvent_2_ManagedObjectInstance              Device.FaultMgmt.HistoryEvent.2.ManagedObjectInstance      1
#Query_Name_FaultMgmn_HistoryEvent_2_NotificationType                   Device.FaultMgmt.HistoryEvent.2.NotificationType           1
##Query_Name_FaultMgmn_HistoryEvent_2_OUI                                Device.FaultMgmt.HistoryEvent.2.OUI                        1
#Query_Name_FaultMgmn_HistoryEvent_2_PerceivedSeverity                  Device.FaultMgmt.HistoryEvent.2.PerceivedSeverity          1
#Query_Name_FaultMgmn_HistoryEvent_2_ProbableCause                      Device.FaultMgmt.HistoryEvent.2.ProbableCause              1
##Query_Name_FaultMgmn_HistoryEvent_2_SerialNumber                       Device.FaultMgmt.HistoryEvent.2.SerialNumber               1
#Query_Name_FaultMgmn_HistoryEvent_2_SpecificProblem                    Device.FaultMgmt.HistoryEvent.2.SpecificProblem            1
#
##Query_Name_FaultMgmn_HistoryEvent_3                                    Device.FaultMgmt.HistoryEvent.3                            1
#Query_Name_FaultMgmn_HistoryEvent_31                                   Device.FaultMgmt.HistoryEvent.3.                           11
#Query_Name_FaultMgmn_HistoryEvent_3_AdditionalInformation              Device.FaultMgmt.HistoryEvent.3.AdditionalInformation      1
#Query_Name_FaultMgmn_HistoryEvent_3_AdditionalText                     Device.FaultMgmt.HistoryEvent.3.AdditionalText             1
#Query_Name_FaultMgmn_HistoryEvent_3_AlarmIdentifier                    Device.FaultMgmt.HistoryEvent.3.AlarmIdentifier            1
#Query_Name_FaultMgmn_HistoryEvent_3_EventTime                          Device.FaultMgmt.HistoryEvent.3.EventTime                  1
#Query_Name_FaultMgmn_HistoryEvent_3_EventType                          Device.FaultMgmt.HistoryEvent.3.EventType                  1
#Query_Name_FaultMgmn_HistoryEvent_3_FaultLocation                      Device.FaultMgmt.HistoryEvent.3.FaultLocation              1
#Query_Name_FaultMgmn_HistoryEvent_3_ManagedObjectInstance              Device.FaultMgmt.HistoryEvent.3.ManagedObjectInstance      1
#Query_Name_FaultMgmn_HistoryEvent_3_NotificationType                   Device.FaultMgmt.HistoryEvent.3.NotificationType           1
##Query_Name_FaultMgmn_HistoryEvent_3_OUI                                Device.FaultMgmt.HistoryEvent.3.OUI                        1
#Query_Name_FaultMgmn_HistoryEvent_3_PerceivedSeverity                  Device.FaultMgmt.HistoryEvent.3.PerceivedSeverity          1
#Query_Name_FaultMgmn_HistoryEvent_3_ProbableCause                      Device.FaultMgmt.HistoryEvent.3.ProbableCause              1
##Query_Name_FaultMgmn_HistoryEvent_3_SerialNumber                       Device.FaultMgmt.HistoryEvent.3.SerialNumber               1
#Query_Name_FaultMgmn_HistoryEvent_3_SpecificProblem                    Device.FaultMgmt.HistoryEvent.3.SpecificProblem            1

#Query_Name_FaultMgmn_SupportedAlarm_1                                  Device.FaultMgmt.SupportedAlarm.1                          1
Query_Name_FaultMgmn_SupportedAlarm_11                                 Device.FaultMgmt.SupportedAlarm.1.                         5
Query_Name_FaultMgmn_SupportedAlarm_1_EventType                        Device.FaultMgmt.SupportedAlarm.1.EventType                1
Query_Name_FaultMgmn_SupportedAlarm_1_PerceivedSeverity                Device.FaultMgmt.SupportedAlarm.1.PerceivedSeverity        1
Query_Name_FaultMgmn_SupportedAlarm_1_ProbableCause                    Device.FaultMgmt.SupportedAlarm.1.ProbableCause            1
Query_Name_FaultMgmn_SupportedAlarm_1_ReportingMechanism               Device.FaultMgmt.SupportedAlarm.1.ReportingMechanism       1
Query_Name_FaultMgmn_SupportedAlarm_1_SpecificProblem                  Device.FaultMgmt.SupportedAlarm.1.SpecificProblem          1

Query_Name_FaultMgmn_SupportedAlarm_2_EventType                        Device.FaultMgmt.SupportedAlarm.2.EventType                1
Query_Name_FaultMgmn_SupportedAlarm_2_PerceivedSeverity                Device.FaultMgmt.SupportedAlarm.2.PerceivedSeverity        1
Query_Name_FaultMgmn_SupportedAlarm_2_ProbableCause                    Device.FaultMgmt.SupportedAlarm.2.ProbableCause            1
Query_Name_FaultMgmn_SupportedAlarm_2_ReportingMechanism               Device.FaultMgmt.SupportedAlarm.2.ReportingMechanism       1
Query_Name_FaultMgmn_SupportedAlarm_2_SpecificProblem                  Device.FaultMgmt.SupportedAlarm.2.SpecificProblem          1

Query_Name_FaultMgmn_SupportedAlarm_3_EventType                        Device.FaultMgmt.SupportedAlarm.3.EventType                1
Query_Name_FaultMgmn_SupportedAlarm_3_PerceivedSeverity                Device.FaultMgmt.SupportedAlarm.3.PerceivedSeverity        1
Query_Name_FaultMgmn_SupportedAlarm_3_ProbableCause                    Device.FaultMgmt.SupportedAlarm.3.ProbableCause            1
Query_Name_FaultMgmn_SupportedAlarm_3_ReportingMechanism               Device.FaultMgmt.SupportedAlarm.3.ReportingMechanism       1
Query_Name_FaultMgmn_SupportedAlarm_3_SpecificProblem                  Device.FaultMgmt.SupportedAlarm.3.SpecificProblem          1
