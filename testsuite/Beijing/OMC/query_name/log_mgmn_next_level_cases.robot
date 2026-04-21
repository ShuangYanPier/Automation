*** Settings ***
Documentation
...  Case name: Query Name -> LogMgmn: NextLevel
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

Force Tags          BJ    OMC    LogMgmn    nextLevel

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
# # LogMgmt
#Query_Name_LogMgmt                                                     Device.LogMgmt                           1
Query_Name_LogMgmt1                                                    Device.LogMgmt.                          6
Query_Name_LogMgmt_LogLevel                                            Device.LogMgmt.LogLevel                  1
Query_Name_LogMgmt_Password                                            Device.LogMgmt.Password                  1
Query_Name_LogMgmt_PeriodicUploadEnable                                Device.LogMgmt.PeriodicUploadEnable      1
Query_Name_LogMgmt_PeriodicUploadInterval                              Device.LogMgmt.PeriodicUploadInterval    1
Query_Name_LogMgmt_URL                                                 Device.LogMgmt.URL                       1
Query_Name_LogMgmt_Username                                            Device.LogMgmt.Username                  1