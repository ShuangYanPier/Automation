*** Settings ***
Documentation
...  Case name: Log Set Value Change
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
# # LogMgmt -> LogLevel
Value_Change_LogMgmt_LogLevel                           Device.LogMgmt.LogLevel
...                                                     flexoran-5gnr log-manager logger-configuration filter-level
...                                                     ERROR
...                                                     VERBOSE
Value_Change_LogMgmt_Password                           Device.LogMgmt.Password
...                                                     flexoran-5gnr log-manager logger-mgmt Password
...                                                     certusnet137
...                                                     123456
Value_Change_LogMgmt_PeriodicUploadEnable               Device.LogMgmt.PeriodicUploadEnable
...                                                     flexoran-5gnr log-manager logger-mgmt PeriodicUploadEnable
...                                                     false
...                                                     true
Value_Change_LogMgmt_PeriodicUploadInterval             Device.LogMgmt.PeriodicUploadInterval
...                                                     flexoran-5gnr log-manager logger-mgmt PeriodicUploadInterval
...                                                     1800
...                                                     3600
Value_Change_LogMgmt_URL                                Device.LogMgmt.URL
...                                                     flexoran-5gnr log-manager logger-mgmt URL
...                                                     http://172.21.6.185:8083/pmService/upload/uploadPostLogFile
...                                                     http://172.21.6.215:8083/pmService/upload/uploadPostLogFile
Value_Change_LogMgmt_Username                           Device.LogMgmt.Username
...                                                     flexoran-5gnr log-manager logger-mgmt Username
...                                                     certus
...                                                     omc
Value_Change_LogMgmt_LogLevel_Password_PeriodicUploadEnable_PeriodicUploadInterval_URL_Username             Device.LogMgmt.LogLevel|Device.LogMgmt.Password|Device.LogMgmt.PeriodicUploadEnable|Device.LogMgmt.PeriodicUploadInterval|Device.LogMgmt.URL|Device.LogMgmt.Username
...                                                     													flexoran-5gnr log-manager logger-configuration filter-level|flexoran-5gnr log-manager logger-mgmt Password|flexoran-5gnr log-manager logger-mgmt PeriodicUploadEnable|flexoran-5gnr log-manager logger-mgmt PeriodicUploadInterval|flexoran-5gnr log-manager logger-mgmt URL|flexoran-5gnr log-manager logger-mgmt Username
...                                                     													ERROR|certusnet137|false|1800|http://172.21.6.185:8083/pmService/upload/uploadPostLogFile|certus
...                                                     													VERBOSE|123456|true|3600|http://172.21.6.215:8083/pmService/upload/uploadPostLogFile|omc