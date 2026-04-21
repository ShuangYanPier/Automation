*** Settings ***
Documentation
...  Case name: Query attribute -> DeviceInfo
...  Author: chuj@certusnet.com.cn
...  *How To execute test case:*
...  - cd d:/robot5g
...  debug the logical OK or Not
...  robot -t test_tl_info --dryrun --variable CONFIGURATION:testsuite.config.bj_10 -b log -d d:/results testsuite/Beijing/OMC
...  Run the case command:
...  robot -t test_tl_info --variable CONFIGURATION:testsuite.config.bj_10 -b log -L TRACE -d d:/results testsuite/Beijing/OMC
...  robot -t test_tl_info -L TRACE --variable CONFIGURATION:testsuite.config.bj_10 -d d:/results testsuite/Beijing/OMC
...  robot -i OMC -L TRACE --variable CONFIGURATION:testsuite.config.bj_10 -d d:/results testsuite/Beijing/OMC/Query_Attr
...  robot -t Query_Attr_DeviceInfo_3GPPSpecVersion --variable CONFIGURATION:testsuite.config.bj_10 -d d:/results testsuite/Beijing/OMC/Query_Attr/device_info_cases.robot


Resource          ./case_keyword.robot

Force Tags          BJ    OMC    DeviceInfo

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
Query_Attr_DeviceInfo_3GPPSpecVersion              Device.DeviceInfo.3GPPSpecVersion
Query_Attr_DeviceInfo_AddEndPoint                  Device.DeviceInfo.AddEndPoint
Query_Attr_DeviceInfo_AdditionalHardwareVersion    Device.DeviceInfo.AdditionalHardwareVersion
Query_Attr_DeviceInfo_DelEndPoint                  Device.DeviceInfo.DelEndPoint
Query_Attr_DeviceInfo_FirstUseDate                 Device.DeviceInfo.FirstUseDate
Query_Attr_DeviceInfo_HardwarePlatform             Device.DeviceInfo.HardwarePlatform
Query_Attr_DeviceInfo_HardwareVersion              Device.DeviceInfo.HardwareVersion
Query_Attr_DeviceInfo_Manufacturer                 Device.DeviceInfo.Manufacturer
Query_Attr_DeviceInfo_ManufacturerOUI              Device.DeviceInfo.ManufacturerOUI
Query_Attr_DeviceInfo_ModelName                    Device.DeviceInfo.ModelName
Query_Attr_DeviceInfo_ProductClass                 Device.DeviceInfo.ProductClass
Query_Attr_DeviceInfo_ProvisioningCode             Device.DeviceInfo.ProvisioningCode
Query_Attr_DeviceInfo_SerialNumber                 Device.DeviceInfo.SerialNumber
Query_Attr_DeviceInfo_SoftwareVersion              Device.DeviceInfo.SoftwareVersion
Query_Attr_DeviceInfo_UpTime                       Device.DeviceInfo.UpTime
# MU1
Query_Attr_DeviceInfo_MU1                          Device.DeviceInfo.MU.1.                              98
Query_Attr_MU_AdditionalHardwareVersion            Device.DeviceInfo.MU.1.AdditionalHardwareVersion
Query_Attr_MU_AdditionalSoftwareVersion            Device.DeviceInfo.MU.1.AdditionalSoftwareVersion
Query_Attr_MU_ClockSource                          Device.DeviceInfo.MU.1.ClockSource
Query_Attr_MU_DateOfLastService                    Device.DeviceInfo.MU.1.DateOfLastService
Query_Attr_MU_DateOfManufacture                    Device.DeviceInfo.MU.1.DateOfManufacture
Query_Attr_MU_DnPrefix                             Device.DeviceInfo.MU.1.DnPrefix
Query_Attr_MU_FirstUseDate                         Device.DeviceInfo.MU.1.FirstUseDate
Query_Attr_MU_HardwarePlatform                     Device.DeviceInfo.MU.1.HardwarePlatform
Query_Attr_MU_HardwareVersion                      Device.DeviceInfo.MU.1.HardwareVersion
Query_Attr_MU_Manufacturer                         Device.DeviceInfo.MU.1.Manufacturer
Query_Attr_MU_ManufacturerData                     Device.DeviceInfo.MU.1.ManufacturerData
Query_Attr_MU_ManufacturerOUI                      Device.DeviceInfo.MU.1.ManufacturerOUI
Query_Attr_MU_ModelName                            Device.DeviceInfo.MU.1.ModelName
Query_Attr_MU_ProductClass                         Device.DeviceInfo.MU.1.ProductClass
Query_Attr_MU_ProvisioningCode                     Device.DeviceInfo.MU.1.ProvisioningCode
Query_Attr_MU_Reboot                               Device.DeviceInfo.MU.1.Reboot
Query_Attr_MU_SerialNumber                         Device.DeviceInfo.MU.1.SerialNumber
Query_Attr_MU_SlotsInformation                     Device.DeviceInfo.MU.1.SlotsInformation
Query_Attr_MU_SoftwareVersion                      Device.DeviceInfo.MU.1.SoftwareVersion
Query_Attr_MU_Status                               Device.DeviceInfo.MU.1.Status
Query_Attr_MU_UpTime                               Device.DeviceInfo.MU.1.UpTime
Query_Attr_MU_UserLabel                            Device.DeviceInfo.MU.1.UserLabel
Query_Attr_MU_VendorUnitFamilyType                 Device.DeviceInfo.MU.1.VendorUnitFamilyType
Query_Attr_MU_VendorUnitTypeNumber                 Device.DeviceInfo.MU.1.VendorUnitTypeNumber
Query_Attr_MU_SwUpgrade_FailureCause               Device.DeviceInfo.MU.1.SwUpgrade.FailureCause
Query_Attr_MU_SwUpgrade_Stage                      Device.DeviceInfo.MU.1.SwUpgrade.Stage
Query_Attr_MU_SwUpgrade_Status                     Device.DeviceInfo.MU.1.SwUpgrade.Status
# slot1
Query_Attr_MU_1_Slot1                              Device.DeviceInfo.MU.1.Slot.1.                                    65
Query_Attr_MU_1_Slot_1_3GPPSpecVersion             Device.DeviceInfo.MU.1.Slot.1.3GPPSpecVersion
Query_Attr_MU_1_Slot_1_DataModelSpecVersion        Device.DeviceInfo.MU.1.Slot.1.DataModelSpecVersion
Query_Attr_MU_1_Slot_1_FirstUseDate                Device.DeviceInfo.MU.1.Slot.1.FirstUseDate
Query_Attr_MU_1_Slot_1_HardwareVersion             Device.DeviceInfo.MU.1.Slot.1.HardwareVersion
Query_Attr_MU_1_Slot_1_Manufacturer                Device.DeviceInfo.MU.1.Slot.1.Manufacturer
Query_Attr_MU_1_Slot_1_ManufacturerOUI             Device.DeviceInfo.MU.1.Slot.1.ManufacturerOUI
Query_Attr_MU_1_Slot_1_ModelName                   Device.DeviceInfo.MU.1.Slot.1.ModelName
Query_Attr_MU_1_Slot_1_PackPosition                Device.DeviceInfo.MU.1.Slot.1.PackPosition
Query_Attr_MU_1_Slot_1_ProvisioningCode            Device.DeviceInfo.MU.1.Slot.1.ProvisioningCode
Query_Attr_MU_1_Slot_1_Reboot                      Device.DeviceInfo.MU.1.Slot.1.Reboot
Query_Attr_MU_1_Slot_1_SerialNumber                Device.DeviceInfo.MU.1.Slot.1.SerialNumber
Query_Attr_MU_1_Slot_1_SlotsOccupied               Device.DeviceInfo.MU.1.Slot.1.SlotsOccupied
Query_Attr_MU_1_Slot_1_SoftwareVersion             Device.DeviceInfo.MU.1.Slot.1.SoftwareVersion
Query_Attr_MU_1_Slot_1_Status                      Device.DeviceInfo.MU.1.Slot.1.Status
Query_Attr_MU_1_Slot_1_UpTime                      Device.DeviceInfo.MU.1.Slot.1.UpTime
Query_Attr_MU_1_Slot_1_VendorUnitFamilyType        Device.DeviceInfo.MU.1.Slot.1.VendorUnitFamilyType
Query_Attr_MU_1_Slot_1_SwUpgrade_FailureCause      Device.DeviceInfo.MU.1.Slot.1.SwUpgrade.FailureCause
Query_Attr_MU_1_Slot_1_SwUpgrade_Stage             Device.DeviceInfo.MU.1.Slot.1.SwUpgrade.Stage
Query_Attr_MU_1_Slot_1_SwUpgrade_Status            Device.DeviceInfo.MU.1.Slot.1.SwUpgrade.Status
# EU1
Query_Attr_MU_1_Slot_1_EU1                                Device.DeviceInfo.MU.1.Slot.1.EU.1.                         45
Query_Attr_MU_1_Slot_1_EU_1_DLCRCSum                      Device.DeviceInfo.MU.1.Slot.1.EU.1.DLCRCSum
Query_Attr_MU_1_Slot_1_EU_1_HardwareVersion               Device.DeviceInfo.MU.1.Slot.1.EU.1.HardwareVersion
Query_Attr_MU_1_Slot_1_EU_1_Manufacturer                  Device.DeviceInfo.MU.1.Slot.1.EU.1.Manufacturer
Query_Attr_MU_1_Slot_1_EU_1_ManufacturerOUI               Device.DeviceInfo.MU.1.Slot.1.EU.1.ManufacturerOUI
Query_Attr_MU_1_Slot_1_EU_1_ModelName                     Device.DeviceInfo.MU.1.Slot.1.EU.1.ModelName
Query_Attr_MU_1_Slot_1_EU_1_ProvisioningCode              Device.DeviceInfo.MU.1.Slot.1.EU.1.ProvisioningCode
Query_Attr_MU_1_Slot_1_EU_1_Reboot                        Device.DeviceInfo.MU.1.Slot.1.EU.1.Reboot
Query_Attr_MU_1_Slot_1_EU_1_RouteIndex                    Device.DeviceInfo.MU.1.Slot.1.EU.1.RouteIndex
Query_Attr_MU_1_Slot_1_EU_1_SerialNumber                  Device.DeviceInfo.MU.1.Slot.1.EU.1.SerialNumber
Query_Attr_MU_1_Slot_1_EU_1_SoftwareVersion               Device.DeviceInfo.MU.1.Slot.1.EU.1.SoftwareVersion
Query_Attr_MU_1_Slot_1_EU_1_Status                        Device.DeviceInfo.MU.1.Slot.1.EU.1.Status
Query_Attr_MU_1_Slot_1_EU_1_ULCRCSum                      Device.DeviceInfo.MU.1.Slot.1.EU.1.ULCRCSum
Query_Attr_MU_1_Slot_1_EU_1_UserLabel                     Device.DeviceInfo.MU.1.Slot.1.EU.1.UserLabel
Query_Attr_MU_1_Slot_1_EU_1_SwUpgrade_FailureCause        Device.DeviceInfo.MU.1.Slot.1.EU.1.SwUpgrade.FailureCause
Query_Attr_MU_1_Slot_1_EU_1_SwUpgrade_Stage               Device.DeviceInfo.MU.1.Slot.1.EU.1.SwUpgrade.Stage
Query_Attr_MU_1_Slot_1_EU_1_SwUpgrade_Status              Device.DeviceInfo.MU.1.Slot.1.EU.1.SwUpgrade.Status
#RU1
Query_Attr_MU_1_Slot_1_EU_1_RU1                                 Device.DeviceInfo.MU.1.Slot.1.EU.1.RU.1.              25
#Query_Attr_MU_1_Slot_1_EU_1_RU_1_DateOfLastService              Device.DeviceInfo.MU.1.Slot.1.EU.1.RU.1.DateOfLastService
Query_Attr_MU_1_Slot_1_EU_1_RU_1_DateOfManufacture              Device.DeviceInfo.MU.1.Slot.1.EU.1.RU.1.DateOfManufacture
Query_Attr_MU_1_Slot_1_EU_1_RU_1_FrequencyBand                  Device.DeviceInfo.MU.1.Slot.1.EU.1.RU.1.FrequencyBand
Query_Attr_MU_1_Slot_1_EU_1_RU_1_HardwareVersion                Device.DeviceInfo.MU.1.Slot.1.EU.1.RU.1.HardwareVersion
Query_Attr_MU_1_Slot_1_EU_1_RU_1_Manufacturer                   Device.DeviceInfo.MU.1.Slot.1.EU.1.RU.1.Manufacturer
Query_Attr_MU_1_Slot_1_EU_1_RU_1_ManufacturerOUI                Device.DeviceInfo.MU.1.Slot.1.EU.1.RU.1.ManufacturerOUI
Query_Attr_MU_1_Slot_1_EU_1_RU_1_MaxTxPower                     Device.DeviceInfo.MU.1.Slot.1.EU.1.RU.1.MaxTxPower
Query_Attr_MU_1_Slot_1_EU_1_RU_1_ModelName                      Device.DeviceInfo.MU.1.Slot.1.EU.1.RU.1.ModelName
Query_Attr_MU_1_Slot_1_EU_1_RU_1_ProvisioningCode               Device.DeviceInfo.MU.1.Slot.1.EU.1.RU.1.ProvisioningCode

Query_Attr_MU_1_Slot_1_EU_1_RU_1_RFTxStatus                     Device.DeviceInfo.MU.1.Slot.1.EU.1.RU.1.RFTxStatus
Query_Attr_MU_1_Slot_1_EU_1_RU_1_Reboot                         Device.DeviceInfo.MU.1.Slot.1.EU.1.RU.1.Reboot
Query_Attr_MU_1_Slot_1_EU_1_RU_1_RouteIndex                     Device.DeviceInfo.MU.1.Slot.1.EU.1.RU.1.RouteIndex
Query_Attr_MU_1_Slot_1_EU_1_RU_1_SerialNumber                   Device.DeviceInfo.MU.1.Slot.1.EU.1.RU.1.SerialNumber
Query_Attr_MU_1_Slot_1_EU_1_RU_1_SoftwareVersion                Device.DeviceInfo.MU.1.Slot.1.EU.1.RU.1.SoftwareVersion
Query_Attr_MU_1_Slot_1_EU_1_RU_1_Status                         Device.DeviceInfo.MU.1.Slot.1.EU.1.RU.1.Status
Query_Attr_MU_1_Slot_1_EU_1_RU_1_SwUpgrade                      Device.DeviceInfo.MU.1.Slot.1.EU.1.RU.1.SwUpgrade.     4
Query_Attr_MU_1_Slot_1_EU_1_RU_1_UserLabel                      Device.DeviceInfo.MU.1.Slot.1.EU.1.RU.1.UserLabel
Query_Attr_MU_1_Slot_1_EU_1_RU_1_VendorUnitFamilyType           Device.DeviceInfo.MU.1.Slot.1.EU.1.RU.1.VendorUnitFamilyType
Query_Attr_MU_1_Slot_1_EU_1_RU_1_VendorUnitTypeNumber           Device.DeviceInfo.MU.1.Slot.1.EU.1.RU.1.VendorUnitTypeNumber
Query_Attr_MU_1_Slot_1_EU_1_RU_1_SwUpgrade_FailureCause         Device.DeviceInfo.MU.1.Slot.1.EU.1.RU.1.SwUpgrade.FailureCause
Query_Attr_MU_1_Slot_1_EU_1_RU_1_SwUpgrade_FailureCause         Device.DeviceInfo.MU.1.Slot.1.EU.1.RU.1.SwUpgrade.FailureCause
Query_Attr_MU_1_Slot_1_EU_1_RU_1_SwUpgrade_Stage                Device.DeviceInfo.MU.1.Slot.1.EU.1.RU.1.SwUpgrade.Stage
Query_Attr_MU_1_Slot_1_EU_1_RU_1_SwUpgrade_Status               Device.DeviceInfo.MU.1.Slot.1.EU.1.RU.1.SwUpgrade.Status

# RF Channel
Query_Attr_MU_1_Slot_1_EU_1_RU_1_RFChannel1                     Device.DeviceInfo.MU.1.Slot.1.EU.1.RU.1.RFChannel.1.   3
Query_Attr_MU_1_Slot_1_EU_1_RU_1_RFChannel_1_NoisePwdBm         Device.DeviceInfo.MU.1.Slot.1.EU.1.RU.1.RFChannel.1.NoisePwdBm
Query_Attr_MU_1_Slot_1_EU_1_RU_1_RFChannel_1_TxGain             Device.DeviceInfo.MU.1.Slot.1.EU.1.RU.1.RFChannel.1.TxGain


