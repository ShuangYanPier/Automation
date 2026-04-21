*** Settings ***
Documentation
...  Case name: Time Set Value Change
...  Author: wuzh1@certusnet.com.cn
...  *How To execute test case:*
...  - cd d:/robot5g
...  debug the logical OK or Not
...  robot -t test_tl_info --dryrun --variable CONFIGURATION:testsuite.config.bj_137 -b log -d d:/results testsuite/Beijing/OMC
...  Run the case command:
...  robot -t test_tl_info --variable CONFIGURATION:testsuite.config.bj_137 -b log -L TRACE -d d:/results testsuite/Beijing/OMC
...  robot -t Value_Change_Time_Enable -L TRACE --variable CONFIGURATION:testsuite.config.bj_137 -d d:/results testsuite/Beijing/OMC/report_value_change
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
# # Time -> Enable
Value_Change_Time_Enable                                                    Device.Time.Enable
...																			flexoran-5gnr device-manager time-mgr time-enable
...																			true
...																			false
Value_Change_Time_LocalTimeZone                                             Device.Time.LocalTimeZone
...																			flexoran-5gnr device-manager time-mgr time-LocalTimeZone
...																			+03:00
...																			+08:00
Value_Change_Time_LocalTimeZoneName                                         Device.Time.LocalTimeZoneName
...																			flexoran-5gnr device-manager time-mgr time-LocalTimeZone
...																			+03:00
...																			+08:00
Value_Change_Time_NTPServer1                                                Device.Time.NTPServer1
...																			flexoran-5gnr device-manager time-mgr time-NTPServer1
...																			ntp.ntsc.ac.cn
...																			ntp1.aliyun.com
Value_Change_Time_NTPServer2                                                Device.Time.NTPServer2
...																			flexoran-5gnr device-manager time-mgr time-NTPServer2
...																			ntp1.aliyun.com
...																			ntp.ntsc.ac.cn
Value_Change_Time_NTPServer3                                                Device.Time.NTPServer3
...																			flexoran-5gnr device-manager time-mgr time-NTPServer3
...																			ntp.ntsc.ac.cn
...																			edu.ntp.org.cn
Value_Change_Time_NTPServer4                                                Device.Time.NTPServer4
...																			flexoran-5gnr device-manager time-mgr time-NTPServer4
...																			edu.ntp.org.cn
...																			s1b.time.edu.cn
Value_Change_Time_NTPServer5                                                Device.Time.NTPServer5
...																			flexoran-5gnr device-manager time-mgr time-NTPServer5
...																			s1b.time.edu.cn
...																			s1c.time.edu.cn
Value_Change_Time_NTPServer1_2_3_4_5                                        Device.Time.NTPServer1|Device.Time.NTPServer2|Device.Time.NTPServer3|Device.Time.NTPServer4|Device.Time.NTPServer5
...																			flexoran-5gnr device-manager time-mgr time-NTPServer1|flexoran-5gnr device-manager time-mgr time-NTPServer2|flexoran-5gnr device-manager time-mgr time-NTPServer3|flexoran-5gnr device-manager time-mgr time-NTPServer4|flexoran-5gnr device-manager time-mgr time-NTPServer5
...																			ntp.ntsc.ac.cn|ntp1.aliyun.com|ntp.ntsc.ac.cn|edu.ntp.org.cn|s1b.time.edu.cn
...																			ntp1.aliyun.com|ntp.ntsc.ac.cn|edu.ntp.org.cn|s1b.time.edu.cn|s1c.time.edu.cn
Value_Change_Time_Enable_LocalTimeZoneName                                  Device.Time.Enable|Device.Time.LocalTimeZoneName
...																			flexoran-5gnr device-manager time-mgr time-enable|flexoran-5gnr device-manager time-mgr time-LocalTimeZone
...																			true|+03:00
...																			false|+08:00
Value_Change_Time_Enable_LocalTimeZoneName_NTPServer1_2_3_4_5               Device.Time.Enable|Device.Time.LocalTimeZoneName|Device.Time.NTPServer1|Device.Time.NTPServer2|Device.Time.NTPServer3|Device.Time.NTPServer4|Device.Time.NTPServer5
...																			flexoran-5gnr device-manager time-mgr time-enable|flexoran-5gnr device-manager time-mgr time-LocalTimeZone|flexoran-5gnr device-manager time-mgr time-NTPServer1|flexoran-5gnr device-manager time-mgr time-NTPServer2|flexoran-5gnr device-manager time-mgr time-NTPServer3|flexoran-5gnr device-manager time-mgr time-NTPServer4|flexoran-5gnr device-manager time-mgr time-NTPServer5
...																			true|+03:00|ntp.ntsc.ac.cn|ntp1.aliyun.com|ntp.ntsc.ac.cn|edu.ntp.org.cn|s1b.time.edu.cn
...																			false|+08:00|ntp1.aliyun.com|ntp.ntsc.ac.cn|edu.ntp.org.cn|s1b.time.edu.cn|s1c.time.edu.cn