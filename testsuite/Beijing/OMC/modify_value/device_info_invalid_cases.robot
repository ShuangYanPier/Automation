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
...  robot -i OMC -L TRACE --variable CONFIGURATION:testsuite.config.bj_10 -d d:/results testsuite/Beijing/OMC/Query_Attr

Resource          ./case_keyword.robot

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
# case name  ->  omc path  ->  confd path  ->  modify value  ->
# # DeviceInfo
Set_Value_MU_Reboot1                               DeviceInfo.MU.1.Reboot      flexoran-5gnr device-manager base-info reboot    2
Set_Value_MU_Reboot2                               DeviceInfo.MU.1.Reboot      flexoran-5gnr device-manager base-info reboot    -1
Set_Value_MU_1_Slot_1_Reboot1                      DeviceInfo.MU.1.Slot.1.Reboot    flexoran-5gnr device-manager slot 0 reboot    2
Set_Value_MU_1_Slot_1_Reboot2                      DeviceInfo.MU.1.Slot.1.Reboot    flexoran-5gnr device-manager slot 0 reboot    -1
Set_Value_MU_1_Slot_1_EU_1_Reboot1                 DeviceInfo.MU.1.Slot.1.EU.1.Reboot    flexoran-5gnr device-manager slot 0 oran-device-topology o-eu-topology 0 Reboot    2
Set_Value_MU_1_Slot_1_EU_1_Reboot2                 DeviceInfo.MU.1.Slot.1.EU.1.Reboot    flexoran-5gnr device-manager slot 0 oran-device-topology o-eu-topology 0 Reboot    -1
#Set_Value_MU_1_Slot_1_EU_1_RU_1_FrequencyBand     DeviceInfo.MU.1.Slot.1.EU.1.RU.1.FrequencyBand      # unknow xpath.
Set_Value_MU_1_Slot_1_EU_1_RU_1_MaxTxPower1        DeviceInfo.MU.1.Slot.1.EU.1.RU.1.MaxTxPower    flexoran-5gnr device-manager slot 0 oran-device-topology o-eu-topology 0 o-ru-topology 0 MaxTxPower    4294967296
Set_Value_MU_1_Slot_1_EU_1_RU_1_MaxTxPower2        DeviceInfo.MU.1.Slot.1.EU.1.RU.1.MaxTxPower    flexoran-5gnr device-manager slot 0 oran-device-topology o-eu-topology 0 o-ru-topology 0 MaxTxPower    -1
Set_Value_MU_1_Slot_1_EU_1_RU_1_RFTxStatus1        DeviceInfo.MU.1.Slot.1.EU.1.RU.1.RFTxStatus    flexoran-5gnr device-manager slot 0 oran-device-topology o-eu-topology 0 o-ru-topology 0 RFTxStatus    -1
Set_Value_MU_1_Slot_1_EU_1_RU_1_RFTxStatus2        DeviceInfo.MU.1.Slot.1.EU.1.RU.1.RFTxStatus    flexoran-5gnr device-manager slot 0 oran-device-topology o-eu-topology 0 o-ru-topology 0 RFTxStatus    2
Set_Value_MU_1_Slot_1_EU_1_RU_1_Reboot1            DeviceInfo.MU.1.Slot.1.EU.1.RU.1.Reboot    flexoran-5gnr device-manager slot 0 oran-device-topology o-eu-topology 0 o-ru-topology 0 Reboot    -1
Set_Value_MU_1_Slot_1_EU_1_RU_1_Reboot2            DeviceInfo.MU.1.Slot.1.EU.1.RU.1.Reboot    flexoran-5gnr device-manager slot 0 oran-device-topology o-eu-topology 0 o-ru-topology 0 Reboot    2


