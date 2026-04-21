*** Settings ***
Documentation
...  Case name: Ethernet Set Value Change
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
# # SoftwarectrlMgmt -> ActivateTime
#版本激活的用例只能手动执行，不能自动化执行，因为激活后会切slot导致站重启，用例失败
#Value_Change_SoftwareCtrl_ActivateEnable                                    Device.SoftwareCtrl.ActivateEnable
#...																			flexoran-5gnr software-manager software-ctrl ActivateEnable
#...																			true
#...																			false
Value_Change_SoftwareCtrl_ActivateTime                                      Device.SoftwareCtrl.ActivateTime
...																			flexoran-5gnr software-manager software-ctrl ActivateTime
...																			2024-06-06T17:02:03-00:00
...																			2345-06-06T17:02:03-00:00
#Value_Change_SoftwareCtrl_AutoActivateEnable                                Device.SoftwareCtrl.AutoActivateEnable
#...																			flexoran-5gnr software-manager software-ctrl AutoActivateEnable
#...																			false
#...																			true