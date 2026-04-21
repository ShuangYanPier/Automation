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
Set_Value_LogMgmt_LogLevel1                                            LogMgmt.LogLevel    flexoran-5gnr log-manager logger-configuration filter-level    ERROR_LOG
Set_Value_LogMgmt_LogLevel2                                            LogMgmt.LogLevel    flexoran-5gnr log-manager logger-configuration filter-level    ASSERT_
Set_Value_LogMgmt_LogLevel3                                            LogMgmt.LogLevel    flexoran-5gnr log-manager logger-configuration filter-level    0
Set_Value_LogMgmt_LogLevel4                                            LogMgmt.LogLevel    flexoran-5gnr log-manager logger-configuration filter-level    verbose
Set_Value_LogMgmt_Password                                            LogMgmt.Password    flexoran-5gnr log-manager logger-mgmt Password     ${string_257}
Set_Value_LogMgmt_PeriodicUploadEnable1                                LogMgmt.PeriodicUploadEnable    flexoran-5gnr log-manager logger-mgmt PeriodicUploadEnable     -1
Set_Value_LogMgmt_PeriodicUploadEnable2                                LogMgmt.PeriodicUploadEnable    flexoran-5gnr log-manager logger-mgmt PeriodicUploadEnable     2
Set_Value_LogMgmt_PeriodicUploadEnable3                                LogMgmt.PeriodicUploadEnable    flexoran-5gnr log-manager logger-mgmt PeriodicUploadEnable     01
Set_Value_LogMgmt_PeriodicUploadEnable4                                LogMgmt.PeriodicUploadEnable    flexoran-5gnr log-manager logger-mgmt PeriodicUploadEnable     1.0
Set_Value_LogMgmt_PeriodicUploadEnable5                                LogMgmt.PeriodicUploadEnable    flexoran-5gnr log-manager logger-mgmt PeriodicUploadEnable     a
Set_Value_LogMgmt_PeriodicUploadInterval1                              LogMgmt.PeriodicUploadInterval    flexoran-5gnr log-manager logger-mgmt PeriodicUploadInterval     0    # unsignedInt[1:65535]
Set_Value_LogMgmt_PeriodicUploadInterval2                              LogMgmt.PeriodicUploadInterval    flexoran-5gnr log-manager logger-mgmt PeriodicUploadInterval     65536    # unsignedInt[1:65535]
Set_Value_LogMgmt_PeriodicUploadInterval3                              LogMgmt.PeriodicUploadInterval    flexoran-5gnr log-manager logger-mgmt PeriodicUploadInterval     -1    # unsignedInt[1:65535]
Set_Value_LogMgmt_URL                                                 LogMgmt.URL    flexoran-5gnr log-manager logger-mgmt URL    ${string_257}    # http://192.168.6.194:8768/acs-agent-service/uploadLogFile/
Set_Value_LogMgmt_Username                                            LogMgmt.Username    flexoran-5gnr log-manager logger-mgmt Username   ${string_257}  # omc






