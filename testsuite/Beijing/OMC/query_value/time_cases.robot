*** Settings ***
Documentation
...  Case name: Query Value -> Time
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

Force Tags          BJ    OMC    Time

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
# Time
Query_Value_Time_CurrentLocalTime                                       Device.Time.CurrentLocalTime
Query_Value_Time_Enable                                                 Device.Time.Enable
#Query_Value_Time_LocalTimeZone                                          Device.Time.LocalTimeZone
Query_Value_Time_LocalTimeZoneName                                      Device.Time.LocalTimeZoneName
Query_Value_Time_NTPServer1                                             Device.Time.NTPServer1
Query_Value_Time_NTPServer2                                             Device.Time.NTPServer2
Query_Value_Time_NTPServer3                                             Device.Time.NTPServer3
Query_Value_Time_NTPServer4                                             Device.Time.NTPServer4
Query_Value_Time_NTPServer5                                             Device.Time.NTPServer5

