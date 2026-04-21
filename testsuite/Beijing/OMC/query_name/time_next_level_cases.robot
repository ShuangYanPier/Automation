*** Settings ***
Documentation
...  Case name: Query Name -> Time: NextLevel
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

Force Tags          BJ    OMC    Time    nextLevel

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
# Time
#Query_Name_Time                                                        Device.Time                      1
Query_Name_Time1                                                       Device.Time.                     8
Query_Name_Time_CurrentLocalTime                                       Device.Time.CurrentLocalTime     1
Query_Name_Time_Enable                                                 Device.Time.Enable               1
#Query_Name_Time_LocalTimeZone                                          Device.Time.LocalTimeZone        1
Query_Name_Time_LocalTimeZoneName                                      Device.Time.LocalTimeZoneName    1
Query_Name_Time_NTPServer1                                             Device.Time.NTPServer1           1
Query_Name_Time_NTPServer2                                             Device.Time.NTPServer2           1
Query_Name_Time_NTPServer3                                             Device.Time.NTPServer3           1
Query_Name_Time_NTPServer4                                             Device.Time.NTPServer4           1
Query_Name_Time_NTPServer5                                             Device.Time.NTPServer5           1

