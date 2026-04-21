*** Settings ***
Documentation
...  Case name: Set attribute -> SoftwareCtrl
...  Author: wuzh1@certusnet.com.cn
...  *How To execute test case:*
...  - cd d:/5g_bj
...  debug the logical OK or Not
...  robot -t test_tl_info --dryrun --variable CONFIGURATION:testsuite.config.bj_137 -b log -d d:/results testsuite/Beijing/OMC
...  Run the case command:
...  robot -t test_tl_info --variable CONFIGURATION:testsuite.config.bj_137 -b log -L TRACE -d d:/results testsuite/Beijing/OMC
...  robot -t test_tl_info -L TRACE --variable CONFIGURATION:testsuite.config.bj_137 -d d:/results testsuite/Beijing/OMC
...  robot -t Modify_Attribute_FAP_MRMgmt_Config_1_MRNCGIList0 -L TRACE --variable CONFIGURATION:testsuite.config.bj_137 -d d:/results testsuite/Beijing/OMC/modify_attr

Resource          ./case_keyword.robot

Force Tags          BJ    OMC    SoftwareCtrl

Suite Setup         Run keywords     Suite Setup
...                 AND              suite_setup_add
Test Setup          Run Keywords     TestCase Setup
Test Teardown       Run keywords     TestCase Teardown
Suite Teardown      Run keywords     Suite Teardown
...                 AND              OMC Close Browser

Test Template        OMC_Modify_Attribute


*** Variables ***
${wireshark_name}       wireshark_omc
${wireshark_filter}     "http and xml"

*** Test Cases ***

## LogMgmt
#Mo fuction of attribute mofitication   ManagementServer.ConnectionRequestPassword
## Notice:
#This is SoftwareCtrl casese
Modify_Attribute_Device_SoftwareCtrl_ActivateEnable0     			SoftwareCtrl.ActivateEnable    			0
Modify_Attribute_Device_SoftwareCtrl_ActivateEnable1     			SoftwareCtrl.ActivateEnable    			1
Modify_Attribute_Device_SoftwareCtrl_ActivateEnable2    			SoftwareCtrl.ActivateEnable    			2
Modify_Attribute_Device_SoftwareCtrl_ActivateTime0       			SoftwareCtrl.ActivateTime    			0
Modify_Attribute_Device_SoftwareCtrl_ActivateTime1       			SoftwareCtrl.ActivateTime    			1
Modify_Attribute_Device_SoftwareCtrl_ActivateTime2    				SoftwareCtrl.ActivateTime    			2
Modify_Attribute_Device_SoftwareCtrl_AutoActivateEnable0 			SoftwareCtrl.AutoActivateEnable			0
Modify_Attribute_Device_SoftwareCtrl_AutoActivateEnable1 			SoftwareCtrl.AutoActivateEnable			1
Modify_Attribute_Device_SoftwareCtrl_AutoActivateEnable2 			SoftwareCtrl.AutoActivateEnable			2

#This is accesslist value
Modify_Attribute_Device_SoftwareCtrl_ActivateEnable0_accesslist				SoftwareCtrl.ActivateEnable    			0			test
Modify_Attribute_Device_SoftwareCtrl_ActivateEnable1_accesslist				SoftwareCtrl.ActivateEnable    			1			auto
Modify_Attribute_Device_SoftwareCtrl_ActivateEnable2_accesslist				SoftwareCtrl.ActivateEnable    			2			autotest
Modify_Attribute_Device_SoftwareCtrl_ActivateTime0_accesslist				SoftwareCtrl.ActivateTime    			0			test
Modify_Attribute_Device_SoftwareCtrl_ActivateTime1_accesslist				SoftwareCtrl.ActivateTime    			1			auto
Modify_Attribute_Device_SoftwareCtrl_ActivateTime2_accesslist				SoftwareCtrl.ActivateTime    			2			autotest
Modify_Attribute_Device_SoftwareCtrl_AutoActivateEnable0_accesslist			SoftwareCtrl.AutoActivateEnable			0			test
Modify_Attribute_Device_SoftwareCtrl_AutoActivateEnable1_accesslist			SoftwareCtrl.AutoActivateEnable			1			auto
Modify_Attribute_Device_SoftwareCtrl_AutoActivateEnable2_accesslist			SoftwareCtrl.AutoActivateEnable			2			autotest