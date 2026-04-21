*** Settings ***
Documentation
...  Case name: Set attribute -> Time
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

Force Tags          BJ    OMC    Time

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
#This is Time casese
Modify_Attribute_Device_Time_Enable0          				Time.Enable    					0
Modify_Attribute_Device_Time_Enable1       					Time.Enable   					1
Modify_Attribute_Device_Time_Enable2    					Time.Enable   					2
#Modify_Attribute_Device_Time_LocalTimeZone0     			Time.LocalTimeZone   			0
#Modify_Attribute_Device_Time_LocalTimeZone1     			Time.LocalTimeZone   			1
#Modify_Attribute_Device_Time_LocalTimeZone2    			Time.LocalTimeZone   			2
Modify_Attribute_Device_Time_LocalTimeZoneName0 			Time.LocalTimeZoneName  		0
Modify_Attribute_Device_Time_LocalTimeZoneName1 			Time.LocalTimeZoneName  		1
Modify_Attribute_Device_Time_LocalTimeZoneName2 			Time.LocalTimeZoneName  		2
Modify_Attribute_Device_Time_NTPServer10        			Time.NTPServer1   				0
Modify_Attribute_Device_Time_NTPServer11        			Time.NTPServer1   				1
Modify_Attribute_Device_Time_NTPServer12    				Time.NTPServer1   				2
Modify_Attribute_Device_Time_NTPServer20        			Time.NTPServer2   				0
Modify_Attribute_Device_Time_NTPServer21        			Time.NTPServer2   				1
Modify_Attribute_Device_Time_NTPServer22    				Time.NTPServer2   				2
Modify_Attribute_Device_Time_NTPServer30        			Time.NTPServer3   				0
Modify_Attribute_Device_Time_NTPServer31        			Time.NTPServer3   				1
Modify_Attribute_Device_Time_NTPServer32    				Time.NTPServer3   				2
Modify_Attribute_Device_Time_NTPServer40        			Time.NTPServer4   				0
Modify_Attribute_Device_Time_NTPServer41        			Time.NTPServer4   				1
Modify_Attribute_Device_Time_NTPServer42    				Time.NTPServer4   				2
Modify_Attribute_Device_Time_NTPServer50        			Time.NTPServer5   				0
Modify_Attribute_Device_Time_NTPServer51        			Time.NTPServer5   				1
Modify_Attribute_Device_Time_NTPServer52    				Time.NTPServer5   				2

Modify_Attribute_Device_Time_Enable0_accesslist						Time.Enable    					0			test
Modify_Attribute_Device_Time_Enable1_accesslist						Time.Enable   					1			auto
Modify_Attribute_Device_Time_Enable2_accesslist						Time.Enable   					2			autotest
#Modify_Attribute_Device_Time_LocalTimeZone0_accesslist				Time.LocalTimeZone   			0			test
#Modify_Attribute_Device_Time_LocalTimeZone1_accesslist				Time.LocalTimeZone   			1			auto
#Modify_Attribute_Device_Time_LocalTimeZone2_accesslist				Time.LocalTimeZone   			2			autotest
Modify_Attribute_Device_Time_LocalTimeZoneName0_accesslist			Time.LocalTimeZoneName  		0			test
Modify_Attribute_Device_Time_LocalTimeZoneName1_accesslist			Time.LocalTimeZoneName  		1			auto
Modify_Attribute_Device_Time_LocalTimeZoneName2_accesslist			Time.LocalTimeZoneName  		2			autotest
Modify_Attribute_Device_Time_NTPServer10_accesslist					Time.NTPServer1   				0			test
Modify_Attribute_Device_Time_NTPServer11_accesslist					Time.NTPServer1   				1			auto
Modify_Attribute_Device_Time_NTPServer12_accesslist					Time.NTPServer1   				2			autotest
Modify_Attribute_Device_Time_NTPServer20_accesslist					Time.NTPServer2   				0			test
Modify_Attribute_Device_Time_NTPServer21_accesslist					Time.NTPServer2   				1			auto
Modify_Attribute_Device_Time_NTPServer22_accesslist					Time.NTPServer2   				2			autotest
Modify_Attribute_Device_Time_NTPServer30_accesslist					Time.NTPServer3   				0			test
Modify_Attribute_Device_Time_NTPServer31_accesslist					Time.NTPServer3   				1			auto
Modify_Attribute_Device_Time_NTPServer32_accesslist					Time.NTPServer3   				2			autotest
Modify_Attribute_Device_Time_NTPServer40_accesslist					Time.NTPServer4   				0			test
Modify_Attribute_Device_Time_NTPServer41_accesslist					Time.NTPServer4   				1			auto
Modify_Attribute_Device_Time_NTPServer42_accesslist					Time.NTPServer4   				2			autotest
Modify_Attribute_Device_Time_NTPServer50_accesslist					Time.NTPServer5   				0			test
Modify_Attribute_Device_Time_NTPServer51_accesslist					Time.NTPServer5   				1			auto
Modify_Attribute_Device_Time_NTPServer52_accesslist					Time.NTPServer5   				2			autotest