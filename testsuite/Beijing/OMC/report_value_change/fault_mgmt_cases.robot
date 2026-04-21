*** Settings ***
Documentation
...  Case name: Fault Set Value Change
...  Author: wuzh1@certusnet.com.cn
...  *How To execute test case:*
...  - cd d:/robot5g
...  debug the logical OK or Not
...  robot -t test_tl_info --dryrun --variable CONFIGURATION:testsuite.config.bj_137 -b log -d d:/results testsuite/Beijing/OMC
...  Run the case command:
...  robot -t test_tl_info --variable CONFIGURATION:testsuite.config.bj_137 -b log -L TRACE -d d:/results testsuite/Beijing/OMC
...  robot -t test_tl_info -L TRACE --variable CONFIGURATION:testsuite.config.bj_137 -d d:/results testsuite/Beijing/OMC
...  robot -i OMC -L TRACE --variable CONFIGURATION:testsuite.config.bj_137 -d d:/results testsuite/Beijing/OMC/report_value_change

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
# case name  ->  omc path  ->  confd path  ->  modify value  -> confd value  ->  value type  ->  replane(0:false, 1:true)
# confdValue -> use the value query from confd
# # FaultMgmt -> SupportedAlarm
Value_Change_FaultMgmn_SupportedAlarm_1_ReportingMechanism              Device.FaultMgmt.SupportedAlarm.1.ReportingMechanism
...                                                                     flexoran-5gnr alarm-manager SupportedAlarms alarms 0 ReportingMechanism
...                                                                     Disabled
...                                                                     Queued
Value_Change_FaultMgmn_SupportedAlarm_2_ReportingMechanism              Device.FaultMgmt.SupportedAlarm.2.ReportingMechanism
...                                                                     flexoran-5gnr alarm-manager SupportedAlarms alarms 1 ReportingMechanism
...                                                                     Disabled
...                                                                     Queued
Value_Change_FaultMgmn_SupportedAlarm_3_ReportingMechanism              Device.FaultMgmt.SupportedAlarm.3.ReportingMechanism
...                                                                     flexoran-5gnr alarm-manager SupportedAlarms alarms 2 ReportingMechanism
...                                                                     Disabled
...                                                                     Queued
Value_Change_FaultMgmn_SupportedAlarm_4_ReportingMechanism              Device.FaultMgmt.SupportedAlarm.4.ReportingMechanism
...                                                                     flexoran-5gnr alarm-manager SupportedAlarms alarms 3 ReportingMechanism
...                                                                     Disabled
...                                                                     Queued
Value_Change_FaultMgmn_SupportedAlarm_5_ReportingMechanism              Device.FaultMgmt.SupportedAlarm.5.ReportingMechanism
...                                                                     flexoran-5gnr alarm-manager SupportedAlarms alarms 4 ReportingMechanism
...                                                                     Disabled
...                                                                     Queued
Value_Change_FaultMgmn_SupportedAlarm_6_ReportingMechanism             Device.FaultMgmt.SupportedAlarm.6.ReportingMechanism
...                                                                     flexoran-5gnr alarm-manager SupportedAlarms alarms 5 ReportingMechanism
...                                                                     Disabled
...                                                                     Queued
Value_Change_FaultMgmn_SupportedAlarm_7_ReportingMechanism             Device.FaultMgmt.SupportedAlarm.7.ReportingMechanism
...                                                                     flexoran-5gnr alarm-manager SupportedAlarms alarms 6 ReportingMechanism
...                                                                     Disabled
...                                                                     Queued
Value_Change_FaultMgmn_SupportedAlarm_8_ReportingMechanism             Device.FaultMgmt.SupportedAlarm.8.ReportingMechanism
...                                                                     flexoran-5gnr alarm-manager SupportedAlarms alarms 7 ReportingMechanism
...                                                                     Disabled
...                                                                     Queued
Value_Change_FaultMgmn_SupportedAlarm_9_ReportingMechanism             Device.FaultMgmt.SupportedAlarm.9.ReportingMechanism
...                                                                     flexoran-5gnr alarm-manager SupportedAlarms alarms 8 ReportingMechanism
...                                                                     Disabled
...                                                                     Queued
Value_Change_FaultMgmn_SupportedAlarm_10_ReportingMechanism             Device.FaultMgmt.SupportedAlarm.10.ReportingMechanism
...                                                                     flexoran-5gnr alarm-manager SupportedAlarms alarms 9 ReportingMechanism
...                                                                     Disabled
...                                                                     Queued
Value_Change_FaultMgmn_SupportedAlarm_1_2_3_4_5_ReportingMechanism              Device.FaultMgmt.SupportedAlarm.1.ReportingMechanism|Device.FaultMgmt.SupportedAlarm.2.ReportingMechanism|Device.FaultMgmt.SupportedAlarm.3.ReportingMechanism|Device.FaultMgmt.SupportedAlarm.4.ReportingMechanism|Device.FaultMgmt.SupportedAlarm.5.ReportingMechanism
...                                                                     		flexoran-5gnr alarm-manager SupportedAlarms alarms 0 ReportingMechanism|flexoran-5gnr alarm-manager SupportedAlarms alarms 1 ReportingMechanism|flexoran-5gnr alarm-manager SupportedAlarms alarms 2 ReportingMechanism|flexoran-5gnr alarm-manager SupportedAlarms alarms 3 ReportingMechanism|flexoran-5gnr alarm-manager SupportedAlarms alarms 4 ReportingMechanism
...                                                                     		Disabled|Disabled|Disabled|Disabled|Disabled
...                                                                     		Queued|Queued|Queued|Queued|Queued
Value_Change_FaultMgmn_SupportedAlarm_6_7_8_9_10_ReportingMechanism             Device.FaultMgmt.SupportedAlarm.6.ReportingMechanism|Device.FaultMgmt.SupportedAlarm.7.ReportingMechanism|Device.FaultMgmt.SupportedAlarm.8.ReportingMechanism|Device.FaultMgmt.SupportedAlarm.9.ReportingMechanism|Device.FaultMgmt.SupportedAlarm.10.ReportingMechanism
...                                                                     		flexoran-5gnr alarm-manager SupportedAlarms alarms 5 ReportingMechanism|flexoran-5gnr alarm-manager SupportedAlarms alarms 6 ReportingMechanism|flexoran-5gnr alarm-manager SupportedAlarms alarms 7 ReportingMechanism|flexoran-5gnr alarm-manager SupportedAlarms alarms 8 ReportingMechanism|flexoran-5gnr alarm-manager SupportedAlarms alarms 9 ReportingMechanism
...                                                                     		Disabled|Disabled|Disabled|Disabled|Disabled
...                                                                     		Queued|Queued|Queued|Queued|Queued
Value_Change_FaultMgmn_SupportedAlarm_51_ReportingMechanism             Device.FaultMgmt.SupportedAlarm.51.ReportingMechanism
...                                                                     flexoran-5gnr alarm-manager SupportedAlarms alarms 50 ReportingMechanism
...                                                                     Disabled
...                                                                     Queued
Value_Change_FaultMgmn_SupportedAlarm_61_ReportingMechanism             Device.FaultMgmt.SupportedAlarm.61.ReportingMechanism
...                                                                     flexoran-5gnr alarm-manager SupportedAlarms alarms 60 ReportingMechanism
...                                                                     Disabled
...                                                                     Queued
Value_Change_FaultMgmn_SupportedAlarm_71_ReportingMechanism             Device.FaultMgmt.SupportedAlarm.71.ReportingMechanism
...                                                                     flexoran-5gnr alarm-manager SupportedAlarms alarms 70 ReportingMechanism
...                                                                     Disabled
...                                                                     Queued
Value_Change_FaultMgmn_SupportedAlarm_81_ReportingMechanism             Device.FaultMgmt.SupportedAlarm.81.ReportingMechanism
...                                                                     flexoran-5gnr alarm-manager SupportedAlarms alarms 80 ReportingMechanism
...                                                                     Disabled
...                                                                     Queued
Value_Change_FaultMgmn_SupportedAlarm_91_ReportingMechanism             Device.FaultMgmt.SupportedAlarm.91.ReportingMechanism
...                                                                     flexoran-5gnr alarm-manager SupportedAlarms alarms 90 ReportingMechanism
...                                                                     Disabled
...                                                                     Queued
#参数属性同时存在0和2的场景
#Value_Change_FaultMgmn_SupportedAlarm_1_2ReportingMechanism              Device.FaultMgmt.SupportedAlarm.1.ReportingMechanism|Device.FaultMgmt.SupportedAlarm.2.ReportingMechanism
#...                                                                      flexoran-5gnr alarm-manager SupportedAlarms alarms 0 ReportingMechanism|flexoran-5gnr alarm-manager SupportedAlarms alarms 1 ReportingMechanism
#...                                                                      Disabled|Disabled
#...                                                                      Queued|Queued

