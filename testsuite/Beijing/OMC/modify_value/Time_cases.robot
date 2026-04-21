*** Settings ***
Documentation
...  Case name: case for FAP
...  Author: chuj@certusnet.com.cn
...  *How To execute test case:*
...  - cd d:/robot5g
...  debug the logical OK or Not
...  robot -t test_tl_info --dryrun --variable CONFIGURATION:testsuite.config.bj_10 -b log -d d:/results testsuite/Beijing/OMC
...  Run the case command:
...  robot -t test_tl_info --variable CONFIGURATION:testsuite.config.bj_10 -b log -L TRACE -d d:/results testsuite/Beijing/OMC
...  robot -t test_tl_info -L TRACE --variable CONFIGURATION:testsuite.config.bj_10 -d d:/results testsuite/Beijing/OMC
...  robot -i OMC -L TRACE --variable CONFIGURATION:testsuite.config.bj_10 -d d:/results testsuite/Beijing/OMC/modify_value/log_mgmt_cases.robot

Resource          ./case_keyword.robot
Resource          ./case_variables.robot

Force Tags          BJ    OMC    DeviceInfo

Suite Setup         Run keywords     Suite Setup
...                 AND              suite_setup_add
Test Setup          Run Keywords     TestCase Setup
Test Teardown       Run keywords     TestCase Teardown
Suite Teardown      Run keywords     Suite Teardown
...                 AND              OMC Close Browser

Test Template        OMC Param Set


*** Variables ***
${wireshark_name}       wireshark_omc
${wireshark_filter}     "http and xml"


*** Test Cases ***
# case name  ->  omc path  ->  confd path  ->  modify value  -> confd value  ->  value type  ->  replane(0:false, 1:true)
# confdValue -> use the value query from confd
# # Device -> LogMgmt
Set_Value_Time_Enable                          Time.Enable          flexoran-5gnr device-manager time-mgr time-enable   true   true    boolean   0
Set_Value_Time_LocalTimeZoneName                Time.LocalTimeZoneName      flexoran-5gnr device-manager time-mgr time-LocalTimeZone  +09:00   +09:00   string   0
Set_Value_Time_NTPServer1_1                      Time.NTPServer1          flexoran-5gnr device-manager time-mgr time-NTPServer1   ntp1.baidu.com    ntp1.baidu.com     string    0
Set_Value_Time_NTPServer1_2                      Time.NTPServer1          flexoran-5gnr device-manager time-mgr time-NTPServer1   ${string_64}   ${string_64}   string    0
Set_Value_Time_NTPServer2_1                      Time.NTPServer2          flexoran-5gnr device-manager time-mgr time-NTPServer2   ntp1.baidu.com    ntp1.baidu.com     string    0
Set_Value_Time_NTPServer2_2                      Time.NTPServer2          flexoran-5gnr device-manager time-mgr time-NTPServer2   ${string_64}    ${string_64}   string    0
Set_Value_Time_NTPServer3_1                      Time.NTPServer3          flexoran-5gnr device-manager time-mgr time-NTPServer3   ntp1.baidu.com    ntp1.baidu.com     string    0
Set_Value_Time_NTPServer3_2                      Time.NTPServer3          flexoran-5gnr device-manager time-mgr time-NTPServer3   ${string_64}    ${string_64}   string    0
Set_Value_Time_NTPServer4_1                      Time.NTPServer4          flexoran-5gnr device-manager time-mgr time-NTPServer4   ntp1.baidu.com    ntp1.baidu.com     string    0
Set_Value_Time_NTPServer4_2                      Time.NTPServer4          flexoran-5gnr device-manager time-mgr time-NTPServer4   ${string_64}     ${string_64}   string    0
Set_Value_Time_NTPServer5_1                      Time.NTPServer5          flexoran-5gnr device-manager time-mgr time-NTPServer5   ntp1.baidu.com    ntp1.baidu.com     string    0
Set_Value_Time_NTPServer5_2                      Time.NTPServer5          flexoran-5gnr device-manager time-mgr time-NTPServer5   ${string_64}     ${string_64}   string    0