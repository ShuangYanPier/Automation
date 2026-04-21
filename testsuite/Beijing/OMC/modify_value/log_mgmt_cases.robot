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
Set_Value_LogMgmt_LogLevel1                                            LogMgmt.LogLevel    flexoran-5gnr log-manager logger-configuration filter-level     confdValue    confdValue    string    0
Set_Value_LogMgmt_LogLevel2                                            LogMgmt.LogLevel    flexoran-5gnr log-manager logger-configuration filter-level     ASSERT_LOG    ASSERT    string    0
Set_Value_LogMgmt_LogLevel3                                            LogMgmt.LogLevel    flexoran-5gnr log-manager logger-configuration filter-level     ERROR    ERROR    string    0
Set_Value_LogMgmt_LogLevel4                                            LogMgmt.LogLevel    flexoran-5gnr log-manager logger-configuration filter-level     INFO    INFO    string    0
Set_Value_LogMgmt_LogLevel5                                            LogMgmt.LogLevel    flexoran-5gnr log-manager logger-configuration filter-level     DEBUG    DEBUG    string    0
Set_Value_LogMgmt_LogLevel6                                            LogMgmt.LogLevel    flexoran-5gnr log-manager logger-configuration filter-level     WARN    WARN    string    0
Set_Value_LogMgmt_Password1                                            LogMgmt.Password    flexoran-5gnr log-manager logger-mgmt Password     confdValue    confdValue    string    0
Set_Value_LogMgmt_Password2                                            LogMgmt.Password    flexoran-5gnr log-manager logger-mgmt Password     ${string_256}    ${string_256}    string    0
Set_Value_LogMgmt_Password3                                            LogMgmt.Password    flexoran-5gnr log-manager logger-mgmt Password     a    a    string    0
Set_Value_LogMgmt_PeriodicUploadEnable1                                LogMgmt.PeriodicUploadEnable    flexoran-5gnr log-manager logger-mgmt PeriodicUploadEnable     0    false    boolean    0
Set_Value_LogMgmt_PeriodicUploadEnable2                                LogMgmt.PeriodicUploadEnable    flexoran-5gnr log-manager logger-mgmt PeriodicUploadEnable     1    true    boolean    0
Set_Value_LogMgmt_PeriodicUploadInterval1                              LogMgmt.PeriodicUploadInterval    flexoran-5gnr log-manager logger-mgmt PeriodicUploadInterval     confdValue    confdValue    unsignedInt    0    # unsignedInt[1:65535]
Set_Value_LogMgmt_PeriodicUploadInterval2                              LogMgmt.PeriodicUploadInterval    flexoran-5gnr log-manager logger-mgmt PeriodicUploadInterval     300    300    unsignedInt    0    # unsignedInt[1:65535]
Set_Value_LogMgmt_PeriodicUploadInterval3                              LogMgmt.PeriodicUploadInterval    flexoran-5gnr log-manager logger-mgmt PeriodicUploadInterval     600    600    unsignedInt    0    # unsignedInt[1:65535]
Set_Value_LogMgmt_PeriodicUploadInterval4                              LogMgmt.PeriodicUploadInterval    flexoran-5gnr log-manager logger-mgmt PeriodicUploadInterval     900    900    unsignedInt    0    # unsignedInt[1:65535]
Set_Value_LogMgmt_PeriodicUploadInterval5                              LogMgmt.PeriodicUploadInterval    flexoran-5gnr log-manager logger-mgmt PeriodicUploadInterval     1800    1800    unsignedInt    0    # unsignedInt[1:65535]
Set_Value_LogMgmt_PeriodicUploadInterval6                              LogMgmt.PeriodicUploadInterval    flexoran-5gnr log-manager logger-mgmt PeriodicUploadInterval     1    1    unsignedInt    0    # unsignedInt[1:65535]
Set_Value_LogMgmt_PeriodicUploadInterval7                              LogMgmt.PeriodicUploadInterval    flexoran-5gnr log-manager logger-mgmt PeriodicUploadInterval     65535    65535    unsignedInt    0    # unsignedInt[1:65535]
Set_Value_LogMgmt_URL1                                                 LogMgmt.URL    flexoran-5gnr log-manager logger-mgmt URL    confdValue    confdValue    string    0    # http://192.168.6.194:8768/acs-agent-service/uploadLogFile/
Set_Value_LogMgmt_URL2                                                 LogMgmt.URL    flexoran-5gnr log-manager logger-mgmt URL    ${string_256}    ${string_256}    string    0    # http://192.168.6.194:8768/acs-agent-service/uploadLogFile/
Set_Value_LogMgmt_URL3                                                 LogMgmt.URL    flexoran-5gnr log-manager logger-mgmt URL    http://    http://    string    0    # http://192.168.6.194:8768/acs-agent-service/uploadLogFile/
Set_Value_LogMgmt_Username1                                            LogMgmt.Username    flexoran-5gnr log-manager logger-mgmt Username   confdValue    confdValue   string    0    # omc
Set_Value_LogMgmt_Username2                                            LogMgmt.Username    flexoran-5gnr log-manager logger-mgmt Username   a    a   string    0    # omc
Set_Value_LogMgmt_Username3                                            LogMgmt.Username    flexoran-5gnr log-manager logger-mgmt Username   ${string_256}    ${string_256}    string    0    # omc



