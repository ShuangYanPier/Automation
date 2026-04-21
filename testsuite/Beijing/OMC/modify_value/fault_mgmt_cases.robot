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
...  robot -i OMC -L TRACE --variable CONFIGURATION:testsuite.config.bj_10 -d d:/results testsuite/Beijing/OMC/modify_value/fault_mgmt_cases.robot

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
# # FaultMgmt -> SupportedAlarm
#Set_Value_Ethernet_Interface_1_DuplexMode1                             Ethernet.Interface.1.DuplexMode    flexoran-5gnr device-manager interfaces interface 0 duplex    Auto    Auto   Unknown    string    0  # current not supported
Set_Value_FaultMgmn_SupportedAlarm_1_ReportingMechanism                FaultMgmt.SupportedAlarm.1.ReportingMechanism    flexoran-5gnr alarm-manager SupportedAlarms alarms 0 ReportingMechanism     confdValue    confdValue    string    0
Set_Value_FaultMgmn_SupportedAlarm_2_ReportingMechanism                FaultMgmt.SupportedAlarm.2.ReportingMechanism    flexoran-5gnr alarm-manager SupportedAlarms alarms 1 ReportingMechanism     confdValue    confdValue    string    0
Set_Value_FaultMgmn_SupportedAlarm_3_ReportingMechanism                FaultMgmt.SupportedAlarm.3.ReportingMechanism    flexoran-5gnr alarm-manager SupportedAlarms alarms 2 ReportingMechanism     confdValue    confdValue    string    0
Set_Value_FaultMgmn_SupportedAlarm_4_ReportingMechanism                FaultMgmt.SupportedAlarm.4.ReportingMechanism    flexoran-5gnr alarm-manager SupportedAlarms alarms 3 ReportingMechanism     confdValue    confdValue    string    0
Set_Value_FaultMgmn_SupportedAlarm_5_ReportingMechanism                FaultMgmt.SupportedAlarm.5.ReportingMechanism    flexoran-5gnr alarm-manager SupportedAlarms alarms 4 ReportingMechanism     confdValue    confdValue    string    0
Set_Value_FaultMgmn_SupportedAlarm_11_ReportingMechanism               FaultMgmt.SupportedAlarm.11.ReportingMechanism    flexoran-5gnr alarm-manager SupportedAlarms alarms 10 ReportingMechanism     confdValue    confdValue    string    0
Set_Value_FaultMgmn_SupportedAlarm_21_ReportingMechanism               FaultMgmt.SupportedAlarm.21.ReportingMechanism    flexoran-5gnr alarm-manager SupportedAlarms alarms 20 ReportingMechanism     confdValue    confdValue    string    0
Set_Value_FaultMgmn_SupportedAlarm_31_ReportingMechanism               FaultMgmt.SupportedAlarm.31.ReportingMechanism    flexoran-5gnr alarm-manager SupportedAlarms alarms 30 ReportingMechanism     confdValue    confdValue    string    0
Set_Value_FaultMgmn_SupportedAlarm_41_ReportingMechanism               FaultMgmt.SupportedAlarm.41.ReportingMechanism    flexoran-5gnr alarm-manager SupportedAlarms alarms 40 ReportingMechanism     confdValue    confdValue    string    0
Set_Value_FaultMgmn_SupportedAlarm_51_ReportingMechanism               FaultMgmt.SupportedAlarm.51.ReportingMechanism    flexoran-5gnr alarm-manager SupportedAlarms alarms 50 ReportingMechanism     confdValue    confdValue    string    0
