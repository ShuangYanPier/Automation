*** Settings ***
Documentation
...  Case name: Set attribute -> ManagementServer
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

Force Tags          BJ    OMC    ManagementServer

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
#This is ManagementServer casese
Modify_Attribute_ManagementServer_ConnectionRequestPassword0_accesslist			ManagementServer.ConnectionRequestPassword 			0			test
Modify_Attribute_ManagementServer_ConnectionRequestPassword1_accesslist			ManagementServer.ConnectionRequestPassword 			1			auto
Modify_Attribute_ManagementServer_ConnectionRequestPassword2_accesslist			ManagementServer.ConnectionRequestPassword 			2			autotest
Modify_Attribute_ManagementServer_ConnectionRequestUsername0_accesslist			ManagementServer.ConnectionRequestUsername 			0			test
Modify_Attribute_ManagementServer_ConnectionRequestUsername1_accesslist			ManagementServer.ConnectionRequestUsername 			1			auto
Modify_Attribute_ManagementServer_ConnectionRequestUsername2_accesslist			ManagementServer.ConnectionRequestUsername 			2			autotest
Modify_Attribute_ManagementServer_Password0_accesslist							ManagementServer.Password    						0			test
Modify_Attribute_ManagementServer_Password1_accesslist							ManagementServer.Password    						1			auto
Modify_Attribute_ManagementServer_Password2_accesslist							ManagementServer.Password    						2			autotest
Modify_Attribute_ManagementServer_PeriodicInformEnable0_accesslist				ManagementServer.PeriodicInformEnable    			0			test
Modify_Attribute_ManagementServer_PeriodicInformEnable1_accesslist				ManagementServer.PeriodicInformEnable    			1			auto
Modify_Attribute_ManagementServer_PeriodicInformEnable2_accesslist				ManagementServer.PeriodicInformEnable    			2			autotest
Modify_Attribute_ManagementServer_PeriodicInformInterval0_accesslist			ManagementServer.PeriodicInformInterval   			0			test
Modify_Attribute_ManagementServer_PeriodicInformInterval1_accesslist			ManagementServer.PeriodicInformInterval   			1			auto
Modify_Attribute_ManagementServer_PeriodicInformInterval2_accesslist			ManagementServer.PeriodicInformInterval   			2			autotest
Modify_Attribute_ManagementServer_PeriodicInformTime0_accesslist				ManagementServer.PeriodicInformTime    				0			test
Modify_Attribute_ManagementServer_PeriodicInformTime1_accesslist				ManagementServer.PeriodicInformTime    				1			auto
Modify_Attribute_ManagementServer_PeriodicInformTime2_accesslist				ManagementServer.PeriodicInformTime    				2			autotest
Modify_Attribute_ManagementServer_STUNEnable0_accesslist						ManagementServer.STUNEnable    						0			test
Modify_Attribute_ManagementServer_STUNEnable1_accesslist						ManagementServer.STUNEnable    						1			auto
Modify_Attribute_ManagementServer_STUNEnable2_accesslist						ManagementServer.STUNEnable    						2			autotest
Modify_Attribute_ManagementServer_STUNMaximumKeepAlivePeriod0_accesslist		ManagementServer.STUNMaximumKeepAlivePeriod			0			test
Modify_Attribute_ManagementServer_STUNMaximumKeepAlivePeriod1_accesslist		ManagementServer.STUNMaximumKeepAlivePeriod			1			auto
Modify_Attribute_ManagementServer_STUNMaximumKeepAlivePeriod2_accesslist		ManagementServer.STUNMaximumKeepAlivePeriod			2			autotest
Modify_Attribute_ManagementServer_STUNMinimumKeepAlivePeriod0_accesslist		ManagementServer.STUNMinimumKeepAlivePeriod			0			test
Modify_Attribute_ManagementServer_STUNMinimumKeepAlivePeriod1_accesslist		ManagementServer.STUNMinimumKeepAlivePeriod			1			auto
Modify_Attribute_ManagementServer_STUNMinimumKeepAlivePeriod2_accesslist		ManagementServer.STUNMinimumKeepAlivePeriod			2			autotest
Modify_Attribute_ManagementServer_STUNPassword0_accesslist						ManagementServer.STUNPassword    					0			test
Modify_Attribute_ManagementServer_STUNPassword1_accesslist						ManagementServer.STUNPassword    					1			auto
Modify_Attribute_ManagementServer_STUNPassword2_accesslist						ManagementServer.STUNPassword    					2			autotest
Modify_Attribute_ManagementServer_STUNServerAddress0_accesslist					ManagementServer.STUNServerAddress    				0			test
Modify_Attribute_ManagementServer_STUNServerAddress1_accesslist					ManagementServer.STUNServerAddress    				1			auto
Modify_Attribute_ManagementServer_STUNServerAddress2_accesslist					ManagementServer.STUNServerAddress    				2			autotest
Modify_Attribute_ManagementServer_STUNServerPort0_accesslist					ManagementServer.STUNServerPort    					0			test
Modify_Attribute_ManagementServer_STUNServerPort1_accesslist					ManagementServer.STUNServerPort    					1			auto
Modify_Attribute_ManagementServer_STUNServerPort2_accesslist					ManagementServer.STUNServerPort    					2			autotest
Modify_Attribute_ManagementServer_STUNUsername0_accesslist						ManagementServer.STUNUsername    					0			test
Modify_Attribute_ManagementServer_STUNUsername1_accesslist						ManagementServer.STUNUsername    					1			auto
Modify_Attribute_ManagementServer_STUNUsername2_accesslist						ManagementServer.STUNUsername    					2			autotest
Modify_Attribute_ManagementServer_URL0_accesslist								ManagementServer.URL    							0			test
Modify_Attribute_ManagementServer_URL1_accesslist								ManagementServer.URL    							1			auto
Modify_Attribute_ManagementServer_URL2_accesslist								ManagementServer.URL    							2			autotest
Modify_Attribute_ManagementServer_Username0_accesslist							ManagementServer.Username    						0			test
Modify_Attribute_ManagementServer_Username1_accesslist							ManagementServer.Username    						1			auto
Modify_Attribute_ManagementServer_Username2_accesslist							ManagementServer.Username    						2			autotest

#This is accesslist default value omc and admin
Modify_Attribute_ManagementServer_ConnectionRequestPassword0			ManagementServer.ConnectionRequestPassword 			0
Modify_Attribute_ManagementServer_ConnectionRequestPassword1			ManagementServer.ConnectionRequestPassword 			1
Modify_Attribute_ManagementServer_ConnectionRequestPassword2			ManagementServer.ConnectionRequestPassword 			2
Modify_Attribute_ManagementServer_ConnectionRequestUsername0			ManagementServer.ConnectionRequestUsername 			0
Modify_Attribute_ManagementServer_ConnectionRequestUsername1			ManagementServer.ConnectionRequestUsername 			1
Modify_Attribute_ManagementServer_ConnectionRequestUsername2			ManagementServer.ConnectionRequestUsername 			2
Modify_Attribute_ManagementServer_Password0								ManagementServer.Password    						0
Modify_Attribute_ManagementServer_Password1								ManagementServer.Password    						1
Modify_Attribute_ManagementServer_Password2								ManagementServer.Password    						2
Modify_Attribute_ManagementServer_PeriodicInformEnable0					ManagementServer.PeriodicInformEnable    			0
Modify_Attribute_ManagementServer_PeriodicInformEnable1					ManagementServer.PeriodicInformEnable    			1
Modify_Attribute_ManagementServer_PeriodicInformEnable2					ManagementServer.PeriodicInformEnable    			2
Modify_Attribute_ManagementServer_PeriodicInformInterval0				ManagementServer.PeriodicInformInterval   			0
Modify_Attribute_ManagementServer_PeriodicInformInterval1				ManagementServer.PeriodicInformInterval   			1
Modify_Attribute_ManagementServer_PeriodicInformInterval2				ManagementServer.PeriodicInformInterval   			2
Modify_Attribute_ManagementServer_PeriodicInformTime0					ManagementServer.PeriodicInformTime    				0
Modify_Attribute_ManagementServer_PeriodicInformTime1					ManagementServer.PeriodicInformTime    				1
Modify_Attribute_ManagementServer_PeriodicInformTime2					ManagementServer.PeriodicInformTime    				2
Modify_Attribute_ManagementServer_STUNEnable0							ManagementServer.STUNEnable    						0
Modify_Attribute_ManagementServer_STUNEnable1							ManagementServer.STUNEnable    						1
Modify_Attribute_ManagementServer_STUNEnable2							ManagementServer.STUNEnable    						2
Modify_Attribute_ManagementServer_STUNMaximumKeepAlivePeriod0			ManagementServer.STUNMaximumKeepAlivePeriod			0
Modify_Attribute_ManagementServer_STUNMaximumKeepAlivePeriod1			ManagementServer.STUNMaximumKeepAlivePeriod			1
Modify_Attribute_ManagementServer_STUNMaximumKeepAlivePeriod2			ManagementServer.STUNMaximumKeepAlivePeriod			2
Modify_Attribute_ManagementServer_STUNMinimumKeepAlivePeriod0			ManagementServer.STUNMinimumKeepAlivePeriod			0
Modify_Attribute_ManagementServer_STUNMinimumKeepAlivePeriod1			ManagementServer.STUNMinimumKeepAlivePeriod			1
Modify_Attribute_ManagementServer_STUNMinimumKeepAlivePeriod2			ManagementServer.STUNMinimumKeepAlivePeriod			2
Modify_Attribute_ManagementServer_STUNPassword0							ManagementServer.STUNPassword    					0
Modify_Attribute_ManagementServer_STUNPassword1							ManagementServer.STUNPassword    					1
Modify_Attribute_ManagementServer_STUNPassword2							ManagementServer.STUNPassword    					2
Modify_Attribute_ManagementServer_STUNServerAddress0					ManagementServer.STUNServerAddress    				0
Modify_Attribute_ManagementServer_STUNServerAddress1					ManagementServer.STUNServerAddress    				1
Modify_Attribute_ManagementServer_STUNServerAddress2					ManagementServer.STUNServerAddress    				2
Modify_Attribute_ManagementServer_STUNServerPort0						ManagementServer.STUNServerPort    					0
Modify_Attribute_ManagementServer_STUNServerPort1						ManagementServer.STUNServerPort    					1
Modify_Attribute_ManagementServer_STUNServerPort2						ManagementServer.STUNServerPort    					2
Modify_Attribute_ManagementServer_STUNUsername0							ManagementServer.STUNUsername    					0
Modify_Attribute_ManagementServer_STUNUsername1							ManagementServer.STUNUsername    					1
Modify_Attribute_ManagementServer_STUNUsername2							ManagementServer.STUNUsername    					2
Modify_Attribute_ManagementServer_URL0									ManagementServer.URL    							0
Modify_Attribute_ManagementServer_URL1									ManagementServer.URL    							1
Modify_Attribute_ManagementServer_URL2									ManagementServer.URL    							2
Modify_Attribute_ManagementServer_Username0								ManagementServer.Username    						0
Modify_Attribute_ManagementServer_Username1								ManagementServer.Username    						1
Modify_Attribute_ManagementServer_Username2								ManagementServer.Username    						2