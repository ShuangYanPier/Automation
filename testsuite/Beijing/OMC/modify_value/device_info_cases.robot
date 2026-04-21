*** Settings ***
Documentation
...  Case name: test_tl_info
...  Author: chuj@certusnet.com.cn
...  *How To execute test case:*
...  - cd d:/robot5g
...  debug the logical OK or Not
...  robot -t test_tl_info --dryrun --variable CONFIGURATION:testsuite.config.bj_6_10 -b log -d d:/results testsuite/Beijing/OMC
...  Run the case command:
...  robot -t test_tl_info --variable CONFIGURATION:testsuite.config.bj_6_10 -b log -L TRACE -d d:/results testsuite/Beijing/OMC
...  robot -t test_tl_info -L TRACE --variable CONFIGURATION:testsuite.config.bj_6_10 -d d:/results testsuite/Beijing/OMC
...  robot -t Set_Value_MU_DnPrefix --variable CONFIGURATION:testsuite.config.bj_6_10 -d d:/results testsuite/Beijing/OMC/modify_value/device_info_cases.robot

Resource          ./case_keyword.robot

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
# case name  ->  omc path  ->  confd path  ->  modify value  -> confd value ->   value type  ->  replane(0:false, 1:true)
# # DeviceInfo
Set_Value_MU_DnPrefix                             DeviceInfo.MU.1.DnPrefix    flexoran-5gnr device-manager DnPrefix    CertusNet   CertusNet    string    0
# Set_Value_MU_Reboot                               DeviceInfo.MU.1.Reboot      flexoran-5gnr device-manager base-info reboot    1   0   boolean    0
Set_Value_MU_UserLabel                            DeviceInfo.MU.1.UserLabel    flexoran-5gnr device-manager UserLabel    CertusNet   CertusNet     string    0
#Set_Value_MU_1_Slot_1_Reboot                      DeviceInfo.MU.1.Slot.1.Reboot    flexoran-5gnr device-manager slot 0 reboot    1    0    boolean    0
Set_Value_MU_1_Slot_1_EU_1_UserLabel              DeviceInfo.MU.1.Slot.1.EU.1.UserLabel    flexoran-5gnr device-manager slot 0 oran-device-topology o-eu-topology 0 UserLabel    FlexEZRAN_EU    FlexEZRAN_EU    string    0
#Set_Value_MU_1_Slot_1_EU_1_Reboot                 DeviceInfo.MU.1.Slot.1.EU.1.Reboot    flexoran-5gnr device-manager slot 0 oran-device-topology o-eu-topology 0 Reboot    1    0    boolean    0
#Set_Value_MU_1_Slot_1_EU_1_RU_1_FrequencyBand     DeviceInfo.MU.1.Slot.1.EU.1.RU.1.FrequencyBand      # unknow xpath.
Set_Value_MU_1_Slot_1_EU_1_RU_1_MaxTxPower1        DeviceInfo.MU.1.Slot.1.EU.1.RU.1.MaxTxPower    flexoran-5gnr device-manager slot 0 oran-device-topology o-eu-topology 0 o-ru-topology 0 MaxTxPower    0    0    unsignedInt    0
Set_Value_MU_1_Slot_1_EU_1_RU_1_MaxTxPower2        DeviceInfo.MU.1.Slot.1.EU.1.RU.1.MaxTxPower    flexoran-5gnr device-manager slot 0 oran-device-topology o-eu-topology 0 o-ru-topology 0 MaxTxPower    20    20    unsignedInt    0
Set_Value_MU_1_Slot_1_EU_1_RU_1_MaxTxPower3        DeviceInfo.MU.1.Slot.1.EU.1.RU.1.MaxTxPower    flexoran-5gnr device-manager slot 0 oran-device-topology o-eu-topology 0 o-ru-topology 0 MaxTxPower    4294967295    4294967295    unsignedInt    0
Set_Value_MU_1_Slot_1_EU_1_RU_1_RFTxStatus1        DeviceInfo.MU.1.Slot.1.EU.1.RU.1.RFTxStatus    flexoran-5gnr device-manager slot 0 oran-device-topology o-eu-topology 0 o-ru-topology 0 RFTxStatus     0    false    boolean    0
Set_Value_MU_1_Slot_1_EU_1_RU_1_RFTxStatus2        DeviceInfo.MU.1.Slot.1.EU.1.RU.1.RFTxStatus    flexoran-5gnr device-manager slot 0 oran-device-topology o-eu-topology 0 o-ru-topology 0 RFTxStatus     1    true    boolean    0
#Set_Value_MU_1_Slot_1_EU_1_RU_1_Reboot            DeviceInfo.MU.1.Slot.1.EU.1.RU.1.Reboot    flexoran-5gnr device-manager slot 0 oran-device-topology o-eu-topology 0 o-ru-topology 0 Reboot    1    0    boolean    0
Set_Value_MU_1_Slot_1_EU_1_RU_1_UserLabel         DeviceInfo.MU.1.Slot.1.EU.1.RU.1.UserLabel    flexoran-5gnr device-manager slot 0 oran-device-topology o-eu-topology 0 o-ru-topology 0 UserLabel    RRU_UserLabel    RRU_UserLabel    string    0
Set_Value_MU_1_Slot_1_EU_1_RU_1_RFChannel_1_TxGain    DeviceInfo.MU.1.Slot.1.EU.1.RU.1.RFChannel.1.TxGain    flexoran-5gnr device-manager slot 0 oran-device-topology o-eu-topology 0 o-ru-topology 0 ru-channel-list 0 ru-tx-gain    1.1    1.1    string    0
#Set_Value_MU_1_Slot_1_EU_1_RU_1_RFChannel_2_TxGain    DeviceInfo.MU.1.Slot.1.EU.1.RU.1.RFChannel.2.TxGain    flexoran-5gnr device-manager slot 0 oran-device-topology o-eu-topology 0 o-ru-topology 0 ru-channel-list 1 ru-tx-gain    1.1    1.1    string    0



