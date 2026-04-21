*** Settings ***
Documentation
...  Case name: Query attribute -> FaltMgmt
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

Force Tags          BJ    OMC    FaultMgmt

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
# # FaultMgmt
Query_Attr_FaultMgmt                                                   Device.FaultMgmt.                             500    # 997
Query_Attr_FaultMgmt_CurrentAlarmNumberOfEntries                       Device.FaultMgmt.CurrentAlarmNumberOfEntries
Query_Attr_FaultMgmt_ExpeditedEventNumberOfEntries                     Device.FaultMgmt.ExpeditedEventNumberOfEntries
Query_Attr_FaultMgmt_HistoryEventNumberOfEntries                       Device.FaultMgmt.HistoryEventNumberOfEntries
Query_Attr_FaultMgmt_MaxCurrentAlarmEntries                            Device.FaultMgmt.MaxCurrentAlarmEntries
#Query_Attr_FaultMgmt_QueuedEvent                                       Device.FaultMgmt.QueuedEvent
Query_Attr_FaultMgmt_QueuedEventNumberOfEntries                        Device.FaultMgmt.QueuedEventNumberOfEntries
Query_Attr_FaultMgmt_SupportedAlarmNumberOfEntries                     Device.FaultMgmt.SupportedAlarmNumberOfEntries

# CurrentAlarm  错误分支number随时变化
Query_Attr_FaultMgmn_CurrentAlarm                                      Device.FaultMgmt.CurrentAlarm.                 1
#Query_Attr_FaultMgmn_CurrentAlarm_1_AdditionalInformation              Device.FaultMgmt.CurrentAlarm.1.AdditionalInformation
#Query_Attr_FaultMgmn_CurrentAlarm_1_AdditionalText                     Device.FaultMgmt.CurrentAlarm.1.AdditionalText
#Query_Attr_FaultMgmn_CurrentAlarm_1_AlarmChangedTime                   Device.FaultMgmt.CurrentAlarm.1.AlarmChangedTime
#Query_Attr_FaultMgmn_CurrentAlarm_1_AlarmIdentifier                    Device.FaultMgmt.CurrentAlarm.1.AlarmIdentifier
#Query_Attr_FaultMgmn_CurrentAlarm_1_AlarmRaisedTime                    Device.FaultMgmt.CurrentAlarm.1.AlarmRaisedTime
#Query_Attr_FaultMgmn_CurrentAlarm_1_EventTime                          Device.FaultMgmt.CurrentAlarm.1.EventTime
#Query_Attr_FaultMgmn_CurrentAlarm_1_EventType                          Device.FaultMgmt.CurrentAlarm.1.EventType
#Query_Attr_FaultMgmn_CurrentAlarm_1_FaultLocation                      Device.FaultMgmt.CurrentAlarm.1.FaultLocation
#Query_Attr_FaultMgmn_CurrentAlarm_1_ManagedObjectInstance              Device.FaultMgmt.CurrentAlarm.1.ManagedObjectInstance
#Query_Attr_FaultMgmn_CurrentAlarm_1_OUI                                Device.FaultMgmt.CurrentAlarm.1.OUI
#Query_Attr_FaultMgmn_CurrentAlarm_1_PerceivedSeverity                  Device.FaultMgmt.CurrentAlarm.1.PerceivedSeverity
#Query_Attr_FaultMgmn_CurrentAlarm_1_ProbableCause                      Device.FaultMgmt.CurrentAlarm.1.ProbableCause
#Query_Attr_FaultMgmn_CurrentAlarm_1_SerialNumber                       Device.FaultMgmt.CurrentAlarm.1.SerialNumber
#Query_Attr_FaultMgmn_CurrentAlarm_1_SpecificProblem                    Device.FaultMgmt.CurrentAlarm.1.SpecificProblem

# ExpeditedEvent 错误分支number随时变化
Query_Attr_FaultMgmn_ExpeditedEvent                                    Device.FaultMgmt.ExpeditedEvent.
#Query_Attr_FaultMgmn_ExpeditedEvent_1_AdditionalInformation            Device.FaultMgmt.ExpeditedEvent.1.AdditionalInformation
#Query_Attr_FaultMgmn_ExpeditedEvent_1_AdditionalText                   Device.FaultMgmt.ExpeditedEvent.1.AdditionalText
#Query_Attr_FaultMgmn_ExpeditedEvent_1_AlarmIdentifier                  Device.FaultMgmt.ExpeditedEvent.1.AlarmIdentifier
#Query_Attr_FaultMgmn_ExpeditedEvent_1_EventTime                        Device.FaultMgmt.ExpeditedEvent.1.EventTime
#Query_Attr_FaultMgmn_ExpeditedEvent_1_EventType                        Device.FaultMgmt.ExpeditedEvent.1.EventType
#Query_Attr_FaultMgmn_ExpeditedEvent_1_FaultLocation                    Device.FaultMgmt.ExpeditedEvent.1.FaultLocation
#Query_Attr_FaultMgmn_ExpeditedEvent_1_ManagedObjectInstance            Device.FaultMgmt.ExpeditedEvent.1.ManagedObjectInstance
#Query_Attr_FaultMgmn_ExpeditedEvent_1_NotificationType                 Device.FaultMgmt.ExpeditedEvent.1.NotificationType
#Query_Attr_FaultMgmn_ExpeditedEvent_1_OUI                              Device.FaultMgmt.ExpeditedEvent.1.OUI
#Query_Attr_FaultMgmn_ExpeditedEvent_1_PerceivedSeverity                Device.FaultMgmt.ExpeditedEvent.1.PerceivedSeverity
#Query_Attr_FaultMgmn_ExpeditedEvent_1_ProbableCause                    Device.FaultMgmt.ExpeditedEvent.1.ProbableCause
#Query_Attr_FaultMgmn_ExpeditedEvent_1_SerialNumber                     Device.FaultMgmt.ExpeditedEvent.1.SerialNumber
#Query_Attr_FaultMgmn_ExpeditedEvent_1_SpecificProblem                  Device.FaultMgmt.ExpeditedEvent.1.SpecificProblem

Query_Attr_FaultMgmn_HistoryEvent_1                                    Device.FaultMgmt.HistoryEvent.1.               10
Query_Attr_FaultMgmn_HistoryEvent_1_AdditionalInformation              Device.FaultMgmt.HistoryEvent.1.AdditionalInformation
Query_Attr_FaultMgmn_HistoryEvent_1_AdditionalText                     Device.FaultMgmt.HistoryEvent.1.AdditionalText
Query_Attr_FaultMgmn_HistoryEvent_1_AlarmIdentifier                    Device.FaultMgmt.HistoryEvent.1.AlarmIdentifier
Query_Attr_FaultMgmn_HistoryEvent_1_EventTime                          Device.FaultMgmt.HistoryEvent.1.EventTime
Query_Attr_FaultMgmn_HistoryEvent_1_EventType                          Device.FaultMgmt.HistoryEvent.1.EventType
Query_Attr_FaultMgmn_HistoryEvent_1_FaultLocation                      Device.FaultMgmt.HistoryEvent.1.FaultLocation
Query_Attr_FaultMgmn_HistoryEvent_1_ManagedObjectInstance              Device.FaultMgmt.HistoryEvent.1.ManagedObjectInstance
Query_Attr_FaultMgmn_HistoryEvent_1_NotificationType                   Device.FaultMgmt.HistoryEvent.1.NotificationType
#Query_Attr_FaultMgmn_HistoryEvent_1_OUI                                Device.FaultMgmt.HistoryEvent.1.OUI
Query_Attr_FaultMgmn_HistoryEvent_1_PerceivedSeverity                  Device.FaultMgmt.HistoryEvent.1.PerceivedSeverity
Query_Attr_FaultMgmn_HistoryEvent_1_ProbableCause                      Device.FaultMgmt.HistoryEvent.1.ProbableCause
#Query_Attr_FaultMgmn_HistoryEvent_1_SerialNumber                       Device.FaultMgmt.HistoryEvent.1.SerialNumber
Query_Attr_FaultMgmn_HistoryEvent_1_SpecificProblem                    Device.FaultMgmt.HistoryEvent.1.SpecificProblem

#Query_Attr_FaultMgmn_HistoryEvent_2                                    Device.FaultMgmt.HistoryEvent.2.               10
#Query_Attr_FaultMgmn_HistoryEvent_2_AdditionalInformation              Device.FaultMgmt.HistoryEvent.2.AdditionalInformation
#Query_Attr_FaultMgmn_HistoryEvent_2_AdditionalText                     Device.FaultMgmt.HistoryEvent.2.AdditionalText
#Query_Attr_FaultMgmn_HistoryEvent_2_AlarmIdentifier                    Device.FaultMgmt.HistoryEvent.2.AlarmIdentifier
#Query_Attr_FaultMgmn_HistoryEvent_2_EventTime                          Device.FaultMgmt.HistoryEvent.2.EventTime
#Query_Attr_FaultMgmn_HistoryEvent_2_EventType                          Device.FaultMgmt.HistoryEvent.2.EventType
#Query_Attr_FaultMgmn_HistoryEvent_2_FaultLocation                      Device.FaultMgmt.HistoryEvent.2.FaultLocation
#Query_Attr_FaultMgmn_HistoryEvent_2_ManagedObjectInstance              Device.FaultMgmt.HistoryEvent.2.ManagedObjectInstance
#Query_Attr_FaultMgmn_HistoryEvent_2_NotificationType                   Device.FaultMgmt.HistoryEvent.2.NotificationType
##Query_Attr_FaultMgmn_HistoryEvent_2_OUI                                Device.FaultMgmt.HistoryEvent.2.OUI
#Query_Attr_FaultMgmn_HistoryEvent_2_PerceivedSeverity                  Device.FaultMgmt.HistoryEvent.2.PerceivedSeverity
#Query_Attr_FaultMgmn_HistoryEvent_2_ProbableCause                      Device.FaultMgmt.HistoryEvent.2.ProbableCause
##Query_Attr_FaultMgmn_HistoryEvent_2_SerialNumber                       Device.FaultMgmt.HistoryEvent.2.SerialNumber
#Query_Attr_FaultMgmn_HistoryEvent_2_SpecificProblem                    Device.FaultMgmt.HistoryEvent.2.SpecificProblem
#
#
#Query_Attr_FaultMgmn_HistoryEvent_3                                    Device.FaultMgmt.HistoryEvent.3.               10
#Query_Attr_FaultMgmn_HistoryEvent_3_AdditionalInformation              Device.FaultMgmt.HistoryEvent.3.AdditionalInformation
#Query_Attr_FaultMgmn_HistoryEvent_3_AdditionalText                     Device.FaultMgmt.HistoryEvent.3.AdditionalText
#Query_Attr_FaultMgmn_HistoryEvent_3_AlarmIdentifier                    Device.FaultMgmt.HistoryEvent.3.AlarmIdentifier
#Query_Attr_FaultMgmn_HistoryEvent_3_EventTime                          Device.FaultMgmt.HistoryEvent.3.EventTime
#Query_Attr_FaultMgmn_HistoryEvent_3_EventType                          Device.FaultMgmt.HistoryEvent.3.EventType
#Query_Attr_FaultMgmn_HistoryEvent_3_FaultLocation                      Device.FaultMgmt.HistoryEvent.3.FaultLocation
#Query_Attr_FaultMgmn_HistoryEvent_3_ManagedObjectInstance              Device.FaultMgmt.HistoryEvent.3.ManagedObjectInstance
#Query_Attr_FaultMgmn_HistoryEvent_3_NotificationType                   Device.FaultMgmt.HistoryEvent.3.NotificationType
##Query_Attr_FaultMgmn_HistoryEvent_3_OUI                                Device.FaultMgmt.HistoryEvent.3.OUI
#Query_Attr_FaultMgmn_HistoryEvent_3_PerceivedSeverity                  Device.FaultMgmt.HistoryEvent.3.PerceivedSeverity
#Query_Attr_FaultMgmn_HistoryEvent_3_ProbableCause                      Device.FaultMgmt.HistoryEvent.3.ProbableCause
##Query_Attr_FaultMgmn_HistoryEvent_3_SerialNumber                       Device.FaultMgmt.HistoryEvent.3.SerialNumber
#Query_Attr_FaultMgmn_HistoryEvent_3_SpecificProblem                    Device.FaultMgmt.HistoryEvent.3.SpecificProblem

Query_Attr_FaultMgmn_SupportedAlarm_1                                  Device.FaultMgmt.SupportedAlarm.1.              6
Query_Attr_FaultMgmn_SupportedAlarm_1_EventType                        Device.FaultMgmt.SupportedAlarm.1.EventType
Query_Attr_FaultMgmn_SupportedAlarm_1_PerceivedSeverity                Device.FaultMgmt.SupportedAlarm.1.PerceivedSeverity
Query_Attr_FaultMgmn_SupportedAlarm_1_ProbableCause                    Device.FaultMgmt.SupportedAlarm.1.ProbableCause
Query_Attr_FaultMgmn_SupportedAlarm_1_ReportingMechanism               Device.FaultMgmt.SupportedAlarm.1.ReportingMechanism
Query_Attr_FaultMgmn_SupportedAlarm_1_SpecificProblem                  Device.FaultMgmt.SupportedAlarm.1.SpecificProblem

Query_Attr_FaultMgmn_SupportedAlarm_2                                  Device.FaultMgmt.SupportedAlarm.2.              6
Query_Attr_FaultMgmn_SupportedAlarm_2_EventType                        Device.FaultMgmt.SupportedAlarm.2.EventType
Query_Attr_FaultMgmn_SupportedAlarm_2_PerceivedSeverity                Device.FaultMgmt.SupportedAlarm.2.PerceivedSeverity
Query_Attr_FaultMgmn_SupportedAlarm_2_ProbableCause                    Device.FaultMgmt.SupportedAlarm.2.ProbableCause
Query_Attr_FaultMgmn_SupportedAlarm_2_ReportingMechanism               Device.FaultMgmt.SupportedAlarm.2.ReportingMechanism
Query_Attr_FaultMgmn_SupportedAlarm_2_SpecificProblem                  Device.FaultMgmt.SupportedAlarm.2.SpecificProblem

Query_Attr_FaultMgmn_SupportedAlarm_3                                  Device.FaultMgmt.SupportedAlarm.3.              6
Query_Attr_FaultMgmn_SupportedAlarm_3_EventType                        Device.FaultMgmt.SupportedAlarm.3.EventType
Query_Attr_FaultMgmn_SupportedAlarm_3_PerceivedSeverity                Device.FaultMgmt.SupportedAlarm.3.PerceivedSeverity
Query_Attr_FaultMgmn_SupportedAlarm_3_ProbableCause                    Device.FaultMgmt.SupportedAlarm.3.ProbableCause
Query_Attr_FaultMgmn_SupportedAlarm_3_ReportingMechanism               Device.FaultMgmt.SupportedAlarm.3.ReportingMechanism
Query_Attr_FaultMgmn_SupportedAlarm_3_SpecificProblem                  Device.FaultMgmt.SupportedAlarm.3.SpecificProblem
