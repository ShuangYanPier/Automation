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
...  robot -i OMC -L TRACE --variable CONFIGURATION:testsuite.config.bj_10 -d d:/results testsuite/Beijing/OMC/modify_value/management_server_cases.robot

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
# # Device -> SupportedAlarm
#Set_Value_Ethernet_Interface_1_DuplexMode1                             Ethernet.Interface.1.DuplexMode    flexoran-5gnr device-manager interfaces interface 0 duplex    Auto    Auto   Unknown    string    0  # current not supported
Set_Value_ManagementServer_ConnectionRequestPassword1                    ManagementServer.ConnectionRequestPassword    flexoran-5gnr device-manager management-server ConnectionRequestPassword     confdValue    confdValue    string    0    # test
Set_Value_ManagementServer_ConnectionRequestPassword2                    ManagementServer.ConnectionRequestPassword    flexoran-5gnr device-manager management-server ConnectionRequestPassword     a    a    string    0    # test
Set_Value_ManagementServer_ConnectionRequestPassword3                    ManagementServer.ConnectionRequestPassword    flexoran-5gnr device-manager management-server ConnectionRequestPassword     ${string_256}    ${string_256}    string    0    # test
Set_Value_ManagementServer_ConnectionRequestUsername1                    ManagementServer.ConnectionRequestUsername    flexoran-5gnr device-manager management-server ConnectionRequestUsername     confdValue    confdValue    string    0    # test
Set_Value_ManagementServer_ConnectionRequestUsername2                    ManagementServer.ConnectionRequestUsername    flexoran-5gnr device-manager management-server ConnectionRequestUsername     a    a    string    0    # test
Set_Value_ManagementServer_ConnectionRequestUsername3                    ManagementServer.ConnectionRequestUsername    flexoran-5gnr device-manager management-server ConnectionRequestUsername     ${string_256}    ${string_256}    string    0    # test
Set_Value_ManagementServer_Password1                                     ManagementServer.Password    flexoran-5gnr device-manager management-server Password     test    test    string    0    # test
Set_Value_ManagementServer_Password2                                     ManagementServer.Password    flexoran-5gnr device-manager management-server Password     a    a    string    0    # test
Set_Value_ManagementServer_Password3                                     ManagementServer.Password    flexoran-5gnr device-manager management-server Password     ${string_256}    ${string_256}    string    0    # test
Set_Value_ManagementServer_PeriodicInformEnable1                         ManagementServer.PeriodicInformEnable    flexoran-5gnr device-manager management-server PeriodicInformEnable     confdValue    confdValue    boolean    1    # true
Set_Value_ManagementServer_PeriodicInformEnable2                         ManagementServer.PeriodicInformEnable    flexoran-5gnr device-manager management-server PeriodicInformEnable     0    false    boolean    1    # true
Set_Value_ManagementServer_PeriodicInformInterval1                       ManagementServer.PeriodicInformInterval    flexoran-5gnr device-manager management-server PeriodicInformInterval     confdValue    confdValue    unsignedInt    1    # 300
Set_Value_ManagementServer_PeriodicInformInterval2                       ManagementServer.PeriodicInformInterval    flexoran-5gnr device-manager management-server PeriodicInformInterval     1    1    unsignedInt    1    # 300
# not confirmed
#Set_Value_ManagementServer_PeriodicInformInterval3                       ManagementServer.PeriodicInformInterval    flexoran-5gnr device-manager management-server PeriodicInformInterval     4294967295    4294967295    unsignedInt    1    # 300
Set_Value_ManagementServer_PeriodicInformTime1                           ManagementServer.PeriodicInformTime    flexoran-5gnr device-manager management-server PeriodicInformTime     confdValue    confdValue    dateTime    0    # 2020-03-19T09:15:00Z
Set_Value_ManagementServer_PeriodicInformTime2                           ManagementServer.PeriodicInformTime    flexoran-5gnr device-manager management-server PeriodicInformTime     2025-03-19T09:15:00Z    2025-03-19T09:15:00+00:00    dateTime    0    # 2020-03-19T09:15:00Z
Set_Value_ManagementServer_PeriodicInformTime3                           ManagementServer.PeriodicInformTime    flexoran-5gnr device-manager management-server PeriodicInformTime     2025-03-19T23:15:00Z    2025-03-19T23:15:00+00:00    dateTime    0    # 2020-03-19T09:15:00Z
Set_Value_ManagementServer_STUNEnable1                                   ManagementServer.STUNEnable    flexoran-5gnr device-manager management-server STUNEnable     confdValue    confdValue    string    0    # false
Set_Value_ManagementServer_STUNEnable2                                   ManagementServer.STUNEnable    flexoran-5gnr device-manager management-server STUNEnable     1    true    string    0    # false
Set_Value_ManagementServer_STUNMaximumKeepAlivePeriod1                   ManagementServer.STUNMaximumKeepAlivePeriod    flexoran-5gnr device-manager management-server STUNMaximumKeepAlivePeriod     confdValue    confdValue    int    0    # 3600 int[-1:65535]
Set_Value_ManagementServer_STUNMaximumKeepAlivePeriod2                   ManagementServer.STUNMaximumKeepAlivePeriod    flexoran-5gnr device-manager management-server STUNMaximumKeepAlivePeriod     -1   -1    int    0    # 3600 int[-1:65535]
Set_Value_ManagementServer_STUNMaximumKeepAlivePeriod3                   ManagementServer.STUNMaximumKeepAlivePeriod    flexoran-5gnr device-manager management-server STUNMaximumKeepAlivePeriod     0   0    int    0    # 3600 int[-1:65535]
Set_Value_ManagementServer_STUNMaximumKeepAlivePeriod4                   ManagementServer.STUNMaximumKeepAlivePeriod    flexoran-5gnr device-manager management-server STUNMaximumKeepAlivePeriod     65535   65535    int    0    # 3600 int[-1:65535]
Set_Value_ManagementServer_STUNMinimumKeepAlivePeriod1                   ManagementServer.STUNMinimumKeepAlivePeriod    flexoran-5gnr device-manager management-server STUNMinimumKeepAlivePeriod     confdValue    confdValue    int    0    # 60 int[0:65535]
Set_Value_ManagementServer_STUNMinimumKeepAlivePeriod2                   ManagementServer.STUNMinimumKeepAlivePeriod    flexoran-5gnr device-manager management-server STUNMinimumKeepAlivePeriod     0   0    int    0    # 60 int[0:65535]
Set_Value_ManagementServer_STUNMinimumKeepAlivePeriod3                   ManagementServer.STUNMinimumKeepAlivePeriod    flexoran-5gnr device-manager management-server STUNMinimumKeepAlivePeriod     65535   65535    int    0    # 60 int[0:65535]
Set_Value_ManagementServer_STUNPassword1                                 ManagementServer.STUNPassword    flexoran-5gnr device-manager management-server STUNPassword     confdValue    confdValue    string    0    # test
Set_Value_ManagementServer_STUNPassword2                                 ManagementServer.STUNPassword    flexoran-5gnr device-manager management-server STUNPassword     a    a    string    0    # test
Set_Value_ManagementServer_STUNPassword3                                 ManagementServer.STUNPassword    flexoran-5gnr device-manager management-server STUNPassword     ${string_256}    ${string_256}    string    0    # test
Set_Value_ManagementServer_STUNServerAddress1                            ManagementServer.STUNServerAddress    flexoran-5gnr device-manager management-server STUNServerAddress     confdValue    confdValue    string    0    # 127.0.0.1
Set_Value_ManagementServer_STUNServerAddress2                            ManagementServer.STUNServerAddress    flexoran-5gnr device-manager management-server STUNServerAddress     ${string_256}    ${string_256}    string    0    # 127.0.0.1
Set_Value_ManagementServer_STUNServerPort1                               ManagementServer.STUNServerPort    flexoran-5gnr device-manager management-server STUNServerPort     confdValue    confdValue    unsignedInt    0    # 9999 unsignedInt[0:65535]
Set_Value_ManagementServer_STUNServerPort2                               ManagementServer.STUNServerPort    flexoran-5gnr device-manager management-server STUNServerPort     0   0    unsignedInt    0    # 9999 unsignedInt[0:65535]
Set_Value_ManagementServer_STUNServerPort3                               ManagementServer.STUNServerPort    flexoran-5gnr device-manager management-server STUNServerPort     65535   65535    unsignedInt    0    # 9999 unsignedInt[0:65535]
Set_Value_ManagementServer_STUNUsername1                                 ManagementServer.STUNUsername    flexoran-5gnr device-manager management-server STUNUsername     confdValue    confdValue    string    0    # test
Set_Value_ManagementServer_STUNUsername2                                 ManagementServer.STUNUsername    flexoran-5gnr device-manager management-server STUNUsername     ${string_256}    ${string_256}    string    0    # test
Set_Value_ManagementServer_URL1                                          ManagementServer.URL    flexoran-5gnr device-manager management-server URL     confdValue    confdValue    string    0    # http://172.21.6.215:8768/inform
#Set_Value_ManagementServer_URL2                                          ManagementServer.URL    flexoran-5gnr device-manager management-server URL     ${string_http_256}    ${string_http_256}    string    0    # http://172.21.6.215:8768/inform
#Set_Value_ManagementServer_URL3                                          ManagementServer.URL    flexoran-5gnr device-manager management-server URL     ${string_https_256}    ${string_https_256}    string    0    # http://172.21.6.215:8768/inform
Set_Value_ManagementServer_Username1                                     ManagementServer.Username    flexoran-5gnr device-manager management-server Username     confdValue    confdValue    string    0    # test
Set_Value_ManagementServer_Username2                                     ManagementServer.Username    flexoran-5gnr device-manager management-server Username     ${string_256}    ${string_256}    string    0    # test




