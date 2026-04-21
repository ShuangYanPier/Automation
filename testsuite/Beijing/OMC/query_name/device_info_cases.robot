*** Settings ***
Documentation
...  Case name: Query Name -> DeviceInfo
...  Author: chuj@certusnet.com.cn
...  *How To execute test case:*
...  - cd d:/robot5g
...  debug the logical OK or Not
...  robot -t test_tl_info --dryrun --variable CONFIGURATION:testsuite.config.bj_10 -b log -d d:/results testsuite/Beijing/OMC
...  Run the case command:
...  robot -t test_tl_info --variable CONFIGURATION:testsuite.config.bj_10 -b log -L TRACE -d d:/results testsuite/Beijing/OMC
...  robot -t Query_Name_all -L TRACE --variable CONFIGURATION:testsuite.config.bj_10 -d d:/results testsuite/Beijing/OMC/query_name
...  robot -t Query_Name_DeviceInfo_3GPPSpecVersion --variable CONFIGURATION:testsuite.config.bj_10 -d d:/results testsuite/Beijing/OMC/query_name/device_info_cases.robot

Resource          ./case_keyword.robot

Force Tags          BJ    OMC    Name    DeviceInfo    nextLevelFalse

Suite Setup         Run keywords     Suite Setup
...                 AND              suite_setup_add
Test Setup          Run Keywords     TestCase Setup
Test Teardown       Run keywords     TestCase Teardown
Suite Teardown      Run keywords     Suite Teardown
...                 AND              OMC Close Browser

Test Template        OMC_Query


*** Variables ***
${wireshark_name}       wireshark_omc
${wireshark_filter}     "http and xml"

*** Test Cases ***
#OMC_Query_DeviceInfo_3GPPSpecVersion
#    Start Wireshark
#    Query Value        Device.DeviceInfo.3GPPSpecVersion
#    Stop Wireshark
# # DeviceInfo
Query_Name_all           .                     2528
Query_Name_Device        Device.    135
Query_Name_DeviceInfo    Device.DeviceInfo.    135
Query_Name_DeviceInfo_3GPPSpecVersion              Device.DeviceInfo.3GPPSpecVersion              1
Query_Name_DeviceInfo_AddEndPoint                  Device.DeviceInfo.AddEndPoint                  1
Query_Name_DeviceInfo_AdditionalHardwareVersion    Device.DeviceInfo.AdditionalHardwareVersion    1
Query_Name_DeviceInfo_DelEndPoint                  Device.DeviceInfo.DelEndPoint                  1
Query_Name_DeviceInfo_FirstUseDate                 Device.DeviceInfo.FirstUseDate                 1
Query_Name_DeviceInfo_HardwarePlatform             Device.DeviceInfo.HardwarePlatform             1
Query_Name_DeviceInfo_HardwareVersion              Device.DeviceInfo.HardwareVersion              1
Query_Name_DeviceInfo_Manufacturer                 Device.DeviceInfo.Manufacturer                 1
Query_Name_DeviceInfo_ManufacturerOUI              Device.DeviceInfo.ManufacturerOUI              1
Query_Name_DeviceInfo_ModelName                    Device.DeviceInfo.ModelName                    1
Query_Name_DeviceInfo_ProductClass                 Device.DeviceInfo.ProductClass                 1
Query_Name_DeviceInfo_ProvisioningCode             Device.DeviceInfo.ProvisioningCode             1
Query_Name_DeviceInfo_SerialNumber                 Device.DeviceInfo.SerialNumber                 1
Query_Name_DeviceInfo_SoftwareVersion              Device.DeviceInfo.SoftwareVersion              1
Query_Name_DeviceInfo_UpTime                       Device.DeviceInfo.UpTime                       1
## MU1
#Query_Name_DeviceInfo_MU                           Device.DeviceInfo.MU.1                               98
Query_Name_DeviceInfo_MU1                          Device.DeviceInfo.MU.1.                              98
Query_Name_MU_AdditionalHardwareVersion            Device.DeviceInfo.MU.1.AdditionalHardwareVersion     1
Query_Name_MU_AdditionalSoftwareVersion            Device.DeviceInfo.MU.1.AdditionalSoftwareVersion     1
Query_Name_MU_ClockSource                          Device.DeviceInfo.MU.1.ClockSource                   1
Query_Name_MU_DateOfLastService                    Device.DeviceInfo.MU.1.DateOfLastService             1
Query_Name_MU_DateOfManufacture                    Device.DeviceInfo.MU.1.DateOfManufacture             1
Query_Name_MU_DnPrefix                             Device.DeviceInfo.MU.1.DnPrefix                      1
Query_Name_MU_FirstUseDate                         Device.DeviceInfo.MU.1.FirstUseDate                  1
Query_Name_MU_HardwarePlatform                     Device.DeviceInfo.MU.1.HardwarePlatform              1
Query_Name_MU_HardwareVersion                      Device.DeviceInfo.MU.1.HardwareVersion               1
Query_Name_MU_Manufacturer                         Device.DeviceInfo.MU.1.Manufacturer                  1
Query_Name_MU_ManufacturerData                     Device.DeviceInfo.MU.1.ManufacturerData              1
Query_Name_MU_ManufacturerOUI                      Device.DeviceInfo.MU.1.ManufacturerOUI               1
Query_Name_MU_ModelName                            Device.DeviceInfo.MU.1.ModelName                     1
Query_Name_MU_ProductClass                         Device.DeviceInfo.MU.1.ProductClass                  1
Query_Name_MU_ProvisioningCode                     Device.DeviceInfo.MU.1.ProvisioningCode              1
Query_Name_MU_Reboot                               Device.DeviceInfo.MU.1.Reboot                        1
Query_Name_MU_SerialNumber                         Device.DeviceInfo.MU.1.SerialNumber                  1
Query_Name_MU_SlotsInformation                     Device.DeviceInfo.MU.1.SlotsInformation              1
Query_Name_MU_SoftwareVersion                      Device.DeviceInfo.MU.1.SoftwareVersion               1
Query_Name_MU_Status                               Device.DeviceInfo.MU.1.Status                        1
Query_Name_MU_UpTime                               Device.DeviceInfo.MU.1.UpTime                        1
Query_Name_MU_UserLabel                            Device.DeviceInfo.MU.1.UserLabel                     1
Query_Name_MU_VendorUnitFamilyType                 Device.DeviceInfo.MU.1.VendorUnitFamilyType          1
Query_Name_MU_VendorUnitTypeNumber                 Device.DeviceInfo.MU.1.VendorUnitTypeNumber          1
Query_Name_MU_SwUpgrade_FailureCause               Device.DeviceInfo.MU.1.SwUpgrade.FailureCause        1
Query_Name_MU_SwUpgrade_Stage                      Device.DeviceInfo.MU.1.SwUpgrade.Stage               1
Query_Name_MU_SwUpgrade_Status                     Device.DeviceInfo.MU.1.SwUpgrade.Status              1
## slot1
#Query_Name_MU_1_Slot                               Device.DeviceInfo.MU.1.Slot.1                          77
Query_Name_MU_1_Slot1                              Device.DeviceInfo.MU.1.Slot.1.                         67
Query_Name_MU_1_Slot_1_3GPPSpecVersion             Device.DeviceInfo.MU.1.Slot.1.3GPPSpecVersion          1
Query_Name_MU_1_Slot_1_DataModelSpecVersion        Device.DeviceInfo.MU.1.Slot.1.DataModelSpecVersion     1
Query_Name_MU_1_Slot_1_FirstUseDate                Device.DeviceInfo.MU.1.Slot.1.FirstUseDate             1
Query_Name_MU_1_Slot_1_HardwareVersion             Device.DeviceInfo.MU.1.Slot.1.HardwareVersion          1
Query_Name_MU_1_Slot_1_Manufacturer                Device.DeviceInfo.MU.1.Slot.1.Manufacturer             1
Query_Name_MU_1_Slot_1_ManufacturerOUI             Device.DeviceInfo.MU.1.Slot.1.ManufacturerOUI          1
Query_Name_MU_1_Slot_1_ModelName                   Device.DeviceInfo.MU.1.Slot.1.ModelName                1
Query_Name_MU_1_Slot_1_PackPosition                Device.DeviceInfo.MU.1.Slot.1.PackPosition             1
Query_Name_MU_1_Slot_1_ProvisioningCode            Device.DeviceInfo.MU.1.Slot.1.ProvisioningCode         1
Query_Name_MU_1_Slot_1_Reboot                      Device.DeviceInfo.MU.1.Slot.1.Reboot                   1
Query_Name_MU_1_Slot_1_SerialNumber                Device.DeviceInfo.MU.1.Slot.1.SerialNumber             1
Query_Name_MU_1_Slot_1_SlotsOccupied               Device.DeviceInfo.MU.1.Slot.1.SlotsOccupied            1
Query_Name_MU_1_Slot_1_SoftwareVersion             Device.DeviceInfo.MU.1.Slot.1.SoftwareVersion          1
Query_Name_MU_1_Slot_1_Status                      Device.DeviceInfo.MU.1.Slot.1.Status                   1
Query_Name_MU_1_Slot_1_UpTime                      Device.DeviceInfo.MU.1.Slot.1.UpTime                   1
Query_Name_MU_1_Slot_1_VendorUnitFamilyType        Device.DeviceInfo.MU.1.Slot.1.VendorUnitFamilyType     1
Query_Name_MU_1_Slot_1_SwUpgrade_FailureCause      Device.DeviceInfo.MU.1.Slot.1.SwUpgrade.FailureCause   1
Query_Name_MU_1_Slot_1_SwUpgrade_Stage             Device.DeviceInfo.MU.1.Slot.1.SwUpgrade.Stage          1
Query_Name_MU_1_Slot_1_SwUpgrade_Status            Device.DeviceInfo.MU.1.Slot.1.SwUpgrade.Status         1
## EU1
#Query_Name_MU_1_Slot_1_EU                                 Device.DeviceInfo.MU.1.Slot.1.EU.1                           45
Query_Name_MU_1_Slot_1_EU1                                Device.DeviceInfo.MU.1.Slot.1.EU.1.                          40
Query_Name_MU_1_Slot_1_EU_1_DLCRCSum                      Device.DeviceInfo.MU.1.Slot.1.EU.1.DLCRCSum                  1
Query_Name_MU_1_Slot_1_EU_1_HardwareVersion               Device.DeviceInfo.MU.1.Slot.1.EU.1.HardwareVersion           1
Query_Name_MU_1_Slot_1_EU_1_Manufacturer                  Device.DeviceInfo.MU.1.Slot.1.EU.1.Manufacturer              1
Query_Name_MU_1_Slot_1_EU_1_ManufacturerOUI               Device.DeviceInfo.MU.1.Slot.1.EU.1.ManufacturerOUI           1
Query_Name_MU_1_Slot_1_EU_1_ModelName                     Device.DeviceInfo.MU.1.Slot.1.EU.1.ModelName                 1
Query_Name_MU_1_Slot_1_EU_1_ProvisioningCode              Device.DeviceInfo.MU.1.Slot.1.EU.1.ProvisioningCode          1
Query_Name_MU_1_Slot_1_EU_1_Reboot                        Device.DeviceInfo.MU.1.Slot.1.EU.1.Reboot                    1
Query_Name_MU_1_Slot_1_EU_1_RouteIndex                    Device.DeviceInfo.MU.1.Slot.1.EU.1.RouteIndex                1
Query_Name_MU_1_Slot_1_EU_1_SerialNumber                  Device.DeviceInfo.MU.1.Slot.1.EU.1.SerialNumber              1
Query_Name_MU_1_Slot_1_EU_1_SoftwareVersion               Device.DeviceInfo.MU.1.Slot.1.EU.1.SoftwareVersion           1
Query_Name_MU_1_Slot_1_EU_1_Status                        Device.DeviceInfo.MU.1.Slot.1.EU.1.Status                    1
Query_Name_MU_1_Slot_1_EU_1_ULCRCSum                      Device.DeviceInfo.MU.1.Slot.1.EU.1.ULCRCSum                  1
Query_Name_MU_1_Slot_1_EU_1_UserLabel                     Device.DeviceInfo.MU.1.Slot.1.EU.1.UserLabel                 1
Query_Name_MU_1_Slot_1_EU_1_SwUpgrade_FailureCause        Device.DeviceInfo.MU.1.Slot.1.EU.1.SwUpgrade.FailureCause    1
Query_Name_MU_1_Slot_1_EU_1_SwUpgrade_Stage               Device.DeviceInfo.MU.1.Slot.1.EU.1.SwUpgrade.Stage           1
Query_Name_MU_1_Slot_1_EU_1_SwUpgrade_Status              Device.DeviceInfo.MU.1.Slot.1.EU.1.SwUpgrade.Status          1
##RU1
#Query_Name_MU_1_Slot_1_EU_1_RU                                  Device.DeviceInfo.MU.1.Slot.1.EU.1.RU.1                      27
Query_Name_MU_1_Slot_1_EU_1_RU1                                 Device.DeviceInfo.MU.1.Slot.1.EU.1.RU.1.                     26
#Query_Name_MU_1_Slot_1_EU_1_RU_1_DateOfLastService              Device.DeviceInfo.MU.1.Slot.1.EU.1.RU.1.DateOfLastService    1
Query_Name_MU_1_Slot_1_EU_1_RU_1_DateOfManufacture              Device.DeviceInfo.MU.1.Slot.1.EU.1.RU.1.DateOfManufacture    1
Query_Name_MU_1_Slot_1_EU_1_RU_1_FrequencyBand                  Device.DeviceInfo.MU.1.Slot.1.EU.1.RU.1.FrequencyBand        1
Query_Name_MU_1_Slot_1_EU_1_RU_1_HardwareVersion                Device.DeviceInfo.MU.1.Slot.1.EU.1.RU.1.HardwareVersion      1
Query_Name_MU_1_Slot_1_EU_1_RU_1_Manufacturer                   Device.DeviceInfo.MU.1.Slot.1.EU.1.RU.1.Manufacturer         1
Query_Name_MU_1_Slot_1_EU_1_RU_1_ManufacturerOUI                Device.DeviceInfo.MU.1.Slot.1.EU.1.RU.1.ManufacturerOUI      1
Query_Name_MU_1_Slot_1_EU_1_RU_1_MaxTxPower                     Device.DeviceInfo.MU.1.Slot.1.EU.1.RU.1.MaxTxPower           1
Query_Name_MU_1_Slot_1_EU_1_RU_1_ModelName                      Device.DeviceInfo.MU.1.Slot.1.EU.1.RU.1.ModelName            1
Query_Name_MU_1_Slot_1_EU_1_RU_1_ProvisioningCode               Device.DeviceInfo.MU.1.Slot.1.EU.1.RU.1.ProvisioningCode     1
Query_Name_MU_1_Slot_1_EU_1_RU_1_RFTxStatus                     Device.DeviceInfo.MU.1.Slot.1.EU.1.RU.1.RFTxStatus               1
Query_Name_MU_1_Slot_1_EU_1_RU_1_Reboot                         Device.DeviceInfo.MU.1.Slot.1.EU.1.RU.1.Reboot                   1
Query_Name_MU_1_Slot_1_EU_1_RU_1_RouteIndex                     Device.DeviceInfo.MU.1.Slot.1.EU.1.RU.1.RouteIndex               1
Query_Name_MU_1_Slot_1_EU_1_RU_1_SerialNumber                   Device.DeviceInfo.MU.1.Slot.1.EU.1.RU.1.SerialNumber             1
Query_Name_MU_1_Slot_1_EU_1_RU_1_SoftwareVersion                Device.DeviceInfo.MU.1.Slot.1.EU.1.RU.1.SoftwareVersion          1
Query_Name_MU_1_Slot_1_EU_1_RU_1_Status                         Device.DeviceInfo.MU.1.Slot.1.EU.1.RU.1.Status                   1

#Query_Name_MU_1_Slot_1_EU_1_RU_1_SwUpgrade0                     Device.DeviceInfo.MU.1.Slot.1.EU.1.RU.1.SwUpgrade                4
Query_Name_MU_1_Slot_1_EU_1_RU_1_SwUpgrade                      Device.DeviceInfo.MU.1.Slot.1.EU.1.RU.1.SwUpgrade.               4
Query_Name_MU_1_Slot_1_EU_1_RU_1_UserLabel                      Device.DeviceInfo.MU.1.Slot.1.EU.1.RU.1.UserLabel                1
Query_Name_MU_1_Slot_1_EU_1_RU_1_VendorUnitFamilyType           Device.DeviceInfo.MU.1.Slot.1.EU.1.RU.1.VendorUnitFamilyType     1
Query_Name_MU_1_Slot_1_EU_1_RU_1_VendorUnitTypeNumber           Device.DeviceInfo.MU.1.Slot.1.EU.1.RU.1.VendorUnitTypeNumber     1
Query_Name_MU_1_Slot_1_EU_1_RU_1_SwUpgrade_FailureCause         Device.DeviceInfo.MU.1.Slot.1.EU.1.RU.1.SwUpgrade.FailureCause   1
Query_Name_MU_1_Slot_1_EU_1_RU_1_SwUpgrade_Stage                Device.DeviceInfo.MU.1.Slot.1.EU.1.RU.1.SwUpgrade.Stage          1
Query_Name_MU_1_Slot_1_EU_1_RU_1_SwUpgrade_Status               Device.DeviceInfo.MU.1.Slot.1.EU.1.RU.1.SwUpgrade.Status         1
#
## RF Channel
#Query_Name_MU_1_Slot_1_EU_1_RU_1_RFChannel                      Device.DeviceInfo.MU.1.Slot.1.EU.1.RU.1.RFChannel.1               3
Query_Name_MU_1_Slot_1_EU_1_RU_1_RFChannel1                     Device.DeviceInfo.MU.1.Slot.1.EU.1.RU.1.RFChannel.1.              3
Query_Name_MU_1_Slot_1_EU_1_RU_1_RFChannel_1_NoisePwdBm         Device.DeviceInfo.MU.1.Slot.1.EU.1.RU.1.RFChannel.1.NoisePwdBm    1
Query_Name_MU_1_Slot_1_EU_1_RU_1_RFChannel_1_TxGain             Device.DeviceInfo.MU.1.Slot.1.EU.1.RU.1.RFChannel.1.TxGain        1
#Query_Name_MU_1_Slot_1_EU_1_RU_1_RFChannel4                     Device.DeviceInfo.MU.1.Slot.1.EU.1.RU.1.RFChannel.4               3
#Query_Name_MU_1_Slot_1_EU_1_RU_1_RFChannel4_1                   Device.DeviceInfo.MU.1.Slot.1.EU.1.RU.1.RFChannel.4.              3
#Query_Name_MU_1_Slot_1_EU_1_RU_1_RFChannel_4_NoisePwdBm         Device.DeviceInfo.MU.1.Slot.1.EU.1.RU.1.RFChannel.4.NoisePwdBm    1
#Query_Name_MU_1_Slot_1_EU_1_RU_1_RFChannel_4_TxGain             Device.DeviceInfo.MU.1.Slot.1.EU.1.RU.1.RFChannel.4.TxGain        1
#
