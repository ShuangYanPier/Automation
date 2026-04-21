*** Settings ***
Documentation
...  Case name: Set attribute -> LogMgmt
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

Force Tags          BJ    OMC    LogMgmt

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
#Mo fuction of attribute mofitication   LogMgmt.LogLevel
## Notice:
#This is LogMgmt casese
Modify_Attribute_LogMgmt_LogLevel_0_accesslist						LogMgmt.LogLevel   					0			test
Modify_Attribute_LogMgmt_LogLevel_1_accesslist						LogMgmt.LogLevel   					1			auto
Modify_Attribute_LogMgmt_LogLevel_2_accesslist						LogMgmt.LogLevel   					2			autotest
Modify_Attribute_LogMgmt_Password_0_accesslist						LogMgmt.Password   					0			test
Modify_Attribute_LogMgmt_Password_1_accesslist						LogMgmt.Password   					1			auto
Modify_Attribute_LogMgmt_Password_2_accesslist						LogMgmt.Password   					2			autotest
Modify_Attribute_LogMgmt_PeriodicUploadEnable_0_accesslist			LogMgmt.PeriodicUploadEnable		0			test
Modify_Attribute_LogMgmt_PeriodicUploadEnable_1_accesslist			LogMgmt.PeriodicUploadEnable  		1			auto
Modify_Attribute_LogMgmt_PeriodicUploadEnable_2_accesslist			LogMgmt.PeriodicUploadEnable  		2			autotest
Modify_Attribute_LogMgmt_PeriodicUploadInterval_0_accesslist		LogMgmt.PeriodicUploadInterval		0			test
Modify_Attribute_LogMgmt_PeriodicUploadInterval_1_accesslist		LogMgmt.PeriodicUploadInterval		1			auto
Modify_Attribute_LogMgmt_PeriodicUploadInterval_2_accesslist		LogMgmt.PeriodicUploadInterval		2			autotest
Modify_Attribute_LogMgmt_URL_0_accesslist							LogMgmt.URL    						0			test
Modify_Attribute_LogMgmt_URL_1_accesslist							LogMgmt.URL    						1			auto
Modify_Attribute_LogMgmt_URL_2_accesslist							LogMgmt.URL    						2			autotest
Modify_Attribute_LogMgmt_Username_0_accesslist						LogMgmt.Username					0			test
Modify_Attribute_LogMgmt_Username_1_accesslist						LogMgmt.Username					1			auto
Modify_Attribute_LogMgmt_Username_2_accesslist						LogMgmt.Username					2			autotest

#This is accesslist default value omc and admin
Modify_Attribute_LogMgmt_LogLevel_0						LogMgmt.LogLevel   					0
Modify_Attribute_LogMgmt_LogLevel_1						LogMgmt.LogLevel   					1
Modify_Attribute_LogMgmt_LogLevel_2						LogMgmt.LogLevel   					2
Modify_Attribute_LogMgmt_Password_0						LogMgmt.Password   					0
Modify_Attribute_LogMgmt_Password_1						LogMgmt.Password   					1
Modify_Attribute_LogMgmt_Password_2						LogMgmt.Password   					2
Modify_Attribute_LogMgmt_PeriodicUploadEnable_0			LogMgmt.PeriodicUploadEnable		0
Modify_Attribute_LogMgmt_PeriodicUploadEnable_1			LogMgmt.PeriodicUploadEnable  		1
Modify_Attribute_LogMgmt_PeriodicUploadEnable_2			LogMgmt.PeriodicUploadEnable  		2
Modify_Attribute_LogMgmt_PeriodicUploadInterval_0		LogMgmt.PeriodicUploadInterval		0
Modify_Attribute_LogMgmt_PeriodicUploadInterval_1		LogMgmt.PeriodicUploadInterval		1
Modify_Attribute_LogMgmt_PeriodicUploadInterval_2		LogMgmt.PeriodicUploadInterval		2
Modify_Attribute_LogMgmt_URL_0							LogMgmt.URL    						0
Modify_Attribute_LogMgmt_URL_1							LogMgmt.URL    						1
Modify_Attribute_LogMgmt_URL_2							LogMgmt.URL    						2
Modify_Attribute_LogMgmt_Username_0						LogMgmt.Username					0
Modify_Attribute_LogMgmt_Username_1						LogMgmt.Username					1
Modify_Attribute_LogMgmt_Username_2						LogMgmt.Username					2