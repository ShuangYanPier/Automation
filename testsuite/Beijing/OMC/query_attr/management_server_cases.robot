*** Settings ***
Documentation
...  Case name: Query attribute -> ManagemetServer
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

Force Tags          BJ    OMC    ManagementServer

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
# # ManagementServer
Query_Value_ManagementServer                                            Device.ManagementServer.                    20
Query_Value_ManagementServer_ConnectionRequestPassword                  Device.ManagementServer.ConnectionRequestPassword
Query_Value_ManagementServer_ConnectionRequestURL                       Device.ManagementServer.ConnectionRequestURL
Query_Value_ManagementServer_ConnectionRequestUsername                  Device.ManagementServer.ConnectionRequestUsername
Query_Value_ManagementServer_NATDetected                                Device.ManagementServer.NATDetected
Query_Value_ManagementServer_ParameterKey                               Device.ManagementServer.ParameterKey
Query_Value_ManagementServer_Password                                   Device.ManagementServer.Password
Query_Value_ManagementServer_PeriodicInformEnable                       Device.ManagementServer.PeriodicInformEnable
Query_Value_ManagementServer_PeriodicInformInterval                     Device.ManagementServer.PeriodicInformInterval
Query_Value_ManagementServer_PeriodicInformTime                         Device.ManagementServer.PeriodicInformTime
Query_Value_ManagementServer_STUNEnable                                 Device.ManagementServer.STUNEnable
Query_Value_ManagementServer_STUNMaximumKeepAlivePeriod                 Device.ManagementServer.STUNMaximumKeepAlivePeriod
Query_Value_ManagementServer_STUNMinimumKeepAlivePeriod                 Device.ManagementServer.STUNMinimumKeepAlivePeriod
Query_Value_ManagementServer_STUNPassword                               Device.ManagementServer.STUNPassword
Query_Value_ManagementServer_STUNServerAddress                          Device.ManagementServer.STUNServerAddress
Query_Value_ManagementServer_STUNServerPort                             Device.ManagementServer.STUNServerPort
Query_Value_ManagementServer_STUNUsername                               Device.ManagementServer.STUNUsername
Query_Value_ManagementServer_UDPConnectionRequestAddress                Device.ManagementServer.UDPConnectionRequestAddress
Query_Value_ManagementServer_URL                                        Device.ManagementServer.URL
Query_Value_ManagementServer_Username                                   Device.ManagementServer.Username

