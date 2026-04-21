*** Settings ***
Documentation
...  Case name: Set attribute -> Device_Info
...  Author: wuzh1@certusnet.com.cn
...  *How To execute test case:*
...  - cd d:/5g_bj
...  debug the logical OK or Not
...  robot -t test_tl_info --dryrun --variable CONFIGURATION:testsuite.config.bj_137 -b log -d d:/results testsuite/Beijing/OMC
...  Run the case command:
...  robot -t test_tl_info --variable CONFIGURATION:testsuite.config.bj_137 -b log -L TRACE -d d:/results testsuite/Beijing/OMC
...  robot -t test_tl_info -L TRACE --variable CONFIGURATION:testsuite.config.bj_137 -d d:/results testsuite/Beijing/OMC
...  robot -t Modify_Attribute_FAP_MRMgmt_Config_1_MRNCGIList0 -L TRACE --variable CONFIGURATION:testsuite.config.bj_137 -d d:/results testsuite/Beijing/OMC/modify_attr
...  robot -t Modify_Attribute_MU_DnPrefix_0_accesslist  --variable CONFIGURATION:testsuite.config.bj_10 -d d:/results testsuite/Beijing/OMC/modify_attr/Device_Info_Cases.robot



Resource          ./case_keyword.robot

Force Tags          BJ    OMC    Device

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

## Device_Info
#Mo fuction of attribute mofitication   Device.FaultMgmt.SupportedAlarm
## Notice:
#This is Device_Info casese
Modify_Attribute_MU_DnPrefix_0_accesslist									DeviceInfo.MU.1.DnPrefix							0			test
Modify_Attribute_MU_DnPrefix_1_accesslist									DeviceInfo.MU.1.DnPrefix							1			auto
Modify_Attribute_MU_DnPrefix_2_accesslist									DeviceInfo.MU.1.DnPrefix   							2			autotest
Modify_Attribute_MU_Reboot_0_accesslist										DeviceInfo.MU.1.Reboot								0			test
Modify_Attribute_MU_Reboot_1_accesslist										DeviceInfo.MU.1.Reboot								1			auto
Modify_Attribute_MU_Reboot_2_accesslist										DeviceInfo.MU.1.Reboot  							2			autotest
Modify_Attribute_MU_UserLabel_0_accesslist									DeviceInfo.MU.1.UserLabel							0			test
Modify_Attribute_MU_UserLabel_1_accesslist									DeviceInfo.MU.1.UserLabel							1			auto
Modify_Attribute_MU_UserLabel_2_accesslist									DeviceInfo.MU.1.UserLabel   						2			autotest
Modify_Attribute_MU_1_Slot_1_Reboot_0_accesslist							DeviceInfo.MU.1.Slot.1.Reboot						0			test
Modify_Attribute_MU_1_Slot_1_Reboot_1_accesslist							DeviceInfo.MU.1.Slot.1.Reboot						1			auto
Modify_Attribute_MU_1_Slot_1_Reboot_2_accesslist							DeviceInfo.MU.1.Slot.1.Reboot   					2			autotest
Modify_Attribute_MU_1_Slot_1_EU_1_UserLabel_0_accesslist					DeviceInfo.MU.1.Slot.1.EU.1.UserLabel				0			test
Modify_Attribute_MU_1_Slot_1_EU_1_UserLabel_1_accesslist					DeviceInfo.MU.1.Slot.1.EU.1.UserLabel 				1			auto
Modify_Attribute_MU_1_Slot_1_EU_1_UserLabel_2_accesslist					DeviceInfo.MU.1.Slot.1.EU.1.UserLabel   			2			autotest
Modify_Attribute_MU_1_Slot_1_EU_1_Reboot_0_accesslist						DeviceInfo.MU.1.Slot.1.EU.1.Reboot					0			test
Modify_Attribute_MU_1_Slot_1_EU_1_Reboot_1_accesslist						DeviceInfo.MU.1.Slot.1.EU.1.Reboot					1			auto
Modify_Attribute_MU_1_Slot_1_EU_1_Reboot_2_accesslist						DeviceInfo.MU.1.Slot.1.EU.1.Reboot  				2			autotest
Modify_Attribute_MU_1_Slot_1_EU_1_RU_1_FrequencyBand_0_accesslist			DeviceInfo.MU.1.Slot.1.EU.1.RU.1.FrequencyBand		0			test
Modify_Attribute_MU_1_Slot_1_EU_1_RU_1_FrequencyBand_1_accesslist			DeviceInfo.MU.1.Slot.1.EU.1.RU.1.FrequencyBand 		1			auto
Modify_Attribute_MU_1_Slot_1_EU_1_RU_1_FrequencyBand_2_accesslist			DeviceInfo.MU.1.Slot.1.EU.1.RU.1.FrequencyBand 		2			autotest
Modify_Attribute_MU_1_Slot_1_EU_1_RU_1_MaxTxPower_0_accesslist				DeviceInfo.MU.1.Slot.1.EU.1.RU.1.MaxTxPower    		0			test
Modify_Attribute_MU_1_Slot_1_EU_1_RU_1_MaxTxPower_1_accesslist				DeviceInfo.MU.1.Slot.1.EU.1.RU.1.MaxTxPower    		1			auto
Modify_Attribute_MU_1_Slot_1_EU_1_RU_1_MaxTxPower_2_accesslist				DeviceInfo.MU.1.Slot.1.EU.1.RU.1.MaxTxPower    		2			autotest
Modify_Attribute_MU_1_Slot_1_EU_1_RU_1_RFTxStatus_0_accesslist				DeviceInfo.MU.1.Slot.1.EU.1.RU.1.RFTxStatus    		0			test
Modify_Attribute_MU_1_Slot_1_EU_1_RU_1_RFTxStatus_1_accesslist				DeviceInfo.MU.1.Slot.1.EU.1.RU.1.RFTxStatus			1			auto
Modify_Attribute_MU_1_Slot_1_EU_1_RU_1_RFTxStatus_2_accesslist				DeviceInfo.MU.1.Slot.1.EU.1.RU.1.RFTxStatus			2			autotest
Modify_Attribute_MU_1_Slot_1_EU_1_RU_1_Reboot_0_accesslist					DeviceInfo.MU.1.Slot.1.EU.1.RU.1.Reboot				0			test
Modify_Attribute_MU_1_Slot_1_EU_1_RU_1_Reboot_1_accesslist					DeviceInfo.MU.1.Slot.1.EU.1.RU.1.Reboot				1			auto
Modify_Attribute_MU_1_Slot_1_EU_1_RU_1_Reboot_2_accesslist					DeviceInfo.MU.1.Slot.1.EU.1.RU.1.Reboot				2			autotest
Modify_Attribute_MU_1_Slot_1_EU_1_RU_1_UserLabel_0_accesslist				DeviceInfo.MU.1.Slot.1.EU.1.RU.1.UserLabel			0			test
Modify_Attribute_MU_1_Slot_1_EU_1_RU_1_UserLabel_1_accesslist				DeviceInfo.MU.1.Slot.1.EU.1.RU.1.UserLabel			1			auto
Modify_Attribute_MU_1_Slot_1_EU_1_RU_1_UserLabel_2_accesslist				DeviceInfo.MU.1.Slot.1.EU.1.RU.1.UserLabel			2			autotest

#This case is defaut acceslist value omc,admin
Modify_Attribute_MU_DnPrefix_0                        			DeviceInfo.MU.1.DnPrefix							0
Modify_Attribute_MU_DnPrefix_1                        			DeviceInfo.MU.1.DnPrefix							1
Modify_Attribute_MU_DnPrefix_2                        			DeviceInfo.MU.1.DnPrefix   							2
Modify_Attribute_MU_Reboot_0                          			DeviceInfo.MU.1.Reboot								0
Modify_Attribute_MU_Reboot_1                          			DeviceInfo.MU.1.Reboot								1
Modify_Attribute_MU_Reboot_2                          			DeviceInfo.MU.1.Reboot  							2
Modify_Attribute_MU_UserLabel_0                       			DeviceInfo.MU.1.UserLabel							0
Modify_Attribute_MU_UserLabel_1                       			DeviceInfo.MU.1.UserLabel							1
Modify_Attribute_MU_UserLabel_2                       			DeviceInfo.MU.1.UserLabel   						2
Modify_Attribute_MU_1_Slot_1_Reboot_0                 			DeviceInfo.MU.1.Slot.1.Reboot						0
Modify_Attribute_MU_1_Slot_1_Reboot_1                 			DeviceInfo.MU.1.Slot.1.Reboot						1
Modify_Attribute_MU_1_Slot_1_Reboot_2                 			DeviceInfo.MU.1.Slot.1.Reboot   					2
Modify_Attribute_MU_1_Slot_1_EU_1_UserLabel_0         			DeviceInfo.MU.1.Slot.1.EU.1.UserLabel				0
Modify_Attribute_MU_1_Slot_1_EU_1_UserLabel_1         			DeviceInfo.MU.1.Slot.1.EU.1.UserLabel 				1
Modify_Attribute_MU_1_Slot_1_EU_1_UserLabel_2         			DeviceInfo.MU.1.Slot.1.EU.1.UserLabel   			2
Modify_Attribute_MU_1_Slot_1_EU_1_Reboot_0            			DeviceInfo.MU.1.Slot.1.EU.1.Reboot					0
Modify_Attribute_MU_1_Slot_1_EU_1_Reboot_1            			DeviceInfo.MU.1.Slot.1.EU.1.Reboot					1
Modify_Attribute_MU_1_Slot_1_EU_1_Reboot_2            			DeviceInfo.MU.1.Slot.1.EU.1.Reboot  				2
Modify_Attribute_MU_1_Slot_1_EU_1_RU_1_FrequencyBand_0			DeviceInfo.MU.1.Slot.1.EU.1.RU.1.FrequencyBand		0
Modify_Attribute_MU_1_Slot_1_EU_1_RU_1_FrequencyBand_1			DeviceInfo.MU.1.Slot.1.EU.1.RU.1.FrequencyBand 		1
Modify_Attribute_MU_1_Slot_1_EU_1_RU_1_FrequencyBand_2			DeviceInfo.MU.1.Slot.1.EU.1.RU.1.FrequencyBand 		2
Modify_Attribute_MU_1_Slot_1_EU_1_RU_1_MaxTxPower_0   			DeviceInfo.MU.1.Slot.1.EU.1.RU.1.MaxTxPower    		0
Modify_Attribute_MU_1_Slot_1_EU_1_RU_1_MaxTxPower_1   			DeviceInfo.MU.1.Slot.1.EU.1.RU.1.MaxTxPower    		1
Modify_Attribute_MU_1_Slot_1_EU_1_RU_1_MaxTxPower_2   			DeviceInfo.MU.1.Slot.1.EU.1.RU.1.MaxTxPower    		2
Modify_Attribute_MU_1_Slot_1_EU_1_RU_1_RFTxStatus_0   			DeviceInfo.MU.1.Slot.1.EU.1.RU.1.RFTxStatus    		0
Modify_Attribute_MU_1_Slot_1_EU_1_RU_1_RFTxStatus_1   			DeviceInfo.MU.1.Slot.1.EU.1.RU.1.RFTxStatus			1
Modify_Attribute_MU_1_Slot_1_EU_1_RU_1_RFTxStatus_2   			DeviceInfo.MU.1.Slot.1.EU.1.RU.1.RFTxStatus			2
Modify_Attribute_MU_1_Slot_1_EU_1_RU_1_Reboot_0       			DeviceInfo.MU.1.Slot.1.EU.1.RU.1.Reboot				0
Modify_Attribute_MU_1_Slot_1_EU_1_RU_1_Reboot_1       			DeviceInfo.MU.1.Slot.1.EU.1.RU.1.Reboot				1
Modify_Attribute_MU_1_Slot_1_EU_1_RU_1_Reboot_2       			DeviceInfo.MU.1.Slot.1.EU.1.RU.1.Reboot				2
Modify_Attribute_MU_1_Slot_1_EU_1_RU_1_UserLabel_0    			DeviceInfo.MU.1.Slot.1.EU.1.RU.1.UserLabel			0
Modify_Attribute_MU_1_Slot_1_EU_1_RU_1_UserLabel_1    			DeviceInfo.MU.1.Slot.1.EU.1.RU.1.UserLabel			1
Modify_Attribute_MU_1_Slot_1_EU_1_RU_1_UserLabel_2    			DeviceInfo.MU.1.Slot.1.EU.1.RU.1.UserLabel			2