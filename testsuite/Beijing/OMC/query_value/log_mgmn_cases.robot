*** Settings ***
Documentation
...  Case name: Query Value -> LogMgmn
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

Force Tags          BJ    OMC    LogMgmn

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
# # LogMgmt
Query_Value_LogMgmt                                                     Device.LogMgmt.
Query_Value_LogMgmt_LogLevel                                            Device.LogMgmt.LogLevel
Query_Value_LogMgmt_Password                                            Device.LogMgmt.Password
Query_Value_LogMgmt_PeriodicUploadEnable                                Device.LogMgmt.PeriodicUploadEnable
Query_Value_LogMgmt_PeriodicUploadInterval                              Device.LogMgmt.PeriodicUploadInterval
Query_Value_LogMgmt_URL                                                 Device.LogMgmt.URL
Query_Value_LogMgmt_Username                                            Device.LogMgmt.Username
