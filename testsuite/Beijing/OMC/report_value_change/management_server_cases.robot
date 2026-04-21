*** Settings ***
Documentation
...  Case name: Management Set Value Change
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
# # ManagementServerMgmt -> ConnectionRequestPassword
Value_Change_ManagementServer_ConnectionRequestPassword                     Device.ManagementServer.ConnectionRequestPassword
...																			flexoran-5gnr device-manager management-server ConnectionRequestPassword
...																			omc
...																			test
Value_Change_ManagementServer_ConnectionRequestUsername                     Device.ManagementServer.ConnectionRequestUsername
...																			flexoran-5gnr device-manager management-server ConnectionRequestUsername
...																			omc
...																			test
Value_Change_ManagementServer_Password                                      Device.ManagementServer.Password
...																			flexoran-5gnr device-manager management-server Password
...																			omc
...																			test
Value_Change_ManagementServer_PeriodicInformEnable                          Device.ManagementServer.PeriodicInformEnable
...																			flexoran-5gnr device-manager management-server PeriodicInformEnable
...																			false
...																			true
Value_Change_ManagementServer_PeriodicInformInterval                        Device.ManagementServer.PeriodicInformInterval
...																			flexoran-5gnr device-manager management-server PeriodicInformInterval
...																			302
...																			303
Value_Change_ManagementServer_PeriodicInformTime                            Device.ManagementServer.PeriodicInformTime
...																			flexoran-5gnr device-manager management-server PeriodicInformTime
...																			2021-03-19T09:15:00-00:00
...																			2020-03-19T09:15:00-00:00
Value_Change_ManagementServer_STUNEnable                                    Device.ManagementServer.STUNEnable
...																			flexoran-5gnr device-manager management-server STUNEnable
...																			true
...																			false
Value_Change_ManagementServer_STUNMaximumKeepAlivePeriod                    Device.ManagementServer.STUNMaximumKeepAlivePeriod
...																			flexoran-5gnr device-manager management-server STUNMaximumKeepAlivePeriod
...																			1800
...																			3600
Value_Change_ManagementServer_STUNMinimumKeepAlivePeriod                    Device.ManagementServer.STUNMinimumKeepAlivePeriod
...																			flexoran-5gnr device-manager management-server STUNMinimumKeepAlivePeriod
...																			120
...																			60
Value_Change_ManagementServer_STUNPassword                                  Device.ManagementServer.STUNPassword
...																			flexoran-5gnr device-manager management-server STUNPassword
...																			omc
...																			test
Value_Change_ManagementServer_STUNServerAddress                             Device.ManagementServer.STUNServerAddress
...																			flexoran-5gnr device-manager management-server STUNServerAddress
...																			0.0.0.0
...																			127.0.0.1
Value_Change_ManagementServer_STUNServerPort                                Device.ManagementServer.STUNServerPort
...																			flexoran-5gnr device-manager management-server STUNServerPort
...																			0
...																			9999
Value_Change_ManagementServer_STUNUsername                                  Device.ManagementServer.STUNUsername
...																			flexoran-5gnr device-manager management-server STUNUsername
...																			omc
...																			test
#对于ManagementServer_URL的用例注掉不执行，因为更改完地址后导致OMC变更判断错误
#Value_Change_ManagementServer_URL                                           Device.ManagementServer.URL
#...																			flexoran-5gnr device-manager management-server URL
#...																			http://172.21.6.185:8768/inform
#...																			http://172.21.6.215:8768/inform
Value_Change_ManagementServer_Username                                      Device.ManagementServer.Username
...																			flexoran-5gnr device-manager management-server Username
...																			omc
...																			test

#multi_para_value_change
Value_Change_ManagementServer_ConnectionRequestPassword_ConnectionRequestUsername_Password                     Device.ManagementServer.ConnectionRequestPassword|Device.ManagementServer.ConnectionRequestUsername|Device.ManagementServer.Password
...																			                                   flexoran-5gnr device-manager management-server ConnectionRequestPassword|flexoran-5gnr device-manager management-server ConnectionRequestUsername|flexoran-5gnr device-manager management-server Password
...																			                                   omc|omc|omc
...																			                                   test|test|test
Value_Change_ManagementServer_PeriodicInformEnable_PeriodicInformInterval_PeriodicInformTime                   Device.ManagementServer.PeriodicInformEnable|Device.ManagementServer.PeriodicInformInterval|Device.ManagementServer.PeriodicInformTime
...																			                                   flexoran-5gnr device-manager management-server PeriodicInformEnable|flexoran-5gnr device-manager management-server PeriodicInformInterval|flexoran-5gnr device-manager management-server PeriodicInformTime
...																			                                   false|302|2021-03-19T09:15:00-00:00
...																			                                   true|303|2020-03-19T09:15:00-00:00
Value_Change_ManagementServer_STUNEnable_STUNMaximumKeepAlivePeriod_STUNMinimumKeepAlivePeriod                 Device.ManagementServer.STUNEnable|Device.ManagementServer.STUNMaximumKeepAlivePeriod|Device.ManagementServer.STUNMinimumKeepAlivePeriod
...                                                                                                            flexoran-5gnr device-manager management-server STUNEnable|flexoran-5gnr device-manager management-server STUNMaximumKeepAlivePeriod|flexoran-5gnr device-manager management-server STUNMinimumKeepAlivePeriod
...                                                                                                            true|1800|120
...                                                                                                            false|3600|60
Value_Change_ManagementServer_STUNPassword_STUNServerAddress_STUNServerPort_STUNUsername                       Device.ManagementServer.STUNPassword|Device.ManagementServer.STUNServerAddress|Device.ManagementServer.STUNServerPort|Device.ManagementServer.STUNUsername
...																											   flexoran-5gnr device-manager management-server STUNPassword|flexoran-5gnr device-manager management-server STUNServerAddress|flexoran-5gnr device-manager management-server STUNServerPort|flexoran-5gnr device-manager management-server STUNUsername
...																											   omc|0.0.0.0|0|omc
...																											   test|127.0.0.1|9999|test
Value_Change_ManagementServer_multipara                                                                        Device.ManagementServer.ConnectionRequestPassword|Device.ManagementServer.ConnectionRequestUsername|Device.ManagementServer.Password|Device.ManagementServer.PeriodicInformEnable|Device.ManagementServer.PeriodicInformInterval|Device.ManagementServer.PeriodicInformTime|Device.ManagementServer.STUNEnable|Device.ManagementServer.STUNMaximumKeepAlivePeriod|Device.ManagementServer.STUNMinimumKeepAlivePeriod|Device.ManagementServer.STUNPassword|Device.ManagementServer.STUNServerAddress|Device.ManagementServer.STUNServerPort|Device.ManagementServer.STUNUsername
...																			                                   flexoran-5gnr device-manager management-server ConnectionRequestPassword|flexoran-5gnr device-manager management-server ConnectionRequestUsername|flexoran-5gnr device-manager management-server Password|flexoran-5gnr device-manager management-server PeriodicInformEnable|flexoran-5gnr device-manager management-server PeriodicInformInterval|flexoran-5gnr device-manager management-server PeriodicInformTime|flexoran-5gnr device-manager management-server STUNEnable|flexoran-5gnr device-manager management-server STUNMaximumKeepAlivePeriod|flexoran-5gnr device-manager management-server STUNMinimumKeepAlivePeriod|flexoran-5gnr device-manager management-server STUNPassword|flexoran-5gnr device-manager management-server STUNServerAddress|flexoran-5gnr device-manager management-server STUNServerPort|flexoran-5gnr device-manager management-server STUNUsername
...																			                                   omc|omc|omc|false|302|2021-03-19T09:15:00-00:00|true|1800|120|omc|0.0.0.0|0|omc
...																			                                   test|test|test|true|303|2020-03-19T09:15:00-00:00|false|3600|60|test|127.0.0.1|9999|test
