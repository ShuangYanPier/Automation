*** Settings ***
Documentation
...  Case name: Set attribute -> Fault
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

Force Tags          BJ    OMC    FaultMgmt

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

## Fault
#Mo fuction of attribute mofitication   Device.FaultMgmt.SupportedAlarm
## Notice:
#This is MRMgmt casese
Modify_Attribute_FaultMgmn_SupportedAlarm_1_ReportingMechanism_0_accesslist				FaultMgmt.SupportedAlarm.1.ReportingMechanism			0			test
Modify_Attribute_FaultMgmn_SupportedAlarm_1_ReportingMechanism_1_accesslist				FaultMgmt.SupportedAlarm.1.ReportingMechanism 			1			auto
Modify_Attribute_FaultMgmn_SupportedAlarm_1_ReportingMechanism_2_accesslist				FaultMgmt.SupportedAlarm.1.ReportingMechanism  			2			autotest
Modify_Attribute_FaultMgmn_SupportedAlarm_2_ReportingMechanism_0_accesslist				FaultMgmt.SupportedAlarm.2.ReportingMechanism			0			test
Modify_Attribute_FaultMgmn_SupportedAlarm_2_ReportingMechanism_1_accesslist				FaultMgmt.SupportedAlarm.2.ReportingMechanism			1			auto
Modify_Attribute_FaultMgmn_SupportedAlarm_2_ReportingMechanism_2_accesslist				FaultMgmt.SupportedAlarm.2.ReportingMechanism  			2			autotest
Modify_Attribute_FaultMgmn_SupportedAlarm_3_ReportingMechanism_0_accesslist				FaultMgmt.SupportedAlarm.3.ReportingMechanism			0			test
Modify_Attribute_FaultMgmn_SupportedAlarm_3_ReportingMechanism_1_accesslist				FaultMgmt.SupportedAlarm.3.ReportingMechanism			1			auto
Modify_Attribute_FaultMgmn_SupportedAlarm_3_ReportingMechanism_2_accesslist				FaultMgmt.SupportedAlarm.3.ReportingMechanism  			2			autotest
Modify_Attribute_FaultMgmn_SupportedAlarm_4_ReportingMechanism_0_accesslist				FaultMgmt.SupportedAlarm.4.ReportingMechanism			0			test
Modify_Attribute_FaultMgmn_SupportedAlarm_4_ReportingMechanism_1_accesslist				FaultMgmt.SupportedAlarm.4.ReportingMechanism			1			auto
Modify_Attribute_FaultMgmn_SupportedAlarm_4_ReportingMechanism_2_accesslist				FaultMgmt.SupportedAlarm.4.ReportingMechanism  			2			autotest
Modify_Attribute_FaultMgmn_SupportedAlarm_5_ReportingMechanism_0_accesslist				FaultMgmt.SupportedAlarm.5.ReportingMechanism			0			test
Modify_Attribute_FaultMgmn_SupportedAlarm_5_ReportingMechanism_1_accesslist				FaultMgmt.SupportedAlarm.5.ReportingMechanism			1			auto
Modify_Attribute_FaultMgmn_SupportedAlarm_5_ReportingMechanism_2_accesslist				FaultMgmt.SupportedAlarm.5.ReportingMechanism			2			autotest
Modify_Attribute_FaultMgmn_SupportedAlarm_6_ReportingMechanism_0_accesslist				FaultMgmt.SupportedAlarm.6.ReportingMechanism			0			test
Modify_Attribute_FaultMgmn_SupportedAlarm_6_ReportingMechanism_1_accesslist				FaultMgmt.SupportedAlarm.6.ReportingMechanism			1			auto
Modify_Attribute_FaultMgmn_SupportedAlarm_6_ReportingMechanism_2_accesslist				FaultMgmt.SupportedAlarm.6.ReportingMechanism			2			autotest
Modify_Attribute_FaultMgmn_SupportedAlarm_7_ReportingMechanism_0_accesslist				FaultMgmt.SupportedAlarm.7.ReportingMechanism			0			test
Modify_Attribute_FaultMgmn_SupportedAlarm_7_ReportingMechanism_1_accesslist				FaultMgmt.SupportedAlarm.7.ReportingMechanism			1			auto
Modify_Attribute_FaultMgmn_SupportedAlarm_7_ReportingMechanism_2_accesslist				FaultMgmt.SupportedAlarm.7.ReportingMechanism			2			autotest
Modify_Attribute_FaultMgmn_SupportedAlarm_8_ReportingMechanism_0_accesslist				FaultMgmt.SupportedAlarm.8.ReportingMechanism			0			test
Modify_Attribute_FaultMgmn_SupportedAlarm_8_ReportingMechanism_1_accesslist				FaultMgmt.SupportedAlarm.8.ReportingMechanism			1			auto
Modify_Attribute_FaultMgmn_SupportedAlarm_8_ReportingMechanism_2_accesslist				FaultMgmt.SupportedAlarm.8.ReportingMechanism			2			autotest
Modify_Attribute_FaultMgmn_SupportedAlarm_9_ReportingMechanism_0_accesslist				FaultMgmt.SupportedAlarm.9.ReportingMechanism			0			test
Modify_Attribute_FaultMgmn_SupportedAlarm_9_ReportingMechanism_1_accesslist				FaultMgmt.SupportedAlarm.9.ReportingMechanism			1			auto
Modify_Attribute_FaultMgmn_SupportedAlarm_9_ReportingMechanism_2_accesslist				FaultMgmt.SupportedAlarm.9.ReportingMechanism			2			autotest
Modify_Attribute_FaultMgmn_SupportedAlarm_10_ReportingMechanism_0_accesslist			FaultMgmt.SupportedAlarm.10.ReportingMechanism			0			test
Modify_Attribute_FaultMgmn_SupportedAlarm_10_ReportingMechanism_1_accesslist			FaultMgmt.SupportedAlarm.10.ReportingMechanism			1			auto
Modify_Attribute_FaultMgmn_SupportedAlarm_10_ReportingMechanism_2_accesslist			FaultMgmt.SupportedAlarm.10.ReportingMechanism 			2			autotest
Modify_Attribute_FaultMgmn_SupportedAlarm_11_ReportingMechanism_0_accesslist			FaultMgmt.SupportedAlarm.11.ReportingMechanism			0			test
Modify_Attribute_FaultMgmn_SupportedAlarm_11_ReportingMechanism_1_accesslist			FaultMgmt.SupportedAlarm.11.ReportingMechanism			1			auto
Modify_Attribute_FaultMgmn_SupportedAlarm_11_ReportingMechanism_2_accesslist			FaultMgmt.SupportedAlarm.11.ReportingMechanism 			2			autotest
Modify_Attribute_FaultMgmn_SupportedAlarm_21_ReportingMechanism_0_accesslist			FaultMgmt.SupportedAlarm.21.ReportingMechanism			0			test
Modify_Attribute_FaultMgmn_SupportedAlarm_21_ReportingMechanism_1_accesslist			FaultMgmt.SupportedAlarm.21.ReportingMechanism			1			auto
Modify_Attribute_FaultMgmn_SupportedAlarm_21_ReportingMechanism_2_accesslist			FaultMgmt.SupportedAlarm.21.ReportingMechanism 			2			autotest
Modify_Attribute_FaultMgmn_SupportedAlarm_31_ReportingMechanism_0_accesslist			FaultMgmt.SupportedAlarm.31.ReportingMechanism			0			test
Modify_Attribute_FaultMgmn_SupportedAlarm_31_ReportingMechanism_1_accesslist			FaultMgmt.SupportedAlarm.31.ReportingMechanism			1			auto
Modify_Attribute_FaultMgmn_SupportedAlarm_31_ReportingMechanism_2_accesslist			FaultMgmt.SupportedAlarm.31.ReportingMechanism 			2			autotest
Modify_Attribute_FaultMgmn_SupportedAlarm_41_ReportingMechanism_0_accesslist			FaultMgmt.SupportedAlarm.41.ReportingMechanism			0			test
Modify_Attribute_FaultMgmn_SupportedAlarm_41_ReportingMechanism_1_accesslist			FaultMgmt.SupportedAlarm.41.ReportingMechanism			1			auto
Modify_Attribute_FaultMgmn_SupportedAlarm_41_ReportingMechanism_2_accesslist			FaultMgmt.SupportedAlarm.41.ReportingMechanism 			2			autotest
Modify_Attribute_FaultMgmn_SupportedAlarm_51_ReportingMechanism_0_accesslist			FaultMgmt.SupportedAlarm.51.ReportingMechanism			0			test
Modify_Attribute_FaultMgmn_SupportedAlarm_51_ReportingMechanism_1_accesslist			FaultMgmt.SupportedAlarm.51.ReportingMechanism			1			auto
Modify_Attribute_FaultMgmn_SupportedAlarm_51_ReportingMechanism_2_accesslist			FaultMgmt.SupportedAlarm.51.ReportingMechanism			2			autotest
Modify_Attribute_FaultMgmn_SupportedAlarm_61_ReportingMechanism_0_accesslist			FaultMgmt.SupportedAlarm.61.ReportingMechanism			0			test
Modify_Attribute_FaultMgmn_SupportedAlarm_61_ReportingMechanism_1_accesslist			FaultMgmt.SupportedAlarm.61.ReportingMechanism			1			auto
Modify_Attribute_FaultMgmn_SupportedAlarm_61_ReportingMechanism_2_accesslist			FaultMgmt.SupportedAlarm.61.ReportingMechanism			2			autotest
Modify_Attribute_FaultMgmn_SupportedAlarm_71_ReportingMechanism_0_accesslist			FaultMgmt.SupportedAlarm.71.ReportingMechanism			0			test
Modify_Attribute_FaultMgmn_SupportedAlarm_71_ReportingMechanism_1_accesslist			FaultMgmt.SupportedAlarm.71.ReportingMechanism			1			auto
Modify_Attribute_FaultMgmn_SupportedAlarm_71_ReportingMechanism_2_accesslist			FaultMgmt.SupportedAlarm.71.ReportingMechanism			2			autotest
Modify_Attribute_FaultMgmn_SupportedAlarm_81_ReportingMechanism_0_accesslist			FaultMgmt.SupportedAlarm.81.ReportingMechanism			0			test
Modify_Attribute_FaultMgmn_SupportedAlarm_81_ReportingMechanism_1_accesslist			FaultMgmt.SupportedAlarm.81.ReportingMechanism			1			auto
Modify_Attribute_FaultMgmn_SupportedAlarm_81_ReportingMechanism_2_accesslist			FaultMgmt.SupportedAlarm.81.ReportingMechanism			2			autotest
Modify_Attribute_FaultMgmn_SupportedAlarm_91_ReportingMechanism_0_accesslist			FaultMgmt.SupportedAlarm.91.ReportingMechanism			0			test
Modify_Attribute_FaultMgmn_SupportedAlarm_91_ReportingMechanism_1_accesslist			FaultMgmt.SupportedAlarm.91.ReportingMechanism			1			auto
Modify_Attribute_FaultMgmn_SupportedAlarm_91_ReportingMechanism_2_accesslist			FaultMgmt.SupportedAlarm.91.ReportingMechanism			2			autotest
Modify_Attribute_FaultMgmn_SupportedAlarm_101_ReportingMechanism_0_accesslist			FaultMgmt.SupportedAlarm.101.ReportingMechanism			0			test
Modify_Attribute_FaultMgmn_SupportedAlarm_101_ReportingMechanism_1_accesslist			FaultMgmt.SupportedAlarm.101.ReportingMechanism			1			auto
Modify_Attribute_FaultMgmn_SupportedAlarm_101_ReportingMechanism_2_accesslist			FaultMgmt.SupportedAlarm.101.ReportingMechanism			2			autotest

#This is MRMgmt casese
#This is MRMgmt casese
Modify_Attribute_FaultMgmn_SupportedAlarm_1_ReportingMechanism_0  			FaultMgmt.SupportedAlarm.1.ReportingMechanism			0
Modify_Attribute_FaultMgmn_SupportedAlarm_1_ReportingMechanism_1  			FaultMgmt.SupportedAlarm.1.ReportingMechanism 			1
Modify_Attribute_FaultMgmn_SupportedAlarm_1_ReportingMechanism_2  			FaultMgmt.SupportedAlarm.1.ReportingMechanism  			2
Modify_Attribute_FaultMgmn_SupportedAlarm_2_ReportingMechanism_0  			FaultMgmt.SupportedAlarm.2.ReportingMechanism			0
Modify_Attribute_FaultMgmn_SupportedAlarm_2_ReportingMechanism_1  			FaultMgmt.SupportedAlarm.2.ReportingMechanism			1
Modify_Attribute_FaultMgmn_SupportedAlarm_2_ReportingMechanism_2  			FaultMgmt.SupportedAlarm.2.ReportingMechanism  			2
Modify_Attribute_FaultMgmn_SupportedAlarm_3_ReportingMechanism_0  			FaultMgmt.SupportedAlarm.3.ReportingMechanism			0
Modify_Attribute_FaultMgmn_SupportedAlarm_3_ReportingMechanism_1  			FaultMgmt.SupportedAlarm.3.ReportingMechanism			1
Modify_Attribute_FaultMgmn_SupportedAlarm_3_ReportingMechanism_2  			FaultMgmt.SupportedAlarm.3.ReportingMechanism  			2
Modify_Attribute_FaultMgmn_SupportedAlarm_4_ReportingMechanism_0  			FaultMgmt.SupportedAlarm.4.ReportingMechanism			0
Modify_Attribute_FaultMgmn_SupportedAlarm_4_ReportingMechanism_1  			FaultMgmt.SupportedAlarm.4.ReportingMechanism			1
Modify_Attribute_FaultMgmn_SupportedAlarm_4_ReportingMechanism_2  			FaultMgmt.SupportedAlarm.4.ReportingMechanism  			2
Modify_Attribute_FaultMgmn_SupportedAlarm_5_ReportingMechanism_0  			FaultMgmt.SupportedAlarm.5.ReportingMechanism			0
Modify_Attribute_FaultMgmn_SupportedAlarm_5_ReportingMechanism_1  			FaultMgmt.SupportedAlarm.5.ReportingMechanism			1
Modify_Attribute_FaultMgmn_SupportedAlarm_5_ReportingMechanism_2  			FaultMgmt.SupportedAlarm.5.ReportingMechanism			2
Modify_Attribute_FaultMgmn_SupportedAlarm_6_ReportingMechanism_0  			FaultMgmt.SupportedAlarm.6.ReportingMechanism			0
Modify_Attribute_FaultMgmn_SupportedAlarm_6_ReportingMechanism_1  			FaultMgmt.SupportedAlarm.6.ReportingMechanism			1
Modify_Attribute_FaultMgmn_SupportedAlarm_6_ReportingMechanism_2  			FaultMgmt.SupportedAlarm.6.ReportingMechanism			2
Modify_Attribute_FaultMgmn_SupportedAlarm_7_ReportingMechanism_0  			FaultMgmt.SupportedAlarm.7.ReportingMechanism			0
Modify_Attribute_FaultMgmn_SupportedAlarm_7_ReportingMechanism_1  			FaultMgmt.SupportedAlarm.7.ReportingMechanism			1
Modify_Attribute_FaultMgmn_SupportedAlarm_7_ReportingMechanism_2  			FaultMgmt.SupportedAlarm.7.ReportingMechanism			2
Modify_Attribute_FaultMgmn_SupportedAlarm_8_ReportingMechanism_0  			FaultMgmt.SupportedAlarm.8.ReportingMechanism			0
Modify_Attribute_FaultMgmn_SupportedAlarm_8_ReportingMechanism_1  			FaultMgmt.SupportedAlarm.8.ReportingMechanism			1
Modify_Attribute_FaultMgmn_SupportedAlarm_8_ReportingMechanism_2  			FaultMgmt.SupportedAlarm.8.ReportingMechanism			2
Modify_Attribute_FaultMgmn_SupportedAlarm_9_ReportingMechanism_0  			FaultMgmt.SupportedAlarm.9.ReportingMechanism			0
Modify_Attribute_FaultMgmn_SupportedAlarm_9_ReportingMechanism_1  			FaultMgmt.SupportedAlarm.9.ReportingMechanism			1
Modify_Attribute_FaultMgmn_SupportedAlarm_9_ReportingMechanism_2  			FaultMgmt.SupportedAlarm.9.ReportingMechanism			2
Modify_Attribute_FaultMgmn_SupportedAlarm_10_ReportingMechanism_0 			FaultMgmt.SupportedAlarm.10.ReportingMechanism			0
Modify_Attribute_FaultMgmn_SupportedAlarm_10_ReportingMechanism_1 			FaultMgmt.SupportedAlarm.10.ReportingMechanism			1
Modify_Attribute_FaultMgmn_SupportedAlarm_10_ReportingMechanism_2 			FaultMgmt.SupportedAlarm.10.ReportingMechanism 			2
Modify_Attribute_FaultMgmn_SupportedAlarm_11_ReportingMechanism_0 			FaultMgmt.SupportedAlarm.11.ReportingMechanism			0
Modify_Attribute_FaultMgmn_SupportedAlarm_11_ReportingMechanism_1 			FaultMgmt.SupportedAlarm.11.ReportingMechanism			1
Modify_Attribute_FaultMgmn_SupportedAlarm_11_ReportingMechanism_2 			FaultMgmt.SupportedAlarm.11.ReportingMechanism 			2
Modify_Attribute_FaultMgmn_SupportedAlarm_21_ReportingMechanism_0 			FaultMgmt.SupportedAlarm.21.ReportingMechanism			0
Modify_Attribute_FaultMgmn_SupportedAlarm_21_ReportingMechanism_1 			FaultMgmt.SupportedAlarm.21.ReportingMechanism			1
Modify_Attribute_FaultMgmn_SupportedAlarm_21_ReportingMechanism_2 			FaultMgmt.SupportedAlarm.21.ReportingMechanism 			2
Modify_Attribute_FaultMgmn_SupportedAlarm_31_ReportingMechanism_0 			FaultMgmt.SupportedAlarm.31.ReportingMechanism			0
Modify_Attribute_FaultMgmn_SupportedAlarm_31_ReportingMechanism_1 			FaultMgmt.SupportedAlarm.31.ReportingMechanism			1
Modify_Attribute_FaultMgmn_SupportedAlarm_31_ReportingMechanism_2 			FaultMgmt.SupportedAlarm.31.ReportingMechanism 			2
Modify_Attribute_FaultMgmn_SupportedAlarm_41_ReportingMechanism_0 			FaultMgmt.SupportedAlarm.41.ReportingMechanism			0
Modify_Attribute_FaultMgmn_SupportedAlarm_41_ReportingMechanism_1 			FaultMgmt.SupportedAlarm.41.ReportingMechanism			1
Modify_Attribute_FaultMgmn_SupportedAlarm_41_ReportingMechanism_2 			FaultMgmt.SupportedAlarm.41.ReportingMechanism 			2
Modify_Attribute_FaultMgmn_SupportedAlarm_51_ReportingMechanism_0 			FaultMgmt.SupportedAlarm.51.ReportingMechanism			0
Modify_Attribute_FaultMgmn_SupportedAlarm_51_ReportingMechanism_1 			FaultMgmt.SupportedAlarm.51.ReportingMechanism			1
Modify_Attribute_FaultMgmn_SupportedAlarm_51_ReportingMechanism_2 			FaultMgmt.SupportedAlarm.51.ReportingMechanism			2
Modify_Attribute_FaultMgmn_SupportedAlarm_61_ReportingMechanism_0 			FaultMgmt.SupportedAlarm.61.ReportingMechanism			0
Modify_Attribute_FaultMgmn_SupportedAlarm_61_ReportingMechanism_1 			FaultMgmt.SupportedAlarm.61.ReportingMechanism			1
Modify_Attribute_FaultMgmn_SupportedAlarm_61_ReportingMechanism_2 			FaultMgmt.SupportedAlarm.61.ReportingMechanism			2
Modify_Attribute_FaultMgmn_SupportedAlarm_71_ReportingMechanism_0 			FaultMgmt.SupportedAlarm.71.ReportingMechanism			0
Modify_Attribute_FaultMgmn_SupportedAlarm_71_ReportingMechanism_1 			FaultMgmt.SupportedAlarm.71.ReportingMechanism			1
Modify_Attribute_FaultMgmn_SupportedAlarm_71_ReportingMechanism_2 			FaultMgmt.SupportedAlarm.71.ReportingMechanism			2
Modify_Attribute_FaultMgmn_SupportedAlarm_81_ReportingMechanism_0 			FaultMgmt.SupportedAlarm.81.ReportingMechanism			0
Modify_Attribute_FaultMgmn_SupportedAlarm_81_ReportingMechanism_1 			FaultMgmt.SupportedAlarm.81.ReportingMechanism			1
Modify_Attribute_FaultMgmn_SupportedAlarm_81_ReportingMechanism_2 			FaultMgmt.SupportedAlarm.81.ReportingMechanism			2
Modify_Attribute_FaultMgmn_SupportedAlarm_91_ReportingMechanism_0 			FaultMgmt.SupportedAlarm.91.ReportingMechanism			0
Modify_Attribute_FaultMgmn_SupportedAlarm_91_ReportingMechanism_1 			FaultMgmt.SupportedAlarm.91.ReportingMechanism			1
Modify_Attribute_FaultMgmn_SupportedAlarm_91_ReportingMechanism_2 			FaultMgmt.SupportedAlarm.91.ReportingMechanism			2
Modify_Attribute_FaultMgmn_SupportedAlarm_101_ReportingMechanism_0			FaultMgmt.SupportedAlarm.101.ReportingMechanism			0
Modify_Attribute_FaultMgmn_SupportedAlarm_101_ReportingMechanism_1			FaultMgmt.SupportedAlarm.101.ReportingMechanism			1
Modify_Attribute_FaultMgmn_SupportedAlarm_101_ReportingMechanism_2			FaultMgmt.SupportedAlarm.101.ReportingMechanism			2