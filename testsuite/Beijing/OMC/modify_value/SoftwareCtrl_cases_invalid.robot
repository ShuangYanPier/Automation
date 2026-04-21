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
Set_Value_SoftwareCtrl_ActivateTime_invalid1                 SoftwareCtrl.ActivateTime    flexoran-5gnr software-manager software-ctrl ActivateTime    2023-13-06T17:02:03Z
Set_Value_SoftwareCtrl_ActivateTime_invalid2                 SoftwareCtrl.ActivateTime    flexoran-5gnr software-manager software-ctrl ActivateTime    2023-07-32T17:02:03Z
Set_Value_SoftwareCtrl_ActivateTime_invalid3                 SoftwareCtrl.ActivateTime    flexoran-5gnr software-manager software-ctrl ActivateTime    2023-07-06T25:02:03Z
Set_Value_SoftwareCtrl_ActivateTime_invalid4                 SoftwareCtrl.ActivateTime    flexoran-5gnr software-manager software-ctrl ActivateTime    2023-07-06T17:61:03Z
Set_Value_SoftwareCtrl_ActivateTime_invalid5                 SoftwareCtrl.ActivateTime    flexoran-5gnr software-manager software-ctrl ActivateTime    2023-07-06T17:02:61Z






