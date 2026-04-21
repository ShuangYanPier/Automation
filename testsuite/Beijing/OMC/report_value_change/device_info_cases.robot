*** Settings ***
Documentation
...  Case name: Query Value -> DeviceInfo
...  Author: chuj@certusnet.com.cn
...  *How To execute test case:*
...  - cd d:/robot5g
...  debug the logical OK or Not
...  robot -t test_tl_info --dryrun --variable CONFIGURATION:testsuite.config.bj_10 -b log -d d:/results testsuite/Beijing/OMC
...  Run the case command:
...  robot -t test_tl_info --variable CONFIGURATION:testsuite.config.bj_10 -b log -L TRACE -d d:/results testsuite/Beijing/OMC
...  robot -t test_tl_info -L TRACE --variable CONFIGURATION:testsuite.config.bj_10 -d d:/results testsuite/Beijing/OMC
...  robot -i OMC -L TRACE --variable CONFIGURATION:testsuite.config.bj_10 -d d:/results testsuite/Beijing/OMC/query_value
...  robot -t Value_Change_MU_DnPrefix --variable CONFIGURATION:testsuite.config.bj_10 -d d:/results testsuite/Beijing/OMC/report_value_change/device_info_cases.robot

Resource          ./case_keyword.robot

Force Tags          BJ    OMC    DeviceInfo

Suite Setup         Run keywords     Suite Setup
...                 AND              suite_setup_add

Test Setup          Run Keywords     TestCase Setup
Test Teardown       Run keywords     TestCase Teardown
Suite Teardown      Run keywords     Suite Teardown
...                 AND              OMC Close Browser

Test Template        Value_Change


*** Variables ***
${wireshark_name}       wireshark_omc
${wireshark_filter}     "http and xml"

*** Test Cases ***
Value_Change_MU_DnPrefix                           Device.DeviceInfo.MU.1.DnPrefix
...                                                flexoran-5gnr device-manager DnPrefix
...                                                CertusNet1
...                                                CertusNet2



test_case                                         Device.Services.FAPService.1.CellConfig.1.NR.RAN.NeighborList.NRCell.1.Qoffset|Device.Services.FAPService.1.CellConfig.1.NR.RAN.NeighborList.NRCell.1.QRxLevMinOffsetCell
...                                               CU CELLCFG CELL 0 NEIGHBORCELL 0 Qoffset|CU CELLCFG CELL 0 NEIGHBORCELL 0 QRxLevMinOffsetCell
...                                               QOFFSET_DB1|8
...                                               QOFFSET_DB0|9

Value_Change_MU_1_Slot_1_EU_1_UserLabel            Device.DeviceInfo.MU.1.Slot.1.EU.1.UserLabel
...                                                flexoran-5gnr device-manager slot 0 oran-device-topology o-eu-topology 0 UserLabel
...                                                FlexEZRAN_EU1
...                                                FlexEZRAN_EU
Value_Change_MU_UserLabel                          Device.DeviceInfo.MU.1.UserLabel
...                                                flexoran-5gnr device-manager UserLabel
...                                                CertusNet1
...                                                CertusNet-userLabel
Value_Change_MU_1_Slot_1_EU_1_RU_1_MaxTxPower1     Device.DeviceInfo.MU.1.Slot.1.EU.1.RU.1.MaxTxPower
...                                                flexoran-5gnr device-manager slot 0 oran-device-topology o-eu-topology 0 o-ru-topology 0 MaxTxPower
...                                                22
...                                                23
Value_Change_MU_1_Slot_1_EU_1_RU_1_MaxTxPower2     Device.DeviceInfo.MU.1.Slot.1.EU.1.RU.1.MaxTxPower
...                                                flexoran-5gnr device-manager slot 0 oran-device-topology o-eu-topology 0 o-ru-topology 0 MaxTxPower
...                                                1
...                                                23
Value_Change_MU_1_Slot_1_EU_1_RU_1_MaxTxPower3     Device.DeviceInfo.MU.1.Slot.1.EU.1.RU.1.MaxTxPower
...                                                flexoran-5gnr device-manager slot 0 oran-device-topology o-eu-topology 0 o-ru-topology 0 MaxTxPower
...                                                4294967295
...                                                23
Value_Change_MU_1_Slot_1_EU_1_RU_1_RFTxStatus1     Device.DeviceInfo.MU.1.Slot.1.EU.1.RU.1.RFTxStatus
...                                                flexoran-5gnr device-manager slot 0 oran-device-topology o-eu-topology 0 o-ru-topology 0 RFTxStatus
...                                                false
...                                                true

