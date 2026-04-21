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
...  robot -i OMC -L TRACE --variable CONFIGURATION:testsuite.config.bj_10 -d d:/results testsuite/Beijing/OMC/modify_value/management_server_invalid_cases.robot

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
# # Device -> ManagementServer
Set_Value_ManagementServer_ConnectionRequestPassword                     ManagementServer.ConnectionRequestPassword    flexoran-5gnr device-manager management-server ConnectionRequestPassword     ${string_257}  # test
Set_Value_ManagementServer_ConnectionRequestUsername                     ManagementServer.ConnectionRequestUsername    flexoran-5gnr device-manager management-server ConnectionRequestUsername     ${string_257}  # test
Set_Value_ManagementServer_Password                                      ManagementServer.Password    flexoran-5gnr device-manager management-server Password     ${string_257}  # test
Set_Value_ManagementServer_PeriodicInformEnable1                         ManagementServer.PeriodicInformEnable    flexoran-5gnr device-manager management-server PeriodicInformEnable    -1    # true
Set_Value_ManagementServer_PeriodicInformEnable2                         ManagementServer.PeriodicInformEnable    flexoran-5gnr device-manager management-server PeriodicInformEnable    2    # true
Set_Value_ManagementServer_PeriodicInformEnable3                         ManagementServer.PeriodicInformEnable    flexoran-5gnr device-manager management-server PeriodicInformEnable    01    # true
Set_Value_ManagementServer_PeriodicInformInterval1                       ManagementServer.PeriodicInformInterval    flexoran-5gnr device-manager management-server PeriodicInformInterval    0    # 300 unsignedInt[1:]
Set_Value_ManagementServer_PeriodicInformInterval2                       ManagementServer.PeriodicInformInterval    flexoran-5gnr device-manager management-server PeriodicInformInterval    4294967296    # 300 unsignedInt[1:]
Set_Value_ManagementServer_PeriodicInformTime1                           ManagementServer.PeriodicInformTime    flexoran-5gnr device-manager management-server PeriodicInformTime     ${invalid_time_1}   # 2020-03-19T09:15:00Z
Set_Value_ManagementServer_PeriodicInformTime2                           ManagementServer.PeriodicInformTime    flexoran-5gnr device-manager management-server PeriodicInformTime     ${invalid_time_2}   # 2020-03-19T09:15:00Z
Set_Value_ManagementServer_PeriodicInformTime3                           ManagementServer.PeriodicInformTime    flexoran-5gnr device-manager management-server PeriodicInformTime     ${invalid_time_3}   # 2020-03-19T09:15:00Z
Set_Value_ManagementServer_PeriodicInformTime4                           ManagementServer.PeriodicInformTime    flexoran-5gnr device-manager management-server PeriodicInformTime     ${invalid_time_4}   # 2020-03-19T09:15:00Z
Set_Value_ManagementServer_PeriodicInformTime5                           ManagementServer.PeriodicInformTime    flexoran-5gnr device-manager management-server PeriodicInformTime     ${invalid_time_5}   # 2020-03-19T09:15:00Z
Set_Value_ManagementServer_PeriodicInformTime6                           ManagementServer.PeriodicInformTime    flexoran-5gnr device-manager management-server PeriodicInformTime     ${invalid_time_6}   # 2020-03-19T09:15:00Z
Set_Value_ManagementServer_PeriodicInformTime7                           ManagementServer.PeriodicInformTime    flexoran-5gnr device-manager management-server PeriodicInformTime     ${invalid_time_7}   # 2020-03-19T09:15:00Z
Set_Value_ManagementServer_PeriodicInformTime70                          ManagementServer.PeriodicInformTime    flexoran-5gnr device-manager management-server PeriodicInformTime     ${invalid_time_70}   # 2020-03-19T09:15:00Z
Set_Value_ManagementServer_PeriodicInformTime71                          ManagementServer.PeriodicInformTime    flexoran-5gnr device-manager management-server PeriodicInformTime     ${invalid_time_71}   # 2020-03-19T09:15:00Z
Set_Value_ManagementServer_PeriodicInformTime72                          ManagementServer.PeriodicInformTime    flexoran-5gnr device-manager management-server PeriodicInformTime     ${invalid_time_72}   # 2020-03-19T09:15:00Z
Set_Value_ManagementServer_PeriodicInformTime73                          ManagementServer.PeriodicInformTime    flexoran-5gnr device-manager management-server PeriodicInformTime     ${invalid_time_73}   # 2020-03-19T09:15:00Z
Set_Value_ManagementServer_PeriodicInformTime74                          ManagementServer.PeriodicInformTime    flexoran-5gnr device-manager management-server PeriodicInformTime     ${invalid_time_74}   # 2020-03-19T09:15:00Z
Set_Value_ManagementServer_PeriodicInformTime75                          ManagementServer.PeriodicInformTime    flexoran-5gnr device-manager management-server PeriodicInformTime     ${invalid_time_75}   # 2020-03-19T09:15:00Z
Set_Value_ManagementServer_PeriodicInformTime76                          ManagementServer.PeriodicInformTime    flexoran-5gnr device-manager management-server PeriodicInformTime     ${invalid_time_76}   # 2020-03-19T09:15:00Z
Set_Value_ManagementServer_PeriodicInformTime77                          ManagementServer.PeriodicInformTime    flexoran-5gnr device-manager management-server PeriodicInformTime     ${invalid_time_77}   # 2020-03-19T09:15:00Z
Set_Value_ManagementServer_PeriodicInformTime78                          ManagementServer.PeriodicInformTime    flexoran-5gnr device-manager management-server PeriodicInformTime     ${invalid_time_78}   # 2020-03-19T09:15:00Z
Set_Value_ManagementServer_PeriodicInformTime79                          ManagementServer.PeriodicInformTime    flexoran-5gnr device-manager management-server PeriodicInformTime     ${invalid_time_79}   # 2020-03-19T09:15:00Z
Set_Value_ManagementServer_PeriodicInformTime8                           ManagementServer.PeriodicInformTime    flexoran-5gnr device-manager management-server PeriodicInformTime     ${invalid_time_8}   # 2020-03-19T09:15:00Z
Set_Value_ManagementServer_PeriodicInformTime9                           ManagementServer.PeriodicInformTime    flexoran-5gnr device-manager management-server PeriodicInformTime     ${invalid_time_9}   # 2020-03-19T09:15:00Z
Set_Value_ManagementServer_PeriodicInformTime91                          ManagementServer.PeriodicInformTime    flexoran-5gnr device-manager management-server PeriodicInformTime     ${invalid_time_91}   # 2020-03-19T09:15:00Z
Set_Value_ManagementServer_PeriodicInformTime10                          ManagementServer.PeriodicInformTime    flexoran-5gnr device-manager management-server PeriodicInformTime     ${invalid_time_10}   # 2020-03-19T09:15:00Z
# not confirmed
#Set_Value_ManagementServer_PeriodicInformTime11                          ManagementServer.PeriodicInformTime    flexoran-5gnr device-manager management-server PeriodicInformTime     ${invalid_time_11}   # 2020-03-19T09:15:00Z
Set_Value_ManagementServer_STUNEnable1                                   ManagementServer.STUNEnable    flexoran-5gnr device-manager management-server STUNEnable     -1    # false
Set_Value_ManagementServer_STUNEnable2                                   ManagementServer.STUNEnable    flexoran-5gnr device-manager management-server STUNEnable     2    # false
Set_Value_ManagementServer_STUNEnable3                                   ManagementServer.STUNEnable    flexoran-5gnr device-manager management-server STUNEnable     01    # false
Set_Value_ManagementServer_STUNMaximumKeepAlivePeriod1                   ManagementServer.STUNMaximumKeepAlivePeriod    flexoran-5gnr device-manager management-server STUNMaximumKeepAlivePeriod    -2  # 3600 int[-1:65535]
Set_Value_ManagementServer_STUNMaximumKeepAlivePeriod2                   ManagementServer.STUNMaximumKeepAlivePeriod    flexoran-5gnr device-manager management-server STUNMaximumKeepAlivePeriod    65536  # 3600 int[-1:65535]
Set_Value_ManagementServer_STUNMinimumKeepAlivePeriod3                   ManagementServer.STUNMinimumKeepAlivePeriod    flexoran-5gnr device-manager management-server STUNMinimumKeepAlivePeriod     -1  # 60 int[0:65535]
Set_Value_ManagementServer_STUNMinimumKeepAlivePeriod4                   ManagementServer.STUNMinimumKeepAlivePeriod    flexoran-5gnr device-manager management-server STUNMinimumKeepAlivePeriod     65536  # 60 int[0:65535]
Set_Value_ManagementServer_STUNPassword                                  ManagementServer.STUNPassword    flexoran-5gnr device-manager management-server STUNPassword     ${string_257}  # test
Set_Value_ManagementServer_STUNServerAddress                             ManagementServer.STUNServerAddress    flexoran-5gnr device-manager management-server STUNServerAddress     ${string_257}  # 127.0.0.1
Set_Value_ManagementServer_STUNServerPort1                               ManagementServer.STUNServerPort    flexoran-5gnr device-manager management-server STUNServerPort     -1   # 9999 unsignedInt[0:65535]
Set_Value_ManagementServer_STUNServerPort2                               ManagementServer.STUNServerPort    flexoran-5gnr device-manager management-server STUNServerPort     65536   # 9999 unsignedInt[0:65535]
Set_Value_ManagementServer_STUNUsername                                  ManagementServer.STUNUsername    flexoran-5gnr device-manager management-server STUNUsername     ${string_257}  # test
###Set_Value_ManagementServer_URL1                                          ManagementServer.URL    flexoran-5gnr device-manager management-server URL     a  # http://172.21.6.215:8768/informhttp://172.21.6.215:8768/inform
###Set_Value_ManagementServer_URL2                                          ManagementServer.URL    flexoran-5gnr device-manager management-server URL     ${string_256}  # http://172.21.6.215:8768/informhttp://172.21.6.215:8768/inform
###Set_Value_ManagementServer_URL3                                          ManagementServer.URL    flexoran-5gnr device-manager management-server URL     ${string_257}  # http://172.21.6.215:8768/informhttp://172.21.6.215:8768/inform
Set_Value_ManagementServer_Username                                      ManagementServer.Username    flexoran-5gnr device-manager management-server Username     ${string_257}    # test


