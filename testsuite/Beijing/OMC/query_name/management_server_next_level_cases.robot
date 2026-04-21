*** Settings ***
Documentation
...  Case name: Query Name -> ManagementServer: NextLevel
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

Force Tags          BJ    OMC    ManagementServer    nextLevel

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
# # ManagementServer
#Query_Name_ManagementServer                                            Device.ManagementServer                                  1
Query_Name_ManagementServer1                                           Device.ManagementServer.                                 19
Query_Name_ManagementServer_ConnectionRequestPassword                  Device.ManagementServer.ConnectionRequestPassword        1
Query_Name_ManagementServer_ConnectionRequestURL                       Device.ManagementServer.ConnectionRequestURL             1
Query_Name_ManagementServer_ConnectionRequestUsername                  Device.ManagementServer.ConnectionRequestUsername        1
Query_Name_ManagementServer_NATDetected                                Device.ManagementServer.NATDetected                      1
Query_Name_ManagementServer_ParameterKey                               Device.ManagementServer.ParameterKey                     1
Query_Name_ManagementServer_Password                                   Device.ManagementServer.Password                         1
Query_Name_ManagementServer_PeriodicInformEnable                       Device.ManagementServer.PeriodicInformEnable             1
Query_Name_ManagementServer_PeriodicInformInterval                     Device.ManagementServer.PeriodicInformInterval           1
Query_Name_ManagementServer_PeriodicInformTime                         Device.ManagementServer.PeriodicInformTime               1
Query_Name_ManagementServer_STUNEnable                                 Device.ManagementServer.STUNEnable                       1
Query_Name_ManagementServer_STUNMaximumKeepAlivePeriod                 Device.ManagementServer.STUNMaximumKeepAlivePeriod       1
Query_Name_ManagementServer_STUNMinimumKeepAlivePeriod                 Device.ManagementServer.STUNMinimumKeepAlivePeriod       1
Query_Name_ManagementServer_STUNPassword                               Device.ManagementServer.STUNPassword                     1
Query_Name_ManagementServer_STUNServerAddress                          Device.ManagementServer.STUNServerAddress                1
Query_Name_ManagementServer_STUNServerPort                             Device.ManagementServer.STUNServerPort                   1
Query_Name_ManagementServer_STUNUsername                               Device.ManagementServer.STUNUsername                     1
Query_Name_ManagementServer_UDPConnectionRequestAddress                Device.ManagementServer.UDPConnectionRequestAddress      1
Query_Name_ManagementServer_URL                                        Device.ManagementServer.URL                              1
Query_Name_ManagementServer_Username                                   Device.ManagementServer.Username                         1
