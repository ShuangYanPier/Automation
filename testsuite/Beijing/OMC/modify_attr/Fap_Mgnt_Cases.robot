*** Settings ***
Documentation
...  Case name: Set attribute -> FAP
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

Force Tags          BJ    OMC    Fap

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

## FAP
#Mo fuction of attribute mofitication   Device.FAP.MRMgmt,Device.FAP.PerfMgmt,Device.FAP.SCMgmt
## Notice:
#This is MRMgmt casese
Modify_Attribute_FAP_MRMgmt_Config_1_MRNCGIList0_accesslist        				FAP.MRMgmt.Config.1.MRNCGIList    			0		test
Modify_Attribute_FAP_MRMgmt_Config_1_MRNCGIList1_accesslist        				FAP.MRMgmt.Config.1.MRNCGIList 				1		auto
Modify_Attribute_FAP_MRMgmt_Config_1_MRNCGIList2_accesslist        				FAP.MRMgmt.Config.1.MRNCGIList     			2		autotest
Modify_Attribute_FAP_MRMgmt_Config_1_MeasureItems0_accesslist        			FAP.MRMgmt.Config.1.MeasureItems    		0		test
Modify_Attribute_FAP_MRMgmt_Config_1_MeasureItems1_accesslist        			FAP.MRMgmt.Config.1.MeasureItems  			1		auto
Modify_Attribute_FAP_MRMgmt_Config_1_MeasureItems2_accesslist        			FAP.MRMgmt.Config.1.MeasureItems   			2		autotest
Modify_Attribute_FAP_MRMgmt_Config_1_MeasureType0_accesslist        			FAP.MRMgmt.Config.1.MeasureType    			0		test
Modify_Attribute_FAP_MRMgmt_Config_1_MeasureType1_accesslist        			FAP.MRMgmt.Config.1.MeasureType    			1		auto
Modify_Attribute_FAP_MRMgmt_Config_1_MeasureType2_accesslist        			FAP.MRMgmt.Config.1.MeasureType   			2		autotest
Modify_Attribute_FAP_MRMgmt_Config_1_MrEnable0_accesslist        				FAP.MRMgmt.Config.1.MrEnable    			0		test
Modify_Attribute_FAP_MRMgmt_Config_1_MrEnable1_accesslist        				FAP.MRMgmt.Config.1.MrEnable   				1		auto
Modify_Attribute_FAP_MRMgmt_Config_1_MrEnable2_accesslist        				FAP.MRMgmt.Config.1.MrEnable   				2		autotest
Modify_Attribute_FAP_MRMgmt_Config_1_MrPassword0_accesslist         			FAP.MRMgmt.Config.1.MrPassword 				0		test
Modify_Attribute_FAP_MRMgmt_Config_1_MrPassword1_accesslist         			FAP.MRMgmt.Config.1.MrPassword 				1		auto
Modify_Attribute_FAP_MRMgmt_Config_1_MrPassword2_accesslist         			FAP.MRMgmt.Config.1.MrPassword    			2		autotest
Modify_Attribute_FAP_MRMgmt_Config_1_MrUrl0_accesslist         					FAP.MRMgmt.Config.1.MrUrl					0		test
Modify_Attribute_FAP_MRMgmt_Config_1_MrUrl1_accesslist         					FAP.MRMgmt.Config.1.MrUrl					1		auto
Modify_Attribute_FAP_MRMgmt_Config_1_MrUrl2_accesslist         					FAP.MRMgmt.Config.1.MrUrl 					2		autotest
Modify_Attribute_FAP_MRMgmt_Config_1_MrUsername0_accesslist        				FAP.MRMgmt.Config.1.MrUsername    			0		test
Modify_Attribute_FAP_MRMgmt_Config_1_MrUsername1_accesslist						FAP.MRMgmt.Config.1.MrUsername				1		auto
Modify_Attribute_FAP_MRMgmt_Config_1_MrUsername2_accesslist						FAP.MRMgmt.Config.1.MrUsername   			2		autotest
Modify_Attribute_FAP_MRMgmt_Config_1_OmcName0_accesslist         				FAP.MRMgmt.Config.1.OmcName 				0		test
Modify_Attribute_FAP_MRMgmt_Config_1_OmcName1_accesslist         				FAP.MRMgmt.Config.1.OmcName  				1		auto
Modify_Attribute_FAP_MRMgmt_Config_1_OmcName2_accesslist         				FAP.MRMgmt.Config.1.OmcName     			2		autotest
Modify_Attribute_FAP_MRMgmt_Config_1_PrbNum0_accesslist        					FAP.MRMgmt.Config.1.PrbNum     				0		test
Modify_Attribute_FAP_MRMgmt_Config_1_PrbNum1_accesslist							FAP.MRMgmt.Config.1.PrbNum   				1		auto
Modify_Attribute_FAP_MRMgmt_Config_1_PrbNum2_accesslist							FAP.MRMgmt.Config.1.PrbNum  				2		autotest
Modify_Attribute_FAP_MRMgmt_Config_1_SampleBeginTime0_accesslist        		FAP.MRMgmt.Config.1.SampleBeginTime 		0		test
Modify_Attribute_FAP_MRMgmt_Config_1_SampleBeginTime1_accesslist        		FAP.MRMgmt.Config.1.SampleBeginTime			1		auto
Modify_Attribute_FAP_MRMgmt_Config_1_SampleBeginTime2_accesslist        		FAP.MRMgmt.Config.1.SampleBeginTime 		2		autotest
Modify_Attribute_FAP_MRMgmt_Config_1_SampleEndTime0_accesslist        			FAP.MRMgmt.Config.1.SampleEndTime   		0		test
Modify_Attribute_FAP_MRMgmt_Config_1_SampleEndTime1_accesslist        			FAP.MRMgmt.Config.1.SampleEndTime  			1		auto
Modify_Attribute_FAP_MRMgmt_Config_1_SampleEndTime2_accesslist        			FAP.MRMgmt.Config.1.SampleEndTime   		2		autotest
Modify_Attribute_FAP_MRMgmt_Config_1_SamplePeriod0_accesslist        			FAP.MRMgmt.Config.1.SamplePeriod    		0		test
Modify_Attribute_FAP_MRMgmt_Config_1_SamplePeriod1_accesslist        			FAP.MRMgmt.Config.1.SamplePeriod    		1		auto
Modify_Attribute_FAP_MRMgmt_Config_1_SamplePeriod2_accesslist        			FAP.MRMgmt.Config.1.SamplePeriod    		2		autotest
Modify_Attribute_FAP_MRMgmt_Config_1_SubFrameNum0_accesslist        			FAP.MRMgmt.Config.1.SubFrameNum    			0		test
Modify_Attribute_FAP_MRMgmt_Config_1_SubFrameNum1_accesslist        			FAP.MRMgmt.Config.1.SubFrameNum    			1		auto
Modify_Attribute_FAP_MRMgmt_Config_1_SubFrameNum2_accesslist        			FAP.MRMgmt.Config.1.SubFrameNum    			2		autotest
Modify_Attribute_FAP_MRMgmt_Config_1_UploadPeriod0_accesslist        			FAP.MRMgmt.Config.1.UploadPeriod    		0		test
Modify_Attribute_FAP_MRMgmt_Config_1_UploadPeriod1_accesslist        			FAP.MRMgmt.Config.1.UploadPeriod    		1		auto
Modify_Attribute_FAP_MRMgmt_Config_1_UploadPeriod2_accesslist        			FAP.MRMgmt.Config.1.UploadPeriod    		2		autotest
Modify_Attribute_FAP_MRMgmt_Config_1_UserLabe0_accesslist        				FAP.MRMgmt.Config.1.UserLabel 				0		test
Modify_Attribute_FAP_MRMgmt_Config_1_UserLabe1_accesslist        				FAP.MRMgmt.Config.1.UserLabel 				1		auto
Modify_Attribute_FAP_MRMgmt_Config_1_UserLabe2_accesslist        				FAP.MRMgmt.Config.1.UserLabel 				2		autotest

# FAP -> PerfMgmt
Modify_Attribute_FAP_PerfMgmt_Config_1_Alias0_accesslist							FAP.PerfMgmt.Config.1.Alias    							0			test
Modify_Attribute_FAP_PerfMgmt_Config_1_Alias1_accesslist							FAP.PerfMgmt.Config.1.Alias 							1			auto
Modify_Attribute_FAP_PerfMgmt_Config_1_Alias2_accesslist							FAP.PerfMgmt.Config.1.Alias   							2			autotest
Modify_Attribute_FAP_PerfMgmt_Config_1_Enable0_accesslist							FAP.PerfMgmt.Config.1.Enable   							0			test
Modify_Attribute_FAP_PerfMgmt_Config_1_Enable1_accesslist							FAP.PerfMgmt.Config.1.Enable 							1			auto
Modify_Attribute_FAP_PerfMgmt_Config_1_Enable2_accesslist							FAP.PerfMgmt.Config.1.Enable  							2			autotest
Modify_Attribute_FAP_PerfMgmt_Config_1_Password0_accesslist							FAP.PerfMgmt.Config.1.Password    						0			test
Modify_Attribute_FAP_PerfMgmt_Config_1_Password1_accesslist							FAP.PerfMgmt.Config.1.Password							1			auto
Modify_Attribute_FAP_PerfMgmt_Config_1_Password2_accesslist							FAP.PerfMgmt.Config.1.Password      					2			autotest
Modify_Attribute_FAP_PerfMgmt_Config_1_PeriodicUploadInterval0_accesslist			FAP.PerfMgmt.Config.1.PeriodicUploadInterval			0			test
Modify_Attribute_FAP_PerfMgmt_Config_1_PeriodicUploadInterval1_accesslist			FAP.PerfMgmt.Config.1.PeriodicUploadInterval			1			auto
Modify_Attribute_FAP_PerfMgmt_Config_1_PeriodicUploadInterval2_accesslist			FAP.PerfMgmt.Config.1.PeriodicUploadInterval			2			autotest
Modify_Attribute_FAP_PerfMgmt_Config_1_PeriodicUploadTime0_accesslist				FAP.PerfMgmt.Config.1.PeriodicUploadTime    			0			test
Modify_Attribute_FAP_PerfMgmt_Config_1_PeriodicUploadTime1_accesslist				FAP.PerfMgmt.Config.1.PeriodicUploadTime    			1			auto
Modify_Attribute_FAP_PerfMgmt_Config_1_PeriodicUploadTime2_accesslist				FAP.PerfMgmt.Config.1.PeriodicUploadTime    			2			autotest
Modify_Attribute_FAP_PerfMgmt_Config_1_ReplenishEnable0_accesslist					FAP.PerfMgmt.Config.1.ReplenishEnable    				0			test
Modify_Attribute_FAP_PerfMgmt_Config_1_ReplenishEnable1_accesslist					FAP.PerfMgmt.Config.1.ReplenishEnable 					1			auto
Modify_Attribute_FAP_PerfMgmt_Config_1_ReplenishEnable2_accesslist					FAP.PerfMgmt.Config.1.ReplenishEnable      				2			autotest
Modify_Attribute_FAP_PerfMgmt_Config_1_ReplenishEndTime0_accesslist					FAP.PerfMgmt.Config.1.ReplenishEndTime    				0			test
Modify_Attribute_FAP_PerfMgmt_Config_1_ReplenishEndTime1_accesslist					FAP.PerfMgmt.Config.1.ReplenishEndTime    				1			auto
Modify_Attribute_FAP_PerfMgmt_Config_1_ReplenishEndTime2_accesslist					FAP.PerfMgmt.Config.1.ReplenishEndTime    				2			autotest
Modify_Attribute_FAP_PerfMgmt_Config_1_ReplenishStartTime0_accesslist				FAP.PerfMgmt.Config.1.ReplenishStartTime    			0			test
Modify_Attribute_FAP_PerfMgmt_Config_1_ReplenishStartTime1_accesslist				FAP.PerfMgmt.Config.1.ReplenishStartTime    			1			auto
Modify_Attribute_FAP_PerfMgmt_Config_1_ReplenishStartTime2_accesslist				FAP.PerfMgmt.Config.1.ReplenishStartTime    			2			autotest
Modify_Attribute_FAP_PerfMgmt_Config_1_URL0_accesslist								FAP.PerfMgmt.Config.1.URL    							0			test
Modify_Attribute_FAP_PerfMgmt_Config_1_URL1_accesslist								FAP.PerfMgmt.Config.1.URL    							1			auto
Modify_Attribute_FAP_PerfMgmt_Config_1_URL2_accesslist								FAP.PerfMgmt.Config.1.URL    							2			autotest
Modify_Attribute_FAP_PerfMgmt_Config_1_Username0_accesslist							FAP.PerfMgmt.Config.1.Username    						0			test
Modify_Attribute_FAP_PerfMgmt_Config_1_Username1_accesslist							FAP.PerfMgmt.Config.1.Username    						1			auto
Modify_Attribute_FAP_PerfMgmt_Config_1_Username2_accesslist							FAP.PerfMgmt.Config.1.Username    						2			autotest

# FAP -> SCMgmt
Modify_Attribute_FAP_SCMgmt_Config_1_CUPort0_accesslist														FAP.SCMgmt.Config.1.CUPort 															0			test
Modify_Attribute_FAP_SCMgmt_Config_1_CUPort1_accesslist														FAP.SCMgmt.Config.1.CUPort  														1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_CUPort2_accesslist														FAP.SCMgmt.Config.1.CUPort     														2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_DUPort0_accesslist														FAP.SCMgmt.Config.1.DUPort 															0			test
Modify_Attribute_FAP_SCMgmt_Config_1_DUPort1_accesslist														FAP.SCMgmt.Config.1.DUPort															1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_DUPort2_accesslist														FAP.SCMgmt.Config.1.DUPort   														2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_MaxUEs0_accesslist														FAP.SCMgmt.Config.1.MaxUEs    														0			test
Modify_Attribute_FAP_SCMgmt_Config_1_MaxUEs1_accesslist														FAP.SCMgmt.Config.1.MaxUEs    														1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_MaxUEs2_accesslist														FAP.SCMgmt.Config.1.MaxUEs    														2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_P2PNEMode0_accesslist													FAP.SCMgmt.Config.1.P2PNEMode    													0			test
Modify_Attribute_FAP_SCMgmt_Config_1_P2PNEMode1_accesslist													FAP.SCMgmt.Config.1.P2PNEMode    													1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_P2PNEMode2_accesslist													FAP.SCMgmt.Config.1.P2PNEMode    													2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_SCDatePeriod0_accesslist												FAP.SCMgmt.Config.1.SCDatePeriod    												0			test
Modify_Attribute_FAP_SCMgmt_Config_1_SCDatePeriod1_accesslist												FAP.SCMgmt.Config.1.SCDatePeriod													1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_SCDatePeriod2_accesslist												FAP.SCMgmt.Config.1.SCDatePeriod     												2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_SCEnable0_accesslist													FAP.SCMgmt.Config.1.SCEnable    													0			test
Modify_Attribute_FAP_SCMgmt_Config_1_SCEnable1_accesslist													FAP.SCMgmt.Config.1.SCEnable														1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_SCEnable2_accesslist													FAP.SCMgmt.Config.1.SCEnable    													2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_SCIPAddress0_accesslist												FAP.SCMgmt.Config.1.SCIPAddress 													0			test
Modify_Attribute_FAP_SCMgmt_Config_1_SCIPAddress1_accesslist												FAP.SCMgmt.Config.1.SCIPAddress 													1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_SCIPAddress2_accesslist												FAP.SCMgmt.Config.1.SCIPAddress    													2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_SCLoginID0_accesslist													FAP.SCMgmt.Config.1.SCLoginID   													0			test
Modify_Attribute_FAP_SCMgmt_Config_1_SCLoginID1_accesslist													FAP.SCMgmt.Config.1.SCLoginID 														1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_SCLoginID2_accesslist													FAP.SCMgmt.Config.1.SCLoginID  														2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_SCMgrIP0_accesslist													FAP.SCMgmt.Config.1.SCMgrIP															0			test
Modify_Attribute_FAP_SCMgmt_Config_1_SCMgrIP1_accesslist													FAP.SCMgmt.Config.1.SCMgrIP															1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_SCMgrIP2_accesslist													FAP.SCMgmt.Config.1.SCMgrIP    														2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_SCNCGIList0_accesslist													FAP.SCMgmt.Config.1.SCNCGIList    													0			test
Modify_Attribute_FAP_SCMgmt_Config_1_SCNCGIList1_accesslist													FAP.SCMgmt.Config.1.SCNCGIList														1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_SCNCGIList2_accesslist													FAP.SCMgmt.Config.1.SCNCGIList     													2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_SCPassword0_accesslist													FAP.SCMgmt.Config.1.SCPassword    													0			test
Modify_Attribute_FAP_SCMgmt_Config_1_SCPassword1_accesslist													FAP.SCMgmt.Config.1.SCPassword  													1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_SCPassword2_accesslist													FAP.SCMgmt.Config.1.SCPassword    													2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_SCPort0_accesslist														FAP.SCMgmt.Config.1.SCPort 															0			test
Modify_Attribute_FAP_SCMgmt_Config_1_SCPort1_accesslist														FAP.SCMgmt.Config.1.SCPort 															1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_SCPort2_accesslist														FAP.SCMgmt.Config.1.SCPort    														2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_SCSamplingBeginTime0_accesslist										FAP.SCMgmt.Config.1.SCSamplingBeginTime    											0			test
Modify_Attribute_FAP_SCMgmt_Config_1_SCSamplingBeginTime1_accesslist										FAP.SCMgmt.Config.1.SCSamplingBeginTime 											1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_SCSamplingBeginTime2_accesslist										FAP.SCMgmt.Config.1.SCSamplingBeginTime    											2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_SCSamplingEndTime0_accesslist											FAP.SCMgmt.Config.1.SCSamplingEndTime    											0			test
Modify_Attribute_FAP_SCMgmt_Config_1_SCSamplingEndTime1_accesslist											FAP.SCMgmt.Config.1.SCSamplingEndTime   											1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_SCSamplingEndTime2_accesslist											FAP.SCMgmt.Config.1.SCSamplingEndTime  												2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_SCSamplingTimeType0_accesslist											FAP.SCMgmt.Config.1.SCSamplingTimeType    											0			test
Modify_Attribute_FAP_SCMgmt_Config_1_SCSamplingTimeType1_accesslist											FAP.SCMgmt.Config.1.SCSamplingTimeType    											1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_SCSamplingTimeType2_accesslist											FAP.SCMgmt.Config.1.SCSamplingTimeType    											2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_SCTimePeriod1_0_accesslist												FAP.SCMgmt.Config.1.SCTimePeriod1 													0			test
Modify_Attribute_FAP_SCMgmt_Config_1_SCTimePeriod1_1_accesslist												FAP.SCMgmt.Config.1.SCTimePeriod1													1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_SCTimePeriod1_2_accesslist												FAP.SCMgmt.Config.1.SCTimePeriod1   												2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_SCTimePeriod2_0_accesslist												FAP.SCMgmt.Config.1.SCTimePeriod2													0			test
Modify_Attribute_FAP_SCMgmt_Config_1_SCTimePeriod2_1_accesslist												FAP.SCMgmt.Config.1.SCTimePeriod2													1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_SCTimePeriod2_2_accesslist												FAP.SCMgmt.Config.1.SCTimePeriod2    												2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_SCTimePeriod3_0_accesslist												FAP.SCMgmt.Config.1.SCTimePeriod3 													0			test
Modify_Attribute_FAP_SCMgmt_Config_1_SCTimePeriod3_1_accesslist												FAP.SCMgmt.Config.1.SCTimePeriod3													1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_SCTimePeriod3_2_accesslist												FAP.SCMgmt.Config.1.SCTimePeriod3   												2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_SCTimePeriod4_0_accesslist												FAP.SCMgmt.Config.1.SCTimePeriod4  													0			test
Modify_Attribute_FAP_SCMgmt_Config_1_SCTimePeriod4_1_accesslist												FAP.SCMgmt.Config.1.SCTimePeriod4													1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_SCTimePeriod4_2_accesslist												FAP.SCMgmt.Config.1.SCTimePeriod4  													2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_SCTimePeriod5_0_accesslist												FAP.SCMgmt.Config.1.SCTimePeriod5 													0			test
Modify_Attribute_FAP_SCMgmt_Config_1_SCTimePeriod5_1_accesslist												FAP.SCMgmt.Config.1.SCTimePeriod5 													1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_SCTimePeriod5_2_accesslist												FAP.SCMgmt.Config.1.SCTimePeriod5    												2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_SamplePeriod0_accesslist												FAP.SCMgmt.Config.1.SamplePeriod    												0			test
Modify_Attribute_FAP_SCMgmt_Config_1_SamplePeriod1_accesslist												FAP.SCMgmt.Config.1.SamplePeriod    												1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_SamplePeriod2_accesslist												FAP.SCMgmt.Config.1.SamplePeriod    												2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_UuAllEnable0_accesslist												FAP.SCMgmt.Config.1.UuAllEnable    													0			test
Modify_Attribute_FAP_SCMgmt_Config_1_UuAllEnable1_accesslist												FAP.SCMgmt.Config.1.UuAllEnable    													1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_UuAllEnable2_accesslist												FAP.SCMgmt.Config.1.UuAllEnable   													2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_UuCounterCheckEnable0_accesslist										FAP.SCMgmt.Config.1.UuCounterCheckEnable    										0			test
Modify_Attribute_FAP_SCMgmt_Config_1_UuCounterCheckEnable1_accesslist										FAP.SCMgmt.Config.1.UuCounterCheckEnable											1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_UuCounterCheckEnable2_accesslist										FAP.SCMgmt.Config.1.UuCounterCheckEnable     										2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_UuCounterCheckResponseEnable0_accesslist								FAP.SCMgmt.Config.1.UuCounterCheckResponseEnable									0			test
Modify_Attribute_FAP_SCMgmt_Config_1_UuCounterCheckResponseEnable1_accesslist								FAP.SCMgmt.Config.1.UuCounterCheckResponseEnable									1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_UuCounterCheckResponseEnable2_accesslist								FAP.SCMgmt.Config.1.UuCounterCheckResponseEnable									2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_UuDLInformationTransferEnable0_accesslist								FAP.SCMgmt.Config.1.UuDLInformationTransferEnable   								0			test
Modify_Attribute_FAP_SCMgmt_Config_1_UuDLInformationTransferEnable1_accesslist								FAP.SCMgmt.Config.1.UuDLInformationTransferEnable  									1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_UuDLInformationTransferEnable2_accesslist								FAP.SCMgmt.Config.1.UuDLInformationTransferEnable    								2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_UuEnable0_accesslist													FAP.SCMgmt.Config.1.UuEnable    													0			test
Modify_Attribute_FAP_SCMgmt_Config_1_UuEnable1_accesslist													FAP.SCMgmt.Config.1.UuEnable  														1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_UuEnable2_accesslist													FAP.SCMgmt.Config.1.UuEnable   														2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_UuExtendAllEnable0_accesslist											FAP.SCMgmt.Config.1.UuExtendAllEnable   									 		0			test
Modify_Attribute_FAP_SCMgmt_Config_1_UuExtendAllEnable1_accesslist											FAP.SCMgmt.Config.1.UuExtendAllEnable  												1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_UuExtendAllEnable2_accesslist											FAP.SCMgmt.Config.1.UuExtendAllEnable   											2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_UuExtendCQIEnable0_accesslist											FAP.SCMgmt.Config.1.UuExtendCQIEnable    											0			test
Modify_Attribute_FAP_SCMgmt_Config_1_UuExtendCQIEnable1_accesslist											FAP.SCMgmt.Config.1.UuExtendCQIEnable    											1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_UuExtendCQIEnable2_accesslist											FAP.SCMgmt.Config.1.UuExtendCQIEnable   											2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_UuExtendDtchPrbAssnDlEnable0_accesslist								FAP.SCMgmt.Config.1.UuExtendDtchPrbAssnDlEnable    									0			test
Modify_Attribute_FAP_SCMgmt_Config_1_UuExtendDtchPrbAssnDlEnable1_accesslist								FAP.SCMgmt.Config.1.UuExtendDtchPrbAssnDlEnable										1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_UuExtendDtchPrbAssnDlEnable2_accesslist								FAP.SCMgmt.Config.1.UuExtendDtchPrbAssnDlEnable    									2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_UuExtendDtchPrbAssnUlEnable0_accesslist								FAP.SCMgmt.Config.1.UuExtendDtchPrbAssnUlEnable    									0			test
Modify_Attribute_FAP_SCMgmt_Config_1_UuExtendDtchPrbAssnUlEnable1_accesslist								FAP.SCMgmt.Config.1.UuExtendDtchPrbAssnUlEnable										1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_UuExtendDtchPrbAssnUlEnable2_accesslist								FAP.SCMgmt.Config.1.UuExtendDtchPrbAssnUlEnable    									2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_UuExtendDtchPrbTotDlEnable0_accesslist									FAP.SCMgmt.Config.1.UuExtendDtchPrbTotDlEnable    									0			test
Modify_Attribute_FAP_SCMgmt_Config_1_UuExtendDtchPrbTotDlEnable1_accesslist									FAP.SCMgmt.Config.1.UuExtendDtchPrbTotDlEnable										1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_UuExtendDtchPrbTotDlEnable2_accesslist									FAP.SCMgmt.Config.1.UuExtendDtchPrbTotDlEnable    									2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_UuExtendDtchPrbTotUlEnable0_accesslist									FAP.SCMgmt.Config.1.UuExtendDtchPrbTotUlEnable    									0			test
Modify_Attribute_FAP_SCMgmt_Config_1_UuExtendDtchPrbTotUlEnable1_accesslist									FAP.SCMgmt.Config.1.UuExtendDtchPrbTotUlEnable										1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_UuExtendDtchPrbTotUlEnable2_accesslist									FAP.SCMgmt.Config.1.UuExtendDtchPrbTotUlEnable    									2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_UuExtendEnable0_accesslist												FAP.SCMgmt.Config.1.UuExtendEnable    												0			test
Modify_Attribute_FAP_SCMgmt_Config_1_UuExtendEnable1_accesslist												FAP.SCMgmt.Config.1.UuExtendEnable													1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_UuExtendEnable2_accesslist												FAP.SCMgmt.Config.1.UuExtendEnable    												2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_UuExtendgNBReceivedInterfereEnable0_accesslist							FAP.SCMgmt.Config.1.UuExtendgNBReceivedInterfereEnable    							0			test
Modify_Attribute_FAP_SCMgmt_Config_1_UuExtendgNBReceivedInterfereEnable1_accesslist							FAP.SCMgmt.Config.1.UuExtendgNBReceivedInterfereEnable								1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_UuExtendgNBReceivedInterfereEnable2_accesslist							FAP.SCMgmt.Config.1.UuExtendgNBReceivedInterfereEnable    							2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_UuExtendPHREnable0_accesslist											FAP.SCMgmt.Config.1.UuExtendPHREnable    											0			test
Modify_Attribute_FAP_SCMgmt_Config_1_UuExtendPHREnable1_accesslist											FAP.SCMgmt.Config.1.UuExtendPHREnable												1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_UuExtendPHREnable2_accesslist											FAP.SCMgmt.Config.1.UuExtendPHREnable    											2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_UuExtendTAEnable0_accesslist											FAP.SCMgmt.Config.1.UuExtendTAEnable    											0			test
Modify_Attribute_FAP_SCMgmt_Config_1_UuExtendTAEnable1_accesslist											FAP.SCMgmt.Config.1.UuExtendTAEnable												1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_UuExtendTAEnable2_accesslist											FAP.SCMgmt.Config.1.UuExtendTAEnable    											2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_UuExtendULSINREnable0_accesslist										FAP.SCMgmt.Config.1.UuExtendULSINREnable    										0			test
Modify_Attribute_FAP_SCMgmt_Config_1_UuExtendULSINREnable1_accesslist										FAP.SCMgmt.Config.1.UuExtendULSINREnable											1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_UuExtendULSINREnable2_accesslist										FAP.SCMgmt.Config.1.UuExtendULSINREnable    										2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_UuLocationMeasurementIndicationEnable0_accesslist						FAP.SCMgmt.Config.1.UuLocationMeasurementIndicationEnable    						0			test
Modify_Attribute_FAP_SCMgmt_Config_1_UuLocationMeasurementIndicationEnable1_accesslist						FAP.SCMgmt.Config.1.UuLocationMeasurementIndicationEnable							1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_UuLocationMeasurementIndicationEnable2_accesslist						FAP.SCMgmt.Config.1.UuLocationMeasurementIndicationEnable    						2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_UuMeasurementReportEnable0_accesslist									FAP.SCMgmt.Config.1.UuMeasurementReportEnable    									0			test
Modify_Attribute_FAP_SCMgmt_Config_1_UuMeasurementReportEnable1_accesslist									FAP.SCMgmt.Config.1.UuMeasurementReportEnable										1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_UuMeasurementReportEnable2_accesslist									FAP.SCMgmt.Config.1.UuMeasurementReportEnable    									2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_UuMobilityFromNRCommandEnable0_accesslist								FAP.SCMgmt.Config.1.UuMobilityFromNRCommandEnable    								0			test
Modify_Attribute_FAP_SCMgmt_Config_1_UuMobilityFromNRCommandEnable1_accesslist								FAP.SCMgmt.Config.1.UuMobilityFromNRCommandEnable									1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_UuMobilityFromNRCommandEnable2_accesslist								FAP.SCMgmt.Config.1.UuMobilityFromNRCommandEnable    								2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_UuRRCReconfigurationCompleteEnable0_accesslist							FAP.SCMgmt.Config.1.UuRRCReconfigurationCompleteEnable  				  			0			test
Modify_Attribute_FAP_SCMgmt_Config_1_UuRRCReconfigurationCompleteEnable1_accesslist							FAP.SCMgmt.Config.1.UuRRCReconfigurationCompleteEnable								1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_UuRRCReconfigurationCompleteEnable2_accesslist							FAP.SCMgmt.Config.1.UuRRCReconfigurationCompleteEnable  				  			2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_UuRRCReconfigurationEnable0_accesslist									FAP.SCMgmt.Config.1.UuRRCReconfigurationEnable    									0			test
Modify_Attribute_FAP_SCMgmt_Config_1_UuRRCReconfigurationEnable1_accesslist									FAP.SCMgmt.Config.1.UuRRCReconfigurationEnable										1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_UuRRCReconfigurationEnable2_accesslist									FAP.SCMgmt.Config.1.UuRRCReconfigurationEnable     									2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_UuRRCReestablishmentCompleteEnable0_accesslist							FAP.SCMgmt.Config.1.UuRRCReestablishmentCompleteEnable  				  			0			test
Modify_Attribute_FAP_SCMgmt_Config_1_UuRRCReestablishmentCompleteEnable1_accesslist							FAP.SCMgmt.Config.1.UuRRCReestablishmentCompleteEnable								1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_UuRRCReestablishmentCompleteEnable2_accesslist							FAP.SCMgmt.Config.1.UuRRCReestablishmentCompleteEnable  				  			2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_UuRRCReestablishmentEnable0_accesslist									FAP.SCMgmt.Config.1.UuRRCReestablishmentEnable    									0			test
Modify_Attribute_FAP_SCMgmt_Config_1_UuRRCReestablishmentEnable1_accesslist									FAP.SCMgmt.Config.1.UuRRCReestablishmentEnable										1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_UuRRCReestablishmentEnable2_accesslist									FAP.SCMgmt.Config.1.UuRRCReestablishmentEnable    									2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_UuRRCReestablishmentRequestEnable0_accesslist							FAP.SCMgmt.Config.1.UuRRCReestablishmentRequestEnable   				 			0			test
Modify_Attribute_FAP_SCMgmt_Config_1_UuRRCReestablishmentRequestEnable1_accesslist							FAP.SCMgmt.Config.1.UuRRCReestablishmentRequestEnable								1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_UuRRCReestablishmentRequestEnable2_accesslist							FAP.SCMgmt.Config.1.UuRRCReestablishmentRequestEnable   				 			2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_UuRRCRejectEnable0_accesslist											FAP.SCMgmt.Config.1.UuRRCRejectEnable    											0			test
Modify_Attribute_FAP_SCMgmt_Config_1_UuRRCRejectEnable1_accesslist											FAP.SCMgmt.Config.1.UuRRCRejectEnable												1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_UuRRCRejectEnable2_accesslist											FAP.SCMgmt.Config.1.UuRRCRejectEnable    											2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_UuRRCReleaseEnable0_accesslist											FAP.SCMgmt.Config.1.UuRRCReleaseEnable    											0			test
Modify_Attribute_FAP_SCMgmt_Config_1_UuRRCReleaseEnable1_accesslist											FAP.SCMgmt.Config.1.UuRRCReleaseEnable												1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_UuRRCReleaseEnable2_accesslist											FAP.SCMgmt.Config.1.UuRRCReleaseEnable    											2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_UuRRCResumeCompleteEnable0_accesslist									FAP.SCMgmt.Config.1.UuRRCResumeCompleteEnable   								 	0			test
Modify_Attribute_FAP_SCMgmt_Config_1_UuRRCResumeCompleteEnable1_accesslist									FAP.SCMgmt.Config.1.UuRRCResumeCompleteEnable										1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_UuRRCResumeCompleteEnable2_accesslist									FAP.SCMgmt.Config.1.UuRRCResumeCompleteEnable   								 	2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_UuRRCResumeEnable0_accesslist											FAP.SCMgmt.Config.1.UuRRCResumeEnable    											0			test
Modify_Attribute_FAP_SCMgmt_Config_1_UuRRCResumeEnable1_accesslist											FAP.SCMgmt.Config.1.UuRRCResumeEnable												1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_UuRRCResumeEnable2_accesslist											FAP.SCMgmt.Config.1.UuRRCResumeEnable    											2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_UuRRCResumeRequestEnable0_accesslist									FAP.SCMgmt.Config.1.UuRRCResumeRequestEnable    									0			test
Modify_Attribute_FAP_SCMgmt_Config_1_UuRRCResumeRequestEnable1_accesslist									FAP.SCMgmt.Config.1.UuRRCResumeRequestEnable										1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_UuRRCResumeRequestEnable2_accesslist									FAP.SCMgmt.Config.1.UuRRCResumeRequestEnable    									2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_UuRRCSetupCompleteEnable0_accesslist									FAP.SCMgmt.Config.1.UuRRCSetupCompleteEnable    									0			test
Modify_Attribute_FAP_SCMgmt_Config_1_UuRRCSetupCompleteEnable1_accesslist									FAP.SCMgmt.Config.1.UuRRCSetupCompleteEnable										1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_UuRRCSetupCompleteEnable2_accesslist									FAP.SCMgmt.Config.1.UuRRCSetupCompleteEnable    									2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_UuRRCSetupEnable0_accesslist											FAP.SCMgmt.Config.1.UuRRCSetupEnable    											0			test
Modify_Attribute_FAP_SCMgmt_Config_1_UuRRCSetupEnable1_accesslist											FAP.SCMgmt.Config.1.UuRRCSetupEnable												1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_UuRRCSetupEnable2_accesslist											FAP.SCMgmt.Config.1.UuRRCSetupEnable    											2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_UuRRCSetupRequestEnable0_accesslist									FAP.SCMgmt.Config.1.UuRRCSetupRequestEnable    										0			test
Modify_Attribute_FAP_SCMgmt_Config_1_UuRRCSetupRequestEnable1_accesslist									FAP.SCMgmt.Config.1.UuRRCSetupRequestEnable											1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_UuRRCSetupRequestEnable2_accesslist									FAP.SCMgmt.Config.1.UuRRCSetupRequestEnable    										2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_UuSCGFailureInformationNREnable0_accesslist							FAP.SCMgmt.Config.1.UuSCGFailureInformationNREnable    								0			test
Modify_Attribute_FAP_SCMgmt_Config_1_UuSCGFailureInformationNREnable1_accesslist							FAP.SCMgmt.Config.1.UuSCGFailureInformationNREnable									1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_UuSCGFailureInformationNREnable2_accesslist							FAP.SCMgmt.Config.1.UuSCGFailureInformationNREnable    								2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_UuSecurityModeCommandEnable0_accesslist								FAP.SCMgmt.Config.1.UuSecurityModeCommandEnable    									0			test
Modify_Attribute_FAP_SCMgmt_Config_1_UuSecurityModeCommandEnable1_accesslist								FAP.SCMgmt.Config.1.UuSecurityModeCommandEnable 									1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_UuSecurityModeCommandEnable2_accesslist								FAP.SCMgmt.Config.1.UuSecurityModeCommandEnable    									2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_UuSecurityModeCompleteEnable0_accesslist								FAP.SCMgmt.Config.1.UuSecurityModeCompleteEnable    								0			test
Modify_Attribute_FAP_SCMgmt_Config_1_UuSecurityModeCompleteEnable1_accesslist								FAP.SCMgmt.Config.1.UuSecurityModeCompleteEnable									1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_UuSecurityModeCompleteEnable2_accesslist								FAP.SCMgmt.Config.1.UuSecurityModeCompleteEnable    								2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_UuSecurityModeFailureEnable0_accesslist								FAP.SCMgmt.Config.1.UuSecurityModeFailureEnable    									0			test
Modify_Attribute_FAP_SCMgmt_Config_1_UuSecurityModeFailureEnable1_accesslist								FAP.SCMgmt.Config.1.UuSecurityModeFailureEnable										1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_UuSecurityModeFailureEnable2_accesslist								FAP.SCMgmt.Config.1.UuSecurityModeFailureEnable    									2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_UuUEAssistanceInformationEnable0_accesslist							FAP.SCMgmt.Config.1.UuUEAssistanceInformationEnable    								0			test
Modify_Attribute_FAP_SCMgmt_Config_1_UuUEAssistanceInformationEnable1_accesslist							FAP.SCMgmt.Config.1.UuUEAssistanceInformationEnable 								1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_UuUEAssistanceInformationEnable2_accesslist							FAP.SCMgmt.Config.1.UuUEAssistanceInformationEnable   								2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_UuUECapabilityEnquiryEnable0_accesslist								FAP.SCMgmt.Config.1.UuUECapabilityEnquiryEnable    									0			test
Modify_Attribute_FAP_SCMgmt_Config_1_UuUECapabilityEnquiryEnable1_accesslist								FAP.SCMgmt.Config.1.UuUECapabilityEnquiryEnable 									1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_UuUECapabilityEnquiryEnable2_accesslist								FAP.SCMgmt.Config.1.UuUECapabilityEnquiryEnable   									2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_UuUECapabilityInformationEnable0_accesslist							FAP.SCMgmt.Config.1.UuUECapabilityInformationEnable    								0			test
Modify_Attribute_FAP_SCMgmt_Config_1_UuUECapabilityInformationEnable1_accesslist							FAP.SCMgmt.Config.1.UuUECapabilityInformationEnable 								1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_UuUECapabilityInformationEnable2_accesslist							FAP.SCMgmt.Config.1.UuUECapabilityInformationEnable   								2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_UuULInformationTransferEnable0_accesslist								FAP.SCMgmt.Config.1.UuULInformationTransferEnable    								0			test
Modify_Attribute_FAP_SCMgmt_Config_1_UuULInformationTransferEnable1_accesslist								FAP.SCMgmt.Config.1.UuULInformationTransferEnable									1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_UuULInformationTransferEnable2_accesslist								FAP.SCMgmt.Config.1.UuULInformationTransferEnable    								2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_X2AllEnable0_accesslist												FAP.SCMgmt.Config.1.X2AllEnable    													0			test
Modify_Attribute_FAP_SCMgmt_Config_1_X2AllEnable1_accesslist												FAP.SCMgmt.Config.1.X2AllEnable														1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_X2AllEnable2_accesslist												FAP.SCMgmt.Config.1.X2AllEnable    													2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_X2Enable0_accesslist													FAP.SCMgmt.Config.1.X2Enable    													0			test
Modify_Attribute_FAP_SCMgmt_Config_1_X2Enable1_accesslist													FAP.SCMgmt.Config.1.X2Enable														1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_X2Enable2_accesslist													FAP.SCMgmt.Config.1.X2Enable    													2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_X2EN-DCCELLACTIVATIONFAILUREEnable0_accesslist							FAP.SCMgmt.Config.1.X2EN-DCCELLACTIVATIONFAILUREEnable    							0			test
Modify_Attribute_FAP_SCMgmt_Config_1_X2EN-DCCELLACTIVATIONFAILUREEnable1_accesslist							FAP.SCMgmt.Config.1.X2EN-DCCELLACTIVATIONFAILUREEnable								1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_X2EN-DCCELLACTIVATIONFAILUREEnable2_accesslist							FAP.SCMgmt.Config.1.X2EN-DCCELLACTIVATIONFAILUREEnable   							2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_X2EN-DCCELLACTIVATIONREQUESTEnable0_accesslist							FAP.SCMgmt.Config.1.X2EN-DCCELLACTIVATIONREQUESTEnable    							0			test
Modify_Attribute_FAP_SCMgmt_Config_1_X2EN-DCCELLACTIVATIONREQUESTEnable1_accesslist							FAP.SCMgmt.Config.1.X2EN-DCCELLACTIVATIONREQUESTEnable								1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_X2EN-DCCELLACTIVATIONREQUESTEnable2_accesslist							FAP.SCMgmt.Config.1.X2EN-DCCELLACTIVATIONREQUESTEnable    							2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_X2EN-DCCELLACTIVATIONRESPONSEEnable0_accesslist						FAP.SCMgmt.Config.1.X2EN-DCCELLACTIVATIONRESPONSEEnable    							0			test
Modify_Attribute_FAP_SCMgmt_Config_1_X2EN-DCCELLACTIVATIONRESPONSEEnable1_accesslist						FAP.SCMgmt.Config.1.X2EN-DCCELLACTIVATIONRESPONSEEnable								1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_X2EN-DCCELLACTIVATIONRESPONSEEnable2_accesslist						FAP.SCMgmt.Config.1.X2EN-DCCELLACTIVATIONRESPONSEEnable    							2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_X2EN-DCCONFIGURATIONUPDATEACKNOWLEDGEEnable0_accesslist				FAP.SCMgmt.Config.1.X2EN-DCCONFIGURATIONUPDATEACKNOWLEDGEEnable 					0			test
Modify_Attribute_FAP_SCMgmt_Config_1_X2EN-DCCONFIGURATIONUPDATEACKNOWLEDGEEnable1_accesslist				FAP.SCMgmt.Config.1.X2EN-DCCONFIGURATIONUPDATEACKNOWLEDGEEnable						1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_X2EN-DCCONFIGURATIONUPDATEACKNOWLEDGEEnable2_accesslist				FAP.SCMgmt.Config.1.X2EN-DCCONFIGURATIONUPDATEACKNOWLEDGEEnable 					2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_X2EN-DCCONFIGURATIONUPDATEEnable0_accesslist							FAP.SCMgmt.Config.1.X2EN-DCCONFIGURATIONUPDATEEnable    							0			test
Modify_Attribute_FAP_SCMgmt_Config_1_X2EN-DCCONFIGURATIONUPDATEEnable1_accesslist							FAP.SCMgmt.Config.1.X2EN-DCCONFIGURATIONUPDATEEnable								1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_X2EN-DCCONFIGURATIONUPDATEEnable2_accesslist							FAP.SCMgmt.Config.1.X2EN-DCCONFIGURATIONUPDATEEnable    							2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_X2EN-DCCONFIGURATIONUPDATEFAILUREEnable0_accesslist					FAP.SCMgmt.Config.1.X2EN-DCCONFIGURATIONUPDATEFAILUREEnable    						0			test
Modify_Attribute_FAP_SCMgmt_Config_1_X2EN-DCCONFIGURATIONUPDATEFAILUREEnable1_accesslist					FAP.SCMgmt.Config.1.X2EN-DCCONFIGURATIONUPDATEFAILUREEnable							1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_X2EN-DCCONFIGURATIONUPDATEFAILUREEnable2_accesslist					FAP.SCMgmt.Config.1.X2EN-DCCONFIGURATIONUPDATEFAILUREEnable    						2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_X2EN-DCX2SETUPFAILUREEnable0_accesslist								FAP.SCMgmt.Config.1.X2EN-DCX2SETUPFAILUREEnable    									0			test
Modify_Attribute_FAP_SCMgmt_Config_1_X2EN-DCX2SETUPFAILUREEnable1_accesslist								FAP.SCMgmt.Config.1.X2EN-DCX2SETUPFAILUREEnable										1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_X2EN-DCX2SETUPFAILUREEnable2_accesslist								FAP.SCMgmt.Config.1.X2EN-DCX2SETUPFAILUREEnable    									2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_X2EN-DCX2SETUPREQUESTEnable0_accesslist								FAP.SCMgmt.Config.1.X2EN-DCX2SETUPREQUESTEnable    									0			test
Modify_Attribute_FAP_SCMgmt_Config_1_X2EN-DCX2SETUPREQUESTEnable1_accesslist								FAP.SCMgmt.Config.1.X2EN-DCX2SETUPREQUESTEnable										1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_X2EN-DCX2SETUPREQUESTEnable2_accesslist								FAP.SCMgmt.Config.1.X2EN-DCX2SETUPREQUESTEnable    									2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_X2EN-DCX2SETUPRESPONSEEnable0_accesslist								FAP.SCMgmt.Config.1.X2EN-DCX2SETUPRESPONSEEnable    								0			test
Modify_Attribute_FAP_SCMgmt_Config_1_X2EN-DCX2SETUPRESPONSEEnable1_accesslist								FAP.SCMgmt.Config.1.X2EN-DCX2SETUPRESPONSEEnable									1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_X2EN-DCX2SETUPRESPONSEEnable2_accesslist								FAP.SCMgmt.Config.1.X2EN-DCX2SETUPRESPONSEEnable    								2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_X2E-UTRA-NRCELLRESOURCECOORDINATIONREQUESTEnable0_accesslist			FAP.SCMgmt.Config.1.X2E-UTRA-NRCELLRESOURCECOORDINATIONREQUESTEnable    			0			test
Modify_Attribute_FAP_SCMgmt_Config_1_X2E-UTRA-NRCELLRESOURCECOORDINATIONREQUESTEnable1_accesslist			FAP.SCMgmt.Config.1.X2E-UTRA-NRCELLRESOURCECOORDINATIONREQUESTEnable				1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_X2E-UTRA-NRCELLRESOURCECOORDINATIONREQUESTEnable2_accesslist			FAP.SCMgmt.Config.1.X2E-UTRA-NRCELLRESOURCECOORDINATIONREQUESTEnable    			2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_X2E-UTRA-NRCELLRESOURCECOORDINATIONRESPONSEEnable0_accesslist			FAP.SCMgmt.Config.1.X2E-UTRA-NRCELLRESOURCECOORDINATIONRESPONSEEnable   			0			test
Modify_Attribute_FAP_SCMgmt_Config_1_X2E-UTRA-NRCELLRESOURCECOORDINATIONRESPONSEEnable1_accesslist			FAP.SCMgmt.Config.1.X2E-UTRA-NRCELLRESOURCECOORDINATIONRESPONSEEnable				1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_X2E-UTRA-NRCELLRESOURCECOORDINATIONRESPONSEEnable2_accesslist			FAP.SCMgmt.Config.1.X2E-UTRA-NRCELLRESOURCECOORDINATIONRESPONSEEnable   			2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_X2PARTIALRESETCONFIRMEnable0_accesslist								FAP.SCMgmt.Config.1.X2PARTIALRESETCONFIRMEnable    									0			test
Modify_Attribute_FAP_SCMgmt_Config_1_X2PARTIALRESETCONFIRMEnable1_accesslist								FAP.SCMgmt.Config.1.X2PARTIALRESETCONFIRMEnable										1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_X2PARTIALRESETCONFIRMEnable2_accesslist								FAP.SCMgmt.Config.1.X2PARTIALRESETCONFIRMEnable    									2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_X2PARTIALRESETREQUIREDEnable0_accesslist								FAP.SCMgmt.Config.1.X2PARTIALRESETREQUIREDEnable    								0			test
Modify_Attribute_FAP_SCMgmt_Config_1_X2PARTIALRESETREQUIREDEnable1_accesslist								FAP.SCMgmt.Config.1.X2PARTIALRESETREQUIREDEnable									1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_X2PARTIALRESETREQUIREDEnable2_accesslist								FAP.SCMgmt.Config.1.X2PARTIALRESETREQUIREDEnable    								2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_X2RRCTRANSFEREnable0_accesslist										FAP.SCMgmt.Config.1.X2RRCTRANSFEREnable    											0			test
Modify_Attribute_FAP_SCMgmt_Config_1_X2RRCTRANSFEREnable1_accesslist										FAP.SCMgmt.Config.1.X2RRCTRANSFEREnable												1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_X2RRCTRANSFEREnable2_accesslist										FAP.SCMgmt.Config.1.X2RRCTRANSFEREnable    											2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_X2SECONDARYRATDATAUSAGEREPORTEnable0_accesslist						FAP.SCMgmt.Config.1.X2SECONDARYRATDATAUSAGEREPORTEnable    							0			test
Modify_Attribute_FAP_SCMgmt_Config_1_X2SECONDARYRATDATAUSAGEREPORTEnable1_accesslist						FAP.SCMgmt.Config.1.X2SECONDARYRATDATAUSAGEREPORTEnable								1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_X2SECONDARYRATDATAUSAGEREPORTEnable2_accesslist						FAP.SCMgmt.Config.1.X2SECONDARYRATDATAUSAGEREPORTEnable    							2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_X2SGNBACTIVITYNOTIFICATIONEnable0_accesslist							FAP.SCMgmt.Config.1.X2SGNBACTIVITYNOTIFICATIONEnable    							0			test
Modify_Attribute_FAP_SCMgmt_Config_1_X2SGNBACTIVITYNOTIFICATIONEnable1_accesslist							FAP.SCMgmt.Config.1.X2SGNBACTIVITYNOTIFICATIONEnable								1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_X2SGNBACTIVITYNOTIFICATIONEnable2_accesslist							FAP.SCMgmt.Config.1.X2SGNBACTIVITYNOTIFICATIONEnable    							2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_X2SGNBADDITIONREQUESTACKNOWLEDGEEnable0_accesslist						FAP.SCMgmt.Config.1.X2SGNBADDITIONREQUESTACKNOWLEDGEEnable    						0			test
Modify_Attribute_FAP_SCMgmt_Config_1_X2SGNBADDITIONREQUESTACKNOWLEDGEEnable1_accesslist						FAP.SCMgmt.Config.1.X2SGNBADDITIONREQUESTACKNOWLEDGEEnable							1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_X2SGNBADDITIONREQUESTACKNOWLEDGEEnable2_accesslist						FAP.SCMgmt.Config.1.X2SGNBADDITIONREQUESTACKNOWLEDGEEnable    						2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_X2SGNBADDITIONREQUESTEnable0_accesslist								FAP.SCMgmt.Config.1.X2SGNBADDITIONREQUESTEnable    									0			test
Modify_Attribute_FAP_SCMgmt_Config_1_X2SGNBADDITIONREQUESTEnable1_accesslist								FAP.SCMgmt.Config.1.X2SGNBADDITIONREQUESTEnable										1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_X2SGNBADDITIONREQUESTEnable2_accesslist								FAP.SCMgmt.Config.1.X2SGNBADDITIONREQUESTEnable    									2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_X2SGNBADDITIONREQUESTREJECTEnable0_accesslist							FAP.SCMgmt.Config.1.X2SGNBADDITIONREQUESTREJECTEnable    							0			test
Modify_Attribute_FAP_SCMgmt_Config_1_X2SGNBADDITIONREQUESTREJECTEnable1_accesslist							FAP.SCMgmt.Config.1.X2SGNBADDITIONREQUESTREJECTEnable								1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_X2SGNBADDITIONREQUESTREJECTEnable2_accesslist							FAP.SCMgmt.Config.1.X2SGNBADDITIONREQUESTREJECTEnable    							2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_X2SGNBCHANGECONFIRMEnable0_accesslist									FAP.SCMgmt.Config.1.X2SGNBCHANGECONFIRMEnable    									0			test
Modify_Attribute_FAP_SCMgmt_Config_1_X2SGNBCHANGECONFIRMEnable1_accesslist									FAP.SCMgmt.Config.1.X2SGNBCHANGECONFIRMEnable										1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_X2SGNBCHANGECONFIRMEnable2_accesslist									FAP.SCMgmt.Config.1.X2SGNBCHANGECONFIRMEnable    									2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_X2SGNBCHANGEREFUSEEnable0_accesslist									FAP.SCMgmt.Config.1.X2SGNBCHANGEREFUSEEnable    									0			test
Modify_Attribute_FAP_SCMgmt_Config_1_X2SGNBCHANGEREFUSEEnable1_accesslist									FAP.SCMgmt.Config.1.X2SGNBCHANGEREFUSEEnable										1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_X2SGNBCHANGEREFUSEEnable2_accesslist									FAP.SCMgmt.Config.1.X2SGNBCHANGEREFUSEEnable    									2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_X2SGNBCHANGEREQUIREDEnable0_accesslist									FAP.SCMgmt.Config.1.X2SGNBCHANGEREQUIREDEnable    									0			test
Modify_Attribute_FAP_SCMgmt_Config_1_X2SGNBCHANGEREQUIREDEnable1_accesslist									FAP.SCMgmt.Config.1.X2SGNBCHANGEREQUIREDEnable										1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_X2SGNBCHANGEREQUIREDEnable2_accesslist									FAP.SCMgmt.Config.1.X2SGNBCHANGEREQUIREDEnable    									2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_X2SGNBCOUNTERCHECKREQUESTEnable0_accesslist							FAP.SCMgmt.Config.1.X2SGNBCOUNTERCHECKREQUESTEnable    								0			test
Modify_Attribute_FAP_SCMgmt_Config_1_X2SGNBCOUNTERCHECKREQUESTEnable1_accesslist							FAP.SCMgmt.Config.1.X2SGNBCOUNTERCHECKREQUESTEnable									1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_X2SGNBCOUNTERCHECKREQUESTEnable2_accesslist							FAP.SCMgmt.Config.1.X2SGNBCOUNTERCHECKREQUESTEnable    								2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_X2SGNBMODIFICATIONCONFIRMEnable0_accesslist							FAP.SCMgmt.Config.1.X2SGNBMODIFICATIONCONFIRMEnable    								0			test
Modify_Attribute_FAP_SCMgmt_Config_1_X2SGNBMODIFICATIONCONFIRMEnable1_accesslist							FAP.SCMgmt.Config.1.X2SGNBMODIFICATIONCONFIRMEnable									1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_X2SGNBMODIFICATIONCONFIRMEnable2_accesslist							FAP.SCMgmt.Config.1.X2SGNBMODIFICATIONCONFIRMEnable    								2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_X2SGNBMODIFICATIONREFUSEEnable0_accesslist								FAP.SCMgmt.Config.1.X2SGNBMODIFICATIONREFUSEEnable    								0			test
Modify_Attribute_FAP_SCMgmt_Config_1_X2SGNBMODIFICATIONREFUSEEnable1_accesslist								FAP.SCMgmt.Config.1.X2SGNBMODIFICATIONREFUSEEnable									1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_X2SGNBMODIFICATIONREFUSEEnable2_accesslist								FAP.SCMgmt.Config.1.X2SGNBMODIFICATIONREFUSEEnable    								2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_X2SGNBMODIFICATIONREQUESTACKNOWLEDGEEnable0_accesslist					FAP.SCMgmt.Config.1.X2SGNBMODIFICATIONREQUESTACKNOWLEDGEEnable    					0			test
Modify_Attribute_FAP_SCMgmt_Config_1_X2SGNBMODIFICATIONREQUESTACKNOWLEDGEEnable1_accesslist					FAP.SCMgmt.Config.1.X2SGNBMODIFICATIONREQUESTACKNOWLEDGEEnable						1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_X2SGNBMODIFICATIONREQUESTACKNOWLEDGEEnable2_accesslist					FAP.SCMgmt.Config.1.X2SGNBMODIFICATIONREQUESTACKNOWLEDGEEnable    					2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_X2SGNBMODIFICATIONREQUESTEnable0_accesslist							FAP.SCMgmt.Config.1.X2SGNBMODIFICATIONREQUESTEnable    								0			test
Modify_Attribute_FAP_SCMgmt_Config_1_X2SGNBMODIFICATIONREQUESTEnable1_accesslist							FAP.SCMgmt.Config.1.X2SGNBMODIFICATIONREQUESTEnable									1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_X2SGNBMODIFICATIONREQUESTEnable2_accesslist							FAP.SCMgmt.Config.1.X2SGNBMODIFICATIONREQUESTEnable    								2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_X2SGNBMODIFICATIONREQUESTREJECTEnable0_accesslist						FAP.SCMgmt.Config.1.X2SGNBMODIFICATIONREQUESTREJECTEnable    						0			test
Modify_Attribute_FAP_SCMgmt_Config_1_X2SGNBMODIFICATIONREQUESTREJECTEnable1_accesslist						FAP.SCMgmt.Config.1.X2SGNBMODIFICATIONREQUESTREJECTEnable							1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_X2SGNBMODIFICATIONREQUESTREJECTEnable2_accesslist						FAP.SCMgmt.Config.1.X2SGNBMODIFICATIONREQUESTREJECTEnable    						2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_X2SGNBMODIFICATIONREQUIREDEnable0_accesslist							FAP.SCMgmt.Config.1.X2SGNBMODIFICATIONREQUIREDEnable    							0			test
Modify_Attribute_FAP_SCMgmt_Config_1_X2SGNBMODIFICATIONREQUIREDEnable1_accesslist							FAP.SCMgmt.Config.1.X2SGNBMODIFICATIONREQUIREDEnable								1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_X2SGNBMODIFICATIONREQUIREDEnable2_accesslist							FAP.SCMgmt.Config.1.X2SGNBMODIFICATIONREQUIREDEnable    							2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_X2SGNBRECONFIGURATIONCOMPLETEEnable0_accesslist						FAP.SCMgmt.Config.1.X2SGNBRECONFIGURATIONCOMPLETEEnable    							0			test
Modify_Attribute_FAP_SCMgmt_Config_1_X2SGNBRECONFIGURATIONCOMPLETEEnable1_accesslist						FAP.SCMgmt.Config.1.X2SGNBRECONFIGURATIONCOMPLETEEnable								1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_X2SGNBRECONFIGURATIONCOMPLETEEnable2_accesslist						FAP.SCMgmt.Config.1.X2SGNBRECONFIGURATIONCOMPLETEEnable     						2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_X2SGNBRELEASECONFIRMEnable0_accesslist									FAP.SCMgmt.Config.1.X2SGNBRELEASECONFIRMEnable    									0			test
Modify_Attribute_FAP_SCMgmt_Config_1_X2SGNBRELEASECONFIRMEnable1_accesslist									FAP.SCMgmt.Config.1.X2SGNBRELEASECONFIRMEnable										1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_X2SGNBRELEASECONFIRMEnable2_accesslist									FAP.SCMgmt.Config.1.X2SGNBRELEASECONFIRMEnable    									2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_X2SGNBRELEASEREQUESTACKNOWLEDGEEnable0_accesslist						FAP.SCMgmt.Config.1.X2SGNBRELEASEREQUESTACKNOWLEDGEEnable    						0			test
Modify_Attribute_FAP_SCMgmt_Config_1_X2SGNBRELEASEREQUESTACKNOWLEDGEEnable1_accesslist						FAP.SCMgmt.Config.1.X2SGNBRELEASEREQUESTACKNOWLEDGEEnable							1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_X2SGNBRELEASEREQUESTACKNOWLEDGEEnable2_accesslist						FAP.SCMgmt.Config.1.X2SGNBRELEASEREQUESTACKNOWLEDGEEnable    						2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_X2SGNBRELEASEREQUESTEnable0_accesslist									FAP.SCMgmt.Config.1.X2SGNBRELEASEREQUESTEnable    									0			test
Modify_Attribute_FAP_SCMgmt_Config_1_X2SGNBRELEASEREQUESTEnable1_accesslist									FAP.SCMgmt.Config.1.X2SGNBRELEASEREQUESTEnable										1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_X2SGNBRELEASEREQUESTEnable2_accesslist									FAP.SCMgmt.Config.1.X2SGNBRELEASEREQUESTEnable    									2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_X2SGNBRELEASEREQUESTREJECTEnable0_accesslist							FAP.SCMgmt.Config.1.X2SGNBRELEASEREQUESTREJECTEnable    							0			test
Modify_Attribute_FAP_SCMgmt_Config_1_X2SGNBRELEASEREQUESTREJECTEnable1_accesslist							FAP.SCMgmt.Config.1.X2SGNBRELEASEREQUESTREJECTEnable								1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_X2SGNBRELEASEREQUESTREJECTEnable2_accesslist							FAP.SCMgmt.Config.1.X2SGNBRELEASEREQUESTREJECTEnable    							2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_X2SGNBRELEASEREQUIREDEnable0_accesslist								FAP.SCMgmt.Config.1.X2SGNBRELEASEREQUIREDEnable    									0			test
Modify_Attribute_FAP_SCMgmt_Config_1_X2SGNBRELEASEREQUIREDEnable1_accesslist								FAP.SCMgmt.Config.1.X2SGNBRELEASEREQUIREDEnable										1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_X2SGNBRELEASEREQUIREDEnable2_accesslist								FAP.SCMgmt.Config.1.X2SGNBRELEASEREQUIREDEnable     								2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_XnACTIVITYNOTIFICATIONEnable0_accesslist								FAP.SCMgmt.Config.1.XnACTIVITYNOTIFICATIONEnable    								0			test
Modify_Attribute_FAP_SCMgmt_Config_1_XnACTIVITYNOTIFICATIONEnable1_accesslist								FAP.SCMgmt.Config.1.XnACTIVITYNOTIFICATIONEnable									1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_XnACTIVITYNOTIFICATIONEnable2_accesslist								FAP.SCMgmt.Config.1.XnACTIVITYNOTIFICATIONEnable    								2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_XnAllEnable0_accesslist												FAP.SCMgmt.Config.1.XnAllEnable    													0			test
Modify_Attribute_FAP_SCMgmt_Config_1_XnAllEnable1_accesslist												FAP.SCMgmt.Config.1.XnAllEnable														1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_XnAllEnable2_accesslist												FAP.SCMgmt.Config.1.XnAllEnable    													2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_XnCELLACTIVATIONFAILUREEnable0_accesslist								FAP.SCMgmt.Config.1.XnCELLACTIVATIONFAILUREEnable    								0			test
Modify_Attribute_FAP_SCMgmt_Config_1_XnCELLACTIVATIONFAILUREEnable1_accesslist								FAP.SCMgmt.Config.1.XnCELLACTIVATIONFAILUREEnable									1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_XnCELLACTIVATIONFAILUREEnable2_accesslist								FAP.SCMgmt.Config.1.XnCELLACTIVATIONFAILUREEnable    								2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_XnCELLACTIVATIONREQUESTEnable0_accesslist								FAP.SCMgmt.Config.1.XnCELLACTIVATIONREQUESTEnable    								0			test
Modify_Attribute_FAP_SCMgmt_Config_1_XnCELLACTIVATIONREQUESTEnable1_accesslist								FAP.SCMgmt.Config.1.XnCELLACTIVATIONREQUESTEnable									1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_XnCELLACTIVATIONREQUESTEnable2_accesslist								FAP.SCMgmt.Config.1.XnCELLACTIVATIONREQUESTEnable    								2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_XnCELLACTIVATIONRESPONSEEnable0_accesslist								FAP.SCMgmt.Config.1.XnCELLACTIVATIONRESPONSEEnable    								0			test
Modify_Attribute_FAP_SCMgmt_Config_1_XnCELLACTIVATIONRESPONSEEnable1_accesslist								FAP.SCMgmt.Config.1.XnCELLACTIVATIONRESPONSEEnable									1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_XnCELLACTIVATIONRESPONSEEnable2_accesslist								FAP.SCMgmt.Config.1.XnCELLACTIVATIONRESPONSEEnable    								2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_XnDATAFORWARDINGADDRESSINDICATIONEnable0_accesslist					FAP.SCMgmt.Config.1.XnDATAFORWARDINGADDRESSINDICATIONEnable    						0			test
Modify_Attribute_FAP_SCMgmt_Config_1_XnDATAFORWARDINGADDRESSINDICATIONEnable1_accesslist					FAP.SCMgmt.Config.1.XnDATAFORWARDINGADDRESSINDICATIONEnable							1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_XnDATAFORWARDINGADDRESSINDICATIONEnable2_accesslist					FAP.SCMgmt.Config.1.XnDATAFORWARDINGADDRESSINDICATIONEnable    						2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_XnEnable0_accesslist													FAP.SCMgmt.Config.1.XnEnable    													0			test
Modify_Attribute_FAP_SCMgmt_Config_1_XnEnable1_accesslist													FAP.SCMgmt.Config.1.XnEnable														1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_XnEnable2_accesslist													FAP.SCMgmt.Config.1.XnEnable    													2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_XnERRORINDICATIONEnable0_accesslist									FAP.SCMgmt.Config.1.XnERRORINDICATIONEnable    										0			test
Modify_Attribute_FAP_SCMgmt_Config_1_XnERRORINDICATIONEnable1_accesslist									FAP.SCMgmt.Config.1.XnERRORINDICATIONEnable											1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_XnERRORINDICATIONEnable2_accesslist									FAP.SCMgmt.Config.1.XnERRORINDICATIONEnable    										2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_XnETRIEVEUECONTEXTREQUESTEnable0_accesslist							FAP.SCMgmt.Config.1.XnETRIEVEUECONTEXTREQUESTEnable    								0			test
Modify_Attribute_FAP_SCMgmt_Config_1_XnETRIEVEUECONTEXTREQUESTEnable1_accesslist							FAP.SCMgmt.Config.1.XnETRIEVEUECONTEXTREQUESTEnable									1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_XnETRIEVEUECONTEXTREQUESTEnable2_accesslist							FAP.SCMgmt.Config.1.XnETRIEVEUECONTEXTREQUESTEnable    								2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_XnE-UTRA-NRCELLRESOURCECOORDINATIONREQUESTEnable0_accesslist			FAP.SCMgmt.Config.1.XnE-UTRA-NRCELLRESOURCECOORDINATIONREQUESTEnable    			0			test
Modify_Attribute_FAP_SCMgmt_Config_1_XnE-UTRA-NRCELLRESOURCECOORDINATIONREQUESTEnable1_accesslist			FAP.SCMgmt.Config.1.XnE-UTRA-NRCELLRESOURCECOORDINATIONREQUESTEnable				1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_XnE-UTRA-NRCELLRESOURCECOORDINATIONREQUESTEnable2_accesslist			FAP.SCMgmt.Config.1.XnE-UTRA-NRCELLRESOURCECOORDINATIONREQUESTEnable    			2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_XnE-UTRA-NRCELLRESOURCECOORDINATIONRESPONSEEnable0_accesslist			FAP.SCMgmt.Config.1.XnE-UTRA-NRCELLRESOURCECOORDINATIONRESPONSEEnable   			0			test
Modify_Attribute_FAP_SCMgmt_Config_1_XnE-UTRA-NRCELLRESOURCECOORDINATIONRESPONSEEnable1_accesslist			FAP.SCMgmt.Config.1.XnE-UTRA-NRCELLRESOURCECOORDINATIONRESPONSEEnable				1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_XnE-UTRA-NRCELLRESOURCECOORDINATIONRESPONSEEnable2_accesslist			FAP.SCMgmt.Config.1.XnE-UTRA-NRCELLRESOURCECOORDINATIONRESPONSEEnable   			2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_XnHANDOVERCANCELEnable0_accesslist										FAP.SCMgmt.Config.1.XnHANDOVERCANCELEnable    										0			test
Modify_Attribute_FAP_SCMgmt_Config_1_XnHANDOVERCANCELEnable1_accesslist										FAP.SCMgmt.Config.1.XnHANDOVERCANCELEnable											1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_XnHANDOVERCANCELEnable2_accesslist										FAP.SCMgmt.Config.1.XnHANDOVERCANCELEnable    										2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_XnHANDOVERPREPARATIONFAILUREEnable0_accesslist							FAP.SCMgmt.Config.1.XnHANDOVERPREPARATIONFAILUREEnable    							0			test
Modify_Attribute_FAP_SCMgmt_Config_1_XnHANDOVERPREPARATIONFAILUREEnable1_accesslist							FAP.SCMgmt.Config.1.XnHANDOVERPREPARATIONFAILUREEnable								1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_XnHANDOVERPREPARATIONFAILUREEnable2_accesslist							FAP.SCMgmt.Config.1.XnHANDOVERPREPARATIONFAILUREEnable    							2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_XnHANDOVERREQUESTACKNOWLEDGEEnable0_accesslist							FAP.SCMgmt.Config.1.XnHANDOVERREQUESTACKNOWLEDGEEnable    							0			test
Modify_Attribute_FAP_SCMgmt_Config_1_XnHANDOVERREQUESTACKNOWLEDGEEnable1_accesslist							FAP.SCMgmt.Config.1.XnHANDOVERREQUESTACKNOWLEDGEEnable								1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_XnHANDOVERREQUESTACKNOWLEDGEEnable2_accesslist							FAP.SCMgmt.Config.1.XnHANDOVERREQUESTACKNOWLEDGEEnable    							2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_XnHANDOVERREQUESTEnable0_accesslist									FAP.SCMgmt.Config.1.XnHANDOVERREQUESTEnable    										0			test
Modify_Attribute_FAP_SCMgmt_Config_1_XnHANDOVERREQUESTEnable1_accesslist									FAP.SCMgmt.Config.1.XnHANDOVERREQUESTEnable											1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_XnHANDOVERREQUESTEnable2_accesslist									FAP.SCMgmt.Config.1.XnHANDOVERREQUESTEnable    										2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_XnNG-RANNODECONFIGURATIONUPDATEACKNOWLEDGEEnable0_accesslist			FAP.SCMgmt.Config.1.XnNG-RANNODECONFIGURATIONUPDATEACKNOWLEDGEEnable    			0			test
Modify_Attribute_FAP_SCMgmt_Config_1_XnNG-RANNODECONFIGURATIONUPDATEACKNOWLEDGEEnable1_accesslist			FAP.SCMgmt.Config.1.XnNG-RANNODECONFIGURATIONUPDATEACKNOWLEDGEEnable				1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_XnNG-RANNODECONFIGURATIONUPDATEACKNOWLEDGEEnable2_accesslist			FAP.SCMgmt.Config.1.XnNG-RANNODECONFIGURATIONUPDATEACKNOWLEDGEEnable    			2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_XnNG-RANNODECONFIGURATIONUPDATEEnable0_accesslist						FAP.SCMgmt.Config.1.XnNG-RANNODECONFIGURATIONUPDATEEnable    						0			test
Modify_Attribute_FAP_SCMgmt_Config_1_XnNG-RANNODECONFIGURATIONUPDATEEnable1_accesslist						FAP.SCMgmt.Config.1.XnNG-RANNODECONFIGURATIONUPDATEEnable							1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_XnNG-RANNODECONFIGURATIONUPDATEEnable2_accesslist						FAP.SCMgmt.Config.1.XnNG-RANNODECONFIGURATIONUPDATEEnable    						2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_XnNG-RANNODECONFIGURATIONUPDATEFAILUREEnable0_accesslist				FAP.SCMgmt.Config.1.XnNG-RANNODECONFIGURATIONUPDATEFAILUREEnable    				0			test
Modify_Attribute_FAP_SCMgmt_Config_1_XnNG-RANNODECONFIGURATIONUPDATEFAILUREEnable1_accesslist				FAP.SCMgmt.Config.1.XnNG-RANNODECONFIGURATIONUPDATEFAILUREEnable					1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_XnNG-RANNODECONFIGURATIONUPDATEFAILUREEnable2_accesslist				FAP.SCMgmt.Config.1.XnNG-RANNODECONFIGURATIONUPDATEFAILUREEnable    				2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_XnNOTIFICATIONCONTROLINDICATIONEnable0_accesslist						FAP.SCMgmt.Config.1.XnNOTIFICATIONCONTROLINDICATIONEnable    						0			test
Modify_Attribute_FAP_SCMgmt_Config_1_XnNOTIFICATIONCONTROLINDICATIONEnable1_accesslist						FAP.SCMgmt.Config.1.XnNOTIFICATIONCONTROLINDICATIONEnable							1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_XnNOTIFICATIONCONTROLINDICATIONEnable2_accesslist						FAP.SCMgmt.Config.1.XnNOTIFICATIONCONTROLINDICATIONEnable    						2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_XnRANPAGINGEnable0_accesslist											FAP.SCMgmt.Config.1.XnRANPAGINGEnable    											0			test
Modify_Attribute_FAP_SCMgmt_Config_1_XnRANPAGINGEnable1_accesslist											FAP.SCMgmt.Config.1.XnRANPAGINGEnable												1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_XnRANPAGINGEnable2_accesslist											FAP.SCMgmt.Config.1.XnRANPAGINGEnable    											2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_XnRESETREQUESTEnable0_accesslist										FAP.SCMgmt.Config.1.XnRESETREQUESTEnable    										0			test
Modify_Attribute_FAP_SCMgmt_Config_1_XnRESETREQUESTEnable1_accesslist										FAP.SCMgmt.Config.1.XnRESETREQUESTEnable											1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_XnRESETREQUESTEnable2_accesslist										FAP.SCMgmt.Config.1.XnRESETREQUESTEnable    										2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_XnRESETRESPONSEEnable0_accesslist										FAP.SCMgmt.Config.1.XnRESETRESPONSEEnable    										0			test
Modify_Attribute_FAP_SCMgmt_Config_1_XnRESETRESPONSEEnable1_accesslist										FAP.SCMgmt.Config.1.XnRESETRESPONSEEnable											1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_XnRESETRESPONSEEnable2_accesslist										FAP.SCMgmt.Config.1.XnRESETRESPONSEEnable    										2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_XnRETRIEVEUECONTEXTFAILUREEnable0_accesslist							FAP.SCMgmt.Config.1.XnRETRIEVEUECONTEXTFAILUREEnable    							0			test
Modify_Attribute_FAP_SCMgmt_Config_1_XnRETRIEVEUECONTEXTFAILUREEnable1_accesslist							FAP.SCMgmt.Config.1.XnRETRIEVEUECONTEXTFAILUREEnable								1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_XnRETRIEVEUECONTEXTFAILUREEnable2_accesslist							FAP.SCMgmt.Config.1.XnRETRIEVEUECONTEXTFAILUREEnable    							2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_XnRETRIEVEUECONTEXTREQUESTEnable0_accesslist							FAP.SCMgmt.Config.1.XnRETRIEVEUECONTEXTREQUESTEnable    							0			test
Modify_Attribute_FAP_SCMgmt_Config_1_XnRETRIEVEUECONTEXTREQUESTEnable1_accesslist							FAP.SCMgmt.Config.1.XnRETRIEVEUECONTEXTREQUESTEnable								1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_XnRETRIEVEUECONTEXTREQUESTEnable2_accesslist							FAP.SCMgmt.Config.1.XnRETRIEVEUECONTEXTREQUESTEnable    							2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_XnRETRIEVEUECONTEXTRESPONSEEnable0_accesslist							FAP.SCMgmt.Config.1.XnRETRIEVEUECONTEXTRESPONSEEnable    							0			test
Modify_Attribute_FAP_SCMgmt_Config_1_XnRETRIEVEUECONTEXTRESPONSEEnable1_accesslist							FAP.SCMgmt.Config.1.XnRETRIEVEUECONTEXTRESPONSEEnable								1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_XnRETRIEVEUECONTEXTRESPONSEEnable2_accesslist							FAP.SCMgmt.Config.1.XnRETRIEVEUECONTEXTRESPONSEEnable    							2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_XnRRCTRANSFEREnable0_accesslist										FAP.SCMgmt.Config.1.XnRRCTRANSFEREnable    											0			test
Modify_Attribute_FAP_SCMgmt_Config_1_XnRRCTRANSFEREnable1_accesslist										FAP.SCMgmt.Config.1.XnRRCTRANSFEREnable												1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_XnRRCTRANSFEREnable2_accesslist										FAP.SCMgmt.Config.1.XnRRCTRANSFEREnable    											2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_XnSENBRECONFIGURATIONCOMPLETEEnable0_accesslist						FAP.SCMgmt.Config.1.XnSENBRECONFIGURATIONCOMPLETEEnable    							0			test
Modify_Attribute_FAP_SCMgmt_Config_1_XnSENBRECONFIGURATIONCOMPLETEEnable1_accesslist						FAP.SCMgmt.Config.1.XnSENBRECONFIGURATIONCOMPLETEEnable								1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_XnSENBRECONFIGURATIONCOMPLETEEnable2_accesslist						FAP.SCMgmt.Config.1.XnSENBRECONFIGURATIONCOMPLETEEnable    							2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_XnS-NODEADDITIONREQUESTACKNOWLEDGEEnable0_accesslist					FAP.SCMgmt.Config.1.XnS-NODEADDITIONREQUESTACKNOWLEDGEEnable    					0			test
Modify_Attribute_FAP_SCMgmt_Config_1_XnS-NODEADDITIONREQUESTACKNOWLEDGEEnable1_accesslist					FAP.SCMgmt.Config.1.XnS-NODEADDITIONREQUESTACKNOWLEDGEEnable						1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_XnS-NODEADDITIONREQUESTACKNOWLEDGEEnable2_accesslist					FAP.SCMgmt.Config.1.XnS-NODEADDITIONREQUESTACKNOWLEDGEEnable    					2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_XnS-NODEADDITIONREQUESTEnable0_accesslist								FAP.SCMgmt.Config.1.XnS-NODEADDITIONREQUESTEnable    								0			test
Modify_Attribute_FAP_SCMgmt_Config_1_XnS-NODEADDITIONREQUESTEnable1_accesslist								FAP.SCMgmt.Config.1.XnS-NODEADDITIONREQUESTEnable									1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_XnS-NODEADDITIONREQUESTEnable2_accesslist								FAP.SCMgmt.Config.1.XnS-NODEADDITIONREQUESTEnable    								2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_XnS-NODEADDITIONREQUESTREJECTEnable0_accesslist						FAP.SCMgmt.Config.1.XnS-NODEADDITIONREQUESTREJECTEnable    							0			test
Modify_Attribute_FAP_SCMgmt_Config_1_XnS-NODEADDITIONREQUESTREJECTEnable1_accesslist						FAP.SCMgmt.Config.1.XnS-NODEADDITIONREQUESTREJECTEnable								1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_XnS-NODEADDITIONREQUESTREJECTEnable2_accesslist						FAP.SCMgmt.Config.1.XnS-NODEADDITIONREQUESTREJECTEnable    							2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_XnS-NODECHANGECONFIRMEnable0_accesslist								FAP.SCMgmt.Config.1.XnS-NODECHANGECONFIRMEnable    									0			test
Modify_Attribute_FAP_SCMgmt_Config_1_XnS-NODECHANGECONFIRMEnable1_accesslist								FAP.SCMgmt.Config.1.XnS-NODECHANGECONFIRMEnable										1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_XnS-NODECHANGECONFIRMEnable2_accesslist								FAP.SCMgmt.Config.1.XnS-NODECHANGECONFIRMEnable    									2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_XnS-NODECHANGEREFUSEEnable0_accesslist									FAP.SCMgmt.Config.1.XnS-NODECHANGEREFUSEEnable    									0			test
Modify_Attribute_FAP_SCMgmt_Config_1_XnS-NODECHANGEREFUSEEnable1_accesslist									FAP.SCMgmt.Config.1.XnS-NODECHANGEREFUSEEnable										1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_XnS-NODECHANGEREFUSEEnable2_accesslist									FAP.SCMgmt.Config.1.XnS-NODECHANGEREFUSEEnable    									2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_XnS-NODECHANGEREQUIREDEnable0_accesslist								FAP.SCMgmt.Config.1.XnS-NODECHANGEREQUIREDEnable    								0			test
Modify_Attribute_FAP_SCMgmt_Config_1_XnS-NODECHANGEREQUIREDEnable1_accesslist								FAP.SCMgmt.Config.1.XnS-NODECHANGEREQUIREDEnable									1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_XnS-NODECHANGEREQUIREDEnable2_accesslist								FAP.SCMgmt.Config.1.XnS-NODECHANGEREQUIREDEnable    								2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_XnS-NODECOUNTERCHECKREQUESTEnable0_accesslist							FAP.SCMgmt.Config.1.XnS-NODECOUNTERCHECKREQUESTEnable    							0			test
Modify_Attribute_FAP_SCMgmt_Config_1_XnS-NODECOUNTERCHECKREQUESTEnable1_accesslist							FAP.SCMgmt.Config.1.XnS-NODECOUNTERCHECKREQUESTEnable								1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_XnS-NODECOUNTERCHECKREQUESTEnable2_accesslist							FAP.SCMgmt.Config.1.XnS-NODECOUNTERCHECKREQUESTEnable    							2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_XnS-NODEMODIFICATIONCONFIRMEnable0_accesslist							FAP.SCMgmt.Config.1.XnS-NODEMODIFICATIONCONFIRMEnable    							0			test
Modify_Attribute_FAP_SCMgmt_Config_1_XnS-NODEMODIFICATIONCONFIRMEnable1_accesslist							FAP.SCMgmt.Config.1.XnS-NODEMODIFICATIONCONFIRMEnable								1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_XnS-NODEMODIFICATIONCONFIRMEnable2_accesslist							FAP.SCMgmt.Config.1.XnS-NODEMODIFICATIONCONFIRMEnable    							2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_XnS-NODEMODIFICATIONREFUSEEnable0_accesslist							FAP.SCMgmt.Config.1.XnS-NODEMODIFICATIONREFUSEEnable    							0			test
Modify_Attribute_FAP_SCMgmt_Config_1_XnS-NODEMODIFICATIONREFUSEEnable1_accesslist							FAP.SCMgmt.Config.1.XnS-NODEMODIFICATIONREFUSEEnable								1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_XnS-NODEMODIFICATIONREFUSEEnable2_accesslist							FAP.SCMgmt.Config.1.XnS-NODEMODIFICATIONREFUSEEnable    							2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_XnS-NODEMODIFICATIONREQUESTACKNOWLEDGEEnable0_accesslist				FAP.SCMgmt.Config.1.XnS-NODEMODIFICATIONREQUESTACKNOWLEDGEEnable    				0			test
Modify_Attribute_FAP_SCMgmt_Config_1_XnS-NODEMODIFICATIONREQUESTACKNOWLEDGEEnable1_accesslist				FAP.SCMgmt.Config.1.XnS-NODEMODIFICATIONREQUESTACKNOWLEDGEEnable					1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_XnS-NODEMODIFICATIONREQUESTACKNOWLEDGEEnable2_accesslist				FAP.SCMgmt.Config.1.XnS-NODEMODIFICATIONREQUESTACKNOWLEDGEEnable    				2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_XnS-NODEMODIFICATIONREQUESTEnable0_accesslist							FAP.SCMgmt.Config.1.XnS-NODEMODIFICATIONREQUESTEnable    							0			test
Modify_Attribute_FAP_SCMgmt_Config_1_XnS-NODEMODIFICATIONREQUESTEnable1_accesslist							FAP.SCMgmt.Config.1.XnS-NODEMODIFICATIONREQUESTEnable								1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_XnS-NODEMODIFICATIONREQUESTEnable2_accesslist							FAP.SCMgmt.Config.1.XnS-NODEMODIFICATIONREQUESTEnable    							2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_XnS-NODEMODIFICATIONREQUESTREJECTEnable0_accesslist					FAP.SCMgmt.Config.1.XnS-NODEMODIFICATIONREQUESTREJECTEnable    						0			test
Modify_Attribute_FAP_SCMgmt_Config_1_XnS-NODEMODIFICATIONREQUESTREJECTEnable1_accesslist					FAP.SCMgmt.Config.1.XnS-NODEMODIFICATIONREQUESTREJECTEnable							1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_XnS-NODEMODIFICATIONREQUESTREJECTEnable2_accesslist					FAP.SCMgmt.Config.1.XnS-NODEMODIFICATIONREQUESTREJECTEnable    						2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_XnS-NODEMODIFICATIONREQUIREDEnable0_accesslist							FAP.SCMgmt.Config.1.XnS-NODEMODIFICATIONREQUIREDEnable    							0			test
Modify_Attribute_FAP_SCMgmt_Config_1_XnS-NODEMODIFICATIONREQUIREDEnable1_accesslist							FAP.SCMgmt.Config.1.XnS-NODEMODIFICATIONREQUIREDEnable								1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_XnS-NODEMODIFICATIONREQUIREDEnable2_accesslist							FAP.SCMgmt.Config.1.XnS-NODEMODIFICATIONREQUIREDEnable    							2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_XnS-NODERELEASECONFIRMEnable0_accesslist								FAP.SCMgmt.Config.1.XnS-NODERELEASECONFIRMEnable    								0			test
Modify_Attribute_FAP_SCMgmt_Config_1_XnS-NODERELEASECONFIRMEnable1_accesslist								FAP.SCMgmt.Config.1.XnS-NODERELEASECONFIRMEnable									1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_XnS-NODERELEASECONFIRMEnable2_accesslist								FAP.SCMgmt.Config.1.XnS-NODERELEASECONFIRMEnable    								2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_XnS-NODERELEASEREJECTEnable0_accesslist								FAP.SCMgmt.Config.1.XnS-NODERELEASEREJECTEnable    									0			test
Modify_Attribute_FAP_SCMgmt_Config_1_XnS-NODERELEASEREJECTEnable1_accesslist								FAP.SCMgmt.Config.1.XnS-NODERELEASEREJECTEnable										1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_XnS-NODERELEASEREJECTEnable2_accesslist								FAP.SCMgmt.Config.1.XnS-NODERELEASEREJECTEnable    									2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_XnS-NODERELEASEREQUESTACKNOWLEDGEEnable0_accesslist					FAP.SCMgmt.Config.1.XnS-NODERELEASEREQUESTACKNOWLEDGEEnable    						0			test
Modify_Attribute_FAP_SCMgmt_Config_1_XnS-NODERELEASEREQUESTACKNOWLEDGEEnable1_accesslist					FAP.SCMgmt.Config.1.XnS-NODERELEASEREQUESTACKNOWLEDGEEnable							1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_XnS-NODERELEASEREQUESTACKNOWLEDGEEnable2_accesslist					FAP.SCMgmt.Config.1.XnS-NODERELEASEREQUESTACKNOWLEDGEEnable    						2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_XnS-NODERELEASEREQUESTEnable0_accesslist								FAP.SCMgmt.Config.1.XnS-NODERELEASEREQUESTEnable    								0			test
Modify_Attribute_FAP_SCMgmt_Config_1_XnS-NODERELEASEREQUESTEnable1_accesslist								FAP.SCMgmt.Config.1.XnS-NODERELEASEREQUESTEnable									1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_XnS-NODERELEASEREQUESTEnable2_accesslist								FAP.SCMgmt.Config.1.XnS-NODERELEASEREQUESTEnable    								2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_XnS-NODERELEASEREQUIREDEnable0_accesslist								FAP.SCMgmt.Config.1.XnS-NODERELEASEREQUIREDEnable    								0			test
Modify_Attribute_FAP_SCMgmt_Config_1_XnS-NODERELEASEREQUIREDEnable1_accesslist								FAP.SCMgmt.Config.1.XnS-NODERELEASEREQUIREDEnable									1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_XnS-NODERELEASEREQUIREDEnable2_accesslist								FAP.SCMgmt.Config.1.XnS-NODERELEASEREQUIREDEnable    								2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_XnSNSTATUSTRANSFEREnable0_accesslist									FAP.SCMgmt.Config.1.XnSNSTATUSTRANSFEREnable    									0			test
Modify_Attribute_FAP_SCMgmt_Config_1_XnSNSTATUSTRANSFEREnable1_accesslist									FAP.SCMgmt.Config.1.XnSNSTATUSTRANSFEREnable										1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_XnSNSTATUSTRANSFEREnable2_accesslist									FAP.SCMgmt.Config.1.XnSNSTATUSTRANSFEREnable    									2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_XnUADDRESSINDICATIONEnable0_accesslist									FAP.SCMgmt.Config.1.XnUADDRESSINDICATIONEnable    									0			test
Modify_Attribute_FAP_SCMgmt_Config_1_XnUADDRESSINDICATIONEnable1_accesslist									FAP.SCMgmt.Config.1.XnUADDRESSINDICATIONEnable										1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_XnUADDRESSINDICATIONEnable2_accesslist									FAP.SCMgmt.Config.1.XnUADDRESSINDICATIONEnable    									2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_XnUEContextReleaseEnable0_accesslist									FAP.SCMgmt.Config.1.XnUEContextReleaseEnable    									0			test
Modify_Attribute_FAP_SCMgmt_Config_1_XnUEContextReleaseEnable1_accesslist									FAP.SCMgmt.Config.1.XnUEContextReleaseEnable										1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_XnUEContextReleaseEnable2_accesslist									FAP.SCMgmt.Config.1.XnUEContextReleaseEnable    									2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_XnXNREMOVALFAILUREEnable0_accesslist									FAP.SCMgmt.Config.1.XnXNREMOVALFAILUREEnable    									0			test
Modify_Attribute_FAP_SCMgmt_Config_1_XnXNREMOVALFAILUREEnable1_accesslist									FAP.SCMgmt.Config.1.XnXNREMOVALFAILUREEnable										1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_XnXNREMOVALFAILUREEnable2_accesslist									FAP.SCMgmt.Config.1.XnXNREMOVALFAILUREEnable    									2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_XnXNREMOVALREQUESTEnable0_accesslist									FAP.SCMgmt.Config.1.XnXNREMOVALREQUESTEnable    									0			test
Modify_Attribute_FAP_SCMgmt_Config_1_XnXNREMOVALREQUESTEnable1_accesslist									FAP.SCMgmt.Config.1.XnXNREMOVALREQUESTEnable										1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_XnXNREMOVALREQUESTEnable2_accesslist									FAP.SCMgmt.Config.1.XnXNREMOVALREQUESTEnable    									2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_XnXNREMOVALRESPONSEEnable0_accesslist									FAP.SCMgmt.Config.1.XnXNREMOVALRESPONSEEnable    									0			test
Modify_Attribute_FAP_SCMgmt_Config_1_XnXNREMOVALRESPONSEEnable1_accesslist									FAP.SCMgmt.Config.1.XnXNREMOVALRESPONSEEnable										1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_XnXNREMOVALRESPONSEEnable2_accesslist									FAP.SCMgmt.Config.1.XnXNREMOVALRESPONSEEnable    									2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_XnXNSETUPFAILUREEnable0_accesslist										FAP.SCMgmt.Config.1.XnXNSETUPFAILUREEnable    										0			test
Modify_Attribute_FAP_SCMgmt_Config_1_XnXNSETUPFAILUREEnable1_accesslist										FAP.SCMgmt.Config.1.XnXNSETUPFAILUREEnable											1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_XnXNSETUPFAILUREEnable2_accesslist										FAP.SCMgmt.Config.1.XnXNSETUPFAILUREEnable    										2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_XnXNSETUPREQUESTEnable0_accesslist										FAP.SCMgmt.Config.1.XnXNSETUPREQUESTEnable    										0			test
Modify_Attribute_FAP_SCMgmt_Config_1_XnXNSETUPREQUESTEnable1_accesslist										FAP.SCMgmt.Config.1.XnXNSETUPREQUESTEnable											1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_XnXNSETUPREQUESTEnable2_accesslist										FAP.SCMgmt.Config.1.XnXNSETUPREQUESTEnable    										2			autotest
Modify_Attribute_FAP_SCMgmt_Config_1_XnXNSETUPRESPONSEEnable0_accesslist									FAP.SCMgmt.Config.1.XnXNSETUPRESPONSEEnable    										0			test
Modify_Attribute_FAP_SCMgmt_Config_1_XnXNSETUPRESPONSEEnable1_accesslist									FAP.SCMgmt.Config.1.XnXNSETUPRESPONSEEnable											1			auto
Modify_Attribute_FAP_SCMgmt_Config_1_XnXNSETUPRESPONSEEnable2_accesslist									FAP.SCMgmt.Config.1.XnXNSETUPRESPONSEEnable											2			autotest

#This is default accesslist value omc,admin
#This is MRMgmt casese
Modify_Attribute_FAP_MRMgmt_Config_1_MRNCGIList0             			FAP.MRMgmt.Config.1.MRNCGIList    			0
Modify_Attribute_FAP_MRMgmt_Config_1_MRNCGIList1             			FAP.MRMgmt.Config.1.MRNCGIList 				1
Modify_Attribute_FAP_MRMgmt_Config_1_MRNCGIList2             			FAP.MRMgmt.Config.1.MRNCGIList     			2
Modify_Attribute_FAP_MRMgmt_Config_1_MeasureItems0           			FAP.MRMgmt.Config.1.MeasureItems    		0
Modify_Attribute_FAP_MRMgmt_Config_1_MeasureItems1           			FAP.MRMgmt.Config.1.MeasureItems  			1
Modify_Attribute_FAP_MRMgmt_Config_1_MeasureItems2           			FAP.MRMgmt.Config.1.MeasureItems   			2
Modify_Attribute_FAP_MRMgmt_Config_1_MeasureType0            			FAP.MRMgmt.Config.1.MeasureType    			0
Modify_Attribute_FAP_MRMgmt_Config_1_MeasureType1            			FAP.MRMgmt.Config.1.MeasureType    			1
Modify_Attribute_FAP_MRMgmt_Config_1_MeasureType2            			FAP.MRMgmt.Config.1.MeasureType   			2
Modify_Attribute_FAP_MRMgmt_Config_1_MrEnable0               			FAP.MRMgmt.Config.1.MrEnable    			0
Modify_Attribute_FAP_MRMgmt_Config_1_MrEnable1               			FAP.MRMgmt.Config.1.MrEnable   				1
Modify_Attribute_FAP_MRMgmt_Config_1_MrEnable2               			FAP.MRMgmt.Config.1.MrEnable   				2
Modify_Attribute_FAP_MRMgmt_Config_1_MrPassword0              			FAP.MRMgmt.Config.1.MrPassword 				0
Modify_Attribute_FAP_MRMgmt_Config_1_MrPassword1              			FAP.MRMgmt.Config.1.MrPassword 				1
Modify_Attribute_FAP_MRMgmt_Config_1_MrPassword2              			FAP.MRMgmt.Config.1.MrPassword    			2
Modify_Attribute_FAP_MRMgmt_Config_1_MrUrl0                   			FAP.MRMgmt.Config.1.MrUrl					0
Modify_Attribute_FAP_MRMgmt_Config_1_MrUrl1                   			FAP.MRMgmt.Config.1.MrUrl					1
Modify_Attribute_FAP_MRMgmt_Config_1_MrUrl2                   			FAP.MRMgmt.Config.1.MrUrl 					2
Modify_Attribute_FAP_MRMgmt_Config_1_MrUsername0             			FAP.MRMgmt.Config.1.MrUsername    			0
Modify_Attribute_FAP_MRMgmt_Config_1_MrUsername1            			FAP.MRMgmt.Config.1.MrUsername				1
Modify_Attribute_FAP_MRMgmt_Config_1_MrUsername2            			FAP.MRMgmt.Config.1.MrUsername   			2
Modify_Attribute_FAP_MRMgmt_Config_1_OmcName0                 			FAP.MRMgmt.Config.1.OmcName 				0
Modify_Attribute_FAP_MRMgmt_Config_1_OmcName1                 			FAP.MRMgmt.Config.1.OmcName  				1
Modify_Attribute_FAP_MRMgmt_Config_1_OmcName2                 			FAP.MRMgmt.Config.1.OmcName     			2
Modify_Attribute_FAP_MRMgmt_Config_1_PrbNum0                 			FAP.MRMgmt.Config.1.PrbNum     				0
Modify_Attribute_FAP_MRMgmt_Config_1_PrbNum1                			FAP.MRMgmt.Config.1.PrbNum   				1
Modify_Attribute_FAP_MRMgmt_Config_1_PrbNum2                			FAP.MRMgmt.Config.1.PrbNum  				2
Modify_Attribute_FAP_MRMgmt_Config_1_SampleBeginTime0        			FAP.MRMgmt.Config.1.SampleBeginTime 		0
Modify_Attribute_FAP_MRMgmt_Config_1_SampleBeginTime1        			FAP.MRMgmt.Config.1.SampleBeginTime			1
Modify_Attribute_FAP_MRMgmt_Config_1_SampleBeginTime2        			FAP.MRMgmt.Config.1.SampleBeginTime 		2
Modify_Attribute_FAP_MRMgmt_Config_1_SampleEndTime0          			FAP.MRMgmt.Config.1.SampleEndTime   		0
Modify_Attribute_FAP_MRMgmt_Config_1_SampleEndTime1          			FAP.MRMgmt.Config.1.SampleEndTime  			1
Modify_Attribute_FAP_MRMgmt_Config_1_SampleEndTime2          			FAP.MRMgmt.Config.1.SampleEndTime   		2
Modify_Attribute_FAP_MRMgmt_Config_1_SamplePeriod0           			FAP.MRMgmt.Config.1.SamplePeriod    		0
Modify_Attribute_FAP_MRMgmt_Config_1_SamplePeriod1           			FAP.MRMgmt.Config.1.SamplePeriod    		1
Modify_Attribute_FAP_MRMgmt_Config_1_SamplePeriod2           			FAP.MRMgmt.Config.1.SamplePeriod    		2
Modify_Attribute_FAP_MRMgmt_Config_1_SubFrameNum0            			FAP.MRMgmt.Config.1.SubFrameNum    			0
Modify_Attribute_FAP_MRMgmt_Config_1_SubFrameNum1            			FAP.MRMgmt.Config.1.SubFrameNum    			1
Modify_Attribute_FAP_MRMgmt_Config_1_SubFrameNum2            			FAP.MRMgmt.Config.1.SubFrameNum    			2
Modify_Attribute_FAP_MRMgmt_Config_1_UploadPeriod0           			FAP.MRMgmt.Config.1.UploadPeriod    		0
Modify_Attribute_FAP_MRMgmt_Config_1_UploadPeriod1           			FAP.MRMgmt.Config.1.UploadPeriod    		1
Modify_Attribute_FAP_MRMgmt_Config_1_UploadPeriod2           			FAP.MRMgmt.Config.1.UploadPeriod    		2
Modify_Attribute_FAP_MRMgmt_Config_1_UserLabe0               			FAP.MRMgmt.Config.1.UserLabel 				0
Modify_Attribute_FAP_MRMgmt_Config_1_UserLabe1               			FAP.MRMgmt.Config.1.UserLabel 				1
Modify_Attribute_FAP_MRMgmt_Config_1_UserLabe2               			FAP.MRMgmt.Config.1.UserLabel 				2

# FAP -> PerfMgmt
Modify_Attribute_FAP_PerfMgmt_Config_1_Alias0                			FAP.PerfMgmt.Config.1.Alias    							0
Modify_Attribute_FAP_PerfMgmt_Config_1_Alias1                			FAP.PerfMgmt.Config.1.Alias 							1
Modify_Attribute_FAP_PerfMgmt_Config_1_Alias2                			FAP.PerfMgmt.Config.1.Alias   							2
Modify_Attribute_FAP_PerfMgmt_Config_1_Enable0               			FAP.PerfMgmt.Config.1.Enable   							0
Modify_Attribute_FAP_PerfMgmt_Config_1_Enable1               			FAP.PerfMgmt.Config.1.Enable 							1
Modify_Attribute_FAP_PerfMgmt_Config_1_Enable2               			FAP.PerfMgmt.Config.1.Enable  							2
Modify_Attribute_FAP_PerfMgmt_Config_1_Password0             			FAP.PerfMgmt.Config.1.Password    						0
Modify_Attribute_FAP_PerfMgmt_Config_1_Password1            			FAP.PerfMgmt.Config.1.Password							1
Modify_Attribute_FAP_PerfMgmt_Config_1_Password2            			FAP.PerfMgmt.Config.1.Password      					2
Modify_Attribute_FAP_PerfMgmt_Config_1_PeriodicUploadInterval0			FAP.PerfMgmt.Config.1.PeriodicUploadInterval			0
Modify_Attribute_FAP_PerfMgmt_Config_1_PeriodicUploadInterval1			FAP.PerfMgmt.Config.1.PeriodicUploadInterval			1
Modify_Attribute_FAP_PerfMgmt_Config_1_PeriodicUploadInterval2			FAP.PerfMgmt.Config.1.PeriodicUploadInterval			2
Modify_Attribute_FAP_PerfMgmt_Config_1_PeriodicUploadTime0    			FAP.PerfMgmt.Config.1.PeriodicUploadTime    			0
Modify_Attribute_FAP_PerfMgmt_Config_1_PeriodicUploadTime1    			FAP.PerfMgmt.Config.1.PeriodicUploadTime    			1
Modify_Attribute_FAP_PerfMgmt_Config_1_PeriodicUploadTime2    			FAP.PerfMgmt.Config.1.PeriodicUploadTime    			2
Modify_Attribute_FAP_PerfMgmt_Config_1_ReplenishEnable0       			FAP.PerfMgmt.Config.1.ReplenishEnable    				0
Modify_Attribute_FAP_PerfMgmt_Config_1_ReplenishEnable1       			FAP.PerfMgmt.Config.1.ReplenishEnable 					1
Modify_Attribute_FAP_PerfMgmt_Config_1_ReplenishEnable2       			FAP.PerfMgmt.Config.1.ReplenishEnable      				2
Modify_Attribute_FAP_PerfMgmt_Config_1_ReplenishEndTime0      			FAP.PerfMgmt.Config.1.ReplenishEndTime    				0
Modify_Attribute_FAP_PerfMgmt_Config_1_ReplenishEndTime1      			FAP.PerfMgmt.Config.1.ReplenishEndTime    				1
Modify_Attribute_FAP_PerfMgmt_Config_1_ReplenishEndTime2      			FAP.PerfMgmt.Config.1.ReplenishEndTime    				2
Modify_Attribute_FAP_PerfMgmt_Config_1_ReplenishStartTime0    			FAP.PerfMgmt.Config.1.ReplenishStartTime    			0
Modify_Attribute_FAP_PerfMgmt_Config_1_ReplenishStartTime1    			FAP.PerfMgmt.Config.1.ReplenishStartTime    			1
Modify_Attribute_FAP_PerfMgmt_Config_1_ReplenishStartTime2    			FAP.PerfMgmt.Config.1.ReplenishStartTime    			2
Modify_Attribute_FAP_PerfMgmt_Config_1_URL0                   			FAP.PerfMgmt.Config.1.URL    							0
Modify_Attribute_FAP_PerfMgmt_Config_1_URL1                   			FAP.PerfMgmt.Config.1.URL    							1
Modify_Attribute_FAP_PerfMgmt_Config_1_URL2                   			FAP.PerfMgmt.Config.1.URL    							2
Modify_Attribute_FAP_PerfMgmt_Config_1_Username0              			FAP.PerfMgmt.Config.1.Username    						0
Modify_Attribute_FAP_PerfMgmt_Config_1_Username1              			FAP.PerfMgmt.Config.1.Username    						1
Modify_Attribute_FAP_PerfMgmt_Config_1_Username2              			FAP.PerfMgmt.Config.1.Username    						2

# FAP -> SCMgmt
Modify_Attribute_FAP_SCMgmt_Config_1_CUPort0                     									FAP.SCMgmt.Config.1.CUPort 															0
Modify_Attribute_FAP_SCMgmt_Config_1_CUPort1                     									FAP.SCMgmt.Config.1.CUPort  														1
Modify_Attribute_FAP_SCMgmt_Config_1_CUPort2                     									FAP.SCMgmt.Config.1.CUPort     														2
Modify_Attribute_FAP_SCMgmt_Config_1_DUPort0                     									FAP.SCMgmt.Config.1.DUPort 															0
Modify_Attribute_FAP_SCMgmt_Config_1_DUPort1                     									FAP.SCMgmt.Config.1.DUPort															1
Modify_Attribute_FAP_SCMgmt_Config_1_DUPort2                     									FAP.SCMgmt.Config.1.DUPort   														2
Modify_Attribute_FAP_SCMgmt_Config_1_MaxUEs0                    									FAP.SCMgmt.Config.1.MaxUEs    														0
Modify_Attribute_FAP_SCMgmt_Config_1_MaxUEs1                    									FAP.SCMgmt.Config.1.MaxUEs    														1
Modify_Attribute_FAP_SCMgmt_Config_1_MaxUEs2                    									FAP.SCMgmt.Config.1.MaxUEs    														2
Modify_Attribute_FAP_SCMgmt_Config_1_P2PNEMode0                 									FAP.SCMgmt.Config.1.P2PNEMode    													0
Modify_Attribute_FAP_SCMgmt_Config_1_P2PNEMode1                 									FAP.SCMgmt.Config.1.P2PNEMode    													1
Modify_Attribute_FAP_SCMgmt_Config_1_P2PNEMode2                 									FAP.SCMgmt.Config.1.P2PNEMode    													2
Modify_Attribute_FAP_SCMgmt_Config_1_SCDatePeriod0              									FAP.SCMgmt.Config.1.SCDatePeriod    												0
Modify_Attribute_FAP_SCMgmt_Config_1_SCDatePeriod1              									FAP.SCMgmt.Config.1.SCDatePeriod													1
Modify_Attribute_FAP_SCMgmt_Config_1_SCDatePeriod2              									FAP.SCMgmt.Config.1.SCDatePeriod     												2
Modify_Attribute_FAP_SCMgmt_Config_1_SCEnable0                  									FAP.SCMgmt.Config.1.SCEnable    													0
Modify_Attribute_FAP_SCMgmt_Config_1_SCEnable1                  									FAP.SCMgmt.Config.1.SCEnable														1
Modify_Attribute_FAP_SCMgmt_Config_1_SCEnable2                  									FAP.SCMgmt.Config.1.SCEnable    													2
Modify_Attribute_FAP_SCMgmt_Config_1_SCIPAddress0                   								FAP.SCMgmt.Config.1.SCIPAddress 													0
Modify_Attribute_FAP_SCMgmt_Config_1_SCIPAddress1                   								FAP.SCMgmt.Config.1.SCIPAddress 													1
Modify_Attribute_FAP_SCMgmt_Config_1_SCIPAddress2                  									FAP.SCMgmt.Config.1.SCIPAddress    													2
Modify_Attribute_FAP_SCMgmt_Config_1_SCLoginID0                     								FAP.SCMgmt.Config.1.SCLoginID   													0
Modify_Attribute_FAP_SCMgmt_Config_1_SCLoginID1                     								FAP.SCMgmt.Config.1.SCLoginID 														1
Modify_Attribute_FAP_SCMgmt_Config_1_SCLoginID2                     								FAP.SCMgmt.Config.1.SCLoginID  														2
Modify_Attribute_FAP_SCMgmt_Config_1_SCMgrIP0                       								FAP.SCMgmt.Config.1.SCMgrIP															0
Modify_Attribute_FAP_SCMgmt_Config_1_SCMgrIP1                       								FAP.SCMgmt.Config.1.SCMgrIP															1
Modify_Attribute_FAP_SCMgmt_Config_1_SCMgrIP2                       								FAP.SCMgmt.Config.1.SCMgrIP    														2
Modify_Attribute_FAP_SCMgmt_Config_1_SCNCGIList0   													FAP.SCMgmt.Config.1.SCNCGIList    													0
Modify_Attribute_FAP_SCMgmt_Config_1_SCNCGIList1   													FAP.SCMgmt.Config.1.SCNCGIList														1
Modify_Attribute_FAP_SCMgmt_Config_1_SCNCGIList2   													FAP.SCMgmt.Config.1.SCNCGIList     													2
Modify_Attribute_FAP_SCMgmt_Config_1_SCPassword0   													FAP.SCMgmt.Config.1.SCPassword    													0
Modify_Attribute_FAP_SCMgmt_Config_1_SCPassword1   													FAP.SCMgmt.Config.1.SCPassword  													1
Modify_Attribute_FAP_SCMgmt_Config_1_SCPassword2   													FAP.SCMgmt.Config.1.SCPassword    													2
Modify_Attribute_FAP_SCMgmt_Config_1_SCPort0      													FAP.SCMgmt.Config.1.SCPort 															0
Modify_Attribute_FAP_SCMgmt_Config_1_SCPort1      													FAP.SCMgmt.Config.1.SCPort 															1
Modify_Attribute_FAP_SCMgmt_Config_1_SCPort2      													FAP.SCMgmt.Config.1.SCPort    														2
Modify_Attribute_FAP_SCMgmt_Config_1_SCSamplingBeginTime0   										FAP.SCMgmt.Config.1.SCSamplingBeginTime    											0
Modify_Attribute_FAP_SCMgmt_Config_1_SCSamplingBeginTime1   										FAP.SCMgmt.Config.1.SCSamplingBeginTime 											1
Modify_Attribute_FAP_SCMgmt_Config_1_SCSamplingBeginTime2   										FAP.SCMgmt.Config.1.SCSamplingBeginTime    											2
Modify_Attribute_FAP_SCMgmt_Config_1_SCSamplingEndTime0    											FAP.SCMgmt.Config.1.SCSamplingEndTime    											0
Modify_Attribute_FAP_SCMgmt_Config_1_SCSamplingEndTime1    											FAP.SCMgmt.Config.1.SCSamplingEndTime   											1
Modify_Attribute_FAP_SCMgmt_Config_1_SCSamplingEndTime2    											FAP.SCMgmt.Config.1.SCSamplingEndTime  												2
Modify_Attribute_FAP_SCMgmt_Config_1_SCSamplingTimeType0    										FAP.SCMgmt.Config.1.SCSamplingTimeType    											0
Modify_Attribute_FAP_SCMgmt_Config_1_SCSamplingTimeType1    										FAP.SCMgmt.Config.1.SCSamplingTimeType    											1
Modify_Attribute_FAP_SCMgmt_Config_1_SCSamplingTimeType2    										FAP.SCMgmt.Config.1.SCSamplingTimeType    											2
Modify_Attribute_FAP_SCMgmt_Config_1_SCTimePeriod1_0    											FAP.SCMgmt.Config.1.SCTimePeriod1 													0
Modify_Attribute_FAP_SCMgmt_Config_1_SCTimePeriod1_1    											FAP.SCMgmt.Config.1.SCTimePeriod1													1
Modify_Attribute_FAP_SCMgmt_Config_1_SCTimePeriod1_2    											FAP.SCMgmt.Config.1.SCTimePeriod1   												2
Modify_Attribute_FAP_SCMgmt_Config_1_SCTimePeriod2_0    											FAP.SCMgmt.Config.1.SCTimePeriod2													0
Modify_Attribute_FAP_SCMgmt_Config_1_SCTimePeriod2_1    											FAP.SCMgmt.Config.1.SCTimePeriod2													1
Modify_Attribute_FAP_SCMgmt_Config_1_SCTimePeriod2_2    											FAP.SCMgmt.Config.1.SCTimePeriod2    												2
Modify_Attribute_FAP_SCMgmt_Config_1_SCTimePeriod3_0    											FAP.SCMgmt.Config.1.SCTimePeriod3 													0
Modify_Attribute_FAP_SCMgmt_Config_1_SCTimePeriod3_1    											FAP.SCMgmt.Config.1.SCTimePeriod3													1
Modify_Attribute_FAP_SCMgmt_Config_1_SCTimePeriod3_2    											FAP.SCMgmt.Config.1.SCTimePeriod3   												2
Modify_Attribute_FAP_SCMgmt_Config_1_SCTimePeriod4_0    											FAP.SCMgmt.Config.1.SCTimePeriod4  													0
Modify_Attribute_FAP_SCMgmt_Config_1_SCTimePeriod4_1    											FAP.SCMgmt.Config.1.SCTimePeriod4													1
Modify_Attribute_FAP_SCMgmt_Config_1_SCTimePeriod4_2    											FAP.SCMgmt.Config.1.SCTimePeriod4  													2
Modify_Attribute_FAP_SCMgmt_Config_1_SCTimePeriod5_0    											FAP.SCMgmt.Config.1.SCTimePeriod5 													0
Modify_Attribute_FAP_SCMgmt_Config_1_SCTimePeriod5_1    											FAP.SCMgmt.Config.1.SCTimePeriod5 													1
Modify_Attribute_FAP_SCMgmt_Config_1_SCTimePeriod5_2    											FAP.SCMgmt.Config.1.SCTimePeriod5    												2
Modify_Attribute_FAP_SCMgmt_Config_1_SamplePeriod0    												FAP.SCMgmt.Config.1.SamplePeriod    												0
Modify_Attribute_FAP_SCMgmt_Config_1_SamplePeriod1    												FAP.SCMgmt.Config.1.SamplePeriod    												1
Modify_Attribute_FAP_SCMgmt_Config_1_SamplePeriod2    												FAP.SCMgmt.Config.1.SamplePeriod    												2
Modify_Attribute_FAP_SCMgmt_Config_1_UuAllEnable0    												FAP.SCMgmt.Config.1.UuAllEnable    													0
Modify_Attribute_FAP_SCMgmt_Config_1_UuAllEnable1    												FAP.SCMgmt.Config.1.UuAllEnable    													1
Modify_Attribute_FAP_SCMgmt_Config_1_UuAllEnable2    												FAP.SCMgmt.Config.1.UuAllEnable   													2
Modify_Attribute_FAP_SCMgmt_Config_1_UuCounterCheckEnable0    										FAP.SCMgmt.Config.1.UuCounterCheckEnable    										0
Modify_Attribute_FAP_SCMgmt_Config_1_UuCounterCheckEnable1    										FAP.SCMgmt.Config.1.UuCounterCheckEnable											1
Modify_Attribute_FAP_SCMgmt_Config_1_UuCounterCheckEnable2    										FAP.SCMgmt.Config.1.UuCounterCheckEnable     										2
Modify_Attribute_FAP_SCMgmt_Config_1_UuCounterCheckResponseEnable0    								FAP.SCMgmt.Config.1.UuCounterCheckResponseEnable									0
Modify_Attribute_FAP_SCMgmt_Config_1_UuCounterCheckResponseEnable1    								FAP.SCMgmt.Config.1.UuCounterCheckResponseEnable									1
Modify_Attribute_FAP_SCMgmt_Config_1_UuCounterCheckResponseEnable2    								FAP.SCMgmt.Config.1.UuCounterCheckResponseEnable									2
Modify_Attribute_FAP_SCMgmt_Config_1_UuDLInformationTransferEnable0    								FAP.SCMgmt.Config.1.UuDLInformationTransferEnable   								0
Modify_Attribute_FAP_SCMgmt_Config_1_UuDLInformationTransferEnable1    								FAP.SCMgmt.Config.1.UuDLInformationTransferEnable  									1
Modify_Attribute_FAP_SCMgmt_Config_1_UuDLInformationTransferEnable2    								FAP.SCMgmt.Config.1.UuDLInformationTransferEnable    								2
Modify_Attribute_FAP_SCMgmt_Config_1_UuEnable0    													FAP.SCMgmt.Config.1.UuEnable    													0
Modify_Attribute_FAP_SCMgmt_Config_1_UuEnable1    													FAP.SCMgmt.Config.1.UuEnable  														1
Modify_Attribute_FAP_SCMgmt_Config_1_UuEnable2    													FAP.SCMgmt.Config.1.UuEnable   														2
Modify_Attribute_FAP_SCMgmt_Config_1_UuExtendAllEnable0    											FAP.SCMgmt.Config.1.UuExtendAllEnable   									 		0
Modify_Attribute_FAP_SCMgmt_Config_1_UuExtendAllEnable1    											FAP.SCMgmt.Config.1.UuExtendAllEnable  												1
Modify_Attribute_FAP_SCMgmt_Config_1_UuExtendAllEnable2    											FAP.SCMgmt.Config.1.UuExtendAllEnable   											2
Modify_Attribute_FAP_SCMgmt_Config_1_UuExtendCQIEnable0    											FAP.SCMgmt.Config.1.UuExtendCQIEnable    											0
Modify_Attribute_FAP_SCMgmt_Config_1_UuExtendCQIEnable1    											FAP.SCMgmt.Config.1.UuExtendCQIEnable    											1
Modify_Attribute_FAP_SCMgmt_Config_1_UuExtendCQIEnable2    											FAP.SCMgmt.Config.1.UuExtendCQIEnable   											2
Modify_Attribute_FAP_SCMgmt_Config_1_UuExtendDtchPrbAssnDlEnable0    								FAP.SCMgmt.Config.1.UuExtendDtchPrbAssnDlEnable    									0
Modify_Attribute_FAP_SCMgmt_Config_1_UuExtendDtchPrbAssnDlEnable1    								FAP.SCMgmt.Config.1.UuExtendDtchPrbAssnDlEnable										1
Modify_Attribute_FAP_SCMgmt_Config_1_UuExtendDtchPrbAssnDlEnable2    								FAP.SCMgmt.Config.1.UuExtendDtchPrbAssnDlEnable    									2
Modify_Attribute_FAP_SCMgmt_Config_1_UuExtendDtchPrbAssnUlEnable0    								FAP.SCMgmt.Config.1.UuExtendDtchPrbAssnUlEnable    									0
Modify_Attribute_FAP_SCMgmt_Config_1_UuExtendDtchPrbAssnUlEnable1    								FAP.SCMgmt.Config.1.UuExtendDtchPrbAssnUlEnable										1
Modify_Attribute_FAP_SCMgmt_Config_1_UuExtendDtchPrbAssnUlEnable2    								FAP.SCMgmt.Config.1.UuExtendDtchPrbAssnUlEnable    									2
Modify_Attribute_FAP_SCMgmt_Config_1_UuExtendDtchPrbTotDlEnable0    								FAP.SCMgmt.Config.1.UuExtendDtchPrbTotDlEnable    									0
Modify_Attribute_FAP_SCMgmt_Config_1_UuExtendDtchPrbTotDlEnable1    								FAP.SCMgmt.Config.1.UuExtendDtchPrbTotDlEnable										1
Modify_Attribute_FAP_SCMgmt_Config_1_UuExtendDtchPrbTotDlEnable2    								FAP.SCMgmt.Config.1.UuExtendDtchPrbTotDlEnable    									2
Modify_Attribute_FAP_SCMgmt_Config_1_UuExtendDtchPrbTotUlEnable0    								FAP.SCMgmt.Config.1.UuExtendDtchPrbTotUlEnable    									0
Modify_Attribute_FAP_SCMgmt_Config_1_UuExtendDtchPrbTotUlEnable1    								FAP.SCMgmt.Config.1.UuExtendDtchPrbTotUlEnable										1
Modify_Attribute_FAP_SCMgmt_Config_1_UuExtendDtchPrbTotUlEnable2    								FAP.SCMgmt.Config.1.UuExtendDtchPrbTotUlEnable    									2
Modify_Attribute_FAP_SCMgmt_Config_1_UuExtendEnable0    											FAP.SCMgmt.Config.1.UuExtendEnable    												0
Modify_Attribute_FAP_SCMgmt_Config_1_UuExtendEnable1    											FAP.SCMgmt.Config.1.UuExtendEnable													1
Modify_Attribute_FAP_SCMgmt_Config_1_UuExtendEnable2    											FAP.SCMgmt.Config.1.UuExtendEnable    												2
Modify_Attribute_FAP_SCMgmt_Config_1_UuExtendgNBReceivedInterfereEnable0    						FAP.SCMgmt.Config.1.UuExtendgNBReceivedInterfereEnable    							0
Modify_Attribute_FAP_SCMgmt_Config_1_UuExtendgNBReceivedInterfereEnable1    						FAP.SCMgmt.Config.1.UuExtendgNBReceivedInterfereEnable								1
Modify_Attribute_FAP_SCMgmt_Config_1_UuExtendgNBReceivedInterfereEnable2    						FAP.SCMgmt.Config.1.UuExtendgNBReceivedInterfereEnable    							2
Modify_Attribute_FAP_SCMgmt_Config_1_UuExtendPHREnable0    											FAP.SCMgmt.Config.1.UuExtendPHREnable    											0
Modify_Attribute_FAP_SCMgmt_Config_1_UuExtendPHREnable1    											FAP.SCMgmt.Config.1.UuExtendPHREnable												1
Modify_Attribute_FAP_SCMgmt_Config_1_UuExtendPHREnable2    											FAP.SCMgmt.Config.1.UuExtendPHREnable    											2
Modify_Attribute_FAP_SCMgmt_Config_1_UuExtendTAEnable0    											FAP.SCMgmt.Config.1.UuExtendTAEnable    											0
Modify_Attribute_FAP_SCMgmt_Config_1_UuExtendTAEnable1    											FAP.SCMgmt.Config.1.UuExtendTAEnable												1
Modify_Attribute_FAP_SCMgmt_Config_1_UuExtendTAEnable2    											FAP.SCMgmt.Config.1.UuExtendTAEnable    											2
Modify_Attribute_FAP_SCMgmt_Config_1_UuExtendULSINREnable0    										FAP.SCMgmt.Config.1.UuExtendULSINREnable    										0
Modify_Attribute_FAP_SCMgmt_Config_1_UuExtendULSINREnable1    										FAP.SCMgmt.Config.1.UuExtendULSINREnable											1
Modify_Attribute_FAP_SCMgmt_Config_1_UuExtendULSINREnable2    										FAP.SCMgmt.Config.1.UuExtendULSINREnable    										2
Modify_Attribute_FAP_SCMgmt_Config_1_UuLocationMeasurementIndicationEnable0    						FAP.SCMgmt.Config.1.UuLocationMeasurementIndicationEnable    						0
Modify_Attribute_FAP_SCMgmt_Config_1_UuLocationMeasurementIndicationEnable1    						FAP.SCMgmt.Config.1.UuLocationMeasurementIndicationEnable							1
Modify_Attribute_FAP_SCMgmt_Config_1_UuLocationMeasurementIndicationEnable2    						FAP.SCMgmt.Config.1.UuLocationMeasurementIndicationEnable    						2
Modify_Attribute_FAP_SCMgmt_Config_1_UuMeasurementReportEnable0    									FAP.SCMgmt.Config.1.UuMeasurementReportEnable    									0
Modify_Attribute_FAP_SCMgmt_Config_1_UuMeasurementReportEnable1    									FAP.SCMgmt.Config.1.UuMeasurementReportEnable										1
Modify_Attribute_FAP_SCMgmt_Config_1_UuMeasurementReportEnable2    									FAP.SCMgmt.Config.1.UuMeasurementReportEnable    									2
Modify_Attribute_FAP_SCMgmt_Config_1_UuMobilityFromNRCommandEnable0    								FAP.SCMgmt.Config.1.UuMobilityFromNRCommandEnable    								0
Modify_Attribute_FAP_SCMgmt_Config_1_UuMobilityFromNRCommandEnable1    								FAP.SCMgmt.Config.1.UuMobilityFromNRCommandEnable									1
Modify_Attribute_FAP_SCMgmt_Config_1_UuMobilityFromNRCommandEnable2    								FAP.SCMgmt.Config.1.UuMobilityFromNRCommandEnable    								2
Modify_Attribute_FAP_SCMgmt_Config_1_UuRRCReconfigurationCompleteEnable0    						FAP.SCMgmt.Config.1.UuRRCReconfigurationCompleteEnable  				  			0
Modify_Attribute_FAP_SCMgmt_Config_1_UuRRCReconfigurationCompleteEnable1    						FAP.SCMgmt.Config.1.UuRRCReconfigurationCompleteEnable								1
Modify_Attribute_FAP_SCMgmt_Config_1_UuRRCReconfigurationCompleteEnable2    						FAP.SCMgmt.Config.1.UuRRCReconfigurationCompleteEnable  				  			2
Modify_Attribute_FAP_SCMgmt_Config_1_UuRRCReconfigurationEnable0    								FAP.SCMgmt.Config.1.UuRRCReconfigurationEnable    									0
Modify_Attribute_FAP_SCMgmt_Config_1_UuRRCReconfigurationEnable1    								FAP.SCMgmt.Config.1.UuRRCReconfigurationEnable										1
Modify_Attribute_FAP_SCMgmt_Config_1_UuRRCReconfigurationEnable2    								FAP.SCMgmt.Config.1.UuRRCReconfigurationEnable     									2
Modify_Attribute_FAP_SCMgmt_Config_1_UuRRCReestablishmentCompleteEnable0    						FAP.SCMgmt.Config.1.UuRRCReestablishmentCompleteEnable  				  			0
Modify_Attribute_FAP_SCMgmt_Config_1_UuRRCReestablishmentCompleteEnable1    						FAP.SCMgmt.Config.1.UuRRCReestablishmentCompleteEnable								1
Modify_Attribute_FAP_SCMgmt_Config_1_UuRRCReestablishmentCompleteEnable2    						FAP.SCMgmt.Config.1.UuRRCReestablishmentCompleteEnable  				  			2
Modify_Attribute_FAP_SCMgmt_Config_1_UuRRCReestablishmentEnable0    								FAP.SCMgmt.Config.1.UuRRCReestablishmentEnable    									0
Modify_Attribute_FAP_SCMgmt_Config_1_UuRRCReestablishmentEnable1    								FAP.SCMgmt.Config.1.UuRRCReestablishmentEnable										1
Modify_Attribute_FAP_SCMgmt_Config_1_UuRRCReestablishmentEnable2    								FAP.SCMgmt.Config.1.UuRRCReestablishmentEnable    									2
Modify_Attribute_FAP_SCMgmt_Config_1_UuRRCReestablishmentRequestEnable0    							FAP.SCMgmt.Config.1.UuRRCReestablishmentRequestEnable   				 			0
Modify_Attribute_FAP_SCMgmt_Config_1_UuRRCReestablishmentRequestEnable1    							FAP.SCMgmt.Config.1.UuRRCReestablishmentRequestEnable								1
Modify_Attribute_FAP_SCMgmt_Config_1_UuRRCReestablishmentRequestEnable2    							FAP.SCMgmt.Config.1.UuRRCReestablishmentRequestEnable   				 			2
Modify_Attribute_FAP_SCMgmt_Config_1_UuRRCRejectEnable0    											FAP.SCMgmt.Config.1.UuRRCRejectEnable    											0
Modify_Attribute_FAP_SCMgmt_Config_1_UuRRCRejectEnable1    											FAP.SCMgmt.Config.1.UuRRCRejectEnable												1
Modify_Attribute_FAP_SCMgmt_Config_1_UuRRCRejectEnable2    											FAP.SCMgmt.Config.1.UuRRCRejectEnable    											2
Modify_Attribute_FAP_SCMgmt_Config_1_UuRRCReleaseEnable0    										FAP.SCMgmt.Config.1.UuRRCReleaseEnable    											0
Modify_Attribute_FAP_SCMgmt_Config_1_UuRRCReleaseEnable1    										FAP.SCMgmt.Config.1.UuRRCReleaseEnable												1
Modify_Attribute_FAP_SCMgmt_Config_1_UuRRCReleaseEnable2    										FAP.SCMgmt.Config.1.UuRRCReleaseEnable    											2
Modify_Attribute_FAP_SCMgmt_Config_1_UuRRCResumeCompleteEnable0    									FAP.SCMgmt.Config.1.UuRRCResumeCompleteEnable   								 	0
Modify_Attribute_FAP_SCMgmt_Config_1_UuRRCResumeCompleteEnable1    									FAP.SCMgmt.Config.1.UuRRCResumeCompleteEnable										1
Modify_Attribute_FAP_SCMgmt_Config_1_UuRRCResumeCompleteEnable2    									FAP.SCMgmt.Config.1.UuRRCResumeCompleteEnable   								 	2
Modify_Attribute_FAP_SCMgmt_Config_1_UuRRCResumeEnable0    											FAP.SCMgmt.Config.1.UuRRCResumeEnable    											0
Modify_Attribute_FAP_SCMgmt_Config_1_UuRRCResumeEnable1    											FAP.SCMgmt.Config.1.UuRRCResumeEnable												1
Modify_Attribute_FAP_SCMgmt_Config_1_UuRRCResumeEnable2    											FAP.SCMgmt.Config.1.UuRRCResumeEnable    											2
Modify_Attribute_FAP_SCMgmt_Config_1_UuRRCResumeRequestEnable0   									FAP.SCMgmt.Config.1.UuRRCResumeRequestEnable    									0
Modify_Attribute_FAP_SCMgmt_Config_1_UuRRCResumeRequestEnable1   									FAP.SCMgmt.Config.1.UuRRCResumeRequestEnable										1
Modify_Attribute_FAP_SCMgmt_Config_1_UuRRCResumeRequestEnable2   									FAP.SCMgmt.Config.1.UuRRCResumeRequestEnable    									2
Modify_Attribute_FAP_SCMgmt_Config_1_UuRRCSetupCompleteEnable0   									FAP.SCMgmt.Config.1.UuRRCSetupCompleteEnable    									0
Modify_Attribute_FAP_SCMgmt_Config_1_UuRRCSetupCompleteEnable1   									FAP.SCMgmt.Config.1.UuRRCSetupCompleteEnable										1
Modify_Attribute_FAP_SCMgmt_Config_1_UuRRCSetupCompleteEnable2   									FAP.SCMgmt.Config.1.UuRRCSetupCompleteEnable    									2
Modify_Attribute_FAP_SCMgmt_Config_1_UuRRCSetupEnable0    											FAP.SCMgmt.Config.1.UuRRCSetupEnable    											0
Modify_Attribute_FAP_SCMgmt_Config_1_UuRRCSetupEnable1    											FAP.SCMgmt.Config.1.UuRRCSetupEnable												1
Modify_Attribute_FAP_SCMgmt_Config_1_UuRRCSetupEnable2    											FAP.SCMgmt.Config.1.UuRRCSetupEnable    											2
Modify_Attribute_FAP_SCMgmt_Config_1_UuRRCSetupRequestEnable0    									FAP.SCMgmt.Config.1.UuRRCSetupRequestEnable    										0
Modify_Attribute_FAP_SCMgmt_Config_1_UuRRCSetupRequestEnable1    									FAP.SCMgmt.Config.1.UuRRCSetupRequestEnable											1
Modify_Attribute_FAP_SCMgmt_Config_1_UuRRCSetupRequestEnable2    									FAP.SCMgmt.Config.1.UuRRCSetupRequestEnable    										2
Modify_Attribute_FAP_SCMgmt_Config_1_UuSCGFailureInformationNREnable0    							FAP.SCMgmt.Config.1.UuSCGFailureInformationNREnable    								0
Modify_Attribute_FAP_SCMgmt_Config_1_UuSCGFailureInformationNREnable1    							FAP.SCMgmt.Config.1.UuSCGFailureInformationNREnable									1
Modify_Attribute_FAP_SCMgmt_Config_1_UuSCGFailureInformationNREnable2    							FAP.SCMgmt.Config.1.UuSCGFailureInformationNREnable    								2
Modify_Attribute_FAP_SCMgmt_Config_1_UuSecurityModeCommandEnable0   								FAP.SCMgmt.Config.1.UuSecurityModeCommandEnable    									0
Modify_Attribute_FAP_SCMgmt_Config_1_UuSecurityModeCommandEnable1   								FAP.SCMgmt.Config.1.UuSecurityModeCommandEnable 									1
Modify_Attribute_FAP_SCMgmt_Config_1_UuSecurityModeCommandEnable2   								FAP.SCMgmt.Config.1.UuSecurityModeCommandEnable    									2
Modify_Attribute_FAP_SCMgmt_Config_1_UuSecurityModeCompleteEnable0   								FAP.SCMgmt.Config.1.UuSecurityModeCompleteEnable    								0
Modify_Attribute_FAP_SCMgmt_Config_1_UuSecurityModeCompleteEnable1   								FAP.SCMgmt.Config.1.UuSecurityModeCompleteEnable									1
Modify_Attribute_FAP_SCMgmt_Config_1_UuSecurityModeCompleteEnable2   								FAP.SCMgmt.Config.1.UuSecurityModeCompleteEnable    								2
Modify_Attribute_FAP_SCMgmt_Config_1_UuSecurityModeFailureEnable0    								FAP.SCMgmt.Config.1.UuSecurityModeFailureEnable    									0
Modify_Attribute_FAP_SCMgmt_Config_1_UuSecurityModeFailureEnable1    								FAP.SCMgmt.Config.1.UuSecurityModeFailureEnable										1
Modify_Attribute_FAP_SCMgmt_Config_1_UuSecurityModeFailureEnable2    								FAP.SCMgmt.Config.1.UuSecurityModeFailureEnable    									2
Modify_Attribute_FAP_SCMgmt_Config_1_UuUEAssistanceInformationEnable0    							FAP.SCMgmt.Config.1.UuUEAssistanceInformationEnable    								0
Modify_Attribute_FAP_SCMgmt_Config_1_UuUEAssistanceInformationEnable1    							FAP.SCMgmt.Config.1.UuUEAssistanceInformationEnable 								1
Modify_Attribute_FAP_SCMgmt_Config_1_UuUEAssistanceInformationEnable2    							FAP.SCMgmt.Config.1.UuUEAssistanceInformationEnable   								2
Modify_Attribute_FAP_SCMgmt_Config_1_UuUECapabilityEnquiryEnable0    								FAP.SCMgmt.Config.1.UuUECapabilityEnquiryEnable    									0
Modify_Attribute_FAP_SCMgmt_Config_1_UuUECapabilityEnquiryEnable1    								FAP.SCMgmt.Config.1.UuUECapabilityEnquiryEnable 									1
Modify_Attribute_FAP_SCMgmt_Config_1_UuUECapabilityEnquiryEnable2    								FAP.SCMgmt.Config.1.UuUECapabilityEnquiryEnable   									2
Modify_Attribute_FAP_SCMgmt_Config_1_UuUECapabilityInformationEnable0    							FAP.SCMgmt.Config.1.UuUECapabilityInformationEnable    								0
Modify_Attribute_FAP_SCMgmt_Config_1_UuUECapabilityInformationEnable1    							FAP.SCMgmt.Config.1.UuUECapabilityInformationEnable 								1
Modify_Attribute_FAP_SCMgmt_Config_1_UuUECapabilityInformationEnable2    							FAP.SCMgmt.Config.1.UuUECapabilityInformationEnable   								2
Modify_Attribute_FAP_SCMgmt_Config_1_UuULInformationTransferEnable0    								FAP.SCMgmt.Config.1.UuULInformationTransferEnable    								0
Modify_Attribute_FAP_SCMgmt_Config_1_UuULInformationTransferEnable1    								FAP.SCMgmt.Config.1.UuULInformationTransferEnable									1
Modify_Attribute_FAP_SCMgmt_Config_1_UuULInformationTransferEnable2    								FAP.SCMgmt.Config.1.UuULInformationTransferEnable    								2
Modify_Attribute_FAP_SCMgmt_Config_1_X2AllEnable0    												FAP.SCMgmt.Config.1.X2AllEnable    													0
Modify_Attribute_FAP_SCMgmt_Config_1_X2AllEnable1    												FAP.SCMgmt.Config.1.X2AllEnable														1
Modify_Attribute_FAP_SCMgmt_Config_1_X2AllEnable2    												FAP.SCMgmt.Config.1.X2AllEnable    													2
Modify_Attribute_FAP_SCMgmt_Config_1_X2Enable0    													FAP.SCMgmt.Config.1.X2Enable    													0
Modify_Attribute_FAP_SCMgmt_Config_1_X2Enable1    													FAP.SCMgmt.Config.1.X2Enable														1
Modify_Attribute_FAP_SCMgmt_Config_1_X2Enable2    													FAP.SCMgmt.Config.1.X2Enable    													2
Modify_Attribute_FAP_SCMgmt_Config_1_X2EN-DCCELLACTIVATIONFAILUREEnable0   							FAP.SCMgmt.Config.1.X2EN-DCCELLACTIVATIONFAILUREEnable    							0
Modify_Attribute_FAP_SCMgmt_Config_1_X2EN-DCCELLACTIVATIONFAILUREEnable1   							FAP.SCMgmt.Config.1.X2EN-DCCELLACTIVATIONFAILUREEnable								1
Modify_Attribute_FAP_SCMgmt_Config_1_X2EN-DCCELLACTIVATIONFAILUREEnable2   							FAP.SCMgmt.Config.1.X2EN-DCCELLACTIVATIONFAILUREEnable   							2
Modify_Attribute_FAP_SCMgmt_Config_1_X2EN-DCCELLACTIVATIONREQUESTEnable0   							FAP.SCMgmt.Config.1.X2EN-DCCELLACTIVATIONREQUESTEnable    							0
Modify_Attribute_FAP_SCMgmt_Config_1_X2EN-DCCELLACTIVATIONREQUESTEnable1   							FAP.SCMgmt.Config.1.X2EN-DCCELLACTIVATIONREQUESTEnable								1
Modify_Attribute_FAP_SCMgmt_Config_1_X2EN-DCCELLACTIVATIONREQUESTEnable2   							FAP.SCMgmt.Config.1.X2EN-DCCELLACTIVATIONREQUESTEnable    							2
Modify_Attribute_FAP_SCMgmt_Config_1_X2EN-DCCELLACTIVATIONRESPONSEEnable0  							FAP.SCMgmt.Config.1.X2EN-DCCELLACTIVATIONRESPONSEEnable    							0
Modify_Attribute_FAP_SCMgmt_Config_1_X2EN-DCCELLACTIVATIONRESPONSEEnable1  							FAP.SCMgmt.Config.1.X2EN-DCCELLACTIVATIONRESPONSEEnable								1
Modify_Attribute_FAP_SCMgmt_Config_1_X2EN-DCCELLACTIVATIONRESPONSEEnable2  							FAP.SCMgmt.Config.1.X2EN-DCCELLACTIVATIONRESPONSEEnable    							2
Modify_Attribute_FAP_SCMgmt_Config_1_X2EN-DCCONFIGURATIONUPDATEACKNOWLEDGEEnable0  					FAP.SCMgmt.Config.1.X2EN-DCCONFIGURATIONUPDATEACKNOWLEDGEEnable 					0
Modify_Attribute_FAP_SCMgmt_Config_1_X2EN-DCCONFIGURATIONUPDATEACKNOWLEDGEEnable1  					FAP.SCMgmt.Config.1.X2EN-DCCONFIGURATIONUPDATEACKNOWLEDGEEnable						1
Modify_Attribute_FAP_SCMgmt_Config_1_X2EN-DCCONFIGURATIONUPDATEACKNOWLEDGEEnable2  					FAP.SCMgmt.Config.1.X2EN-DCCONFIGURATIONUPDATEACKNOWLEDGEEnable 					2
Modify_Attribute_FAP_SCMgmt_Config_1_X2EN-DCCONFIGURATIONUPDATEEnable0    							FAP.SCMgmt.Config.1.X2EN-DCCONFIGURATIONUPDATEEnable    							0
Modify_Attribute_FAP_SCMgmt_Config_1_X2EN-DCCONFIGURATIONUPDATEEnable1    							FAP.SCMgmt.Config.1.X2EN-DCCONFIGURATIONUPDATEEnable								1
Modify_Attribute_FAP_SCMgmt_Config_1_X2EN-DCCONFIGURATIONUPDATEEnable2    							FAP.SCMgmt.Config.1.X2EN-DCCONFIGURATIONUPDATEEnable    							2
Modify_Attribute_FAP_SCMgmt_Config_1_X2EN-DCCONFIGURATIONUPDATEFAILUREEnable0    					FAP.SCMgmt.Config.1.X2EN-DCCONFIGURATIONUPDATEFAILUREEnable    						0
Modify_Attribute_FAP_SCMgmt_Config_1_X2EN-DCCONFIGURATIONUPDATEFAILUREEnable1    					FAP.SCMgmt.Config.1.X2EN-DCCONFIGURATIONUPDATEFAILUREEnable							1
Modify_Attribute_FAP_SCMgmt_Config_1_X2EN-DCCONFIGURATIONUPDATEFAILUREEnable2    					FAP.SCMgmt.Config.1.X2EN-DCCONFIGURATIONUPDATEFAILUREEnable    						2
Modify_Attribute_FAP_SCMgmt_Config_1_X2EN-DCX2SETUPFAILUREEnable0    								FAP.SCMgmt.Config.1.X2EN-DCX2SETUPFAILUREEnable    									0
Modify_Attribute_FAP_SCMgmt_Config_1_X2EN-DCX2SETUPFAILUREEnable1    								FAP.SCMgmt.Config.1.X2EN-DCX2SETUPFAILUREEnable										1
Modify_Attribute_FAP_SCMgmt_Config_1_X2EN-DCX2SETUPFAILUREEnable2    								FAP.SCMgmt.Config.1.X2EN-DCX2SETUPFAILUREEnable    									2
Modify_Attribute_FAP_SCMgmt_Config_1_X2EN-DCX2SETUPREQUESTEnable0    								FAP.SCMgmt.Config.1.X2EN-DCX2SETUPREQUESTEnable    									0
Modify_Attribute_FAP_SCMgmt_Config_1_X2EN-DCX2SETUPREQUESTEnable1    								FAP.SCMgmt.Config.1.X2EN-DCX2SETUPREQUESTEnable										1
Modify_Attribute_FAP_SCMgmt_Config_1_X2EN-DCX2SETUPREQUESTEnable2    								FAP.SCMgmt.Config.1.X2EN-DCX2SETUPREQUESTEnable    									2
Modify_Attribute_FAP_SCMgmt_Config_1_X2EN-DCX2SETUPRESPONSEEnable0   								FAP.SCMgmt.Config.1.X2EN-DCX2SETUPRESPONSEEnable    								0
Modify_Attribute_FAP_SCMgmt_Config_1_X2EN-DCX2SETUPRESPONSEEnable1    								FAP.SCMgmt.Config.1.X2EN-DCX2SETUPRESPONSEEnable									1
Modify_Attribute_FAP_SCMgmt_Config_1_X2EN-DCX2SETUPRESPONSEEnable2    								FAP.SCMgmt.Config.1.X2EN-DCX2SETUPRESPONSEEnable    								2
Modify_Attribute_FAP_SCMgmt_Config_1_X2E-UTRA-NRCELLRESOURCECOORDINATIONREQUESTEnable0    			FAP.SCMgmt.Config.1.X2E-UTRA-NRCELLRESOURCECOORDINATIONREQUESTEnable    			0
Modify_Attribute_FAP_SCMgmt_Config_1_X2E-UTRA-NRCELLRESOURCECOORDINATIONREQUESTEnable1    			FAP.SCMgmt.Config.1.X2E-UTRA-NRCELLRESOURCECOORDINATIONREQUESTEnable				1
Modify_Attribute_FAP_SCMgmt_Config_1_X2E-UTRA-NRCELLRESOURCECOORDINATIONREQUESTEnable2    			FAP.SCMgmt.Config.1.X2E-UTRA-NRCELLRESOURCECOORDINATIONREQUESTEnable    			2
Modify_Attribute_FAP_SCMgmt_Config_1_X2E-UTRA-NRCELLRESOURCECOORDINATIONRESPONSEEnable0    			FAP.SCMgmt.Config.1.X2E-UTRA-NRCELLRESOURCECOORDINATIONRESPONSEEnable   			0
Modify_Attribute_FAP_SCMgmt_Config_1_X2E-UTRA-NRCELLRESOURCECOORDINATIONRESPONSEEnable1    			FAP.SCMgmt.Config.1.X2E-UTRA-NRCELLRESOURCECOORDINATIONRESPONSEEnable				1
Modify_Attribute_FAP_SCMgmt_Config_1_X2E-UTRA-NRCELLRESOURCECOORDINATIONRESPONSEEnable2    			FAP.SCMgmt.Config.1.X2E-UTRA-NRCELLRESOURCECOORDINATIONRESPONSEEnable   			2
Modify_Attribute_FAP_SCMgmt_Config_1_X2PARTIALRESETCONFIRMEnable0    								FAP.SCMgmt.Config.1.X2PARTIALRESETCONFIRMEnable    									0
Modify_Attribute_FAP_SCMgmt_Config_1_X2PARTIALRESETCONFIRMEnable1    								FAP.SCMgmt.Config.1.X2PARTIALRESETCONFIRMEnable										1
Modify_Attribute_FAP_SCMgmt_Config_1_X2PARTIALRESETCONFIRMEnable2    								FAP.SCMgmt.Config.1.X2PARTIALRESETCONFIRMEnable    									2
Modify_Attribute_FAP_SCMgmt_Config_1_X2PARTIALRESETREQUIREDEnable0    								FAP.SCMgmt.Config.1.X2PARTIALRESETREQUIREDEnable    								0
Modify_Attribute_FAP_SCMgmt_Config_1_X2PARTIALRESETREQUIREDEnable1    								FAP.SCMgmt.Config.1.X2PARTIALRESETREQUIREDEnable									1
Modify_Attribute_FAP_SCMgmt_Config_1_X2PARTIALRESETREQUIREDEnable2    								FAP.SCMgmt.Config.1.X2PARTIALRESETREQUIREDEnable    								2
Modify_Attribute_FAP_SCMgmt_Config_1_X2RRCTRANSFEREnable0    										FAP.SCMgmt.Config.1.X2RRCTRANSFEREnable    											0
Modify_Attribute_FAP_SCMgmt_Config_1_X2RRCTRANSFEREnable1    										FAP.SCMgmt.Config.1.X2RRCTRANSFEREnable												1
Modify_Attribute_FAP_SCMgmt_Config_1_X2RRCTRANSFEREnable2    										FAP.SCMgmt.Config.1.X2RRCTRANSFEREnable    											2
Modify_Attribute_FAP_SCMgmt_Config_1_X2SECONDARYRATDATAUSAGEREPORTEnable0    						FAP.SCMgmt.Config.1.X2SECONDARYRATDATAUSAGEREPORTEnable    							0
Modify_Attribute_FAP_SCMgmt_Config_1_X2SECONDARYRATDATAUSAGEREPORTEnable1    						FAP.SCMgmt.Config.1.X2SECONDARYRATDATAUSAGEREPORTEnable								1
Modify_Attribute_FAP_SCMgmt_Config_1_X2SECONDARYRATDATAUSAGEREPORTEnable2    						FAP.SCMgmt.Config.1.X2SECONDARYRATDATAUSAGEREPORTEnable    							2
Modify_Attribute_FAP_SCMgmt_Config_1_X2SGNBACTIVITYNOTIFICATIONEnable0    							FAP.SCMgmt.Config.1.X2SGNBACTIVITYNOTIFICATIONEnable    							0
Modify_Attribute_FAP_SCMgmt_Config_1_X2SGNBACTIVITYNOTIFICATIONEnable1    							FAP.SCMgmt.Config.1.X2SGNBACTIVITYNOTIFICATIONEnable								1
Modify_Attribute_FAP_SCMgmt_Config_1_X2SGNBACTIVITYNOTIFICATIONEnable2    							FAP.SCMgmt.Config.1.X2SGNBACTIVITYNOTIFICATIONEnable    							2
Modify_Attribute_FAP_SCMgmt_Config_1_X2SGNBADDITIONREQUESTACKNOWLEDGEEnable0    					FAP.SCMgmt.Config.1.X2SGNBADDITIONREQUESTACKNOWLEDGEEnable    						0
Modify_Attribute_FAP_SCMgmt_Config_1_X2SGNBADDITIONREQUESTACKNOWLEDGEEnable1    					FAP.SCMgmt.Config.1.X2SGNBADDITIONREQUESTACKNOWLEDGEEnable							1
Modify_Attribute_FAP_SCMgmt_Config_1_X2SGNBADDITIONREQUESTACKNOWLEDGEEnable2    					FAP.SCMgmt.Config.1.X2SGNBADDITIONREQUESTACKNOWLEDGEEnable    						2
Modify_Attribute_FAP_SCMgmt_Config_1_X2SGNBADDITIONREQUESTEnable0    								FAP.SCMgmt.Config.1.X2SGNBADDITIONREQUESTEnable    									0
Modify_Attribute_FAP_SCMgmt_Config_1_X2SGNBADDITIONREQUESTEnable1    								FAP.SCMgmt.Config.1.X2SGNBADDITIONREQUESTEnable										1
Modify_Attribute_FAP_SCMgmt_Config_1_X2SGNBADDITIONREQUESTEnable2    								FAP.SCMgmt.Config.1.X2SGNBADDITIONREQUESTEnable    									2
Modify_Attribute_FAP_SCMgmt_Config_1_X2SGNBADDITIONREQUESTREJECTEnable0   							FAP.SCMgmt.Config.1.X2SGNBADDITIONREQUESTREJECTEnable    							0
Modify_Attribute_FAP_SCMgmt_Config_1_X2SGNBADDITIONREQUESTREJECTEnable1   							FAP.SCMgmt.Config.1.X2SGNBADDITIONREQUESTREJECTEnable								1
Modify_Attribute_FAP_SCMgmt_Config_1_X2SGNBADDITIONREQUESTREJECTEnable2   							FAP.SCMgmt.Config.1.X2SGNBADDITIONREQUESTREJECTEnable    							2
Modify_Attribute_FAP_SCMgmt_Config_1_X2SGNBCHANGECONFIRMEnable0    									FAP.SCMgmt.Config.1.X2SGNBCHANGECONFIRMEnable    									0
Modify_Attribute_FAP_SCMgmt_Config_1_X2SGNBCHANGECONFIRMEnable1    									FAP.SCMgmt.Config.1.X2SGNBCHANGECONFIRMEnable										1
Modify_Attribute_FAP_SCMgmt_Config_1_X2SGNBCHANGECONFIRMEnable2    									FAP.SCMgmt.Config.1.X2SGNBCHANGECONFIRMEnable    									2
Modify_Attribute_FAP_SCMgmt_Config_1_X2SGNBCHANGEREFUSEEnable0    									FAP.SCMgmt.Config.1.X2SGNBCHANGEREFUSEEnable    									0
Modify_Attribute_FAP_SCMgmt_Config_1_X2SGNBCHANGEREFUSEEnable1    									FAP.SCMgmt.Config.1.X2SGNBCHANGEREFUSEEnable										1
Modify_Attribute_FAP_SCMgmt_Config_1_X2SGNBCHANGEREFUSEEnable2    									FAP.SCMgmt.Config.1.X2SGNBCHANGEREFUSEEnable    									2
Modify_Attribute_FAP_SCMgmt_Config_1_X2SGNBCHANGEREQUIREDEnable0   									FAP.SCMgmt.Config.1.X2SGNBCHANGEREQUIREDEnable    									0
Modify_Attribute_FAP_SCMgmt_Config_1_X2SGNBCHANGEREQUIREDEnable1   									FAP.SCMgmt.Config.1.X2SGNBCHANGEREQUIREDEnable										1
Modify_Attribute_FAP_SCMgmt_Config_1_X2SGNBCHANGEREQUIREDEnable2   									FAP.SCMgmt.Config.1.X2SGNBCHANGEREQUIREDEnable    									2
Modify_Attribute_FAP_SCMgmt_Config_1_X2SGNBCOUNTERCHECKREQUESTEnable0    							FAP.SCMgmt.Config.1.X2SGNBCOUNTERCHECKREQUESTEnable    								0
Modify_Attribute_FAP_SCMgmt_Config_1_X2SGNBCOUNTERCHECKREQUESTEnable1    							FAP.SCMgmt.Config.1.X2SGNBCOUNTERCHECKREQUESTEnable									1
Modify_Attribute_FAP_SCMgmt_Config_1_X2SGNBCOUNTERCHECKREQUESTEnable2    							FAP.SCMgmt.Config.1.X2SGNBCOUNTERCHECKREQUESTEnable    								2
Modify_Attribute_FAP_SCMgmt_Config_1_X2SGNBMODIFICATIONCONFIRMEnable0    							FAP.SCMgmt.Config.1.X2SGNBMODIFICATIONCONFIRMEnable    								0
Modify_Attribute_FAP_SCMgmt_Config_1_X2SGNBMODIFICATIONCONFIRMEnable1    							FAP.SCMgmt.Config.1.X2SGNBMODIFICATIONCONFIRMEnable									1
Modify_Attribute_FAP_SCMgmt_Config_1_X2SGNBMODIFICATIONCONFIRMEnable2    							FAP.SCMgmt.Config.1.X2SGNBMODIFICATIONCONFIRMEnable    								2
Modify_Attribute_FAP_SCMgmt_Config_1_X2SGNBMODIFICATIONREFUSEEnable0    							FAP.SCMgmt.Config.1.X2SGNBMODIFICATIONREFUSEEnable    								0
Modify_Attribute_FAP_SCMgmt_Config_1_X2SGNBMODIFICATIONREFUSEEnable1    							FAP.SCMgmt.Config.1.X2SGNBMODIFICATIONREFUSEEnable									1
Modify_Attribute_FAP_SCMgmt_Config_1_X2SGNBMODIFICATIONREFUSEEnable2    							FAP.SCMgmt.Config.1.X2SGNBMODIFICATIONREFUSEEnable    								2
Modify_Attribute_FAP_SCMgmt_Config_1_X2SGNBMODIFICATIONREQUESTACKNOWLEDGEEnable0    				FAP.SCMgmt.Config.1.X2SGNBMODIFICATIONREQUESTACKNOWLEDGEEnable    					0
Modify_Attribute_FAP_SCMgmt_Config_1_X2SGNBMODIFICATIONREQUESTACKNOWLEDGEEnable1    				FAP.SCMgmt.Config.1.X2SGNBMODIFICATIONREQUESTACKNOWLEDGEEnable						1
Modify_Attribute_FAP_SCMgmt_Config_1_X2SGNBMODIFICATIONREQUESTACKNOWLEDGEEnable2    				FAP.SCMgmt.Config.1.X2SGNBMODIFICATIONREQUESTACKNOWLEDGEEnable    					2
Modify_Attribute_FAP_SCMgmt_Config_1_X2SGNBMODIFICATIONREQUESTEnable0    							FAP.SCMgmt.Config.1.X2SGNBMODIFICATIONREQUESTEnable    								0
Modify_Attribute_FAP_SCMgmt_Config_1_X2SGNBMODIFICATIONREQUESTEnable1    							FAP.SCMgmt.Config.1.X2SGNBMODIFICATIONREQUESTEnable									1
Modify_Attribute_FAP_SCMgmt_Config_1_X2SGNBMODIFICATIONREQUESTEnable2    							FAP.SCMgmt.Config.1.X2SGNBMODIFICATIONREQUESTEnable    								2
Modify_Attribute_FAP_SCMgmt_Config_1_X2SGNBMODIFICATIONREQUESTREJECTEnable0    						FAP.SCMgmt.Config.1.X2SGNBMODIFICATIONREQUESTREJECTEnable    						0
Modify_Attribute_FAP_SCMgmt_Config_1_X2SGNBMODIFICATIONREQUESTREJECTEnable1    						FAP.SCMgmt.Config.1.X2SGNBMODIFICATIONREQUESTREJECTEnable							1
Modify_Attribute_FAP_SCMgmt_Config_1_X2SGNBMODIFICATIONREQUESTREJECTEnable2    						FAP.SCMgmt.Config.1.X2SGNBMODIFICATIONREQUESTREJECTEnable    						2
Modify_Attribute_FAP_SCMgmt_Config_1_X2SGNBMODIFICATIONREQUIREDEnable0    							FAP.SCMgmt.Config.1.X2SGNBMODIFICATIONREQUIREDEnable    							0
Modify_Attribute_FAP_SCMgmt_Config_1_X2SGNBMODIFICATIONREQUIREDEnable1    							FAP.SCMgmt.Config.1.X2SGNBMODIFICATIONREQUIREDEnable								1
Modify_Attribute_FAP_SCMgmt_Config_1_X2SGNBMODIFICATIONREQUIREDEnable2    							FAP.SCMgmt.Config.1.X2SGNBMODIFICATIONREQUIREDEnable    							2
Modify_Attribute_FAP_SCMgmt_Config_1_X2SGNBRECONFIGURATIONCOMPLETEEnable0    						FAP.SCMgmt.Config.1.X2SGNBRECONFIGURATIONCOMPLETEEnable    							0
Modify_Attribute_FAP_SCMgmt_Config_1_X2SGNBRECONFIGURATIONCOMPLETEEnable1    						FAP.SCMgmt.Config.1.X2SGNBRECONFIGURATIONCOMPLETEEnable								1
Modify_Attribute_FAP_SCMgmt_Config_1_X2SGNBRECONFIGURATIONCOMPLETEEnable2    						FAP.SCMgmt.Config.1.X2SGNBRECONFIGURATIONCOMPLETEEnable     						2
Modify_Attribute_FAP_SCMgmt_Config_1_X2SGNBRELEASECONFIRMEnable0    								FAP.SCMgmt.Config.1.X2SGNBRELEASECONFIRMEnable    									0
Modify_Attribute_FAP_SCMgmt_Config_1_X2SGNBRELEASECONFIRMEnable1    								FAP.SCMgmt.Config.1.X2SGNBRELEASECONFIRMEnable										1
Modify_Attribute_FAP_SCMgmt_Config_1_X2SGNBRELEASECONFIRMEnable2    								FAP.SCMgmt.Config.1.X2SGNBRELEASECONFIRMEnable    									2
Modify_Attribute_FAP_SCMgmt_Config_1_X2SGNBRELEASEREQUESTACKNOWLEDGEEnable0    						FAP.SCMgmt.Config.1.X2SGNBRELEASEREQUESTACKNOWLEDGEEnable    						0
Modify_Attribute_FAP_SCMgmt_Config_1_X2SGNBRELEASEREQUESTACKNOWLEDGEEnable1    						FAP.SCMgmt.Config.1.X2SGNBRELEASEREQUESTACKNOWLEDGEEnable							1
Modify_Attribute_FAP_SCMgmt_Config_1_X2SGNBRELEASEREQUESTACKNOWLEDGEEnable2    						FAP.SCMgmt.Config.1.X2SGNBRELEASEREQUESTACKNOWLEDGEEnable    						2
Modify_Attribute_FAP_SCMgmt_Config_1_X2SGNBRELEASEREQUESTEnable0    								FAP.SCMgmt.Config.1.X2SGNBRELEASEREQUESTEnable    									0
Modify_Attribute_FAP_SCMgmt_Config_1_X2SGNBRELEASEREQUESTEnable1    								FAP.SCMgmt.Config.1.X2SGNBRELEASEREQUESTEnable										1
Modify_Attribute_FAP_SCMgmt_Config_1_X2SGNBRELEASEREQUESTEnable2    								FAP.SCMgmt.Config.1.X2SGNBRELEASEREQUESTEnable    									2
Modify_Attribute_FAP_SCMgmt_Config_1_X2SGNBRELEASEREQUESTREJECTEnable0    							FAP.SCMgmt.Config.1.X2SGNBRELEASEREQUESTREJECTEnable    							0
Modify_Attribute_FAP_SCMgmt_Config_1_X2SGNBRELEASEREQUESTREJECTEnable1    							FAP.SCMgmt.Config.1.X2SGNBRELEASEREQUESTREJECTEnable								1
Modify_Attribute_FAP_SCMgmt_Config_1_X2SGNBRELEASEREQUESTREJECTEnable2    							FAP.SCMgmt.Config.1.X2SGNBRELEASEREQUESTREJECTEnable    							2
Modify_Attribute_FAP_SCMgmt_Config_1_X2SGNBRELEASEREQUIREDEnable0   								FAP.SCMgmt.Config.1.X2SGNBRELEASEREQUIREDEnable    									0
Modify_Attribute_FAP_SCMgmt_Config_1_X2SGNBRELEASEREQUIREDEnable1   								FAP.SCMgmt.Config.1.X2SGNBRELEASEREQUIREDEnable										1
Modify_Attribute_FAP_SCMgmt_Config_1_X2SGNBRELEASEREQUIREDEnable2   								FAP.SCMgmt.Config.1.X2SGNBRELEASEREQUIREDEnable     								2
Modify_Attribute_FAP_SCMgmt_Config_1_XnACTIVITYNOTIFICATIONEnable0    								FAP.SCMgmt.Config.1.XnACTIVITYNOTIFICATIONEnable    								0
Modify_Attribute_FAP_SCMgmt_Config_1_XnACTIVITYNOTIFICATIONEnable1    								FAP.SCMgmt.Config.1.XnACTIVITYNOTIFICATIONEnable									1
Modify_Attribute_FAP_SCMgmt_Config_1_XnACTIVITYNOTIFICATIONEnable2    								FAP.SCMgmt.Config.1.XnACTIVITYNOTIFICATIONEnable    								2
Modify_Attribute_FAP_SCMgmt_Config_1_XnAllEnable0    												FAP.SCMgmt.Config.1.XnAllEnable    													0
Modify_Attribute_FAP_SCMgmt_Config_1_XnAllEnable1    												FAP.SCMgmt.Config.1.XnAllEnable														1
Modify_Attribute_FAP_SCMgmt_Config_1_XnAllEnable2    												FAP.SCMgmt.Config.1.XnAllEnable    													2
Modify_Attribute_FAP_SCMgmt_Config_1_XnCELLACTIVATIONFAILUREEnable0   								FAP.SCMgmt.Config.1.XnCELLACTIVATIONFAILUREEnable    								0
Modify_Attribute_FAP_SCMgmt_Config_1_XnCELLACTIVATIONFAILUREEnable1   								FAP.SCMgmt.Config.1.XnCELLACTIVATIONFAILUREEnable									1
Modify_Attribute_FAP_SCMgmt_Config_1_XnCELLACTIVATIONFAILUREEnable2   								FAP.SCMgmt.Config.1.XnCELLACTIVATIONFAILUREEnable    								2
Modify_Attribute_FAP_SCMgmt_Config_1_XnCELLACTIVATIONREQUESTEnable0   								FAP.SCMgmt.Config.1.XnCELLACTIVATIONREQUESTEnable    								0
Modify_Attribute_FAP_SCMgmt_Config_1_XnCELLACTIVATIONREQUESTEnable1   								FAP.SCMgmt.Config.1.XnCELLACTIVATIONREQUESTEnable									1
Modify_Attribute_FAP_SCMgmt_Config_1_XnCELLACTIVATIONREQUESTEnable2   								FAP.SCMgmt.Config.1.XnCELLACTIVATIONREQUESTEnable    								2
Modify_Attribute_FAP_SCMgmt_Config_1_XnCELLACTIVATIONRESPONSEEnable0  								FAP.SCMgmt.Config.1.XnCELLACTIVATIONRESPONSEEnable    								0
Modify_Attribute_FAP_SCMgmt_Config_1_XnCELLACTIVATIONRESPONSEEnable1  								FAP.SCMgmt.Config.1.XnCELLACTIVATIONRESPONSEEnable									1
Modify_Attribute_FAP_SCMgmt_Config_1_XnCELLACTIVATIONRESPONSEEnable2  								FAP.SCMgmt.Config.1.XnCELLACTIVATIONRESPONSEEnable    								2
Modify_Attribute_FAP_SCMgmt_Config_1_XnDATAFORWARDINGADDRESSINDICATIONEnable0    					FAP.SCMgmt.Config.1.XnDATAFORWARDINGADDRESSINDICATIONEnable    						0
Modify_Attribute_FAP_SCMgmt_Config_1_XnDATAFORWARDINGADDRESSINDICATIONEnable1    					FAP.SCMgmt.Config.1.XnDATAFORWARDINGADDRESSINDICATIONEnable							1
Modify_Attribute_FAP_SCMgmt_Config_1_XnDATAFORWARDINGADDRESSINDICATIONEnable2    					FAP.SCMgmt.Config.1.XnDATAFORWARDINGADDRESSINDICATIONEnable    						2
Modify_Attribute_FAP_SCMgmt_Config_1_XnEnable0    													FAP.SCMgmt.Config.1.XnEnable    													0
Modify_Attribute_FAP_SCMgmt_Config_1_XnEnable1    													FAP.SCMgmt.Config.1.XnEnable														1
Modify_Attribute_FAP_SCMgmt_Config_1_XnEnable2    													FAP.SCMgmt.Config.1.XnEnable    													2
Modify_Attribute_FAP_SCMgmt_Config_1_XnERRORINDICATIONEnable0    									FAP.SCMgmt.Config.1.XnERRORINDICATIONEnable    										0
Modify_Attribute_FAP_SCMgmt_Config_1_XnERRORINDICATIONEnable1    									FAP.SCMgmt.Config.1.XnERRORINDICATIONEnable											1
Modify_Attribute_FAP_SCMgmt_Config_1_XnERRORINDICATIONEnable2    									FAP.SCMgmt.Config.1.XnERRORINDICATIONEnable    										2
Modify_Attribute_FAP_SCMgmt_Config_1_XnETRIEVEUECONTEXTREQUESTEnable0   							FAP.SCMgmt.Config.1.XnETRIEVEUECONTEXTREQUESTEnable    								0
Modify_Attribute_FAP_SCMgmt_Config_1_XnETRIEVEUECONTEXTREQUESTEnable1   							FAP.SCMgmt.Config.1.XnETRIEVEUECONTEXTREQUESTEnable									1
Modify_Attribute_FAP_SCMgmt_Config_1_XnETRIEVEUECONTEXTREQUESTEnable2   							FAP.SCMgmt.Config.1.XnETRIEVEUECONTEXTREQUESTEnable    								2
Modify_Attribute_FAP_SCMgmt_Config_1_XnE-UTRA-NRCELLRESOURCECOORDINATIONREQUESTEnable0    			FAP.SCMgmt.Config.1.XnE-UTRA-NRCELLRESOURCECOORDINATIONREQUESTEnable    			0
Modify_Attribute_FAP_SCMgmt_Config_1_XnE-UTRA-NRCELLRESOURCECOORDINATIONREQUESTEnable1    			FAP.SCMgmt.Config.1.XnE-UTRA-NRCELLRESOURCECOORDINATIONREQUESTEnable				1
Modify_Attribute_FAP_SCMgmt_Config_1_XnE-UTRA-NRCELLRESOURCECOORDINATIONREQUESTEnable2    			FAP.SCMgmt.Config.1.XnE-UTRA-NRCELLRESOURCECOORDINATIONREQUESTEnable    			2
Modify_Attribute_FAP_SCMgmt_Config_1_XnE-UTRA-NRCELLRESOURCECOORDINATIONRESPONSEEnable0    			FAP.SCMgmt.Config.1.XnE-UTRA-NRCELLRESOURCECOORDINATIONRESPONSEEnable   			0
Modify_Attribute_FAP_SCMgmt_Config_1_XnE-UTRA-NRCELLRESOURCECOORDINATIONRESPONSEEnable1    			FAP.SCMgmt.Config.1.XnE-UTRA-NRCELLRESOURCECOORDINATIONRESPONSEEnable				1
Modify_Attribute_FAP_SCMgmt_Config_1_XnE-UTRA-NRCELLRESOURCECOORDINATIONRESPONSEEnable2 			FAP.SCMgmt.Config.1.XnE-UTRA-NRCELLRESOURCECOORDINATIONRESPONSEEnable   			2
Modify_Attribute_FAP_SCMgmt_Config_1_XnHANDOVERCANCELEnable0    									FAP.SCMgmt.Config.1.XnHANDOVERCANCELEnable    										0
Modify_Attribute_FAP_SCMgmt_Config_1_XnHANDOVERCANCELEnable1    									FAP.SCMgmt.Config.1.XnHANDOVERCANCELEnable											1
Modify_Attribute_FAP_SCMgmt_Config_1_XnHANDOVERCANCELEnable2    									FAP.SCMgmt.Config.1.XnHANDOVERCANCELEnable    										2
Modify_Attribute_FAP_SCMgmt_Config_1_XnHANDOVERPREPARATIONFAILUREEnable0    						FAP.SCMgmt.Config.1.XnHANDOVERPREPARATIONFAILUREEnable    							0
Modify_Attribute_FAP_SCMgmt_Config_1_XnHANDOVERPREPARATIONFAILUREEnable1    						FAP.SCMgmt.Config.1.XnHANDOVERPREPARATIONFAILUREEnable								1
Modify_Attribute_FAP_SCMgmt_Config_1_XnHANDOVERPREPARATIONFAILUREEnable2    						FAP.SCMgmt.Config.1.XnHANDOVERPREPARATIONFAILUREEnable    							2
Modify_Attribute_FAP_SCMgmt_Config_1_XnHANDOVERREQUESTACKNOWLEDGEEnable0    						FAP.SCMgmt.Config.1.XnHANDOVERREQUESTACKNOWLEDGEEnable    							0
Modify_Attribute_FAP_SCMgmt_Config_1_XnHANDOVERREQUESTACKNOWLEDGEEnable1    						FAP.SCMgmt.Config.1.XnHANDOVERREQUESTACKNOWLEDGEEnable								1
Modify_Attribute_FAP_SCMgmt_Config_1_XnHANDOVERREQUESTACKNOWLEDGEEnable2    						FAP.SCMgmt.Config.1.XnHANDOVERREQUESTACKNOWLEDGEEnable    							2
Modify_Attribute_FAP_SCMgmt_Config_1_XnHANDOVERREQUESTEnable0    									FAP.SCMgmt.Config.1.XnHANDOVERREQUESTEnable    										0
Modify_Attribute_FAP_SCMgmt_Config_1_XnHANDOVERREQUESTEnable1    									FAP.SCMgmt.Config.1.XnHANDOVERREQUESTEnable											1
Modify_Attribute_FAP_SCMgmt_Config_1_XnHANDOVERREQUESTEnable2    									FAP.SCMgmt.Config.1.XnHANDOVERREQUESTEnable    										2
Modify_Attribute_FAP_SCMgmt_Config_1_XnNG-RANNODECONFIGURATIONUPDATEACKNOWLEDGEEnable0    			FAP.SCMgmt.Config.1.XnNG-RANNODECONFIGURATIONUPDATEACKNOWLEDGEEnable    			0
Modify_Attribute_FAP_SCMgmt_Config_1_XnNG-RANNODECONFIGURATIONUPDATEACKNOWLEDGEEnable1    			FAP.SCMgmt.Config.1.XnNG-RANNODECONFIGURATIONUPDATEACKNOWLEDGEEnable				1
Modify_Attribute_FAP_SCMgmt_Config_1_XnNG-RANNODECONFIGURATIONUPDATEACKNOWLEDGEEnable2    			FAP.SCMgmt.Config.1.XnNG-RANNODECONFIGURATIONUPDATEACKNOWLEDGEEnable    			2
Modify_Attribute_FAP_SCMgmt_Config_1_XnNG-RANNODECONFIGURATIONUPDATEEnable0    						FAP.SCMgmt.Config.1.XnNG-RANNODECONFIGURATIONUPDATEEnable    						0
Modify_Attribute_FAP_SCMgmt_Config_1_XnNG-RANNODECONFIGURATIONUPDATEEnable1    						FAP.SCMgmt.Config.1.XnNG-RANNODECONFIGURATIONUPDATEEnable							1
Modify_Attribute_FAP_SCMgmt_Config_1_XnNG-RANNODECONFIGURATIONUPDATEEnable2    						FAP.SCMgmt.Config.1.XnNG-RANNODECONFIGURATIONUPDATEEnable    						2
Modify_Attribute_FAP_SCMgmt_Config_1_XnNG-RANNODECONFIGURATIONUPDATEFAILUREEnable0    				FAP.SCMgmt.Config.1.XnNG-RANNODECONFIGURATIONUPDATEFAILUREEnable    				0
Modify_Attribute_FAP_SCMgmt_Config_1_XnNG-RANNODECONFIGURATIONUPDATEFAILUREEnable1    				FAP.SCMgmt.Config.1.XnNG-RANNODECONFIGURATIONUPDATEFAILUREEnable					1
Modify_Attribute_FAP_SCMgmt_Config_1_XnNG-RANNODECONFIGURATIONUPDATEFAILUREEnable2    				FAP.SCMgmt.Config.1.XnNG-RANNODECONFIGURATIONUPDATEFAILUREEnable    				2
Modify_Attribute_FAP_SCMgmt_Config_1_XnNOTIFICATIONCONTROLINDICATIONEnable0    						FAP.SCMgmt.Config.1.XnNOTIFICATIONCONTROLINDICATIONEnable    						0
Modify_Attribute_FAP_SCMgmt_Config_1_XnNOTIFICATIONCONTROLINDICATIONEnable1    						FAP.SCMgmt.Config.1.XnNOTIFICATIONCONTROLINDICATIONEnable							1
Modify_Attribute_FAP_SCMgmt_Config_1_XnNOTIFICATIONCONTROLINDICATIONEnable2    						FAP.SCMgmt.Config.1.XnNOTIFICATIONCONTROLINDICATIONEnable    						2
Modify_Attribute_FAP_SCMgmt_Config_1_XnRANPAGINGEnable0    											FAP.SCMgmt.Config.1.XnRANPAGINGEnable    											0
Modify_Attribute_FAP_SCMgmt_Config_1_XnRANPAGINGEnable1    											FAP.SCMgmt.Config.1.XnRANPAGINGEnable												1
Modify_Attribute_FAP_SCMgmt_Config_1_XnRANPAGINGEnable2    											FAP.SCMgmt.Config.1.XnRANPAGINGEnable    											2
Modify_Attribute_FAP_SCMgmt_Config_1_XnRESETREQUESTEnable0    										FAP.SCMgmt.Config.1.XnRESETREQUESTEnable    										0
Modify_Attribute_FAP_SCMgmt_Config_1_XnRESETREQUESTEnable1    										FAP.SCMgmt.Config.1.XnRESETREQUESTEnable											1
Modify_Attribute_FAP_SCMgmt_Config_1_XnRESETREQUESTEnable2    										FAP.SCMgmt.Config.1.XnRESETREQUESTEnable    										2
Modify_Attribute_FAP_SCMgmt_Config_1_XnRESETRESPONSEEnable0    										FAP.SCMgmt.Config.1.XnRESETRESPONSEEnable    										0
Modify_Attribute_FAP_SCMgmt_Config_1_XnRESETRESPONSEEnable1    										FAP.SCMgmt.Config.1.XnRESETRESPONSEEnable											1
Modify_Attribute_FAP_SCMgmt_Config_1_XnRESETRESPONSEEnable2    										FAP.SCMgmt.Config.1.XnRESETRESPONSEEnable    										2
Modify_Attribute_FAP_SCMgmt_Config_1_XnRETRIEVEUECONTEXTFAILUREEnable0    							FAP.SCMgmt.Config.1.XnRETRIEVEUECONTEXTFAILUREEnable    							0
Modify_Attribute_FAP_SCMgmt_Config_1_XnRETRIEVEUECONTEXTFAILUREEnable1    							FAP.SCMgmt.Config.1.XnRETRIEVEUECONTEXTFAILUREEnable								1
Modify_Attribute_FAP_SCMgmt_Config_1_XnRETRIEVEUECONTEXTFAILUREEnable2    							FAP.SCMgmt.Config.1.XnRETRIEVEUECONTEXTFAILUREEnable    							2
Modify_Attribute_FAP_SCMgmt_Config_1_XnRETRIEVEUECONTEXTREQUESTEnable0   							FAP.SCMgmt.Config.1.XnRETRIEVEUECONTEXTREQUESTEnable    							0
Modify_Attribute_FAP_SCMgmt_Config_1_XnRETRIEVEUECONTEXTREQUESTEnable1   							FAP.SCMgmt.Config.1.XnRETRIEVEUECONTEXTREQUESTEnable								1
Modify_Attribute_FAP_SCMgmt_Config_1_XnRETRIEVEUECONTEXTREQUESTEnable2   							FAP.SCMgmt.Config.1.XnRETRIEVEUECONTEXTREQUESTEnable    							2
Modify_Attribute_FAP_SCMgmt_Config_1_XnRETRIEVEUECONTEXTRESPONSEEnable0    							FAP.SCMgmt.Config.1.XnRETRIEVEUECONTEXTRESPONSEEnable    							0
Modify_Attribute_FAP_SCMgmt_Config_1_XnRETRIEVEUECONTEXTRESPONSEEnable1    							FAP.SCMgmt.Config.1.XnRETRIEVEUECONTEXTRESPONSEEnable								1
Modify_Attribute_FAP_SCMgmt_Config_1_XnRETRIEVEUECONTEXTRESPONSEEnable2    							FAP.SCMgmt.Config.1.XnRETRIEVEUECONTEXTRESPONSEEnable    							2
Modify_Attribute_FAP_SCMgmt_Config_1_XnRRCTRANSFEREnable0    										FAP.SCMgmt.Config.1.XnRRCTRANSFEREnable    											0
Modify_Attribute_FAP_SCMgmt_Config_1_XnRRCTRANSFEREnable1    										FAP.SCMgmt.Config.1.XnRRCTRANSFEREnable												1
Modify_Attribute_FAP_SCMgmt_Config_1_XnRRCTRANSFEREnable2    										FAP.SCMgmt.Config.1.XnRRCTRANSFEREnable    											2
Modify_Attribute_FAP_SCMgmt_Config_1_XnSENBRECONFIGURATIONCOMPLETEEnable0    						FAP.SCMgmt.Config.1.XnSENBRECONFIGURATIONCOMPLETEEnable    							0
Modify_Attribute_FAP_SCMgmt_Config_1_XnSENBRECONFIGURATIONCOMPLETEEnable1    						FAP.SCMgmt.Config.1.XnSENBRECONFIGURATIONCOMPLETEEnable								1
Modify_Attribute_FAP_SCMgmt_Config_1_XnSENBRECONFIGURATIONCOMPLETEEnable2    						FAP.SCMgmt.Config.1.XnSENBRECONFIGURATIONCOMPLETEEnable    							2
Modify_Attribute_FAP_SCMgmt_Config_1_XnS-NODEADDITIONREQUESTACKNOWLEDGEEnable0   					FAP.SCMgmt.Config.1.XnS-NODEADDITIONREQUESTACKNOWLEDGEEnable    					0
Modify_Attribute_FAP_SCMgmt_Config_1_XnS-NODEADDITIONREQUESTACKNOWLEDGEEnable1   					FAP.SCMgmt.Config.1.XnS-NODEADDITIONREQUESTACKNOWLEDGEEnable						1
Modify_Attribute_FAP_SCMgmt_Config_1_XnS-NODEADDITIONREQUESTACKNOWLEDGEEnable2   					FAP.SCMgmt.Config.1.XnS-NODEADDITIONREQUESTACKNOWLEDGEEnable    					2
Modify_Attribute_FAP_SCMgmt_Config_1_XnS-NODEADDITIONREQUESTEnable0    								FAP.SCMgmt.Config.1.XnS-NODEADDITIONREQUESTEnable    								0
Modify_Attribute_FAP_SCMgmt_Config_1_XnS-NODEADDITIONREQUESTEnable1    								FAP.SCMgmt.Config.1.XnS-NODEADDITIONREQUESTEnable									1
Modify_Attribute_FAP_SCMgmt_Config_1_XnS-NODEADDITIONREQUESTEnable2    								FAP.SCMgmt.Config.1.XnS-NODEADDITIONREQUESTEnable    								2
Modify_Attribute_FAP_SCMgmt_Config_1_XnS-NODEADDITIONREQUESTREJECTEnable0    						FAP.SCMgmt.Config.1.XnS-NODEADDITIONREQUESTREJECTEnable    							0
Modify_Attribute_FAP_SCMgmt_Config_1_XnS-NODEADDITIONREQUESTREJECTEnable1    						FAP.SCMgmt.Config.1.XnS-NODEADDITIONREQUESTREJECTEnable								1
Modify_Attribute_FAP_SCMgmt_Config_1_XnS-NODEADDITIONREQUESTREJECTEnable2    						FAP.SCMgmt.Config.1.XnS-NODEADDITIONREQUESTREJECTEnable    							2
Modify_Attribute_FAP_SCMgmt_Config_1_XnS-NODECHANGECONFIRMEnable0    								FAP.SCMgmt.Config.1.XnS-NODECHANGECONFIRMEnable    									0
Modify_Attribute_FAP_SCMgmt_Config_1_XnS-NODECHANGECONFIRMEnable1    								FAP.SCMgmt.Config.1.XnS-NODECHANGECONFIRMEnable										1
Modify_Attribute_FAP_SCMgmt_Config_1_XnS-NODECHANGECONFIRMEnable2    								FAP.SCMgmt.Config.1.XnS-NODECHANGECONFIRMEnable    									2
Modify_Attribute_FAP_SCMgmt_Config_1_XnS-NODECHANGEREFUSEEnable0    								FAP.SCMgmt.Config.1.XnS-NODECHANGEREFUSEEnable    									0
Modify_Attribute_FAP_SCMgmt_Config_1_XnS-NODECHANGEREFUSEEnable1    								FAP.SCMgmt.Config.1.XnS-NODECHANGEREFUSEEnable										1
Modify_Attribute_FAP_SCMgmt_Config_1_XnS-NODECHANGEREFUSEEnable2    								FAP.SCMgmt.Config.1.XnS-NODECHANGEREFUSEEnable    									2
Modify_Attribute_FAP_SCMgmt_Config_1_XnS-NODECHANGEREQUIREDEnable0    								FAP.SCMgmt.Config.1.XnS-NODECHANGEREQUIREDEnable    								0
Modify_Attribute_FAP_SCMgmt_Config_1_XnS-NODECHANGEREQUIREDEnable1    								FAP.SCMgmt.Config.1.XnS-NODECHANGEREQUIREDEnable									1
Modify_Attribute_FAP_SCMgmt_Config_1_XnS-NODECHANGEREQUIREDEnable2    								FAP.SCMgmt.Config.1.XnS-NODECHANGEREQUIREDEnable    								2
Modify_Attribute_FAP_SCMgmt_Config_1_XnS-NODECOUNTERCHECKREQUESTEnable0    							FAP.SCMgmt.Config.1.XnS-NODECOUNTERCHECKREQUESTEnable    							0
Modify_Attribute_FAP_SCMgmt_Config_1_XnS-NODECOUNTERCHECKREQUESTEnable1    							FAP.SCMgmt.Config.1.XnS-NODECOUNTERCHECKREQUESTEnable								1
Modify_Attribute_FAP_SCMgmt_Config_1_XnS-NODECOUNTERCHECKREQUESTEnable2    							FAP.SCMgmt.Config.1.XnS-NODECOUNTERCHECKREQUESTEnable    							2
Modify_Attribute_FAP_SCMgmt_Config_1_XnS-NODEMODIFICATIONCONFIRMEnable0    							FAP.SCMgmt.Config.1.XnS-NODEMODIFICATIONCONFIRMEnable    							0
Modify_Attribute_FAP_SCMgmt_Config_1_XnS-NODEMODIFICATIONCONFIRMEnable1    							FAP.SCMgmt.Config.1.XnS-NODEMODIFICATIONCONFIRMEnable								1
Modify_Attribute_FAP_SCMgmt_Config_1_XnS-NODEMODIFICATIONCONFIRMEnable2    							FAP.SCMgmt.Config.1.XnS-NODEMODIFICATIONCONFIRMEnable    							2
Modify_Attribute_FAP_SCMgmt_Config_1_XnS-NODEMODIFICATIONREFUSEEnable0    							FAP.SCMgmt.Config.1.XnS-NODEMODIFICATIONREFUSEEnable    							0
Modify_Attribute_FAP_SCMgmt_Config_1_XnS-NODEMODIFICATIONREFUSEEnable1    							FAP.SCMgmt.Config.1.XnS-NODEMODIFICATIONREFUSEEnable								1
Modify_Attribute_FAP_SCMgmt_Config_1_XnS-NODEMODIFICATIONREFUSEEnable2    							FAP.SCMgmt.Config.1.XnS-NODEMODIFICATIONREFUSEEnable    							2
Modify_Attribute_FAP_SCMgmt_Config_1_XnS-NODEMODIFICATIONREQUESTACKNOWLEDGEEnable0    				FAP.SCMgmt.Config.1.XnS-NODEMODIFICATIONREQUESTACKNOWLEDGEEnable    				0
Modify_Attribute_FAP_SCMgmt_Config_1_XnS-NODEMODIFICATIONREQUESTACKNOWLEDGEEnable1    				FAP.SCMgmt.Config.1.XnS-NODEMODIFICATIONREQUESTACKNOWLEDGEEnable					1
Modify_Attribute_FAP_SCMgmt_Config_1_XnS-NODEMODIFICATIONREQUESTACKNOWLEDGEEnable2    				FAP.SCMgmt.Config.1.XnS-NODEMODIFICATIONREQUESTACKNOWLEDGEEnable    				2
Modify_Attribute_FAP_SCMgmt_Config_1_XnS-NODEMODIFICATIONREQUESTEnable0    							FAP.SCMgmt.Config.1.XnS-NODEMODIFICATIONREQUESTEnable    							0
Modify_Attribute_FAP_SCMgmt_Config_1_XnS-NODEMODIFICATIONREQUESTEnable1    							FAP.SCMgmt.Config.1.XnS-NODEMODIFICATIONREQUESTEnable								1
Modify_Attribute_FAP_SCMgmt_Config_1_XnS-NODEMODIFICATIONREQUESTEnable2    							FAP.SCMgmt.Config.1.XnS-NODEMODIFICATIONREQUESTEnable    							2
Modify_Attribute_FAP_SCMgmt_Config_1_XnS-NODEMODIFICATIONREQUESTREJECTEnable0    					FAP.SCMgmt.Config.1.XnS-NODEMODIFICATIONREQUESTREJECTEnable    						0
Modify_Attribute_FAP_SCMgmt_Config_1_XnS-NODEMODIFICATIONREQUESTREJECTEnable1    					FAP.SCMgmt.Config.1.XnS-NODEMODIFICATIONREQUESTREJECTEnable							1
Modify_Attribute_FAP_SCMgmt_Config_1_XnS-NODEMODIFICATIONREQUESTREJECTEnable2    					FAP.SCMgmt.Config.1.XnS-NODEMODIFICATIONREQUESTREJECTEnable    						2
Modify_Attribute_FAP_SCMgmt_Config_1_XnS-NODEMODIFICATIONREQUIREDEnable0    						FAP.SCMgmt.Config.1.XnS-NODEMODIFICATIONREQUIREDEnable    							0
Modify_Attribute_FAP_SCMgmt_Config_1_XnS-NODEMODIFICATIONREQUIREDEnable1    						FAP.SCMgmt.Config.1.XnS-NODEMODIFICATIONREQUIREDEnable								1
Modify_Attribute_FAP_SCMgmt_Config_1_XnS-NODEMODIFICATIONREQUIREDEnable2    						FAP.SCMgmt.Config.1.XnS-NODEMODIFICATIONREQUIREDEnable    							2
Modify_Attribute_FAP_SCMgmt_Config_1_XnS-NODERELEASECONFIRMEnable0 									FAP.SCMgmt.Config.1.XnS-NODERELEASECONFIRMEnable    								0
Modify_Attribute_FAP_SCMgmt_Config_1_XnS-NODERELEASECONFIRMEnable1 									FAP.SCMgmt.Config.1.XnS-NODERELEASECONFIRMEnable									1
Modify_Attribute_FAP_SCMgmt_Config_1_XnS-NODERELEASECONFIRMEnable2 									FAP.SCMgmt.Config.1.XnS-NODERELEASECONFIRMEnable    								2
Modify_Attribute_FAP_SCMgmt_Config_1_XnS-NODERELEASEREJECTEnable0  									FAP.SCMgmt.Config.1.XnS-NODERELEASEREJECTEnable    									0
Modify_Attribute_FAP_SCMgmt_Config_1_XnS-NODERELEASEREJECTEnable1  									FAP.SCMgmt.Config.1.XnS-NODERELEASEREJECTEnable										1
Modify_Attribute_FAP_SCMgmt_Config_1_XnS-NODERELEASEREJECTEnable2  									FAP.SCMgmt.Config.1.XnS-NODERELEASEREJECTEnable    									2
Modify_Attribute_FAP_SCMgmt_Config_1_XnS-NODERELEASEREQUESTACKNOWLEDGEEnable0    					FAP.SCMgmt.Config.1.XnS-NODERELEASEREQUESTACKNOWLEDGEEnable    						0
Modify_Attribute_FAP_SCMgmt_Config_1_XnS-NODERELEASEREQUESTACKNOWLEDGEEnable1    					FAP.SCMgmt.Config.1.XnS-NODERELEASEREQUESTACKNOWLEDGEEnable							1
Modify_Attribute_FAP_SCMgmt_Config_1_XnS-NODERELEASEREQUESTACKNOWLEDGEEnable2    					FAP.SCMgmt.Config.1.XnS-NODERELEASEREQUESTACKNOWLEDGEEnable    						2
Modify_Attribute_FAP_SCMgmt_Config_1_XnS-NODERELEASEREQUESTEnable0    								FAP.SCMgmt.Config.1.XnS-NODERELEASEREQUESTEnable    								0
Modify_Attribute_FAP_SCMgmt_Config_1_XnS-NODERELEASEREQUESTEnable1    								FAP.SCMgmt.Config.1.XnS-NODERELEASEREQUESTEnable									1
Modify_Attribute_FAP_SCMgmt_Config_1_XnS-NODERELEASEREQUESTEnable2    								FAP.SCMgmt.Config.1.XnS-NODERELEASEREQUESTEnable    								2
Modify_Attribute_FAP_SCMgmt_Config_1_XnS-NODERELEASEREQUIREDEnable0    								FAP.SCMgmt.Config.1.XnS-NODERELEASEREQUIREDEnable    								0
Modify_Attribute_FAP_SCMgmt_Config_1_XnS-NODERELEASEREQUIREDEnable1    								FAP.SCMgmt.Config.1.XnS-NODERELEASEREQUIREDEnable									1
Modify_Attribute_FAP_SCMgmt_Config_1_XnS-NODERELEASEREQUIREDEnable2    								FAP.SCMgmt.Config.1.XnS-NODERELEASEREQUIREDEnable    								2
Modify_Attribute_FAP_SCMgmt_Config_1_XnSNSTATUSTRANSFEREnable0    									FAP.SCMgmt.Config.1.XnSNSTATUSTRANSFEREnable    									0
Modify_Attribute_FAP_SCMgmt_Config_1_XnSNSTATUSTRANSFEREnable1    									FAP.SCMgmt.Config.1.XnSNSTATUSTRANSFEREnable										1
Modify_Attribute_FAP_SCMgmt_Config_1_XnSNSTATUSTRANSFEREnable2    									FAP.SCMgmt.Config.1.XnSNSTATUSTRANSFEREnable    									2
Modify_Attribute_FAP_SCMgmt_Config_1_XnUADDRESSINDICATIONEnable0 									FAP.SCMgmt.Config.1.XnUADDRESSINDICATIONEnable    									0
Modify_Attribute_FAP_SCMgmt_Config_1_XnUADDRESSINDICATIONEnable1 									FAP.SCMgmt.Config.1.XnUADDRESSINDICATIONEnable										1
Modify_Attribute_FAP_SCMgmt_Config_1_XnUADDRESSINDICATIONEnable2 									FAP.SCMgmt.Config.1.XnUADDRESSINDICATIONEnable    									2
Modify_Attribute_FAP_SCMgmt_Config_1_XnUEContextReleaseEnable0   									FAP.SCMgmt.Config.1.XnUEContextReleaseEnable    									0
Modify_Attribute_FAP_SCMgmt_Config_1_XnUEContextReleaseEnable1   									FAP.SCMgmt.Config.1.XnUEContextReleaseEnable										1
Modify_Attribute_FAP_SCMgmt_Config_1_XnUEContextReleaseEnable2   									FAP.SCMgmt.Config.1.XnUEContextReleaseEnable    									2
Modify_Attribute_FAP_SCMgmt_Config_1_XnXNREMOVALFAILUREEnable0   									FAP.SCMgmt.Config.1.XnXNREMOVALFAILUREEnable    									0
Modify_Attribute_FAP_SCMgmt_Config_1_XnXNREMOVALFAILUREEnable1   									FAP.SCMgmt.Config.1.XnXNREMOVALFAILUREEnable										1
Modify_Attribute_FAP_SCMgmt_Config_1_XnXNREMOVALFAILUREEnable2   									FAP.SCMgmt.Config.1.XnXNREMOVALFAILUREEnable    									2
Modify_Attribute_FAP_SCMgmt_Config_1_XnXNREMOVALREQUESTEnable0   									FAP.SCMgmt.Config.1.XnXNREMOVALREQUESTEnable    									0
Modify_Attribute_FAP_SCMgmt_Config_1_XnXNREMOVALREQUESTEnable1   									FAP.SCMgmt.Config.1.XnXNREMOVALREQUESTEnable										1
Modify_Attribute_FAP_SCMgmt_Config_1_XnXNREMOVALREQUESTEnable2   									FAP.SCMgmt.Config.1.XnXNREMOVALREQUESTEnable    									2
Modify_Attribute_FAP_SCMgmt_Config_1_XnXNREMOVALRESPONSEEnable0  									FAP.SCMgmt.Config.1.XnXNREMOVALRESPONSEEnable    									0
Modify_Attribute_FAP_SCMgmt_Config_1_XnXNREMOVALRESPONSEEnable1  									FAP.SCMgmt.Config.1.XnXNREMOVALRESPONSEEnable										1
Modify_Attribute_FAP_SCMgmt_Config_1_XnXNREMOVALRESPONSEEnable2  									FAP.SCMgmt.Config.1.XnXNREMOVALRESPONSEEnable    									2
Modify_Attribute_FAP_SCMgmt_Config_1_XnXNSETUPFAILUREEnable0    									FAP.SCMgmt.Config.1.XnXNSETUPFAILUREEnable    										0
Modify_Attribute_FAP_SCMgmt_Config_1_XnXNSETUPFAILUREEnable1    									FAP.SCMgmt.Config.1.XnXNSETUPFAILUREEnable											1
Modify_Attribute_FAP_SCMgmt_Config_1_XnXNSETUPFAILUREEnable2    									FAP.SCMgmt.Config.1.XnXNSETUPFAILUREEnable    										2
Modify_Attribute_FAP_SCMgmt_Config_1_XnXNSETUPREQUESTEnable0    									FAP.SCMgmt.Config.1.XnXNSETUPREQUESTEnable    										0
Modify_Attribute_FAP_SCMgmt_Config_1_XnXNSETUPREQUESTEnable1    									FAP.SCMgmt.Config.1.XnXNSETUPREQUESTEnable											1
Modify_Attribute_FAP_SCMgmt_Config_1_XnXNSETUPREQUESTEnable2    									FAP.SCMgmt.Config.1.XnXNSETUPREQUESTEnable    										2
Modify_Attribute_FAP_SCMgmt_Config_1_XnXNSETUPRESPONSEEnable0    									FAP.SCMgmt.Config.1.XnXNSETUPRESPONSEEnable    										0
Modify_Attribute_FAP_SCMgmt_Config_1_XnXNSETUPRESPONSEEnable1    									FAP.SCMgmt.Config.1.XnXNSETUPRESPONSEEnable											1
Modify_Attribute_FAP_SCMgmt_Config_1_XnXNSETUPRESPONSEEnable2    									FAP.SCMgmt.Config.1.XnXNSETUPRESPONSEEnable											2