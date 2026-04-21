*** Settings ***
Documentation
...  Case name: test_tl_info
...  Author: chuj@certusnet.com.cn
...  *How To execute test case:*
...  - cd d:/robot5g
...  debug the logical OK or Not
...  robot -t test_tl_info --dryrun --variable CONFIGURATION:testsuite.config.bj_10 -b log -d d:/results testsuite/Beijing/OMC
...  Run the case command:
...  robot -t test_tl_info --variable CONFIGURATION:testsuite.config.bj_10 -b log -L TRACE -d d:/results testsuite/Beijing/OMC
...  robot -t test_tl_info -L TRACE --variable CONFIGURATION:testsuite.config.bj_10 -d d:/results testsuite/Beijing/OMC
...  robot -i OMC -L TRACE --variable CONFIGURATION:testsuite.config.bj_10 -d d:/results testsuite/Beijing/OMC/modify_value/log_mgmt_invalid_cases.robot

Resource          ./case_keyword.robot
Resource          ./case_variables.robot

Force Tags          BJ    OMC    DeviceInfo

Suite Setup         Run keywords     Suite Setup
...                 AND              suite_setup_add
Test Setup          Run Keywords     TestCase Setup
Test Teardown       Run keywords     TestCase Teardown
Suite Teardown      Run keywords     Suite Teardown
...                 AND              OMC Close Browser

Test Template        OMC Invalid Param Set


*** Variables ***
${wireshark_name}       wireshark_omc
${wireshark_filter}     "http and xml"




*** Test Cases ***
# case name  ->  omc path  ->  confd path  ->  modify value
# # Device -> LogMgmt
Set_Value_Time_Enable_invalid1                          Time.Enable          flexoran-5gnr device-manager time-mgr time-enable    2
Set_Value_Time_Enable_invalid2                          Time.Enable          flexoran-5gnr device-manager time-mgr time-enable      path
Set_Value_Time_Enable_invalid3                          Time.Enable          flexoran-5gnr device-manager time-mgr time-enable    ?
Set_Value_Time_Enable_invalid4                          Time.Enable          flexoran-5gnr device-manager time-mgr time-enable    2023-07-06T17:02:03Z
Set_Value_Time_Enable_invalid5                          Time.Enable          flexoran-5gnr device-manager time-mgr time-enable    1.1
#Set_Value_Time_LocalTimeZoneName_invalid1                Time.LocalTimeZoneName      flexoran-5gnr device-manager time-mgr time-LocalTimeZone  ${string_65}
#Set_Value_Time_LocalTimeZoneName_invalid2                Time.LocalTimeZoneName      flexoran-5gnr device-manager time-mgr time-LocalTimeZone  path
#Set_Value_Time_LocalTimeZoneName_invalid3                Time.LocalTimeZoneName      flexoran-5gnr device-manager time-mgr time-LocalTimeZone  ?
#Set_Value_Time_LocalTimeZoneName_invalid4                Time.LocalTimeZoneName      flexoran-5gnr device-manager time-mgr time-LocalTimeZone  2023-07-06T17:02:03Z
#Set_Value_Time_LocalTimeZoneName_invalid5                Time.LocalTimeZoneName      flexoran-5gnr device-manager time-mgr time-LocalTimeZone  1.1
#Set_Value_Time_LocalTimeZoneName_invalid6                Time.LocalTimeZoneName      flexoran-5gnr device-manager time-mgr time-LocalTimeZone  ture
#Set_Value_Time_LocalTimeZoneName_invalid7                Time.LocalTimeZoneName      flexoran-5gnr device-manager time-mgr time-LocalTimeZone  +25:00
Set_Value_Time_NTPServer1                      Time.NTPServer1          flexoran-5gnr device-manager time-mgr time-NTPServer1      ${string_65}
Set_Value_Time_NTPServer2                      Time.NTPServer2          flexoran-5gnr device-manager time-mgr time-NTPServer2      ${string_65}
Set_Value_Time_NTPServer3                      Time.NTPServer3          flexoran-5gnr device-manager time-mgr time-NTPServer3      ${string_65}
Set_Value_Time_NTPServer4                      Time.NTPServer4          flexoran-5gnr device-manager time-mgr time-NTPServer4      ${string_65}
Set_Value_Time_NTPServer5                      Time.NTPServer5          flexoran-5gnr device-manager time-mgr time-NTPServer5      ${string_65}