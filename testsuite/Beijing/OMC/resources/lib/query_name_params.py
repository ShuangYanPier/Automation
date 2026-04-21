# -*- coding: utf-8 -*-
"""
2023/10/ first version by @author: chuj@certusnet.com.cn
: query name parameters
: if the part path not in cmcc, default value is RW.
: auto generate file need to delete extra white space in the key.
联通是RW
    "Device.Ethernet.Interface.{i}.IPv4Address.{i}.PortType"
    "Device.Ethernet.Interface.{i}.IPv6Address.{i}.PortType"
20231010: fujinjin
    保持rw属性
    Device.FAP.SCMgmt.Config.{i}.
    Device.Services.FAPService.{i}.
20231012: fujinjin 删除
    Device.DeviceInfo.MU.{i}.Slot.{i}.EU.{i}.RU.{i}.DateOfLastService
    Device.FaultMgmt.CurrentEvent.{i}.OUI
    Device.FaultMgmt.CurrentEvent.{i}.SerialNumber
    Device.FaultMgmt.HistoryEvent.{i}.OUI
    Device.FaultMgmt.HistoryEvent.{i}.SerialNumber
    Device.FaultMgmt.ExpeditedEvent.{i}.OUI
    Device.FaultMgmt.ExpeditedEvent.{i}.SerialNumber
    Device.FaultMgmt.QueuedEvent.{i}.OUI
    Device.FaultMgmt.QueuedEvent.{i}.SerialNumber
"""

add_parameters = \
    {
        "Device.DeviceInfo.3GPPSpecVersion": [
            "R",
            "string"
        ],
        "Device.DeviceInfo.AdditionalHardwareVersion": [
            "R",
            "string"
        ],
        "Device.DeviceInfo.AdditionalSoftwareVersion": [
            "R",
            "string"
        ],
        "Device.DeviceInfo.FirstUseDate": [
            "R",
            "dateTime"
        ],
        "Device.DeviceInfo.HardwarePlatform": [
            "R",
            "string"
        ],
        "Device.DeviceInfo.HardwareVersion": [
            "R",
            "string"
        ],
        "Device.DeviceInfo.Manufacturer": [
            "R",
            "string"
        ],
        "Device.DeviceInfo.ManufacturerOUI": [
            "R",
            "string"
        ],
        "Device.DeviceInfo.ModelName": [
            "R",
            "string"
        ],
        "Device.DeviceInfo.ProductClass": [
            "R",
            "string"
        ],
        "Device.DeviceInfo.ProvisioningCode": [
            "R",
            "string"
        ],
        "Device.DeviceInfo.SerialNumber": [
            "R",
            "string"
        ],
        "Device.DeviceInfo.SoftwareVersion": [
            "R",
            "string"
        ],
        "Device.DeviceInfo.UpTime": [
            "R",
            "unsignedInt "
        ],
        # "Device.DeviceInfo.MU.{i}.Slot.{i}.EU.{i}.RU.{i}.DateOfLastService": [
        #     "R",
        #     "string"
        # ],
        "Device.DeviceInfo.MU.{i}.Slot.{i}.EU.{i}.RU.{i}.MaxTxPower": [
            "RW",
            "string"
        ],
        "Device.DeviceInfo.MU.{i}.Slot.{i}.EU.{i}.RU.{i}.RFChannel.{i}.": [
            "RW",
            "string"
        ],
        "Device.FAP.SCMgmt.Config.{i}.CUPort": [
            "RW",
            "string"
        ],
        "Device.FAP.SCMgmt.Config.{i}.DUPort": [
            "RW",
            "string"
        ],
        "Device.FAP.SCMgmt.Config.{i}.SCMgrIP": [
            "RW",
            "string"
        ],
        "Device.FAP.SCMgmt.Config.{i}.XnDATAFORWARDINGADDRESSINDICATIONEnable": [
            "RW",
            "boolean"
        ],
        "Device.FAP.SCMgmt.Config.{i}.XnETRIEVEUECONTEXTREQUESTEnable": [
            "RW",
            "boolean"
        ],
        # "Device.FaultMgmt.HistoryEvent.{i}.OUI": [
        #     "R",
        #     "string"
        # ],
        # "Device.FaultMgmt.HistoryEvent.{i}.SerialNumber": [
        #     "R",
        #     "string"
        # ],
        "Device.Services.FAPService.{i}.CellConfig.{i}.NR.CN.PLMNList.{i}.": [
            "RW",
            "string"
        ],
        "Device.Services.FAPService.{i}.CellConfig.{i}.NR.CN.TA.{i}.": [
            "RW",
            "string"
        ],
        "Device.Services.FAPService.{i}.CellConfig.{i}.NR.CN.TA.{i}.PLMNList.{i}.": [
            "RW",
            "string"
        ],
        "Device.Services.FAPService.{i}.CellConfig.{i}.NR.CN.TA.{i}.PLMNList.{i}.SliceList.{i}.": [
            "RW",
            "string"
        ],
        "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Drx.{i}.": [
            "RW",
            "string"
        ],
        "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Drx.{i}.PLMNList.{i}.": [
            "RW",
            "string"
        ],
        "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.EnergySaveParam.PrbLowThresholdUL": [
            "RW",
            "string"
        ],
        "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.IdleMode.EUTRA.Carrier.{i}.": [
            "RW",
            "string"
        ],
        "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PDCP.{i}.": [
            "RW",
            "string"
        ],

        "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PHY.FrequencyInfoULSIB.ScsSpecificCarrierList.{i}.": [
            "RW",
            "string"
        ],
        "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.RLC.{i}.": [
            "RW",
            "string"
        ],
        "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.RadioBearParam.{i}.": [
            "RW",
            "string"
        ],
        "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.SysInfoCtrlParam.IdleModeRATMobile.{i}.": [
            "RW",
            "string"
        ],
        "Device.Services.FAPService.{i}.FAPControl.LocalBreakout.TrafficStatistics.Dns.{i}.DomainIpList.{i}.": [
            "RW",
            "string"
        ],
        # cmcc not exist
        "Device.Services.FAPService.{i}.FAPControl.NR.SelfConfig.SONConfigParam.ANR.ANROptInterFreqEnable": [
            "RW",
            "string"
        ],
        # cmcc not exist
        "Device.Services.FAPService.{i}.FAPControl.NR.SelfConfig.SONConfigParam.ANR.ANROptLTEEnable": [
            "RW",
            "string"
        ],
        # cmcc not exist
        "Device.Services.FAPService.{i}.FAPControl.NR.XnIpAddrMapInfo.{i}.TAISupportList.{i}.": [
            "R",
            "string"
        ],
        # cmcc not exist
        "Device.Services.FAPService.{i}.FAPControl.NR.XnIpAddrMapInfo.{i}.TAISupportList.{i}.BroadcastPLMNs.{i}.": [
            "R",
            "string"
        ],
    }

cmcc_parameters = \
{
    "Device.DeviceInfo.MU.{i}.UserLabel": [
        "RW",
        "string"
    ],
    "Device.DeviceInfo.MU.{i}.DnPrefix": [
        "RW",
        "string"
    ],
    "Device.DeviceInfo.MU.{i}.ManufacturerOUI": [
        "R",
        "string(6)"
    ],
    "Device.DeviceInfo.MU.{i}.Manufacturer": [
        "R",
        "string(64)"
    ],
    "Device.DeviceInfo.MU.{i}.ModelName": [
        "R",
        "string(64)"
    ],
    "Device.DeviceInfo.MU.{i}.VendorUnitFamilyType": [
        "R",
        "string"
    ],
    "Device.DeviceInfo.MU.{i}.VendorUnitTypeNumber": [
        "R",
        "string"
    ],
    "Device.DeviceInfo.MU.{i}.SerialNumber": [
        "R",
        "string(64)"
    ],
    "Device.DeviceInfo.MU.{i}.HardwareVersion": [
        "R",
        "string(64)"
    ],
    "Device.DeviceInfo.MU.{i}.SoftwareVersion": [
        "R",
        "string(64)"
    ],
    "Device.DeviceInfo.MU.{i}.HardwarePlatform": [
        "R",
        "string(64)"
    ],
    "Device.DeviceInfo.MU.{i}.AdditionalHardwareVersion": [
        "R",
        "string(64)"
    ],
    "Device.DeviceInfo.MU.{i}.AdditionalSoftwareVersion": [
        "R",
        "string(64)"
    ],
    "Device.DeviceInfo.MU.{i}.ProvisioningCode": [
        "R",
        "string(64)"
    ],
    "Device.DeviceInfo.MU.{i}.ProductClass": [
        "R",
        "string(64)"
    ],
    "Device.DeviceInfo.MU.{i}.Status": [
        "R",
        "unsignedInt[1:3]"
    ],
    "Device.DeviceInfo.MU.{i}.Reboot": [
        "RW",
        "boolean"
    ],
    "Device.DeviceInfo.MU.{i}.UpTime": [
        "R",
        "unsignedInt"
    ],
    "Device.DeviceInfo.MU.{i}.FirstUseDate": [
        "R",
        "dateTime"
    ],
    "Device.DeviceInfo.MU.{i}.ClockSource": [
        "R",
        "unsignedInt[1:11]"
    ],
    "Device.DeviceInfo.MU.{i}.SwUpgrade.Stage": [
        "R",
        "unsignedInt[1:5]"
    ],
    "Device.DeviceInfo.MU.{i}.SwUpgrade.FailureCause": [
        "R",
        "string(512)"
    ],
    "Device.DeviceInfo.MU.{i}.SwUpgrade.Status": [
        "R",
        "unsignedInt[1:3]"
    ],
    "Device.DeviceInfo.MU.{i}.DateOfLastService": [
        "R",
        "dateTime"
    ],
    "Device.DeviceInfo.MU.{i}.DateOfManufacture": [
        "R",
        "dateTime"
    ],
    "Device.DeviceInfo.MU.{i}.ManufacturerData": [
        "R",
        "string"
    ],
    "Device.DeviceInfo.MU.{i}.SlotsInformation": [
        "R",
        "string"
    ],
    "Device.DeviceInfo.MU.{i}.Slot.{i}.PackPosition": [
        "R",
        "string(64)"
    ],
    "Device.DeviceInfo.MU.{i}.Slot.{i}.SlotsOccupied": [
        "R",
        "string(64)"
    ],
    "Device.DeviceInfo.MU.{i}.Slot.{i}.ManufacturerOUI": [
        "R",
        "string(6)"
    ],
    "Device.DeviceInfo.MU.{i}.Slot.{i}.Manufacturer": [
        "R",
        "string(64)"
    ],
    "Device.DeviceInfo.MU.{i}.Slot.{i}.ModelName": [
        "R",
        "string(64)"
    ],
    "Device.DeviceInfo.MU.{i}.Slot.{i}.SerialNumber": [
        "R",
        "string(64)"
    ],
    "Device.DeviceInfo.MU.{i}.Slot.{i}.HardwareVersion": [
        "R",
        "string(64)"
    ],
    "Device.DeviceInfo.MU.{i}.Slot.{i}.SoftwareVersion": [
        "R",
        "string(64)"
    ],
    "Device.DeviceInfo.MU.{i}.Slot.{i}.ProvisioningCode": [
        "R",
        "string(64)"
    ],
    "Device.DeviceInfo.MU.{i}.Slot.{i}.VendorUnitFamilyType": [
        "R",
        "string(64)"
    ],
    "Device.DeviceInfo.MU.{i}.Slot.{i}.UpTime": [
        "R",
        "unsignedInt"
    ],
    "Device.DeviceInfo.MU.{i}.Slot.{i}.DataModelSpecVersion": [
        "R",
        "string"
    ],
    "Device.DeviceInfo.MU.{i}.Slot.{i}.3GPPSpecVersion": [
        "R",
        "string"
    ],
    "Device.DeviceInfo.MU.{i}.Slot.{i}.FirstUseDate": [
        "R",
        "dateTime"
    ],
    "Device.DeviceInfo.MU.{i}.Slot.{i}.Status": [
        "R",
        "unsignedInt[1:3]"
    ],
    "Device.DeviceInfo.MU.{i}.Slot.{i}.Reboot": [
        "RW",
        "boolean"
    ],
    "Device.DeviceInfo.MU.{i}.Slot.{i}.SwUpgrade.Stage": [
        "R",
        "unsignedInt[1:5]"
    ],
    "Device.DeviceInfo.MU.{i}.Slot.{i}.SwUpgrade.FailureCause": [
        "R",
        "string(512)"
    ],
    "Device.DeviceInfo.MU.{i}.Slot.{i}.SwUpgrade.Status": [
        "R",
        "unsignedInt[1:3]"
    ],
    "Device.DeviceInfo.MU.{i}.Slot.{i}.EU.{i}.UserLabel": [
        "RW",
        "string"
    ],
    "Device.DeviceInfo.MU.{i}.Slot.{i}.EU.{i}.RouteIndex": [
        "R",
        "string(64)"
    ],
    "Device.DeviceInfo.MU.{i}.Slot.{i}.EU.{i}.ManufacturerOUI": [
        "R",
        "string(6)"
    ],
    "Device.DeviceInfo.MU.{i}.Slot.{i}.EU.{i}.Manufacturer": [
        "R",
        "string(64)"
    ],
    "Device.DeviceInfo.MU.{i}.Slot.{i}.EU.{i}.ModelName": [
        "R",
        "string(64)"
    ],
    "Device.DeviceInfo.MU.{i}.Slot.{i}.EU.{i}.SerialNumber": [
        "R",
        "string(64)"
    ],
    "Device.DeviceInfo.MU.{i}.Slot.{i}.EU.{i}.HardwareVersion": [
        "R",
        "string(64)"
    ],
    "Device.DeviceInfo.MU.{i}.Slot.{i}.EU.{i}.SoftwareVersion": [
        "R",
        "string(64)"
    ],
    "Device.DeviceInfo.MU.{i}.Slot.{i}.EU.{i}.ProvisioningCode": [
        "R",
        "string(64)"
    ],
    "Device.DeviceInfo.MU.{i}.Slot.{i}.EU.{i}.Status": [
        "R",
        "unsignedInt[1:3]"
    ],
    "Device.DeviceInfo.MU.{i}.Slot.{i}.EU.{i}.DLCRCSum": [
        "R",
        "string(64)"
    ],
    "Device.DeviceInfo.MU.{i}.Slot.{i}.EU.{i}.ULCRCSum": [
        "R",
        "string(64)"
    ],
    "Device.DeviceInfo.MU.{i}.Slot.{i}.EU.{i}.Reboot": [
        "RW",
        "boolean"
    ],
    "Device.DeviceInfo.MU.{i}.Slot.{i}.EU.{i}.SwUpgrade.Stage": [
        "R",
        "unsignedInt[1:5]"
    ],
    "Device.DeviceInfo.MU.{i}.Slot.{i}.EU.{i}.SwUpgrade.Status": [
        "R",
        "unsignedInt[1:3]"
    ],
    "Device.DeviceInfo.MU.{i}.Slot.{i}.EU.{i}.SwUpgrade.FailureCause": [
        "R",
        "string(512)"
    ],
    "Device.DeviceInfo.MU.{i}.Slot.{i}.EU.{i}.RU.{i}.UserLabel": [
        "RW",
        "string"
    ],
    "Device.DeviceInfo.MU.{i}.Slot.{i}.EU.{i}.RU.{i}.VendorUnitFamilyType": [
        "R",
        "string"
    ],
    "Device.DeviceInfo.MU.{i}.Slot.{i}.EU.{i}.RU.{i}.VendorUnitTypeNumber": [
        "R",
        "string"
    ],
    "Device.DeviceInfo.MU.{i}.Slot.{i}.EU.{i}.RU.{i}.RouteIndex": [
        "R",
        "string(64)"
    ],
    "Device.DeviceInfo.MU.{i}.Slot.{i}.EU.{i}.RU.{i}.Status": [
        "R",
        "unsignedInt[1:3]"
    ],
    "Device.DeviceInfo.MU.{i}.Slot.{i}.EU.{i}.RU.{i}.ManufacturerOUI": [
        "R",
        "string(6)"
    ],
    "Device.DeviceInfo.MU.{i}.Slot.{i}.EU.{i}.RU.{i}.Manufacturer": [
        "R",
        "string(64)"
    ],
    "Device.DeviceInfo.MU.{i}.Slot.{i}.EU.{i}.RU.{i}.ModelName": [
        "R",
        "string(64)"
    ],
    "Device.DeviceInfo.MU.{i}.Slot.{i}.EU.{i}.RU.{i}.SerialNumber": [
        "R",
        "string(64)"
    ],
    "Device.DeviceInfo.MU.{i}.Slot.{i}.EU.{i}.RU.{i}.HardwareVersion": [
        "R",
        "string(64)"
    ],
    "Device.DeviceInfo.MU.{i}.Slot.{i}.EU.{i}.RU.{i}.SoftwareVersion": [
        "R",
        "string(64)"
    ],
    "Device.DeviceInfo.MU.{i}.Slot.{i}.EU.{i}.RU.{i}.ProvisioningCode": [
        "R",
        "string(64)"
    ],
    "Device.DeviceInfo.MU.{i}.Slot.{i}.EU.{i}.RU.{i}.Reboot": [
        "RW",
        "boolean"
    ],
    "Device.DeviceInfo.MU.{i}.Slot.{i}.EU.{i}.RU.{i}.FrequencyBand": [
        "RW",
        "string"
    ],
    "Device.DeviceInfo.MU.{i}.Slot.{i}.EU.{i}.RU.{i}.RFChannel.{i}.TxGain": [
        "RW",
        "string"
    ],
    "Device.DeviceInfo.MU.{i}.Slot.{i}.EU.{i}.RU.{i}.RFTxStatus": [
        "RW",
        "boolean"
    ],
    "Device.DeviceInfo.MU.{i}.Slot.{i}.EU.{i}.RU.{i}.SwUpgrade.Stage": [
        "R",
        "unsignedInt[1:5]"
    ],
    "Device.DeviceInfo.MU.{i}.Slot.{i}.EU.{i}.RU.{i}.SwUpgrade.Status": [
        "R",
        "unsignedInt[1:3]"
    ],
    "Device.DeviceInfo.MU.{i}.Slot.{i}.EU.{i}.RU.{i}.SwUpgrade.FailureCause": [
        "R",
        "string(512)"
    ],
    "Device.DeviceInfo.MU.{i}.Slot.{i}.EU.{i}.RU.{i}.RFChannel.{i}.NoisePwdBm": [
        "R",
        "string"
    ],
    "Device.DeviceInfo.MU.{i}.Slot.{i}.EU.{i}.RU.{i}.DateOfManufacture": [
        "R",
        "dateTime"
    ],
    "Device.DeviceInfo.AddEndPoint": [
        "R",
        "string(128)"
    ],
    "Device.DeviceInfo.DelEndPoint": [
        "R",
        "string(128)"
    ],
    "": [],
    "Device.Ethernet.Interface.{i}.Enable": [
        "RW",
        "boolean"
    ],
    "Device.Ethernet.Interface.{i}.UserLabel": [
        "RW",
        "string"
    ],
    "Device.Ethernet.Interface.{i}.Name": [
        "R",
        "string"
    ],
    "Device.Ethernet.Interface.{i}.Status": [
        "R",
        "string"
    ],
    "Device.Ethernet.Interface.{i}.MACAddress": [
        "R",
        "string(17)"
    ],
    "Device.Ethernet.Interface.{i}.MaxBitRate": [
        "RW",
        "string"
    ],
    "Device.Ethernet.Interface.{i}.SignTransMedia": [
        "R",
        "string"
    ],
    "Device.Ethernet.Interface.{i}.DuplexMode": [
        "RW",
        "string"
    ],
    "Device.Ethernet.Interface.{i}.PortLocation": [
        "R",
        "string"
    ],
    "Device.Ethernet.Interface.{i}.IPv4Address.{i}.IPAddress": [
        "RW",
        "string(15)"
    ],
    "Device.Ethernet.Interface.{i}.IPv4Address.{i}.DefaultGateway": [
        "RW",
        "string(15)"
    ],
    "Device.Ethernet.Interface.{i}.IPv4Address.{i}.SubnetMask": [
        "RW",
        "string"
    ],
    "Device.Ethernet.Interface.{i}.IPv4Address.{i}.AddressingType": [
        "RW",
        "string"
    ],
    # 联通是RW
    "Device.Ethernet.Interface.{i}.IPv4Address.{i}.PortType": [
        "R",
        "string"
    ],
    "Device.Ethernet.Interface.{i}.IPv6Address.{i}.IPAddress": [
        "RW",
        "string(64)"
    ],
    "Device.Ethernet.Interface.{i}.IPv6Address.{i}.PrefixLength": [
        "RW",
        "unsignedInt[1:128]"
    ],
    "Device.Ethernet.Interface.{i}.IPv6Address.{i}.Origin": [
        "RW",
        "string"
    ],
    # 联通是RW
    "Device.Ethernet.Interface.{i}.IPv6Address.{i}.PortType": [
        "R",
        "string"
    ],
    "Device.Ethernet.Interface.{i}.IPv6Address.{i}.DefaultGateway": [
        "RW",
        "string(64)"
    ],
    "Device.Ethernet.Interface.{i}.VlanInterface.{i}.Name": [
        "RW",
        "string"
    ],
    "Device.Ethernet.Interface.{i}.VlanInterface.{i}.Id": [
        "RW",
        "interger"
    ],
    "Device.Ethernet.Interface.{i}.VlanInterface.{i}.Enable": [
        "RW",
        "boolean"
    ],
    "Device.Ethernet.Interface.{i}.VlanInterface.{i}.IPv4Address.{i}.IPAddress": [
        "RW",
        "string(15)"
    ],
    "Device.Ethernet.Interface.{i}.VlanInterface.{i}.IPv4Address.{i}.SubnetMask": [
        "RW",
        "string"
    ],
    "Device.Ethernet.Interface.{i}.VlanInterface.{i}.IPv4Address.{i}.AddressingType": [
        "RW",
        "string"
    ],
    "Device.Ethernet.Interface.{i}.VlanInterface.{i}.IPv4Address.{i}.DefaultGateway": [
        "RW",
        "string(15)"
    ],
    "Device.Ethernet.Interface.{i}.VlanInterface.{i}.IPv4Address.{i}.PortType": [
        "RW",
        "string"
    ],
    "Device.Ethernet.Interface.{i}.VlanInterface.{i}.IPv6Address.{i}.IPAddress": [
        "RW",
        "string(64)"
    ],
    "Device.Ethernet.Interface.{i}.VlanInterface.{i}.IPv6Address.{i}.PrefixLength": [
        "RW",
        "unsignedInt[1:128]"
    ],
    "Device.Ethernet.Interface.{i}.VlanInterface.{i}.IPv6Address.{i}.Origin": [
        "RW",
        "string"
    ],
    "Device.Ethernet.Interface.{i}.VlanInterface.{i}.IPv6Address.{i}.DefaultGateway": [
        "RW",
        "string(64)"
    ],
    "Device.Ethernet.Interface.{i}.VlanInterface.{i}.IPv6Address.{i}.PortType": [
        "RW",
        "string"
    ],
    "Device.Ethernet.IpRoute.{i}.IpVer": [
        "RW",
        "unsignedInt[1:2]"
    ],
    "Device.Ethernet.IpRoute.{i}.DstIpNetwork": [
        "RW",
        "string(64)"
    ],
    "Device.Ethernet.IpRoute.{i}.PrefixLength": [
        "RW",
        "unsignedInt[0:128]"
    ],
    "Device.Ethernet.IpRoute.{i}.GatewayIpAddress": [
        "RW",
        "string(64)"
    ],
    "Device.Ethernet.IpRoute.{i}.InterfaceName": [
        "RW",
        "string"
    ],
    "Device.FAP.GPS.LockedLatitude": [
        "R",
        "int[-90000000:90000000]"
    ],
    "Device.FAP.GPS.LockedLongitude": [
        "R",
        "int[-180000000:180000000]"
    ],
    "Device.FAP.GPS.NumberOfSatellites": [
        "R",
        "unsignedInt"
    ],
    "Device.FAP.MRMgmt.Config.{i}.UserLabel": [
        "RW",
        "string"
    ],
    "Device.FAP.MRMgmt.Config.{i}.MrEnable": [
        "RW",
        "boolean"
    ],
    "Device.FAP.MRMgmt.Config.{i}.MrUrl": [
        "RW",
        "string(256)"
    ],
    "Device.FAP.MRMgmt.Config.{i}.MrUsername": [
        "RW",
        "string(256)"
    ],
    "Device.FAP.MRMgmt.Config.{i}.MrPassword": [
        "RW",
        "string(256)"
    ],
    "Device.FAP.MRMgmt.Config.{i}.MeasureType": [
        "RW",
        "string"
    ],
    "Device.FAP.MRMgmt.Config.{i}.OmcName": [
        "RW",
        "string"
    ],
    "Device.FAP.MRMgmt.Config.{i}.MRNCGIList": [
        "RW",
        "string"
    ],
    "Device.FAP.MRMgmt.Config.{i}.SamplePeriod": [
        "RW",
        "unsignedInt"
    ],
    "Device.FAP.MRMgmt.Config.{i}.UploadPeriod": [
        "RW",
        "unsignedInt"
    ],
    "Device.FAP.MRMgmt.Config.{i}.SampleBeginTime": [
        "RW",
        "dateTime"
    ],
    "Device.FAP.MRMgmt.Config.{i}.SampleEndTime": [
        "RW",
        "dateTime"
    ],
    "Device.FAP.MRMgmt.Config.{i}.PrbNum": [
        "RW",
        "string"
    ],
    "Device.FAP.MRMgmt.Config.{i}.SubFrameNum": [
        "RW",
        "string"
    ],
    "Device.FAP.MRMgmt.Config.{i}.MeasureItems": [
        "RW",
        "string"
    ],
    "Device.FAP.PerfMgmt.Config.{i}.Enable": [
        "RW",
        "boolean"
    ],
    "Device.FAP.PerfMgmt.Config.{i}.Alias": [
        "RW",
        "string(64)"
    ],
    "Device.FAP.PerfMgmt.Config.{i}.URL": [
        "RW",
        "string(256)"
    ],
    "Device.FAP.PerfMgmt.Config.{i}.Username": [
        "RW",
        "string(256)"
    ],
    "Device.FAP.PerfMgmt.Config.{i}.Password": [
        "RW",
        "string(256)"
    ],
    "Device.FAP.PerfMgmt.Config.{i}.PeriodicUploadInterval": [
        "RW",
        "unsignedInt[1:65535]"
    ],
    "Device.FAP.PerfMgmt.Config.{i}.PeriodicUploadTime": [
        "RW",
        "dateTime"
    ],
    "Device.FAP.PerfMgmt.Config.{i}.ReplenishEnable": [
        "RW",
        "boolean"
    ],
    "Device.FAP.PerfMgmt.Config.{i}.ReplenishStartTime": [
        "RW",
        "dateTime"
    ],
    "Device.FAP.PerfMgmt.Config.{i}.ReplenishEndTime": [
        "RW",
        "dateTime"
    ],
    "Device.FAP.SCMgmt.Config.{i}.SCEnable": [
        "RW",
        "boolean"
    ],
    "Device.FAP.SCMgmt.Config.{i}.SCIPAddress": [
        "RW",
        "string(64)"
    ],
    "Device.FAP.SCMgmt.Config.{i}.SCPort": [
        "RW",
        "string"
    ],
    "Device.FAP.SCMgmt.Config.{i}.SCLoginID": [
        "RW",
        "string(256)"
    ],
    "Device.FAP.SCMgmt.Config.{i}.SCPassword": [
        "RW",
        "string(256)"
    ],
    "Device.FAP.SCMgmt.Config.{i}.SCNCGIList": [
        "RW",
        "string"
    ],
    "Device.FAP.SCMgmt.Config.{i}.SCGID": [
        "R",
        "string"
    ],
    "Device.FAP.SCMgmt.Config.{i}.P2PNEMode": [
        "RW",
        "unsignedInt[0:2]"
    ],
    "Device.FAP.SCMgmt.Config.{i}.SamplePeriod": [
        "RW",
        "unsignedInt"
    ],
    "Device.FAP.SCMgmt.Config.{i}.MaxUEs": [
        "RW",
        "unsignedInt"
    ],
    "Device.FAP.SCMgmt.Config.{i}.SCSamplingTimeType": [
        "RW",
        "unsignedInt[0:2]"
    ],
    "Device.FAP.SCMgmt.Config.{i}.SCSamplingBeginTime": [
        "RW",
        "dateTime"
    ],
    "Device.FAP.SCMgmt.Config.{i}.SCSamplingEndTime": [
        "RW",
        "dateTime"
    ],
    "Device.FAP.SCMgmt.Config.{i}.SCDatePeriod": [
        "RW",
        "string"
    ],
    "Device.FAP.SCMgmt.Config.{i}.SCTimePeriod1": [
        "RW",
        "string"
    ],
    "Device.FAP.SCMgmt.Config.{i}.SCTimePeriod2": [
        "RW",
        "string"
    ],
    "Device.FAP.SCMgmt.Config.{i}.SCTimePeriod3": [
        "RW",
        "string"
    ],
    "Device.FAP.SCMgmt.Config.{i}.SCTimePeriod4": [
        "RW",
        "string"
    ],
    "Device.FAP.SCMgmt.Config.{i}.SCTimePeriod5": [
        "RW",
        "string"
    ],
    "Device.FAP.SCMgmt.Config.{i}.UuEnable": [
        "RW",
        "boolean"
    ],
    "Device.FAP.SCMgmt.Config.{i}.UuAllEnable": [
        "RW",
        "boolean"
    ],
    "Device.FAP.SCMgmt.Config.{i}.UuRRCSetupRequestEnable": [
        "RW",
        "boolean"
    ],
    "Device.FAP.SCMgmt.Config.{i}.UuRRCSetupEnable": [
        "RW",
        "boolean"
    ],
    "Device.FAP.SCMgmt.Config.{i}.UuRRCSetupCompleteEnable": [
        "RW",
        "boolean"
    ],
    "Device.FAP.SCMgmt.Config.{i}.UuRRCRejectEnable": [
        "RW",
        "boolean"
    ],
    "Device.FAP.SCMgmt.Config.{i}.UuSecurityModeCommandEnable": [
        "RW",
        "boolean"
    ],
    "Device.FAP.SCMgmt.Config.{i}.UuSecurityModeCompleteEnable": [
        "RW",
        "boolean"
    ],
    "Device.FAP.SCMgmt.Config.{i}.UuSecurityModeFailureEnable": [
        "RW",
        "boolean"
    ],
    "Device.FAP.SCMgmt.Config.{i}.UuRRCReconfigurationEnable": [
        "RW",
        "boolean"
    ],
    "Device.FAP.SCMgmt.Config.{i}.UuRRCReconfigurationCompleteEnable": [
        "RW",
        "boolean"
    ],
    "Device.FAP.SCMgmt.Config.{i}.UuCounterCheckEnable": [
        "RW",
        "boolean"
    ],
    "Device.FAP.SCMgmt.Config.{i}.UuCounterCheckResponseEnable": [
        "RW",
        "boolean"
    ],
    "Device.FAP.SCMgmt.Config.{i}.UuRRCReestablishmentRequestEnable": [
        "RW",
        "boolean"
    ],
    "Device.FAP.SCMgmt.Config.{i}.UuRRCReestablishmentEnable": [
        "RW",
        "boolean"
    ],
    "Device.FAP.SCMgmt.Config.{i}.UuRRCReestablishmentCompleteEnable": [
        "RW",
        "boolean"
    ],
    "Device.FAP.SCMgmt.Config.{i}.UuRRCReleaseEnable": [
        "RW",
        "boolean"
    ],
    "Device.FAP.SCMgmt.Config.{i}.UuRRCResumeRequestEnable": [
        "RW",
        "boolean"
    ],
    "Device.FAP.SCMgmt.Config.{i}.UuRRCResumeEnable": [
        "RW",
        "boolean"
    ],
    "Device.FAP.SCMgmt.Config.{i}.UuRRCResumeCompleteEnable": [
        "RW",
        "boolean"
    ],
    "Device.FAP.SCMgmt.Config.{i}.UuMobilityFromNRCommandEnable": [
        "RW",
        "boolean"
    ],
    "Device.FAP.SCMgmt.Config.{i}.UuMeasurementReportEnable": [
        "RW",
        "boolean"
    ],
    "Device.FAP.SCMgmt.Config.{i}.UuLocationMeasurementIndicationEnable": [
        "RW",
        "boolean"
    ],
    "Device.FAP.SCMgmt.Config.{i}.UuUECapabilityEnquiryEnable": [
        "RW",
        "boolean"
    ],
    "Device.FAP.SCMgmt.Config.{i}.UuUECapabilityInformationEnable": [
        "RW",
        "boolean"
    ],
    "Device.FAP.SCMgmt.Config.{i}.UuDLInformationTransferEnable": [
        "RW",
        "boolean"
    ],
    "Device.FAP.SCMgmt.Config.{i}.UuULInformationTransferEnable": [
        "RW",
        "boolean"
    ],
    "Device.FAP.SCMgmt.Config.{i}.UuSCGFailureInformationNREnable": [
        "RW",
        "boolean"
    ],
    "Device.FAP.SCMgmt.Config.{i}.UuUEAssistanceInformationEnable": [
        "RW",
        "boolean"
    ],
    "Device.FAP.SCMgmt.Config.{i}.X2Enable": [
        "RW",
        "boolean"
    ],
    "Device.FAP.SCMgmt.Config.{i}.X2AllEnable": [
        "RW",
        "boolean"
    ],
    "Device.FAP.SCMgmt.Config.{i}.X2EN-DCX2SETUPREQUESTEnable": [
        "RW",
        "boolean"
    ],
    "Device.FAP.SCMgmt.Config.{i}.X2EN-DCX2SETUPRESPONSEEnable": [
        "RW",
        "boolean"
    ],
    "Device.FAP.SCMgmt.Config.{i}.X2EN-DCX2SETUPFAILUREEnable": [
        "RW",
        "boolean"
    ],
    "Device.FAP.SCMgmt.Config.{i}.X2EN-DCCONFIGURATIONUPDATEEnable": [
        "RW",
        "boolean"
    ],
    "Device.FAP.SCMgmt.Config.{i}.X2EN-DCCONFIGURATIONUPDATEACKNOWLEDGEEnable": [
        "RW",
        "boolean"
    ],
    "Device.FAP.SCMgmt.Config.{i}.X2EN-DCCONFIGURATIONUPDATEFAILUREEnable": [
        "RW",
        "boolean"
    ],
    "Device.FAP.SCMgmt.Config.{i}.X2EN-DCCELLACTIVATIONREQUESTEnable": [
        "RW",
        "boolean"
    ],
    "Device.FAP.SCMgmt.Config.{i}.X2EN-DCCELLACTIVATIONRESPONSEEnable": [
        "RW",
        "boolean"
    ],
    "Device.FAP.SCMgmt.Config.{i}.X2EN-DCCELLACTIVATIONFAILUREEnable": [
        "RW",
        "boolean"
    ],
    "Device.FAP.SCMgmt.Config.{i}.X2SGNBADDITIONREQUESTEnable": [
        "RW",
        "boolean"
    ],
    "Device.FAP.SCMgmt.Config.{i}.X2SGNBADDITIONREQUESTACKNOWLEDGEEnable": [
        "RW",
        "boolean"
    ],
    "Device.FAP.SCMgmt.Config.{i}.X2SGNBADDITIONREQUESTREJECTEnable": [
        "RW",
        "boolean"
    ],
    "Device.FAP.SCMgmt.Config.{i}.X2SGNBRECONFIGURATIONCOMPLETEEnable": [
        "RW",
        "boolean"
    ],
    "Device.FAP.SCMgmt.Config.{i}.X2SGNBMODIFICATIONREQUESTEnable": [
        "RW",
        "boolean"
    ],
    "Device.FAP.SCMgmt.Config.{i}.X2SGNBMODIFICATIONREQUESTACKNOWLEDGEEnable": [
        "RW",
        "boolean"
    ],
    "Device.FAP.SCMgmt.Config.{i}.X2SGNBMODIFICATIONREQUESTREJECTEnable": [
        "RW",
        "boolean"
    ],
    "Device.FAP.SCMgmt.Config.{i}.X2SGNBMODIFICATIONREQUIREDEnable": [
        "RW",
        "boolean"
    ],
    "Device.FAP.SCMgmt.Config.{i}.X2SGNBMODIFICATIONCONFIRMEnable": [
        "RW",
        "boolean"
    ],
    "Device.FAP.SCMgmt.Config.{i}.X2SGNBMODIFICATIONREFUSEEnable": [
        "RW",
        "boolean"
    ],
    "Device.FAP.SCMgmt.Config.{i}.X2SGNBCHANGEREQUIREDEnable": [
        "RW",
        "boolean"
    ],
    "Device.FAP.SCMgmt.Config.{i}.X2SGNBCHANGECONFIRMEnable": [
        "RW",
        "boolean"
    ],
    "Device.FAP.SCMgmt.Config.{i}.X2SGNBCHANGEREFUSEEnable": [
        "RW",
        "boolean"
    ],
    "Device.FAP.SCMgmt.Config.{i}.X2SGNBRELEASEREQUESTEnable": [
        "RW",
        "boolean"
    ],
    "Device.FAP.SCMgmt.Config.{i}.X2SGNBRELEASEREQUESTACKNOWLEDGEEnable": [
        "RW",
        "boolean"
    ],
    "Device.FAP.SCMgmt.Config.{i}.X2SGNBRELEASEREQUESTREJECTEnable": [
        "RW",
        "boolean"
    ],
    "Device.FAP.SCMgmt.Config.{i}.X2SGNBRELEASEREQUIREDEnable": [
        "RW",
        "boolean"
    ],
    "Device.FAP.SCMgmt.Config.{i}.X2SGNBRELEASECONFIRMEnable": [
        "RW",
        "boolean"
    ],
    "Device.FAP.SCMgmt.Config.{i}.X2SGNBCOUNTERCHECKREQUESTEnable": [
        "RW",
        "boolean"
    ],
    "Device.FAP.SCMgmt.Config.{i}.X2RRCTRANSFEREnable": [
        "RW",
        "boolean"
    ],
    "Device.FAP.SCMgmt.Config.{i}.X2SECONDARYRATDATAUSAGEREPORTEnable": [
        "RW",
        "boolean"
    ],
    "Device.FAP.SCMgmt.Config.{i}.X2PARTIALRESETREQUIREDEnable": [
        "RW",
        "boolean"
    ],
    "Device.FAP.SCMgmt.Config.{i}.X2PARTIALRESETCONFIRMEnable": [
        "RW",
        "boolean"
    ],
    "Device.FAP.SCMgmt.Config.{i}.X2E-UTRA-NRCELLRESOURCECOORDINATIONREQUESTEnable": [
        "RW",
        "boolean"
    ],
    "Device.FAP.SCMgmt.Config.{i}.X2E-UTRA-NRCELLRESOURCECOORDINATIONRESPONSEEnable": [
        "RW",
        "boolean"
    ],
    "Device.FAP.SCMgmt.Config.{i}.X2SGNBACTIVITYNOTIFICATIONEnable": [
        "RW",
        "boolean"
    ],
    "Device.FAP.SCMgmt.Config.{i}.XnEnable": [
        "RW",
        "boolean"
    ],
    "Device.FAP.SCMgmt.Config.{i}.XnAllEnable": [
        "RW",
        "boolean"
    ],
    "Device.FAP.SCMgmt.Config.{i}.XnHANDOVERREQUESTEnable": [
        "RW",
        "boolean"
    ],
    "Device.FAP.SCMgmt.Config.{i}.XnHANDOVERREQUESTACKNOWLEDGEEnable": [
        "RW",
        "boolean"
    ],
    "Device.FAP.SCMgmt.Config.{i}.XnHANDOVERPREPARATIONFAILUREEnable": [
        "RW",
        "boolean"
    ],
    "Device.FAP.SCMgmt.Config.{i}.XnSNSTATUSTRANSFEREnable": [
        "RW",
        "boolean"
    ],
    "Device.FAP.SCMgmt.Config.{i}.XnHANDOVERCANCELEnable": [
        "RW",
        "boolean"
    ],
    "Device.FAP.SCMgmt.Config.{i}.XnRETRIEVEUECONTEXTREQUESTEnable": [
        "RW",
        "boolean"
    ],
    "Device.FAP.SCMgmt.Config.{i}.XnRETRIEVEUECONTEXTRESPONSEEnable": [
        "RW",
        "boolean"
    ],
    "Device.FAP.SCMgmt.Config.{i}.XnRETRIEVEUECONTEXTFAILUREEnable": [
        "RW",
        "boolean"
    ],
    "Device.FAP.SCMgmt.Config.{i}.XnRANPAGINGEnable": [
        "RW",
        "boolean"
    ],
    "Device.FAP.SCMgmt.Config.{i}.XnUADDRESSINDICATIONEnable": [
        "RW",
        "boolean"
    ],
    "Device.FAP.SCMgmt.Config.{i}.XnUEContextReleaseEnable": [
        "RW",
        "boolean"
    ],
    "Device.FAP.SCMgmt.Config.{i}.XnS-NODEADDITIONREQUESTEnable": [
        "RW",
        "boolean"
    ],
    "Device.FAP.SCMgmt.Config.{i}.XnS-NODEADDITIONREQUESTACKNOWLEDGEEnable": [
        "RW",
        "boolean"
    ],
    "Device.FAP.SCMgmt.Config.{i}.XnS-NODEADDITIONREQUESTREJECTEnable": [
        "RW",
        "boolean"
    ],
    "Device.FAP.SCMgmt.Config.{i}.XnSENBRECONFIGURATIONCOMPLETEEnable": [
        "RW",
        "boolean"
    ],
    "Device.FAP.SCMgmt.Config.{i}.XnS-NODEMODIFICATIONREQUESTEnable": [
        "RW",
        "boolean"
    ],
    "Device.FAP.SCMgmt.Config.{i}.XnS-NODEMODIFICATIONREQUESTACKNOWLEDGEEnable": [
        "RW",
        "boolean"
    ],
    "Device.FAP.SCMgmt.Config.{i}.XnS-NODEMODIFICATIONREQUESTREJECTEnable": [
        "RW",
        "boolean"
    ],
    "Device.FAP.SCMgmt.Config.{i}.XnS-NODEMODIFICATIONREQUIREDEnable": [
        "RW",
        "boolean"
    ],
    "Device.FAP.SCMgmt.Config.{i}.XnS-NODEMODIFICATIONCONFIRMEnable": [
        "RW",
        "boolean"
    ],
    "Device.FAP.SCMgmt.Config.{i}.XnS-NODEMODIFICATIONREFUSEEnable": [
        "RW",
        "boolean"
    ],
    "Device.FAP.SCMgmt.Config.{i}.XnS-NODECHANGEREQUIREDEnable": [
        "RW",
        "boolean"
    ],
    "Device.FAP.SCMgmt.Config.{i}.XnS-NODECHANGECONFIRMEnable": [
        "RW",
        "boolean"
    ],
    "Device.FAP.SCMgmt.Config.{i}.XnS-NODECHANGEREFUSEEnable": [
        "RW",
        "boolean"
    ],
    "Device.FAP.SCMgmt.Config.{i}.XnS-NODERELEASEREQUESTEnable": [
        "RW",
        "boolean"
    ],
    "Device.FAP.SCMgmt.Config.{i}.XnS-NODERELEASEREQUESTACKNOWLEDGEEnable": [
        "RW",
        "boolean"
    ],
    "Device.FAP.SCMgmt.Config.{i}.XnS-NODERELEASEREJECTEnable": [
        "RW",
        "boolean"
    ],
    "Device.FAP.SCMgmt.Config.{i}.XnS-NODERELEASEREQUIREDEnable": [
        "RW",
        "boolean"
    ],
    "Device.FAP.SCMgmt.Config.{i}.XnS-NODERELEASECONFIRMEnable": [
        "RW",
        "boolean"
    ],
    "Device.FAP.SCMgmt.Config.{i}.XnS-NODECOUNTERCHECKREQUESTEnable": [
        "RW",
        "boolean"
    ],
    "Device.FAP.SCMgmt.Config.{i}.XnRRCTRANSFEREnable": [
        "RW",
        "boolean"
    ],
    "Device.FAP.SCMgmt.Config.{i}.XnNOTIFICATIONCONTROLINDICATIONEnable": [
        "RW",
        "boolean"
    ],
    "Device.FAP.SCMgmt.Config.{i}.XnACTIVITYNOTIFICATIONEnable": [
        "RW",
        "boolean"
    ],
    "Device.FAP.SCMgmt.Config.{i}.XnE-UTRA-NRCELLRESOURCECOORDINATIONREQUESTEnable": [
        "RW",
        "boolean"
    ],
    "Device.FAP.SCMgmt.Config.{i}.XnE-UTRA-NRCELLRESOURCECOORDINATIONRESPONSEEnable": [
        "RW",
        "boolean"
    ],
    "Device.FAP.SCMgmt.Config.{i}.XnXNSETUPREQUESTEnable": [
        "RW",
        "boolean"
    ],
    "Device.FAP.SCMgmt.Config.{i}.XnXNSETUPRESPONSEEnable": [
        "RW",
        "boolean"
    ],
    "Device.FAP.SCMgmt.Config.{i}.XnXNSETUPFAILUREEnable": [
        "RW",
        "boolean"
    ],
    "Device.FAP.SCMgmt.Config.{i}.XnNG-RANNODECONFIGURATIONUPDATEEnable": [
        "RW",
        "boolean"
    ],
    "Device.FAP.SCMgmt.Config.{i}.XnNG-RANNODECONFIGURATIONUPDATEACKNOWLEDGEEnable": [
        "RW",
        "boolean"
    ],
    "Device.FAP.SCMgmt.Config.{i}.XnNG-RANNODECONFIGURATIONUPDATEFAILUREEnable": [
        "RW",
        "boolean"
    ],
    "Device.FAP.SCMgmt.Config.{i}.XnCELLACTIVATIONREQUESTEnable": [
        "RW",
        "boolean"
    ],
    "Device.FAP.SCMgmt.Config.{i}.XnCELLACTIVATIONRESPONSEEnable": [
        "RW",
        "boolean"
    ],
    "Device.FAP.SCMgmt.Config.{i}.XnCELLACTIVATIONFAILUREEnable": [
        "RW",
        "boolean"
    ],
    "Device.FAP.SCMgmt.Config.{i}.XnRESETREQUESTEnable": [
        "RW",
        "boolean"
    ],
    "Device.FAP.SCMgmt.Config.{i}.XnRESETRESPONSEEnable": [
        "RW",
        "boolean"
    ],
    "Device.FAP.SCMgmt.Config.{i}.XnERRORINDICATIONEnable": [
        "RW",
        "boolean"
    ],
    "Device.FAP.SCMgmt.Config.{i}.XnXNREMOVALREQUESTEnable": [
        "RW",
        "boolean"
    ],
    "Device.FAP.SCMgmt.Config.{i}.XnXNREMOVALRESPONSEEnable": [
        "RW",
        "boolean"
    ],
    "Device.FAP.SCMgmt.Config.{i}.XnXNREMOVALFAILUREEnable": [
        "RW",
        "boolean"
    ],
    "Device.FAP.SCMgmt.Config.{i}.UuExtendEnable": [
        "RW",
        "boolean"
    ],
    "Device.FAP.SCMgmt.Config.{i}.UuExtendAllEnable": [
        "RW",
        "boolean"
    ],
    "Device.FAP.SCMgmt.Config.{i}.UuExtendPHREnable": [
        "RW",
        "boolean"
    ],
    "Device.FAP.SCMgmt.Config.{i}.UuExtendULSINREnable": [
        "RW",
        "boolean"
    ],
    "Device.FAP.SCMgmt.Config.{i}.UuExtendTAEnable": [
        "RW",
        "boolean"
    ],
    "Device.FAP.SCMgmt.Config.{i}.UuExtendCQIEnable": [
        "RW",
        "boolean"
    ],
    "Device.FAP.SCMgmt.Config.{i}.UuExtendgNBReceivedInterfereEnable": [
        "RW",
        "boolean"
    ],
    "Device.FAP.SCMgmt.Config.{i}.UuExtendDtchPrbAssnUlEnable": [
        "RW",
        "boolean"
    ],
    "Device.FAP.SCMgmt.Config.{i}.UuExtendDtchPrbTotUlEnable": [
        "RW",
        "boolean"
    ],
    "Device.FAP.SCMgmt.Config.{i}.UuExtendDtchPrbAssnDlEnable": [
        "RW",
        "boolean"
    ],
    "Device.FAP.SCMgmt.Config.{i}.UuExtendDtchPrbTotDlEnable": [
        "RW",
        "boolean"
    ],
    "Device.FaultMgmt.SupportedAlarmNumberOfEntries": [
        "R",
        "unsignedInt"
    ],
    "Device.FaultMgmt.MaxCurrentAlarmEntries": [
        "R",
        "unsignedInt"
    ],
    "Device.FaultMgmt.CurrentAlarmNumberOfEntries": [
        "R",
        "unsignedInt"
    ],
    "Device.FaultMgmt.HistoryEventNumberOfEntries": [
        "R",
        "unsignedInt"
    ],
    "Device.FaultMgmt.ExpeditedEventNumberOfEntries": [
        "R",
        "unsignedInt"
    ],
    "Device.FaultMgmt.QueuedEventNumberOfEntries": [
        "R",
        "unsignedInt"
    ],
    "Device.FaultMgmt.SupportedAlarm.{i}.EventType": [
        "R",
        "string(64)"
    ],
    "Device.FaultMgmt.SupportedAlarm.{i}.ProbableCause": [
        "R",
        "string(64)"
    ],
    "Device.FaultMgmt.SupportedAlarm.{i}.SpecificProblem": [
        "R",
        "string(128)"
    ],
    "Device.FaultMgmt.SupportedAlarm.{i}.PerceivedSeverity": [
        "R",
        "string"
    ],
    "Device.FaultMgmt.SupportedAlarm.{i}.ReportingMechanism": [
        "RW",
        "string"
    ],
    "Device.FaultMgmt.CurrentAlarm.{i}.AlarmIdentifier": [
        "R",
        "string(20)"
    ],
    "Device.FaultMgmt.CurrentAlarm.{i}.AlarmRaisedTime": [
        "R",
        "dateTime"
    ],
    "Device.FaultMgmt.CurrentAlarm.{i}.AlarmChangedTime": [
        "R",
        "dateTime"
    ],
    "Device.FaultMgmt.CurrentAlarm.{i}.FaultLocation": [
        "R",
        "string(512)"
    ],
    "Device.FaultMgmt.CurrentAlarm.{i}.ManagedObjectInstance": [
        "R",
        "string(512)"
    ],
    "Device.FaultMgmt.CurrentAlarm.{i}.EventType": [
        "R",
        "string(64)"
    ],
    "Device.FaultMgmt.CurrentAlarm.{i}.ProbableCause": [
        "R",
        "string(64)"
    ],
    "Device.FaultMgmt.CurrentAlarm.{i}.SpecificProblem": [
        "R",
        "string(128)"
    ],
    "Device.FaultMgmt.CurrentAlarm.{i}.PerceivedSeverity": [
        "R",
        "string"
    ],
    "Device.FaultMgmt.CurrentAlarm.{i}.AdditionalText": [
        "R",
        "string(256)"
    ],
    "Device.FaultMgmt.CurrentAlarm.{i}.AdditionalInformation": [
        "R",
        "string(256)"
    ],
    "Device.FaultMgmt.HistoryEvent.{i}.EventTime": [
        "R",
        "dateTime"
    ],
    "Device.FaultMgmt.HistoryEvent.{i}.AlarmIdentifier": [
        "R",
        "string(20)"
    ],
    "Device.FaultMgmt.HistoryEvent.{i}.NotificationType": [
        "R",
        "string"
    ],
    "Device.FaultMgmt.HistoryEvent.{i}.FaultLocation": [
        "R",
        "string(512)"
    ],
    "Device.FaultMgmt.HistoryEvent.{i}.ManagedObjectInstance": [
        "R",
        "string(512)"
    ],
    "Device.FaultMgmt.HistoryEvent.{i}.EventType": [
        "R",
        "string(64)"
    ],
    "Device.FaultMgmt.HistoryEvent.{i}.ProbableCause": [
        "R",
        "string(64)"
    ],
    "Device.FaultMgmt.HistoryEvent.{i}.SpecificProblem": [
        "R",
        "string(128)"
    ],
    "Device.FaultMgmt.HistoryEvent.{i}.PerceivedSeverity": [
        "R",
        "string"
    ],
    "Device.FaultMgmt.HistoryEvent.{i}.AdditionalText": [
        "R",
        "string(256)"
    ],
    "Device.FaultMgmt.HistoryEvent.{i}.AdditionalInformation": [
        "R",
        "string(256)"
    ],
    "Device.FaultMgmt.ExpeditedEvent.{i}.EventTime": [
        "R",
        "dateTime"
    ],
    "Device.FaultMgmt.ExpeditedEvent.{i}.AlarmIdentifier": [
        "R",
        "string(20)"
    ],
    "Device.FaultMgmt.ExpeditedEvent.{i}.NotificationType": [
        "R",
        "string"
    ],
    "Device.FaultMgmt.ExpeditedEvent.{i}.FaultLocation": [
        "R",
        "string(512)"
    ],
    "Device.FaultMgmt.ExpeditedEvent.{i}.ManagedObjectInstance": [
        "R",
        "string(512)"
    ],
    "Device.FaultMgmt.ExpeditedEvent.{i}.EventType": [
        "R",
        "string(64)"
    ],
    "Device.FaultMgmt.ExpeditedEvent.{i}.ProbableCause": [
        "R",
        "string(64)"
    ],
    "Device.FaultMgmt.ExpeditedEvent.{i}.SpecificProblem": [
        "R",
        "string(128)"
    ],
    "Device.FaultMgmt.ExpeditedEvent.{i}.PerceivedSeverity": [
        "R",
        "string"
    ],
    "Device.FaultMgmt.ExpeditedEvent.{i}.AdditionalText": [
        "R",
        "string(256)"
    ],
    "Device.FaultMgmt.ExpeditedEvent.{i}.AdditionalInformation": [
        "R",
        "string(256)"
    ],
    "Device.FaultMgmt.QueuedEvent.{i}.EventTime": [
        "R",
        "dateTime"
    ],
    "Device.FaultMgmt.QueuedEvent.{i}.AlarmIdentifier": [
        "R",
        "string(20)"
    ],
    "Device.FaultMgmt.QueuedEvent.{i}.NotificationType": [
        "R",
        "string"
    ],
    "Device.FaultMgmt.QueuedEvent.{i}.FaultLocation": [
        "R",
        "string(512)"
    ],
    "Device.FaultMgmt.QueuedEvent.{i}.ManagedObjectInstance": [
        "R",
        "string(512)"
    ],
    "Device.FaultMgmt.QueuedEvent.{i}.EventType": [
        "R",
        "string(64)"
    ],
    "Device.FaultMgmt.QueuedEvent.{i}.ProbableCause": [
        "R",
        "string(64)"
    ],
    "Device.FaultMgmt.QueuedEvent.{i}.SpecificProblem": [
        "R",
        "string(128)"
    ],
    "Device.FaultMgmt.QueuedEvent.{i}.PerceivedSeverity": [
        "R",
        "string"
    ],
    "Device.FaultMgmt.QueuedEvent.{i}.AdditionalText": [
        "R",
        "string(256)"
    ],
    "Device.FaultMgmt.QueuedEvent.{i}.AdditionalInformation": [
        "R",
        "string(256)"
    ],
    "Device.LogMgmt.PeriodicUploadEnable": [
        "RW",
        "boolean"
    ],
    "Device.LogMgmt.URL": [
        "RW",
        "string(256)"
    ],
    "Device.LogMgmt.Username": [
        "RW",
        "string(256)"
    ],
    "Device.LogMgmt.Password": [
        "RW",
        "string(256)"
    ],
    "Device.LogMgmt.PeriodicUploadInterval": [
        "RW",
        "unsignedInt[1:65535]"
    ],
    "Device.LogMgmt.LogLevel": [
        "RW",
        "string(64)"
    ],
    "Device.ManagementServer.URL": [
        "RW",
        "string(256)"
    ],
    "Device.ManagementServer.Username": [
        "RW",
        "string(256)"
    ],
    "Device.ManagementServer.Password": [
        "RW",
        "string(256)"
    ],
    "Device.ManagementServer.PeriodicInformEnable": [
        "RW",
        "boolean"
    ],
    "Device.ManagementServer.PeriodicInformTime": [
        "RW",
        " dateTime"
    ],
    "Device.ManagementServer.PeriodicInformInterval": [
        "RW",
        "unsignedInt[1:]"
    ],
    "Device.ManagementServer.ParameterKey": [
        "R",
        "string(32)"
    ],
    "Device.ManagementServer.ConnectionRequestURL": [
        "R",
        "string(256)"
    ],
    "Device.ManagementServer.ConnectionRequestUsername": [
        "RW",
        "string(256)"
    ],
    "Device.ManagementServer.ConnectionRequestPassword": [
        "RW",
        "string(256)"
    ],
    "Device.ManagementServer.UDPConnectionRequestAddress": [
        "R",
        "string(256)"
    ],
    "Device.ManagementServer.STUNEnable": [
        "RW",
        "boolean"
    ],
    "Device.ManagementServer.STUNServerAddress": [
        "RW",
        "string(256)"
    ],
    "Device.ManagementServer.STUNServerPort": [
        "RW",
        "unsignedInt[0:65535]"
    ],
    "Device.ManagementServer.STUNUsername": [
        "RW",
        "string(256)"
    ],
    "Device.ManagementServer.STUNPassword": [
        "RW",
        "string(256)"
    ],
    "Device.ManagementServer.STUNMaximumKeepAlivePeriod": [
        "RW",
        "int[-1:65535]"
    ],
    "Device.ManagementServer.STUNMinimumKeepAlivePeriod": [
        "RW",
        "unsignedInt[0:65535]"
    ],
    "Device.ManagementServer.NATDetected": [
        "R",
        "boolean"
    ],
    "Device.Services.FAPService.{i}.FAPControl.NR.AMFPoolConfigParam.{i}.AmfName": [
        "R",
        "string(150)"
    ],
    "Device.Services.FAPService.{i}.FAPControl.NR.AMFPoolConfigParam.{i}.PLMNID": [
        "RW",
        "string(6)"
    ],
    "Device.Services.FAPService.{i}.FAPControl.NR.AMFPoolConfigParam.{i}.GUAMI.{i}.AmfRegionID": [
        "R",
        "string(8)"
    ],
    "Device.Services.FAPService.{i}.FAPControl.NR.AMFPoolConfigParam.{i}.GUAMI.{i}.AmfSetID": [
        "R",
        "string(10)"
    ],
    "Device.Services.FAPService.{i}.FAPControl.NR.AMFPoolConfigParam.{i}.GUAMI.{i}.AmfPointer": [
        "R",
        "string(6)"
    ],
    "Device.Services.FAPService.{i}.FAPControl.NR.AMFPoolConfigParam.{i}.RelativeAmfCapacity": [
        "R",
        "unsignedInt[0:255]"
    ],
    "Device.Services.FAPService.{i}.FAPControl.NR.AMFPoolConfigParam.{i}.AmfIP1": [
        "RW",
        "string(64)"
    ],
    "Device.Services.FAPService.{i}.FAPControl.NR.AMFPoolConfigParam.{i}.AmfIP2": [
        "RW",
        "string(64)"
    ],
    "Device.Services.FAPService.{i}.FAPControl.NR.XnIpAddrMapInfo.{i}.TAISupportList.{i}.TAC": [
        "R",
        "string(24)"
    ],
    "Device.Services.FAPService.{i}.FAPControl.NR.XnIpAddrMapInfo.{i}.TAISupportList.{i}.BroadcastPLMNs.{i}.PLMNID": [
        "R",
        "string(6)"
    ],
    "Device.Services.FAPService.{i}.FAPControl.NR.XnIpAddrMapInfo.{i}.gNBID": [
        "RW",
        "unsignedInt"
    ],
    "Device.Services.FAPService.{i}.FAPControl.NR.XnIpAddrMapInfo.{i}.RemoteAddress": [
        "RW",
        "string(64)"
    ],
    "Device.Services.FAPService.{i}.FAPControl.NR.XnIpAddrMapInfo.{i}.SubnetMask": [
        "R",
        "string(64)"
    ],
    "Device.Services.FAPService.{i}.FAPControl.NR.XnIpAddrMapInfo.{i}.LocalAddress": [
        "R",
        "string(64)"
    ],
    "Device.Services.FAPService.{i}.FAPControl.NR.RAN.Common.gNBIdLength": [
        "RW",
        "unsignedint[22:32]"
    ],
    "Device.Services.FAPService.{i}.FAPControl.NR.RAN.Common.gNBId": [
        "RW",
        "unsignedInt[0:\u202d4294967295\u202c]"
    ],
    "Device.Services.FAPService.{i}.FAPControl.NR.RAN.Common.gNBName": [
        "RW",
        "string(150)"
    ],
    "Device.Services.FAPService.{i}.FAPControl.NR.RAN.Common.AdminState": [
        "RW",
        "unsignedInt[1:3]"
    ],
    "Device.Services.FAPService.{i}.FAPControl.NR.SelfConfig.SONConfigParam.SONSysMode": [
        "RW",
        "string"
    ],
    "Device.Services.FAPService.{i}.FAPControl.NR.SelfConfig.SONConfigParam.SONWorkMode": [
        "RW",
        "string"
    ],
    "Device.Services.FAPService.{i}.FAPControl.NR.SelfConfig.SONConfigParam.PCI.Enable": [
        "RW",
        "boolean"
    ],
    "Device.Services.FAPService.{i}.FAPControl.NR.SelfConfig.SONConfigParam.PCIOptEnable": [
        "RW",
        "boolean"
    ],
    "Device.Services.FAPService.{i}.FAPControl.NR.SelfConfig.SONConfigParam.PCIReconfigWaitTime": [
        "RW",
        "unsignedInt"
    ],
    "Device.Services.FAPService.{i}.FAPControl.NR.SelfConfig.SONConfigParam.CandidateARFCNList": [
        "RW",
        "string(64)"
    ],
    "Device.Services.FAPService.{i}.FAPControl.NR.SelfConfig.SONConfigParam.CandidatePCIList": [
        "RW",
        "string(64)"
    ],
    "Device.Services.FAPService.{i}.FAPControl.NR.SelfConfig.SONConfigParam.ANR.Enable": [
        "RW",
        "boolean"
    ],
    "Device.Services.FAPService.{i}.FAPControl.NR.SelfConfig.SONConfigParam.ANR.InterFeqEnable": [
        "RW",
        "boolean"
    ],
    "Device.Services.FAPService.{i}.FAPControl.NR.SelfConfig.SONConfigParam.ANR.InterFeqCandidateARFCNList": [
        "RW",
        "string(64)"
    ],
    "Device.Services.FAPService.{i}.FAPControl.NR.SelfConfig.SONConfigParam.ANR.EUTRANEnable": [
        "RW",
        "boolean"
    ],
    "Device.Services.FAPService.{i}.FAPControl.NR.SelfConfig.SONConfigParam.ANR.BiNRCellEnable": [
        "RW",
        "boolean"
    ],
    "Device.Services.FAPService.{i}.FAPControl.NR.SelfConfig.SONConfigParam.ANR.RSRPReferenceEnable": [
        "RW",
        "boolean"
    ],
    "Device.Services.FAPService.{i}.FAPControl.NR.SelfConfig.SONConfigParam.ANR.A3RSRPOffset": [
        "RW",
        "unsignedInt[0:127]"
    ],
    "Device.Services.FAPService.{i}.FAPControl.NR.SelfConfig.SONConfigParam.ANR.RSRPThreshold": [
        "RW",
        "unsignedInt[0:127]"
    ],
    "Device.Services.FAPService.{i}.FAPControl.NR.SelfConfig.SONConfigParam.ANR.KPIPeriod": [
        "RW",
        "unsignedInt"
    ],
    "Device.Services.FAPService.{i}.FAPControl.NR.SelfConfig.SONConfigParam.ANR.AutoAdjustEnable": [
        "RW",
        "boolean"
    ],
    "Device.Services.FAPService.{i}.FAPControl.NR.SelfConfig.SONConfigParam.ANR.BlackList.NoHOThreshold": [
        "RW",
        "unsignedInt"
    ],
    "Device.Services.FAPService.{i}.FAPControl.NR.SelfConfig.SONConfigParam.ANR.BlackList.HOSuccessThreshold": [
        "RW",
        "unsignedInt[0:100]"
    ],
    "Device.Services.FAPService.{i}.FAPControl.NR.SelfConfig.SONConfigParam.ANR.AutoRemoveEnable": [
        "RW",
        "boolean"
    ],
    "Device.Services.FAPService.{i}.FAPControl.NR.SelfConfig.SONConfigParam.ANR.AutoRemovePeriod": [
        "RW",
        "unsignedInt"
    ],
    "Device.Services.FAPService.{i}.FAPControl.NR.SelfConfig.SONConfigParam.ANR.AutoRemoveMaxCell": [
        "RW",
        "unsignedInt"
    ],
    "Device.Services.FAPService.{i}.FAPControl.NR.SelfConfig.SONConfigParam.ARFCNEnable": [
        "RW",
        "boolean"
    ],
    "Device.Services.FAPService.{i}.FAPControl.NR.SelfConfig.SONConfigParam.MaxNRNeighbourCellNum": [
        "RW",
        "unsignedInt"
    ],
    "Device.Services.FAPService.{i}.FAPControl.NR.SelfConfig.SONConfigParam.MaxLTENeighbourCellNum": [
        "RW",
        "unsignedInt"
    ],
    "Device.Services.FAPService.{i}.FAPControl.NR.SelfConfig.SONConfigParam.ReSynCellEnable": [
        "RW",
        "boolean"
    ],
    "Device.Services.FAPService.{i}.FAPControl.NR.SelfConfig.SONConfigParam.PowerEnable": [
        "RW",
        "boolean"
    ],
    "Device.Services.FAPService.{i}.FAPControl.NR.SelfConfig.SONConfigParam.NRSnifferFreqBandList": [
        "RW",
        "string(64)"
    ],
    "Device.Services.FAPService.{i}.FAPControl.NR.SelfConfig.SONConfigParam.NRSnifferChannelList": [
        "RW",
        "string(64)"
    ],
    "Device.Services.FAPService.{i}.FAPControl.NR.SelfConfig.SONConfigParam.LTESnifferFreqBandList": [
        "RW",
        "string(64)"
    ],
    "Device.Services.FAPService.{i}.FAPControl.NR.SelfConfig.SONConfigParam.LTESnifferChannelList": [
        "RW",
        "string(64)"
    ],
    "Device.Services.FAPService.{i}.FAPControl.NR.SelfConfig.SONConfigParam.MROEnable": [
        "RW",
        "boolean"
    ],
    "Device.Services.FAPService.{i}.FAPControl.NR.SelfConfig.SONConfigParam.SHEnable": [
        "RW",
        "boolean"
    ],
    "Device.Services.FAPService.{i}.FAPControl.NR.SelfConfig.SONConfigParam.SyncMode": [
        "R",
        "string(64)"
    ],
    "Device.Services.FAPService.{i}.FAPControl.SelfConfig.Startup.Stage": [
        "R",
        "unsignedInt[1:3]"
    ],
    "Device.Services.FAPService.{i}.FAPControl.SelfConfig.Startup.Status": [
        "R",
        "unsignedInt[1:2]"
    ],
    "Device.Services.FAPService.{i}.FAPControl.SelfConfig.Startup.FailureCause": [
        "R",
        "string(512)"
    ],
    "Device.Services.FAPService.{i}.FAPControl.LocalBreakout.Enable": [
        "RW",
        "boolean"
    ],
    "Device.Services.FAPService.{i}.FAPControl.LocalBreakout.IpRules.Enable": [
        "RW",
        "boolean"
    ],
    "Device.Services.FAPService.{i}.FAPControl.LocalBreakout.IpRules.RuleList.{i}.IPversion": [
        "RW",
        "unsignedInt[1:2]"
    ],
    "Device.Services.FAPService.{i}.FAPControl.LocalBreakout.IpRules.RuleList.{i}.SourceIP": [
        "RW",
        "string(15)"
    ],
    "Device.Services.FAPService.{i}.FAPControl.LocalBreakout.IpRules.RuleList.{i}.SourceMask": [
        "RW",
        "string(15)"
    ],
    "Device.Services.FAPService.{i}.FAPControl.LocalBreakout.IpRules.RuleList.{i}.SourceIPv6": [
        "RW",
        "string(64)"
    ],
    "Device.Services.FAPService.{i}.FAPControl.LocalBreakout.IpRules.RuleList.{i}.SourcePrefixLength": [
        "RW",
        "unsignedInt[1:128]"
    ],
    "Device.Services.FAPService.{i}.FAPControl.LocalBreakout.IpRules.RuleList.{i}.SourcePort": [
        "RW",
        "string"
    ],
    "Device.Services.FAPService.{i}.FAPControl.LocalBreakout.IpRules.RuleList.{i}.TargetIP": [
        "RW",
        "string(15)"
    ],
    "Device.Services.FAPService.{i}.FAPControl.LocalBreakout.IpRules.RuleList.{i}.TargetMask": [
        "RW",
        "string(15)"
    ],
    "Device.Services.FAPService.{i}.FAPControl.LocalBreakout.IpRules.RuleList.{i}.TargetIPv6": [
        "RW",
        "string(64)"
    ],
    "Device.Services.FAPService.{i}.FAPControl.LocalBreakout.IpRules.RuleList.{i}.TargetPrefixLength": [
        "RW",
        "unsignedInt[1:128]"
    ],
    "Device.Services.FAPService.{i}.FAPControl.LocalBreakout.IpRules.RuleList.{i}.TargetPort": [
        "RW",
        "string"
    ],
    "Device.Services.FAPService.{i}.FAPControl.LocalBreakout.IpRules.RuleList.{i}.ProtocolType": [
        "RW",
        "string"
    ],
    "Device.Services.FAPService.{i}.FAPControl.LocalBreakout.DnsRules.Enable": [
        "RW",
        "boolean"
    ],
    "Device.Services.FAPService.{i}.FAPControl.LocalBreakout.DnsRules.RuleList.{i}.DomainName": [
        "RW",
        "string(128)"
    ],
    "Device.Services.FAPService.{i}.FAPControl.LocalBreakout.DnsRules.RuleList.{i}.DomainIpList.{i}.DomainIp": [
        "RW",
        "string(40)"
    ],
    "Device.Services.FAPService.{i}.FAPControl.LocalBreakout.PlmnRules.Enable": [
        "RW",
        "boolean"
    ],
    "Device.Services.FAPService.{i}.FAPControl.LocalBreakout.PlmnRules.RuleList.{i}.PLMNID": [
        "RW",
        "string(6)"
    ],
    "Device.Services.FAPService.{i}.FAPControl.LocalBreakout.NssaiRules.Enable": [
        "RW",
        "boolean"
    ],
    "Device.Services.FAPService.{i}.FAPControl.LocalBreakout.NssaiRules.RuleList.{i}.SNSSAI": [
        "RW",
        "unsignedInt[0:4294967295]"
    ],
    "Device.Services.FAPService.{i}.FAPControl.LocalBreakout.TrafficRules.RuleList.{i}.ServerIP": [
        "RW",
        "string(64)"
    ],
    "Device.Services.FAPService.{i}.FAPControl.LocalBreakout.TrafficRules.RuleList.{i}.ULRateLimit": [
        "RW",
        "unsignedInt[8:261120]"
    ],
    "Device.Services.FAPService.{i}.FAPControl.LocalBreakout.TrafficRules.RuleList.{i}.DLRateLimit": [
        "RW",
        "unsignedInt[8:261120]"
    ],
    "Device.Services.FAPService.{i}.FAPControl.LocalBreakout.TrafficRules.RuleList.{i}.TrafficLimit": [
        "RW",
        "unsignedInt[0:4294967295]"
    ],
    "Device.Services.FAPService.{i}.FAPControl.LocalBreakout.TrafficRules.RuleList.{i}.CycleFrom": [
        "RW",
        "dateTime"
    ],
    "Device.Services.FAPService.{i}.FAPControl.LocalBreakout.TrafficRules.RuleList.{i}.CycleTo": [
        "RW",
        "dateTime"
    ],
    "Device.Services.FAPService.{i}.FAPControl.LocalBreakout.TrafficStatistics.IP.{i}.IPAddress": [
        "R",
        "string(64)"
    ],
    "Device.Services.FAPService.{i}.FAPControl.LocalBreakout.TrafficStatistics.IP.{i}.Throughput": [
        "RW",
        "string"
    ],
    "Device.Services.FAPService.{i}.FAPControl.LocalBreakout.TrafficStatistics.Dns.{i}.DomainName": [
        "R",
        "string(128)"
    ],
    "Device.Services.FAPService.{i}.FAPControl.LocalBreakout.TrafficStatistics.Dns.{i}.DomainIpList.{i}.DomainIp": [
        "R",
        "string(64)"
    ],
    "Device.Services.FAPService.{i}.FAPControl.LocalBreakout.TrafficStatistics.Dns.{i}.Throughput": [
        "RW",
        "string"
    ],
    "Device.Services.FAPService.{i}.FAPControl.LocalBreakout.TrafficStatistics.Plmn.{i}.PLMNID": [
        "R",
        "string(6)"
    ],
    "Device.Services.FAPService.{i}.FAPControl.LocalBreakout.TrafficStatistics.Plmn.{i}.Throughput": [
        "RW",
        "string"
    ],
    "Device.Services.FAPService.{i}.FAPControl.LocalBreakout.TrafficStatistics.Nssai.{i}.SNSSAI": [
        "R",
        "unsignedInt[0:\u202d4294967295\u202c]"
    ],
    "Device.Services.FAPService.{i}.FAPControl.LocalBreakout.TrafficStatistics.Nssai.{i}.Throughput": [
        "RW",
        "string"
    ],
    "Device.Services.FAPService.{i}.Capabilities.NR.NNSFSupported": [
        "RW",
        "boolean"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.CN.EmergencyAreaID": [
        "RW",
        "unsignedInt[0:7]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.CellRestriction.CellBarred": [
        "RW",
        "boolean"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.CellEnable.AdminState": [
        "RW",
        "boolean"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.OpState": [
        "R",
        "boolean"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.CN.PLMNList.{i}.CellReservedForOperatorUse": [
        "RW",
        "boolean"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.SysInfoCtrlParam.MultiBandInfoListSIB1": [
        "RW",
        "unsignedInt[1:1024]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.SysInfoCtrlParam.IdleModeRATMobile.{i}.MultiBandInfoListSIB5": [
        "RW",
        "unsignedInt[1:64]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.RF.gNBDUId": [
        "R",
        "unsignedLong[0:\u202d68719476735\u202c]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.RF.NRARFCNDL": [
        "RW",
        "  unsignedInt[0:3279165]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.RF.PhyCellID": [
        "RW",
        "unsignedInt[0:1007]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.RF.DLBandwidth": [
        "RW",
        "unsignedInt[5,10,15,20,25,30,40,50,60,80,90,100,200,400]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.RF.ULBandwidth": [
        "RW",
        "unsignedInt[5,10,15,20,25,30,40,50,60,80,90,100,200,400]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.RF.PSCHPowerOffset": [
        "RW",
        "string(512)"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.RF.NRARFCNUL": [
        "RW",
        "  unsignedInt[0:3279165]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.RF.FreqBandIndicator": [
        "RW",
        "unsignedInt[1:1024]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.RF.SsbFrequency": [
        "RW",
        "unsignedInt[0:3279165]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.RF.SsPBCHBlockPower": [
        "RW",
        "int[-60:50]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.UserLabel": [
        "RW",
        "string"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Common.cellType": [
        "R",
        "string(64)"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.CN.CellReservedForOtherUse": [
        "RW",
        "boolean"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.CN.TA.{i}.TAC": [
        "RW",
        "unsignedInt[0:16777215]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.CN.TA.{i}.Ranac": [
        "RW",
        "INTEGER (0..255)"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.CN.TA.{i}.NrcellIdentity": [
        "RW",
        "unsignedLong[0:\u202d68719476735\u202c]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.CN.TA.{i}.CellReservedForOperatorUse": [
        "RW",
        "boolean"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.CN.TA.{i}.PLMNList.{i}.PLMNID": [
        "RW",
        "string(6)"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.CN.TA.{i}.PLMNList.{i}.SliceList.{i}.SNSSAI": [
        "RW",
        "unsignedInt[0:\u202d4294967295\u202c]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.VoNR.VoSupport": [
        "R",
        "boolean"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.VoNR.VoNRSwitch": [
        "RW",
        "boolean"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.VoNR.PdcpInitParam.{i}.RohcEn": [
        "RW",
        "string(64)"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.VoNR.SPSSwitchQCI1Ul": [
        "RW",
        "string(64)"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.Capabilities.UeInactiveTimer": [
        "RW",
        "unsignedInt[0:7200]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.Capabilities.MaxUEsServed": [
        "R",
        "int[0:]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.Capabilities.SupportActiveRRCNumbers": [
        "R",
        "unsignedInt[0:65535]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.Capabilities.PRBNum": [
        "RW",
        "string"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.Capabilities.NoisePwdBm": [
        "R",
        "string"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.RouteIndexList": [
        "RW",
        "string(512)"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.RuList": [
        "RW",
        "string(512)"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.MaxTxPower": [
        "RW",
        "unsignedInt"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.EnergySaveParam.EnergySavingType": [
        "RW",
        "string(64)"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.EnergySaveParam.EnergySavingTime": [
        "RW",
        "string(64)"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.EnergySaveParam.EnergySavingDelayTime": [
        "RW",
        "unsignedInt"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.EnergySaveParam.EnergySavingStage": [
        "R",
        "unsignedInt[1:3]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.EnergySaveParam.PrbLowThreshold": [
        "RW",
        "unsignedInt[1:100]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.EnergySaveParam.RRCLowThreshold": [
        "RW",
        "unsignedInt"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.RadioBearParam.{i}.5QI": [
        "RW",
        "unsignedInt[0:255,...]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.RadioBearParam.{i}.MappingDrbIndex": [
        "RW",
        "string(64)"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.IntegrityProtAlgorithm.Nia0Enable": [
        "RW",
        "boolean"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.IntegrityProtAlgorithm.Nia1Enable": [
        "RW",
        "boolean"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.IntegrityProtAlgorithm.Nia2Enable": [
        "RW",
        "boolean"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.IntegrityProtAlgorithm.Nia3Enable": [
        "RW",
        "boolean"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.CipheringAlgorithm.Nea0Enable": [
        "RW",
        "boolean"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.CipheringAlgorithm.Nea1Enable": [
        "RW",
        "boolean"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.CipheringAlgorithm.Nea2Enable": [
        "RW",
        "boolean"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.CipheringAlgorithm.Nea3Enable": [
        "RW",
        "boolean"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Drx.{i}.QCI": [
        "RW",
        "unsignedInt"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Drx.{i}.DrxAlgoSwitch": [
        "RW",
        "boolean"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Drx.{i}.PLMNList.{i}.PLMNID": [
        "RW",
        "string(6)"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Drx.{i}.DrxLongCycle": [
        "RW",
        "string"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Drx.{i}.DrxonDurationTimer": [
        "RW",
        "string"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Drx.{i}.DrxInactivityTimer": [
        "RW",
        "string"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PCCHConfig.DefaultPagingCycle": [
        "RW",
        "string(64)"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PCCHConfig.PagingFrameOffset": [
        "RW",
        "unsignedInt[0:15]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PCCHConfig.N": [
        "RW",
        "unsignedInt[1,2,4,8,16]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PCCHConfig.Ns": [
        "RW",
        "string(64)"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PHY.FrequencyInfoDLSIB.OffsetToPointA": [
        "R",
        "unsignedInt[0:2199]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PHY.FrequencyInfoDLSIB.MultiFrequencyBandListNRSIB.{i}.FreqBandIndicatorNR": [
        "RW",
        "unsignedInt[1:1024]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PHY.FrequencyInfoDLSIB.ScsSpecificCarrierList.{i}.SCSSpecificCarrier.OffsetToCarrier": [
        "RW",
        "unsignedInt[0:2199]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PHY.FrequencyInfoDLSIB.ScsSpecificCarrierList.{i}.SCSSpecificCarrier.SubcarrierSpacing": [
        "RW",
        "unsignedInt[0:4]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PHY.FrequencyInfoDLSIB.ScsSpecificCarrierList.{i}.SCSSpecificCarrier.CarrierBandwidth": [
        "RW",
        "unsignedInt[1:275]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PHY.FrequencyInfoULSIB.ScsSpecificCarrierList.{i}.SCSSpecificCarrier.OffsetToCarrier": [
        "RW",
        "unsignedInt[0:2199]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PHY.FrequencyInfoULSIB.ScsSpecificCarrierList.{i}.SCSSpecificCarrier.SubcarrierSpacing": [
        "RW",
        "unsignedInt[0:4]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PHY.FrequencyInfoULSIB.ScsSpecificCarrierList.{i}.SCSSpecificCarrier.CarrierBandwidth": [
        "RW",
        "unsignedInt[1:275]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PHY.SSB.SsbPositionsInBurst.InOneGroup": [
        "RW",
        "string(8)"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PHY.SSB.SsbPeriodicityServingCell": [
        "RW",
        "unsignedInt[0:5]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PHY.SSB.SsbSubcarrierOffset": [
        "R",
        "unsignedInt[0:15]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PHY.SubCarrierSpacingCommon": [
        "RW",
        "string(64)"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PHY.DmrsTypeAPosition": [
        "RW",
        "unsignedInt[0:1]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PHY.TimeAlignmentTimerCommon": [
        "RW",
        "string(64)"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PHY.TddULDLConfigurationCommon.ReferenceSubcarrierSpacing": [
        "RW",
        "unsignedInt[0:4]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PHY.TddULDLConfigurationCommon.pattern1.DlULTransmissionPeriodicity": [
        "RW",
        "unsignedInt[0:7]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PHY.TddULDLConfigurationCommon.pattern1.NrofDownlinkSlots": [
        "RW",
        "unsignedInt[0:320]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PHY.TddULDLConfigurationCommon.pattern1.NrofDownlinkSymbols": [
        "RW",
        "unsignedInt[0:13]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PHY.TddULDLConfigurationCommon.pattern1.NrofUplinkSlots": [
        "RW",
        "unsignedInt[0:320]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PHY.TddULDLConfigurationCommon.pattern1.NrofUplinkSymbols": [
        "RW",
        "unsignedInt[0:13]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PHY.TddULDLConfigurationCommon.pattern2.DlULTransmissionPeriodicity": [
        "RW",
        "unsignedInt[0:7]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PHY.TddULDLConfigurationCommon.pattern2.NrofDownlinkSlots": [
        "RW",
        "unsignedInt[0:320]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PHY.TddULDLConfigurationCommon.pattern2.NrofDownlinkSymbols": [
        "RW",
        "unsignedInt[0:13]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PHY.TddULDLConfigurationCommon.pattern2.NrofUplinkSlots": [
        "RW",
        "unsignedInt[0:320]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PHY.TddULDLConfigurationCommon.pattern2.NrofUplinkSymbols": [
        "RW",
        "unsignedInt[0:13]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PHY.PUSCH.PuschTpcAccumulation": [
        "RW",
        "boolean"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PHY.BWP.BWPDL.{i}.DlBWPId": [
        "RW",
        "unsignedInt[0:4]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PHY.BWP.BWPUL.{i}.UlBWPId": [
        "RW",
        "unsignedInt[0:4]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PHY.BWP.BWPDL.{i}.StartPrbPosition": [
        "RW",
        "unsignedInt[0:273]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PHY.BWP.BWPDL.{i}.Bandwidth": [
        "RW",
        "unsignedInt[5,10,15,20,25,30,40,50,60,80,90,100]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PHY.BWP.BWPDL.{i}.SubcarrierSpacing": [
        "RW",
        "unsignedInt[0:4]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PHY.BWP.BWPDL.{i}.CyclicPrefix": [
        "RW",
        "string(64)"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PHY.BWP.BWPUL.{i}.StartPrbPosition": [
        "RW",
        "unsignedInt[0:273]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PHY.BWP.BWPUL.{i}.Bandwidth": [
        "RW",
        "unsignedInt[5,10,15,20,25,30,40,50,60,80,90,100]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PHY.BWP.BWPUL.{i}.SrsPowerControlAdjustmentStates": [
        "RW",
        "string"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PHY.BWP.BWPUL.{i}.SrsAlpha": [
        "RW",
        "unsignedInt[1:8]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PHY.BWP.BWPUL.{i}.SrsP0": [
        "RW",
        "unsignedInt"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PHY.BWP.BWPUL.{i}.SubcarrierSpacing": [
        "RW",
        "unsignedInt[0:4]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PHY.BWP.BWPUL.{i}.CyclicPrefix": [
        "RW",
        "string(64)"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PHY.BWP.BWPUL.{i}.ConfiguredGrantConfig.PowerControlLoopToUse": [
        "RW",
        "unsignedInt[1,2]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PHY.BWP.BWPUL.{i}.RACHConfigGeneric.PrachConfigurationIndex": [
        "RW",
        "unsignedInt[0:255]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PHY.BWP.BWPUL.{i}.RACHConfigGeneric.Msg1FDM": [
        "RW",
        "unsignedInt[0:3]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PHY.BWP.BWPUL.{i}.RACHConfigGeneric.Msg1FrequencyStart": [
        "RW",
        "unsignedInt[0:274]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PHY.BWP.BWPUL.{i}.RACHConfigGeneric.ZeroCorrelationZoneConfig": [
        "RW",
        "unsignedInt[0:15]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PHY.BWP.BWPUL.{i}.RACHConfigGeneric.PreambleReceivedTargetPower": [
        "RW",
        "int[-204:-60]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PHY.BWP.BWPUL.{i}.RACHConfigGeneric.PreambleTransMax": [
        "RW",
        "unsignedInt[0:10]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PHY.BWP.BWPUL.{i}.RACHConfigGeneric.PowerRampingStep": [
        "RW",
        "unsignedInt[0:3]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PHY.BWP.BWPUL.{i}.RACHConfigGeneric.RaResponseWindow": [
        "RW",
        "unsignedInt[0:7]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PHY.BWP.BWPUL.{i}.RACHConfigCommon.TotalNumberOfRAPreambles": [
        "RW",
        "unsignedInt[1:63,0x00000FFF]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PHY.BWP.BWPUL.{i}.RACHConfigCommon.SSBPerRACHOccasionChoice": [
        "RW",
        "unsignedInt[0:7,0x0000000F]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PHY.BWP.BWPUL.{i}.RACHConfigCommon.CBPreamblesPerSSB": [
        "RW",
        "unsignedInt[0:15]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PHY.BWP.BWPUL.{i}.RACHConfigCommon.RaMsg3SizeGroupA": [
        "RW",
        "unsignedInt[0:9]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PHY.BWP.BWPUL.{i}.RACHConfigCommon.MessagePowerOffsetGroupB": [
        "RW",
        "unsignedInt[0:7]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PHY.BWP.BWPUL.{i}.RACHConfigCommon.NumberOfRAPreamblesGroupA": [
        "RW",
        "unsignedInt[1:64]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PHY.BWP.BWPUL.{i}.RACHConfigCommon.RaContentionResolutionTimer": [
        "RW",
        "unsignedInt[0:7]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PHY.BWP.BWPUL.{i}.RACHConfigCommon.RsrpThresholdSSB": [
        "RW",
        "unsignedInt[0:127, 0x00000FFF]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PHY.BWP.BWPUL.{i}.RACHConfigCommon.RootType": [
        "RW",
        "unsignedInt[0:1]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PHY.BWP.BWPUL.{i}.RACHConfigCommon.RootSequenceIndex": [
        "RW",
        "unsignedInt[0:837]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PHY.BWP.BWPUL.{i}.RACHConfigCommon.Msg1SubcarrierSpacing": [
        "RW",
        "unsignedInt[0:4,0x0000000F]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PHY.BWP.BWPUL.{i}.RACHConfigCommon.RestrictedSetConfig": [
        "RW",
        "unsignedInt[0:2]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PHY.BWP.BWPUL.{i}.RACHConfigCommon.Msg3TransformPrecoder": [
        "RW",
        "unsignedInt[0:1]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PHY.BWP.BWPUL.{i}.PUSCH.UlDmrsMaxLength": [
        "RW",
        "unsignedInt[1:2]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PHY.BWP.BWPUL.{i}.PUSCH.UlAdditionalDmrsPos": [
        "RW",
        "unsignedInt[0:3]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PHY.BWP.BWPUL.{i}.PUSCH.UlTimeAlignmentTimer": [
        "RW",
        "string"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PHY.BWP.BWPUL.{i}.PUSCHConfigCommon.GroupHoppingEnabledTransformPrecoding": [
        "RW",
        "unsignedInt[0:1]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PHY.BWP.BWPUL.{i}.PUSCHTimeDomainAllocationList.{i}.K2": [
        "RW",
        "unsignedInt[0:32, 0x00000FFF]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PHY.BWP.BWPUL.{i}.PUSCHTimeDomainAllocationList.{i}.MappingType": [
        "RW",
        "unsignedInt[0:1]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PHY.BWP.BWPUL.{i}.PUSCHTimeDomainAllocationList.{i}.StartSymbolAndLength": [
        "RW",
        "unsignedInt[0:127]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PHY.BWP.BWPUL.{i}.PUSCHConfigCommon.Msg3DeltaPreamble": [
        "RW",
        "int[-1:6,0x00000FFF]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PHY.BWP.BWPUL.{i}.PUSCHConfigCommon.P0NominalWithGrant": [
        "RW",
        "int[-204:24,0x00000FFF]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PHY.BWP.BWPUL.{i}.PUSCHPowerControl.P0NominalWithoutGrant": [
        "RW",
        "int[-202:24]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PHY.BWP.BWPUL.{i}.PUSCHPowerControl.Msg3Alpha": [
        "RW",
        "string"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PHY.BWP.BWPUL.{i}.PUSCHPowerControl.TwoPUSCHPCAdjustmentStates": [
        "RW",
        "unsignedInt[1,2]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PHY.BWP.BWPUL.{i}.PUSCHPowerControl.DeltaMCS": [
        "RW",
        "unsignedInt[1,2]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PHY.BWP.BWPUL.{i}.PUSCHPowerControl.PuschPcSwitch": [
        "RW",
        "unsignedInt[1,2]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PHY.BWP.BWPUL.{i}.PUCCHConfigCommon.PucchResourceCommon": [
        "RW",
        "unsignedInt[0:15,0x00000FFF]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PHY.BWP.BWPUL.{i}.PUCCHConfigCommon.PucchGroupHopping": [
        "RW",
        "unsignedInt[0:2]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PHY.BWP.BWPUL.{i}.PUCCHConfigCommon.HoppingId": [
        "RW",
        "unsignedInt[0:1023,0x00000FFF]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PHY.BWP.BWPUL.{i}.PUCCHConfigCommon.P0nominal": [
        "RW",
        "int[-202:24]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PHY.BWP.BWPUL.{i}.PUCCHPowerControl.DeltaFPUCCHf0": [
        "RW",
        "int[-16:15]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PHY.BWP.BWPUL.{i}.PUCCHPowerControl.DeltaFPUCCHf1": [
        "RW",
        "int[-16:15]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PHY.BWP.BWPUL.{i}.PUCCHPowerControl.DeltaFPUCCHf2": [
        "RW",
        "int[-16:15]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PHY.BWP.BWPUL.{i}.PUCCHPowerControl.DeltaFPUCCHf3": [
        "RW",
        "int[-16:15]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PHY.BWP.BWPUL.{i}.PUCCHPowerControl.DeltaFPUCCHf4": [
        "RW",
        "int[-16:15]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PHY.BWP.BWPUL.{i}.PUCCHPowerControl.PucchPcSwitch": [
        "RW",
        "unsignedInt[1,2]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PHY.BWP.BWPUL.{i}.PUCCH.PucchRBNum": [
        "RW",
        "unsignedInt"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PHY.BWP.BWPDL.{i}.PDCCH.PDCCHConfigCommon.ControlResourceSetZero": [
        "RW",
        "unsignedInt[0:15,0x00000FFF]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PHY.BWP.BWPDL.{i}.PDCCH.PDCCHConfigCommon.SearchSpaceZero": [
        "RW",
        "unsignedInt[0:15,0x00000FFF]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PHY.BWP.BWPDL.{i}.PDCCH.PDCCHConfigCommon.SearchSpaceSIB1": [
        "RW",
        "unsignedInt[0:39,0x00000FFF]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PHY.BWP.BWPDL.{i}.PDCCH.PDCCHConfigCommon.SearchSpaceOtherSystemInformation": [
        "RW",
        "unsignedInt[0:39, 0x00000FFF]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PHY.BWP.BWPDL.{i}.PDCCH.PDCCHConfigCommon.PagingSearchSpace": [
        "RW",
        "unsignedInt[0:39, 0x00000FFF]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PHY.BWP.BWPDL.{i}.PDCCH.PDCCHConfigCommon.RaSearchSpace": [
        "RW",
        "unsignedInt[0:39, 0x00000FFF]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PHY.BWP.BWPDL.{i}.PDCCH.CommonControlResourceSet.ControlResourceSetId": [
        "RW",
        "unsignedInt[0:11]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PHY.BWP.BWPDL.{i}.PDCCH.CommonControlResourceSet.FrequencyDomainResources": [
        "RW",
        "string(45)"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PHY.BWP.BWPDL.{i}.PDCCH.CommonControlResourceSet.Duration": [
        "RW",
        "unsignedInt[1:3]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PHY.BWP.BWPDL.{i}.PDCCH.CommonControlResourceSet.CceRegMappingType.RegType": [
        "RW",
        "unsignedInt[0:1]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PHY.BWP.BWPDL.{i}.PDCCH.CommonControlResourceSet.CceRegMappingType.RegBundleSize": [
        "RW",
        "unsignedInt[0:2]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PHY.BWP.BWPDL.{i}.PDCCH.CommonControlResourceSet.CceRegMappingType.InterleaverSize": [
        "RW",
        "unsignedInt[0:2]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PHY.BWP.BWPDL.{i}.PDCCH.CommonControlResourceSet.CceRegMappingType.ShiftIndex": [
        "RW",
        "unsignedInt[0:274,0x00000FFF]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PHY.BWP.BWPDL.{i}.PDCCH.CommonControlResourceSet.PrecoderGranularity": [
        "RW",
        "unsignedInt[0:1]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PHY.BWP.BWPDL.{i}.PDCCH.CommonControlResourceSet.PdcchDMRSScramblingID": [
        "RW",
        "unsignedInt[0:65535,0x0FFFFFFF]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PHY.BWP.BWPDL.{i}.PDCCH.CommonSearchSpaceList.{i}.SearchSpaceId": [
        "RW",
        "unsignedInt[0:39]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PHY.BWP.BWPDL.{i}.PDCCH.CommonSearchSpaceList.{i}.ControlResourceSetId": [
        "RW",
        "unsignedInt[0:11]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PHY.BWP.BWPDL.{i}.PDCCH.CommonSearchSpaceList.{i}.MonitoringSlotPeriodicity": [
        "RW",
        "unsignedInt[1,2,4,5,10,16,20,40,80,160,320,640,1280,2560,0x00000FFF]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PHY.BWP.BWPDL.{i}.PDCCH.CommonSearchSpaceList.{i}.MonitoringSlotOffset": [
        "RW",
        "unsignedInt[0:2559]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PHY.BWP.BWPDL.{i}.PDCCH.CommonSearchSpaceList.{i}.Duration": [
        "RW",
        "unsignedInt[2:2559,0x00000FFF]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PHY.BWP.BWPDL.{i}.PDCCH.CommonSearchSpaceList.{i}.MonitoringSymbolsWithinSlot": [
        "RW",
        "unsignedInt[0:16383]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PHY.BWP.BWPDL.{i}.PDCCH.CommonSearchSpaceList.{i}.nrofCandidates.AggregationLevel1": [
        "RW",
        "unsignedInt[0:7]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PHY.BWP.BWPDL.{i}.PDCCH.CommonSearchSpaceList.{i}.nrofCandidates.AggregationLevel2": [
        "RW",
        "unsignedInt[0:7]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PHY.BWP.BWPDL.{i}.PDCCH.CommonSearchSpaceList.{i}.nrofCandidates.AggregationLevel4": [
        "RW",
        "unsignedInt[0:7]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PHY.BWP.BWPDL.{i}.PDCCH.CommonSearchSpaceList.{i}.nrofCandidates.AggregationLevel8": [
        "RW",
        "unsignedInt[0:7]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PHY.BWP.BWPDL.{i}.PDCCH.CommonSearchSpaceList.{i}.nrofCandidates.AggregationLevel16": [
        "RW",
        "unsignedInt[0:7]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PHY.BWP.BWPDL.{i}.PDCCH.CommonSearchSpaceList.{i}.SearchSpaceType": [
        "RW",
        "unsignedInt[0:1]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PHY.BWP.BWPDL.{i}.PDCCH.CommonSearchSpaceList.{i}.DciFormat00And10En": [
        "RW",
        "unsignedInt[0:1]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PHY.BWP.BWPDL.{i}.PDCCH.CommonSearchSpaceList.{i}.UeSpecificDciFormats": [
        "RW",
        "unsignedInt[0:1]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PHY.BWP.BWPDL.{i}.PDSCH.PDSCHTimeDomainResourceAllocationList.{i}.K0": [
        "RW",
        "unsignedInt[0:32,0x00000FFF]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PHY.BWP.BWPDL.{i}.PDSCH.PDSCHTimeDomainResourceAllocationList.{i}.MappingType": [
        "RW",
        "unsignedInt[0:1]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PHY.BWP.BWPDL.{i}.PDSCH.PDSCHTimeDomainResourceAllocationList.{i}.StartSymbolAndLength": [
        "RW",
        "unsignedInt[0:127]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PHY.BWP.BWPDL.{i}.PDSCH.DlDmrsMaxLength": [
        "RW",
        "unsignedInt[1,2]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PHY.BWP.BWPDL.{i}.PDSCH.DlAdditionalDmrsPos": [
        "RW",
        "unsignedInt[0:3]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PHY.Antenna.NumOfTxAntenna": [
        "RW",
        "unsignedInt[1:4]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PHY.Antenna.NumOfRxAntenna": [
        "RW",
        "unsignedInt[1:4]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.RRCTimers.T300": [
        "RW",
        "unsignedInt[0:7]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.RRCTimers.T301": [
        "RW",
        "unsignedInt[0:7]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.RRCTimers.T302": [
        "RW",
        "unsignedInt[1:16]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.RRCTimers.T304": [
        "RW",
        "unsignedInt[0:7]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.RRCTimers.T310": [
        "RW",
        "unsignedInt[0:6]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.RRCTimers.T311": [
        "RW",
        "unsignedInt[0:6]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.RRCTimers.T320": [
        "RW",
        "unsignedInt[0:6]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.RRCTimers.N310": [
        "RW",
        "unsignedInt[0:6]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.RRCTimers.N311": [
        "RW",
        "unsignedInt[0:6]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.RRCTimers.T319": [
        "RW",
        "unsignedInt[0:7]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.RRCTimers.T380": [
        "RW",
        "unsignedInt[0:7]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PDCP.{i}.QCI": [
        "RW",
        "unsignedInt"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PDCP.{i}.PdcpSnSizeUL": [
        "RW",
        "unsignedInt[12,18]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PDCP.{i}.PdcpSnSizeDL": [
        "RW",
        "unsignedInt[12,18]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PDCP.{i}.DiscardTimer": [
        "RW",
        "unsignedInt[10,20,30,40,50,60,75,100,150,200,250,300,500,750,1500,0x0000FFFF]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.RLC.{i}.QCI": [
        "RW",
        "unsignedInt"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.RLC.{i}.RlcMode": [
        "RW",
        "unsignedInt[1,2]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.RLC.{i}.DlRlcSnSize": [
        "RW",
        "unsignedInt[6,12,18]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.RLC.{i}.UlRlcSnSize": [
        "RW",
        "unsignedInt[6,12,18]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.RLC.{i}.GNBRlcReassemblyTimer": [
        "RW",
        "unsignedInt[0,5,10,15,20,25,30,35,40,45,50,55,60,65,70,75,80,85,90,95,100,110,120,130,140,150,160,170,180,190,200,0x0000FFFF]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.NeighborList.NRCell.{i}.PLMNID": [
        "RW",
        "string(6)"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.NeighborList.NRCell.{i}.CID": [
        "RW",
        "unsignedLong[1:68719476735]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.NeighborList.NRCell.{i}.NRCarrierARFCN": [
        "RW",
        "unsignedInt[0:3279165]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.NeighborList.NRCell.{i}.ssbFrequency": [
        "RW",
        "unsignedInt[0:3279165]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.NeighborList.NRCell.{i}.ssbSubcarrierSpacing": [
        "RW",
        "unsignedInt[0:4]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.NeighborList.NRCell.{i}.PhyCellID": [
        "RW",
        "unsignedInt[0:1007]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.NeighborList.NRCell.{i}.TAC": [
        "RW",
        "unsignedInt[0:16777215]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.NeighborList.NRCell.{i}.Qoffset": [
        "RW",
        "int[-24:-8, -6:6, 8:24]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.NeighborList.NRCell.{i}.QRxLevMinOffsetCell": [
        "RW",
        "unsignedInt[1:8,0x0000000F]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.NeighborList.NRCell.{i}.QQualMinOffsetCell": [
        "RW",
        "unsignedInt[1:8, 0x0000000F]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.NeighborList.NRCell.{i}.CIO": [
        "RW",
        "int[-24:-8, -6:6, 8:24]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.NeighborList.NRCell.{i}.Blacklisted": [
        "RW",
        "boolean"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.NeighborList.NRCell.{i}.NoHOEnable": [
        "RW",
        "boolean"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.NeighborList.NRCell.{i}.NoRemoveEnable": [
        "RW",
        "boolean"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.NeighborList.NRCell.{i}.NoXnEnable": [
        "RW",
        "boolean"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.NeighborList.LTECell.{i}.TcRAT": [
        "RW",
        "unsignedInt[1,2]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.NeighborList.LTECell.{i}.PLMNID": [
        "RW",
        "string(6)"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.NeighborList.LTECell.{i}.CID": [
        "RW",
        "unsignedInt[1:268435455]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.NeighborList.LTECell.{i}.EUTRACarrierARFCN": [
        "RW",
        "unsignedInt[0:65535]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.NeighborList.LTECell.{i}.PhyCellID": [
        "RW",
        "unsignedInt[0:503]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.NeighborList.LTECell.{i}.Qoffset": [
        "RW",
        "int[-24:-8, -6:6, 8:24]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.NeighborList.LTECell.{i}.QRxLevMinOffsetCell": [
        "RW",
        "unsignedInt[1:8, 0x0000000F]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.NeighborList.LTECell.{i}.QQualMinOffsetCell": [
        "RW",
        "unsignedInt[1:8, 0x0000000F]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.NeighborList.LTECell.{i}.CIO": [
        "RW",
        "int[-24:-8, -6:6, 8:24]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.NeighborList.LTECell.{i}.Blacklisted": [
        "RW",
        "boolean"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.NeighborList.LTECell.{i}.TAC": [
        "RW",
        "unsignedInt[0:65535]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.NeighborList.LTECell.{i}.EnbType": [
        "RW",
        "unsignedInt"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.NeighborList.LTECell.{i}.NoHOEnable": [
        "RW",
        "boolean"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.NeighborList.LTECell.{i}.NoRemoveEnable": [
        "RW",
        "boolean"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.MeasureCtrl.Smeasure": [
        "RW",
        "unsignedInt[0:127]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A1MeasureCtrl.1.Enable": [
        "RW",
        "boolean"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A1MeasureCtrl.1.A1ThresholdRSRP": [
        "RW",
        "unsignedInt[0:127]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A1MeasureCtrl.1.A1ThresholdRSRQ": [
        "RW",
        "unsignedInt[0:127]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A1MeasureCtrl.1.A1ThresholdSINR": [
        "RW",
        "unsignedInt[0:127]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A1MeasureCtrl.1.RptQuantityRsIndex": [
        "RW",
        "string"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A1MeasureCtrl.1.MaxNrofRSIndexToReport": [
        "RW",
        "unsignedInt[1:32,0x0000FFFF]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A1MeasureCtrl.1.ReportOnLeave": [
        "RW",
        "boolean"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A1MeasureCtrl.1.Hysteresis": [
        "RW",
        "unsignedInt[0:30]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A1MeasureCtrl.1.MaxReportCells": [
        "RW",
        "unsignedInt[1:8]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A1MeasureCtrl.1.MeasurePurpose": [
        "R",
        "unsignedInt[1:100]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A1MeasureCtrl.1.ReportAmount": [
        "RW",
        "unsignedInt[0:2, 4, 8, 16, 32, 64]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A1MeasureCtrl.1.ReportInterval": [
        "RW",
        "unsignedInt[120, 240, 480, 640, 1024, 2048, 5120, 10240, 60000, 360000, 720000, 1800000]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A1MeasureCtrl.1.ReportQuantityCell": [
        "RW",
        "string"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A1MeasureCtrl.1.TimeToTrigger": [
        "RW",
        "unsignedInt[0,40, 64, 80,100,128, 160,256,320, 480, 512, 640, 1024,1280,2560,5120]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A1MeasureCtrl.1.RsType": [
        "RW",
        "string"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A1MeasureCtrl.1.IncludeBeamMeasurements": [
        "RW",
        "boolean"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A1MeasureCtrl.2.Enable": [
        "RW",
        "boolean"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A1MeasureCtrl.2.A1ThresholdRSRP": [
        "RW",
        "unsignedInt[0:127]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A1MeasureCtrl.2.A1ThresholdRSRQ": [
        "RW",
        "unsignedInt[0:127]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A1MeasureCtrl.2.A1ThresholdSINR": [
        "RW",
        "unsignedInt[0:127]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A1MeasureCtrl.2.RptQuantityRsIndex": [
        "RW",
        "string"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A1MeasureCtrl.2.MaxNrofRSIndexToReport": [
        "RW",
        "unsignedInt[1:32,0x0000FFFF]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A1MeasureCtrl.2.ReportOnLeave": [
        "RW",
        "boolean"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A1MeasureCtrl.2.Hysteresis": [
        "RW",
        "unsignedInt[0:30]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A1MeasureCtrl.2.MaxReportCells": [
        "RW",
        "unsignedInt[1:8]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A1MeasureCtrl.2.MeasurePurpose": [
        "R",
        "unsignedInt[1:100]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A1MeasureCtrl.2.ReportAmount": [
        "RW",
        "unsignedInt[0:2, 4, 8, 16, 32, 64]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A1MeasureCtrl.2.ReportInterval": [
        "RW",
        "unsignedInt[120, 240, 480, 640, 1024, 2048, 5120, 10240, 60000, 360000, 720000, 1800000]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A1MeasureCtrl.2.ReportQuantityCell": [
        "RW",
        "string"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A1MeasureCtrl.2.TimeToTrigger": [
        "RW",
        "unsignedInt[0,40, 64, 80,100,128, 160,256,320, 480, 512, 640, 1024,1280,2560,5120]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A1MeasureCtrl.2.RsType": [
        "RW",
        "string"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A1MeasureCtrl.2.IncludeBeamMeasurements": [
        "RW",
        "boolean"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A1MeasureCtrl.{i}.Enable": [
        "RW",
        "boolean"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A1MeasureCtrl.{i}.A1ThresholdRSRP": [
        "RW",
        "unsignedInt[0:127]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A1MeasureCtrl.{i}.A1ThresholdRSRQ": [
        "RW",
        "unsignedInt[0:127]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A1MeasureCtrl.{i}.A1ThresholdSINR": [
        "RW",
        "unsignedInt[0:127]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A1MeasureCtrl.{i}.RptQuantityRsIndex": [
        "RW",
        "string"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A1MeasureCtrl.{i}.MaxNrofRSIndexToReport": [
        "RW",
        "unsignedInt[1:32,0x0000FFFF]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A1MeasureCtrl.{i}.ReportOnLeave": [
        "RW",
        "boolean"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A1MeasureCtrl.{i}.Hysteresis": [
        "RW",
        "unsignedInt[0:30]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A1MeasureCtrl.{i}.MaxReportCells": [
        "RW",
        "unsignedInt[1:8]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A1MeasureCtrl.{i}.MeasurePurpose": [
        "R",
        "unsignedInt[1:100]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A1MeasureCtrl.{i}.ReportAmount": [
        "RW",
        "unsignedInt[0:2, 4, 8, 16, 32, 64]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A1MeasureCtrl.{i}.ReportInterval": [
        "RW",
        "unsignedInt[120, 240, 480, 640, 1024, 2048, 5120, 10240, 60000, 360000, 720000, 1800000]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A1MeasureCtrl.{i}.ReportQuantityCell": [
        "RW",
        "string"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A1MeasureCtrl.{i}.TimeToTrigger": [
        "RW",
        "unsignedInt[0,40, 64, 80,100,128, 160,256,320, 480, 512, 640, 1024,1280,2560,5120]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A1MeasureCtrl.{i}.RsType": [
        "RW",
        "string"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A1MeasureCtrl.{i}.IncludeBeamMeasurements": [
        "RW",
        "boolean"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A2MeasureCtrl.1.Enable": [
        "RW",
        "boolean"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A2MeasureCtrl.1.A2ThresholdRSRP": [
        "RW",
        "unsignedInt[0:127]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A2MeasureCtrl.1.A2ThresholdRSRQ": [
        "RW",
        "unsignedInt[0:127]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A2MeasureCtrl.1.A2ThresholdSINR": [
        "RW",
        "unsignedInt[0:127]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A2MeasureCtrl.1.RptQuantityRsIndex": [
        "RW",
        "string"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A2MeasureCtrl.1.MaxNrofRSIndexToReport": [
        "RW",
        "unsignedInt[1:32,0x0000FFFF]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A2MeasureCtrl.1.ReportOnLeave": [
        "RW",
        "boolean"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A2MeasureCtrl.1.Hysteresis": [
        "RW",
        "unsignedInt[0:30]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A2MeasureCtrl.1.MaxReportCells": [
        "RW",
        "unsignedInt[1:8]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A2MeasureCtrl.1.MeasurePurpose": [
        "R",
        "unsignedInt[1:100]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A2MeasureCtrl.1.ReportAmount": [
        "RW",
        "unsignedInt[0:2, 4, 8, 16, 32, 64]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A2MeasureCtrl.1.ReportInterval": [
        "RW",
        "unsignedInt[120, 240, 480, 640, 1024, 2048, 5120, 10240, 60000, 360000, 720000, 1800000]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A2MeasureCtrl.1.ReportQuantityCell": [
        "RW",
        "string"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A2MeasureCtrl.1.TimeToTrigger": [
        "RW",
        "unsignedInt[0,40, 64, 80,100,128, 160,256,320, 480, 512, 640, 1024,1280,2560,5120]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A2MeasureCtrl.1.RsType": [
        "RW",
        "string"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A2MeasureCtrl.1.IncludeBeamMeasurements": [
        "RW",
        "boolean"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A2MeasureCtrl.2.Enable": [
        "RW",
        "boolean"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A2MeasureCtrl.2.A2ThresholdRSRP": [
        "RW",
        "unsignedInt[0:127]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A2MeasureCtrl.2.A2ThresholdRSRQ": [
        "RW",
        "unsignedInt[0:127]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A2MeasureCtrl.2.A2ThresholdSINR": [
        "RW",
        "unsignedInt[0:127]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A2MeasureCtrl.2.RptQuantityRsIndex": [
        "RW",
        "string"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A2MeasureCtrl.2.MaxNrofRSIndexToReport": [
        "RW",
        "unsignedInt[1:32,0x0000FFFF]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A2MeasureCtrl.2.ReportOnLeave": [
        "RW",
        "boolean"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A2MeasureCtrl.2.Hysteresis": [
        "RW",
        "unsignedInt[0:30]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A2MeasureCtrl.2.MaxReportCells": [
        "RW",
        "unsignedInt[1:8]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A2MeasureCtrl.2.MeasurePurpose": [
        "R",
        "unsignedInt[1:100]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A2MeasureCtrl.2.ReportAmount": [
        "RW",
        "unsignedInt[0:2, 4, 8, 16, 32, 64]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A2MeasureCtrl.2.ReportInterval": [
        "RW",
        "unsignedInt[120, 240, 480, 640, 1024, 2048, 5120, 10240, 60000, 360000, 720000, 1800000]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A2MeasureCtrl.2.ReportQuantityCell": [
        "RW",
        "string"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A2MeasureCtrl.2.TimeToTrigger": [
        "RW",
        "unsignedInt[0,40, 64, 80,100,128, 160,256,320, 480, 512, 640, 1024,1280,2560,5120]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A2MeasureCtrl.2.RsType": [
        "RW",
        "string"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A2MeasureCtrl.2.IncludeBeamMeasurements": [
        "RW",
        "boolean"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A2MeasureCtrl.{i}.Enable": [
        "RW",
        "boolean"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A2MeasureCtrl.{i}.A2ThresholdRSRP": [
        "RW",
        "unsignedInt[0:127]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A2MeasureCtrl.{i}.A2ThresholdRSRQ": [
        "RW",
        "unsignedInt[0:127]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A2MeasureCtrl.{i}.A2ThresholdSINR": [
        "RW",
        "unsignedInt[0:127]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A2MeasureCtrl.{i}.RptQuantityRsIndex": [
        "RW",
        "string"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A2MeasureCtrl.{i}.MaxNrofRSIndexToReport": [
        "RW",
        "unsignedInt[1:32,0x0000FFFF]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A2MeasureCtrl.{i}.ReportOnLeave": [
        "RW",
        "boolean"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A2MeasureCtrl.{i}.Hysteresis": [
        "RW",
        "unsignedInt[0:30]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A2MeasureCtrl.{i}.MaxReportCells": [
        "RW",
        "unsignedInt[1:8]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A2MeasureCtrl.{i}.MeasurePurpose": [
        "R",
        "unsignedInt[1:100]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A2MeasureCtrl.{i}.ReportAmount": [
        "RW",
        "unsignedInt[0:2, 4, 8, 16, 32, 64]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A2MeasureCtrl.{i}.ReportInterval": [
        "RW",
        "unsignedInt[120, 240, 480, 640, 1024, 2048, 5120, 10240, 60000, 360000, 720000, 1800000]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A2MeasureCtrl.{i}.ReportQuantityCell": [
        "RW",
        "string"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A2MeasureCtrl.{i}.TimeToTrigger": [
        "RW",
        "unsignedInt[0,40, 64, 80,100,128, 160,256,320, 480, 512, 640, 1024,1280,2560,5120]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A2MeasureCtrl.{i}.RsType": [
        "RW",
        "string"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A2MeasureCtrl.{i}.IncludeBeamMeasurements": [
        "RW",
        "boolean"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A3MeasureCtrl.1.Enable": [
        "RW",
        "boolean"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A3MeasureCtrl.1.A3OffsetRSRP": [
        "RW",
        "int[-30:30]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A3MeasureCtrl.1.A3OffsetRSRQ": [
        "RW",
        "int[-30:30]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A3MeasureCtrl.1.A3OffsetSINR": [
        "RW",
        "int[-30:30]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A3MeasureCtrl.1.RptQuantityRsIndex": [
        "RW",
        "string"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A3MeasureCtrl.1.MaxNrofRSIndexToReport": [
        "RW",
        "unsignedInt[1:32,0x0000FFFF]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A3MeasureCtrl.1.Hysteresis": [
        "RW",
        "unsignedInt[0:30]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A3MeasureCtrl.1.MaxReportCells": [
        "RW",
        "unsignedInt[1:8]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A3MeasureCtrl.1.MeasurePurpose": [
        "R",
        "unsignedInt[1:100]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A3MeasureCtrl.1.ReportAmount": [
        "RW",
        "unsignedInt[0:2, 4, 8, 16, 32, 64]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A3MeasureCtrl.1.ReportOnLeave": [
        "RW",
        "boolean"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A3MeasureCtrl.1.ReportInterval": [
        "RW",
        "unsignedInt[120, 240, 480, 640, 1024, 2048, 5120, 10240, 60000, 360000, 720000, 1800000]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A3MeasureCtrl.1.ReportQuantityCell": [
        "RW",
        "string"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A3MeasureCtrl.1.TimeToTrigger": [
        "RW",
        "unsignedInt[0,40, 64, 80,100,128, 160,256,320, 480, 512, 640, 1024,1280,2560,5120]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A3MeasureCtrl.1.UseWhiteCellList": [
        "RW",
        "boolean"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A3MeasureCtrl.1.RsType": [
        "RW",
        "string"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A3MeasureCtrl.1.IncludeBeamMeasurements": [
        "RW",
        "boolean"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A3MeasureCtrl.2.Enable": [
        "RW",
        "boolean"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A3MeasureCtrl.2.A3OffsetRSRP": [
        "RW",
        "int[-30:30]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A3MeasureCtrl.2.A3OffsetRSRQ": [
        "RW",
        "int[-30:30]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A3MeasureCtrl.2.A3OffsetSINR": [
        "RW",
        "int[-30:30]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A3MeasureCtrl.2.RptQuantityRsIndex": [
        "RW",
        "string"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A3MeasureCtrl.2.MaxNrofRSIndexToReport": [
        "RW",
        "unsignedInt[1:32,0x0000FFFF]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A3MeasureCtrl.2.Hysteresis": [
        "RW",
        "unsignedInt[0:30]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A3MeasureCtrl.2.MaxReportCells": [
        "RW",
        "unsignedInt[1:8]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A3MeasureCtrl.2.MeasurePurpose": [
        "R",
        "unsignedInt[1:100]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A3MeasureCtrl.2.ReportAmount": [
        "RW",
        "unsignedInt[0:2, 4, 8, 16, 32, 64]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A3MeasureCtrl.2.ReportOnLeave": [
        "RW",
        "boolean"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A3MeasureCtrl.2.ReportInterval": [
        "RW",
        "unsignedInt[120, 240, 480, 640, 1024, 2048, 5120, 10240, 60000, 360000, 720000, 1800000]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A3MeasureCtrl.2.ReportQuantityCell": [
        "RW",
        "string"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A3MeasureCtrl.2.TimeToTrigger": [
        "RW",
        "unsignedInt[0,40, 64, 80,100,128, 160,256,320, 480, 512, 640, 1024,1280,2560,5120]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A3MeasureCtrl.2.UseWhiteCellList": [
        "RW",
        "boolean"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A3MeasureCtrl.2.RsType": [
        "RW",
        "string"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A3MeasureCtrl.2.IncludeBeamMeasurements": [
        "RW",
        "boolean"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A3MeasureCtrl.{i}.Enable": [
        "RW",
        "boolean"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A3MeasureCtrl.{i}.A3OffsetRSRP": [
        "RW",
        "int[-30:30]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A3MeasureCtrl.{i}.A3OffsetRSRQ": [
        "RW",
        "int[-30:30]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A3MeasureCtrl.{i}.A3OffsetSINR": [
        "RW",
        "int[-30:30]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A3MeasureCtrl.{i}.RptQuantityRsIndex": [
        "RW",
        "string"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A3MeasureCtrl.{i}.MaxNrofRSIndexToReport": [
        "RW",
        "unsignedInt[1:32,0x0000FFFF]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A3MeasureCtrl.{i}.Hysteresis": [
        "RW",
        "unsignedInt[0:30]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A3MeasureCtrl.{i}.MaxReportCells": [
        "RW",
        "unsignedInt[1:8]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A3MeasureCtrl.{i}.MeasurePurpose": [
        "R",
        "unsignedInt[1:100]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A3MeasureCtrl.{i}.ReportAmount": [
        "RW",
        "unsignedInt[0:2, 4, 8, 16, 32, 64]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A3MeasureCtrl.{i}.ReportOnLeave": [
        "RW",
        "boolean"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A3MeasureCtrl.{i}.ReportInterval": [
        "RW",
        "unsignedInt[120, 240, 480, 640, 1024, 2048, 5120, 10240, 60000, 360000, 720000, 1800000]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A3MeasureCtrl.{i}.ReportQuantityCell": [
        "RW",
        "string"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A3MeasureCtrl.{i}.TimeToTrigger": [
        "RW",
        "unsignedInt[0,40, 64, 80,100,128, 160,256,320, 480, 512, 640, 1024,1280,2560,5120]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A3MeasureCtrl.{i}.UseWhiteCellList": [
        "RW",
        "boolean"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A3MeasureCtrl.{i}.RsType": [
        "RW",
        "string"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A3MeasureCtrl.{i}.IncludeBeamMeasurements": [
        "RW",
        "boolean"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A4MeasureCtrl.1.Enable": [
        "RW",
        "boolean"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A4MeasureCtrl.1.A4ThresholdRSRP": [
        "RW",
        "unsignedInt[0:127]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A4MeasureCtrl.1.A4ThresholdRSRQ": [
        "RW",
        "unsignedInt[0:127]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A4MeasureCtrl.1.A4ThresholdSINR": [
        "RW",
        "unsignedInt[0:127]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A4MeasureCtrl.1.RptQuantityRsIndex": [
        "RW",
        "string"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A4MeasureCtrl.1.MaxNrofRSIndexToReport": [
        "RW",
        "unsignedInt[1:32,0x0000FFFF]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A4MeasureCtrl.1.ReportOnLeave": [
        "RW",
        "boolean"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A4MeasureCtrl.1.Hysteresis": [
        "RW",
        "unsignedInt[0:34]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A4MeasureCtrl.1.MaxReportCells": [
        "RW",
        "unsignedInt[1:8]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A4MeasureCtrl.1.MeasurePurpose": [
        "R",
        "unsignedInt[1:100]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A4MeasureCtrl.1.ReportAmount": [
        "RW",
        "unsignedInt[0:2, 4, 8, 16, 32, 64]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A4MeasureCtrl.1.ReportInterval": [
        "RW",
        "unsignedInt[120, 240, 480, 640, 1024, 2048, 5120, 10240, 60000, 360000, 720000, 1800000]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A4MeasureCtrl.1.ReportQuantityCell": [
        "RW",
        "string"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A4MeasureCtrl.1.TimeToTrigger": [
        "RW",
        "unsignedInt[0,40, 64, 80,100,128, 160,256,320, 480, 512, 640, 1024,1280,2560,5120]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A4MeasureCtrl.1.UseWhiteCellList": [
        "RW",
        "boolean"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A4MeasureCtrl.1.RsType": [
        "RW",
        "string"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A4MeasureCtrl.1.IncludeBeamMeasurements": [
        "RW",
        "boolean"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A4MeasureCtrl.{i}.Enable": [
        "RW",
        "boolean"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A4MeasureCtrl.{i}.A4ThresholdRSRP": [
        "RW",
        "unsignedInt[0:127]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A4MeasureCtrl.{i}.A4ThresholdRSRQ": [
        "RW",
        "unsignedInt[0:127]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A4MeasureCtrl.{i}.A4ThresholdSINR": [
        "RW",
        "unsignedInt[0:127]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A4MeasureCtrl.{i}.RptQuantityRsIndex": [
        "RW",
        "string"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A4MeasureCtrl.{i}.MaxNrofRSIndexToReport": [
        "RW",
        "unsignedInt[1:32,0x0000FFFF]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A4MeasureCtrl.{i}.ReportOnLeave": [
        "RW",
        "boolean"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A4MeasureCtrl.{i}.Hysteresis": [
        "RW",
        "unsignedInt[0:34]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A4MeasureCtrl.{i}.MaxReportCells": [
        "RW",
        "unsignedInt[1:8]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A4MeasureCtrl.{i}.MeasurePurpose": [
        "R",
        "unsignedInt[1:100]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A4MeasureCtrl.{i}.ReportAmount": [
        "RW",
        "unsignedInt[0:2, 4, 8, 16, 32, 64]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A4MeasureCtrl.{i}.ReportInterval": [
        "RW",
        "unsignedInt[120, 240, 480, 640, 1024, 2048, 5120, 10240, 60000, 360000, 720000, 1800000]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A4MeasureCtrl.{i}.ReportQuantityCell": [
        "RW",
        "string"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A4MeasureCtrl.{i}.TimeToTrigger": [
        "RW",
        "unsignedInt[0,40, 64, 80,100,128, 160,256,320, 480, 512, 640, 1024,1280,2560,5120]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A4MeasureCtrl.{i}.UseWhiteCellList": [
        "RW",
        "boolean"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A4MeasureCtrl.{i}.RsType": [
        "RW",
        "string"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A4MeasureCtrl.{i}.IncludeBeamMeasurements": [
        "RW",
        "boolean"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A5MeasureCtrl.1.Enable": [
        "RW",
        "boolean"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A5MeasureCtrl.1.A5Threshold1RSRP": [
        "RW",
        "unsignedInt[0:127]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A5MeasureCtrl.1.A5Threshold1RSRQ": [
        "RW",
        "unsignedInt[0:127]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A5MeasureCtrl.1.A5Threshold1SINR": [
        "RW",
        "unsignedInt[0:127]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A5MeasureCtrl.1.A5Threshold2RSRP": [
        "RW",
        "unsignedInt[0:127]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A5MeasureCtrl.1.A5Threshold2RSRQ": [
        "RW",
        "unsignedInt[0:127]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A5MeasureCtrl.1.A5Threshold2SINR": [
        "RW",
        "unsignedInt[0:127]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A5MeasureCtrl.1.RptQuantityRsIndex": [
        "RW",
        "string"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A5MeasureCtrl.1.MaxNrofRSIndexToReport": [
        "RW",
        "unsignedInt[1:32,0x0000FFFF]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A5MeasureCtrl.1.ReportOnLeave": [
        "RW",
        "boolean"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A5MeasureCtrl.1.Hysteresis": [
        "RW",
        "unsignedInt[0:30]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A5MeasureCtrl.1.MaxReportCells": [
        "RW",
        "unsignedInt[1:8]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A5MeasureCtrl.1.MeasurePurpose": [
        "R",
        "unsignedInt[1:100]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A5MeasureCtrl.1.ReportAmount": [
        "RW",
        "unsignedInt[0:2, 4, 8, 16, 32, 64]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A5MeasureCtrl.1.ReportInterval": [
        "RW",
        "unsignedInt[120, 240, 480, 640, 1024, 2048, 5120, 10240, 60000, 360000, 720000, 1800000]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A5MeasureCtrl.1.ReportQuantityCell": [
        "RW",
        "string"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A5MeasureCtrl.1.TimeToTrigger": [
        "RW",
        "unsignedInt[0,40, 64, 80,100,128, 160,256,320, 480, 512, 640, 1024,1280,2560,5120]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A5MeasureCtrl.1.UseWhiteCellList": [
        "RW",
        "boolean"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A5MeasureCtrl.1.RsType": [
        "RW",
        "string"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A5MeasureCtrl.1.IncludeBeamMeasurements": [
        "RW",
        "boolean"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A5MeasureCtrl.{i}.Enable": [
        "RW",
        "boolean"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A5MeasureCtrl.{i}.A5Threshold1RSRP": [
        "RW",
        "unsignedInt[0:127]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A5MeasureCtrl.{i}.A5Threshold1RSRQ": [
        "RW",
        "unsignedInt[0:127]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A5MeasureCtrl.{i}.A5Threshold1SINR": [
        "RW",
        "unsignedInt[0:127]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A5MeasureCtrl.{i}.A5Threshold2RSRP": [
        "RW",
        "unsignedInt[0:127]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A5MeasureCtrl.{i}.A5Threshold2RSRQ": [
        "RW",
        "unsignedInt[0:127]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A5MeasureCtrl.{i}.A5Threshold2SINR": [
        "RW",
        "unsignedInt[0:127]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A5MeasureCtrl.{i}.RptQuantityRsIndex": [
        "RW",
        "string"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A5MeasureCtrl.{i}.MaxNrofRSIndexToReport": [
        "RW",
        "unsignedInt[1:32,0x0000FFFF]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A5MeasureCtrl.{i}.ReportOnLeave": [
        "RW",
        "boolean"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A5MeasureCtrl.{i}.Hysteresis": [
        "RW",
        "unsignedInt[0:30]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A5MeasureCtrl.{i}.MaxReportCells": [
        "RW",
        "unsignedInt[1:8]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A5MeasureCtrl.{i}.MeasurePurpose": [
        "R",
        "unsignedInt[1:100]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A5MeasureCtrl.{i}.ReportAmount": [
        "RW",
        "unsignedInt[0:2, 4, 8, 16, 32, 64]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A5MeasureCtrl.{i}.ReportInterval": [
        "RW",
        "unsignedInt[120, 240, 480, 640, 1024, 2048, 5120, 10240, 60000, 360000, 720000, 1800000]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A5MeasureCtrl.{i}.ReportQuantityCell": [
        "RW",
        "string"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A5MeasureCtrl.{i}.TimeToTrigger": [
        "RW",
        "unsignedInt[0,40, 64, 80,100,128, 160,256,320, 480, 512, 640, 1024,1280,2560,5120]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A5MeasureCtrl.{i}.UseWhiteCellList": [
        "RW",
        "boolean"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A5MeasureCtrl.{i}.RsType": [
        "RW",
        "string"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A5MeasureCtrl.{i}.IncludeBeamMeasurements": [
        "RW",
        "boolean"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.IRAT.B1MeasureCtrl.1.Enable": [
        "RW",
        "boolean"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.IRAT.B1MeasureCtrl.1.B1ThresholdEUTRARsrp": [
        "RW",
        "unsignedInt[0:97]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.IRAT.B1MeasureCtrl.1.B1ThresholdEUTRARsrq": [
        "RW",
        "unsignedInt[0:34]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.IRAT.B1MeasureCtrl.1.B1ThresholdEUTRASinr": [
        "RW",
        "unsignedInt[0:127]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.IRAT.B1MeasureCtrl.1.Hysteresis": [
        "RW",
        "unsignedInt[0:30]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.IRAT.B1MeasureCtrl.1.MaxReportCells": [
        "RW",
        "unsignedInt[1:8]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.IRAT.B1MeasureCtrl.1.MeasurePurpose": [
        "R",
        "unsignedInt[1:100]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.IRAT.B1MeasureCtrl.1.ReportAmount": [
        "RW",
        "unsignedInt[0:2, 4, 8, 16, 32, 64]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.IRAT.B1MeasureCtrl.1.ReportInterval": [
        "RW",
        "unsignedInt[120, 240, 480, 640, 1024, 2048, 5120, 10240, 60000, 360000, 720000, 1800000]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.IRAT.B1MeasureCtrl.1.TimeToTrigger": [
        "RW",
        "unsignedInt[0,40, 64, 80,100,128, 160,256,320, 480, 512, 640, 1024,1280,2560,5120]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.IRAT.B1MeasureCtrl.1.ReportQuantity": [
        "RW",
        "string"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.IRAT.B1MeasureCtrl.1.ReportOnLeave": [
        "RW",
        "boolean"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.IRAT.B1MeasureCtrl.{i}.Enable": [
        "RW",
        "boolean"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.IRAT.B1MeasureCtrl.{i}.B1ThresholdEUTRARsrp": [
        "RW",
        "unsignedInt[0:97]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.IRAT.B1MeasureCtrl.{i}.B1ThresholdEUTRARsrq": [
        "RW",
        "unsignedInt[0:34]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.IRAT.B1MeasureCtrl.{i}.B1ThresholdEUTRASinr": [
        "RW",
        "unsignedInt[0:127]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.IRAT.B1MeasureCtrl.{i}.Hysteresis": [
        "RW",
        "unsignedInt[0:30]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.IRAT.B1MeasureCtrl.{i}.MaxReportCells": [
        "RW",
        "unsignedInt[1:8]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.IRAT.B1MeasureCtrl.{i}.MeasurePurpose": [
        "R",
        "unsignedInt[1:100]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.IRAT.B1MeasureCtrl.{i}.ReportAmount": [
        "RW",
        "unsignedInt[0:2, 4, 8, 16, 32, 64]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.IRAT.B1MeasureCtrl.{i}.ReportInterval": [
        "RW",
        "unsignedInt[120, 240, 480, 640, 1024, 2048, 5120, 10240, 60000, 360000, 720000, 1800000]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.IRAT.B1MeasureCtrl.{i}.TimeToTrigger": [
        "RW",
        "unsignedInt[0,40, 64, 80,100,128, 160,256,320, 480, 512, 640, 1024,1280,2560,5120]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.IRAT.B1MeasureCtrl.{i}.ReportQuantity": [
        "RW",
        "string"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.IRAT.B1MeasureCtrl.{i}.ReportOnLeave": [
        "RW",
        "boolean"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.IRAT.B2MeasureCtrl.1.Enable": [
        "RW",
        "boolean"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.IRAT.B2MeasureCtrl.1.B2Threshold1RSRP": [
        "RW",
        "unsignedInt[0:127]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.IRAT.B2MeasureCtrl.1.B2Threshold1RSRQ": [
        "RW",
        "unsignedInt[0:127]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.IRAT.B2MeasureCtrl.1.B2Threshold1SINR": [
        "RW",
        "unsignedInt[0:127]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.IRAT.B2MeasureCtrl.1.B2Threshold2EUTRARSRP": [
        "RW",
        "unsignedInt[0:97]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.IRAT.B2MeasureCtrl.1.B2Threshold2EUTRARSRQ": [
        "RW",
        "unsignedInt[0:34]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.IRAT.B2MeasureCtrl.1.B2Threshold2EUTRASINR": [
        "RW",
        "unsignedInt[0:127]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.IRAT.B2MeasureCtrl.1.Hysteresis": [
        "RW",
        "unsignedInt[0:30]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.IRAT.B2MeasureCtrl.1.MaxReportCells": [
        "RW",
        "unsignedInt[1:8]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.IRAT.B2MeasureCtrl.1.MeasurePurpose": [
        "R",
        "unsignedInt[1:100]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.IRAT.B2MeasureCtrl.1.ReportAmount": [
        "RW",
        "unsignedInt[0:2, 4, 8, 16, 32, 64]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.IRAT.B2MeasureCtrl.1.ReportInterval": [
        "RW",
        "unsignedInt[120, 240, 480, 640, 1024, 2048, 5120, 10240, 60000, 360000, 720000, 1800000]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.IRAT.B2MeasureCtrl.1.TimeToTrigger": [
        "RW",
        "unsignedInt[0,40, 64, 80,100,128, 160,256,320, 480, 512, 640, 1024,1280,2560,5120]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.IRAT.B2MeasureCtrl.1.ReportQuantity": [
        "RW",
        "string"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.IRAT.B2MeasureCtrl.1.ReportOnLeave": [
        "RW",
        "boolean"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.IRAT.B2MeasureCtrl.{i}.Enable": [
        "RW",
        "boolean"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.IRAT.B2MeasureCtrl.{i}.B2Threshold1RSRP": [
        "RW",
        "unsignedInt[0:127]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.IRAT.B2MeasureCtrl.{i}.B2Threshold1RSRQ": [
        "RW",
        "unsignedInt[0:127]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.IRAT.B2MeasureCtrl.{i}.B2Threshold1SINR": [
        "RW",
        "unsignedInt[0:127]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.IRAT.B2MeasureCtrl.{i}.B2Threshold2EUTRARSRP": [
        "RW",
        "unsignedInt[0:97]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.IRAT.B2MeasureCtrl.{i}.B2Threshold2EUTRARSRQ": [
        "RW",
        "unsignedInt[0:34]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.IRAT.B2MeasureCtrl.{i}.B2Threshold2EUTRASINR": [
        "RW",
        "unsignedInt[0:127]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.IRAT.B2MeasureCtrl.{i}.Hysteresis": [
        "RW",
        "unsignedInt[0:30]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.IRAT.B2MeasureCtrl.{i}.MaxReportCells": [
        "RW",
        "unsignedInt[1:8]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.IRAT.B2MeasureCtrl.{i}.MeasurePurpose": [
        "R",
        "unsignedInt[1:100]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.IRAT.B2MeasureCtrl.{i}.ReportAmount": [
        "RW",
        "unsignedInt[0:2, 4, 8, 16, 32, 64]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.IRAT.B2MeasureCtrl.{i}.ReportInterval": [
        "RW",
        "unsignedInt[120, 240, 480, 640, 1024, 2048, 5120, 10240, 60000, 360000, 720000, 1800000]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.IRAT.B2MeasureCtrl.{i}.TimeToTrigger": [
        "RW",
        "unsignedInt[0,40, 64, 80,100,128, 160,256,320, 480, 512, 640, 1024,1280,2560,5120]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.IRAT.B2MeasureCtrl.{i}.ReportQuantity": [
        "RW",
        "string"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.IRAT.B2MeasureCtrl.{i}.ReportOnLeave": [
        "RW",
        "boolean"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.IdleMode.Common.NrofSSBlocksToAverage": [
        "RW",
        "unsignedInt[2:16,0x00000FFF]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.IdleMode.Common.IntraFreqReselection": [
        "RW",
        "boolean"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.IdleMode.Common.ThresholdRSRP": [
        "RW",
        "unsignedInt[0:127,0x00000FFF]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.IdleMode.Common.ThresholdRSRQ": [
        "RW",
        "unsignedInt[0:127,0x00000FFF]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.IdleMode.Common.ThresholdSINR": [
        "RW",
        "unsignedInt[0:127,0x00000FFF]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.IdleMode.Common.Qhyst": [
        "RW",
        "unsignedInt[0:15]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.IdleMode.Common.TEvaluation": [
        "RW",
        "unsignedInt[0:4]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.IdleMode.Common.THystNormal": [
        "RW",
        "unsignedInt[0:4]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.IdleMode.IntraFreq.QRxLevMinSIB1": [
        "RW",
        "int[-70:-22]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.IdleMode.IntraFreq.QRxLevMinSIB2": [
        "RW",
        "int[-70:-22]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.IdleMode.IntraFreq.Qqualminoffset": [
        "RW",
        "unsignedInt[1:8]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.IdleMode.IntraFreq.QRxLevMinOffset": [
        "RW",
        "unsignedInt[1:8]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.IdleMode.IntraFreq.Qoffsettemp": [
        "RW",
        "unsignedInt[1:15]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.IdleMode.IntraFreq.SIntraSearchP": [
        "RW",
        "unsignedInt[0:31]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.IdleMode.IntraFreq.SIntraSearchQ": [
        "RW",
        "unsignedInt[0:31,0x0FFFFFFF]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.IdleMode.IntraFreq.TReselectionNR": [
        "RW",
        "unsignedInt[0:7]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.IdleMode.IntraFreq.CellReselectionPriority": [
        "RW",
        "unsignedInt[0:7]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.IdleMode.IntraFreq.CellReselectionSubPriority": [
        "RW",
        "unsignedInt[0:3]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.IdleMode.IntraFreq.Pmax": [
        "RW",
        "int[-30:33,0x0FFFFFFF]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.IdleMode.IntraFreq.ThreshServingLowP": [
        "RW",
        "unsignedInt[0:31]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.IdleMode.IntraFreq.ThreshServingLowQ": [
        "RW",
        "unsignedInt[0:31,0x0FFFFFFF]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.IdleMode.IntraFreq.QQualMinSIB2": [
        "RW",
        "int[-34:-3,0x0FFFFFFF]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.IdleMode.IntraFreq.QQualMinSIB1": [
        "RW",
        "int[-34:-3,0x0FFFFFFF]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.IdleMode.IntraFreq.DeriveSSBIndexFromCell": [
        "RW",
        "boolean"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.IdleMode.IntraFreq.BlackPhysCellIdStart": [
        "RW",
        "unsignedInt[0:1007]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.IdleMode.IntraFreq.BlackPhysCellIdRange": [
        "RW",
        "unsignedInt[0:14]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.IdleMode.IntraFreq.SNonIntraSearchP": [
        "RW",
        "unsignedInt[0:31,0x0FFFFFFF]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.IdleMode.IntraFreq.SNonIntraSearchQ": [
        "RW",
        "unsignedInt[0:31,0x0FFFFFFF]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.IdleMode.InterFreq.Carrier.{i}.DlCarrierFreq": [
        "RW",
        "unsignedInt[0:3279165]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.IdleMode.InterFreq.Carrier.{i}.NrofSSBlocksToAverage": [
        "RW",
        "unsignedInt[2:16,0x00000FFF]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.IdleMode.InterFreq.Carrier.{i}.AbsThreshSSBlocksConsolidation": [
        "RW",
        "unsignedInt[0:127,0x00000FFF]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.IdleMode.InterFreq.Carrier.{i}.ThresholdRSRQ": [
        "RW",
        "unsignedInt[0:127,0x00000FFF]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.IdleMode.InterFreq.Carrier.{i}.ThresholdSINR": [
        "RW",
        "unsignedInt[0:127,0x00000FFF]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.IdleMode.InterFreq.Carrier.{i}.SsbSubcarrierSpacing": [
        "RW",
        "unsignedInt[0:4]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.IdleMode.InterFreq.Carrier.{i}.DeriveSSBIndexFromCell": [
        "RW",
        "boolean"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.IdleMode.InterFreq.Carrier.{i}.QRxLevMin": [
        "RW",
        "int[-70:-22]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.IdleMode.InterFreq.Carrier.{i}.QQualMin": [
        "RW",
        "int[-34:-3,0x0FFFFFFF]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.IdleMode.InterFreq.Carrier.{i}.Pmax": [
        "RW",
        "int[-30:33,0x0FFFFFFF]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.IdleMode.InterFreq.Carrier.{i}.TReselectionNR": [
        "RW",
        "unsignedInt[0:7]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.IdleMode.InterFreq.Carrier.{i}.ThreshXHighP": [
        "RW",
        "unsignedInt[0:31]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.IdleMode.InterFreq.Carrier.{i}.ThreshXLowP": [
        "RW",
        "unsignedInt[0:31]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.IdleMode.InterFreq.Carrier.{i}.ThreshXHighQ": [
        "RW",
        "unsignedInt[0:31]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.IdleMode.InterFreq.Carrier.{i}.ThreshXLowQ": [
        "RW",
        "unsignedInt[0:31]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.IdleMode.InterFreq.Carrier.{i}.CellReselectionPriority": [
        "RW",
        "unsignedInt[0:7]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.IdleMode.InterFreq.Carrier.{i}.CellReselectionSubPriority": [
        "RW",
        "unsignedInt[0:3]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.IdleMode.InterFreq.Carrier.{i}.QOffsetFreq": [
        "RW",
        "int[-24:-8, -6:6, 8:24]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.IdleMode.InterFreq.Carrier.{i}.BlackPhysCellIdStart": [
        "RW",
        "unsignedInt[0:1007]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.IdleMode.InterFreq.Carrier.{i}.BlackPhysCellIdRange": [
        "RW",
        "unsignedInt[0:14]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.IdleMode.EUTRA.Carrier.{i}.EUTRACarrierARFCN": [
        "RW",
        "unsignedInt[0:65535]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.IdleMode.EUTRA.Carrier.{i}.TReselectionEUTRA": [
        "RW",
        "unsignedInt[0:7]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.IdleMode.EUTRA.Carrier.{i}.CellReselectionPriority": [
        "RW",
        "unsignedInt[0:7]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.IdleMode.EUTRA.Carrier.{i}.ThreshXHigh": [
        "RW",
        "unsignedInt[0:31]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.IdleMode.EUTRA.Carrier.{i}.ThreshXLow": [
        "RW",
        "unsignedInt[0:31]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.IdleMode.EUTRA.Carrier.{i}.QRxLevMin": [
        "RW",
        "int[-70:-22]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.IdleMode.EUTRA.Carrier.{i}.QQualMin": [
        "RW",
        "int[-34:-3]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.IdleMode.EUTRA.Carrier.{i}.PMaxEUTRA": [
        "RW",
        "int[-30:33]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.IdleMode.EUTRA.Carrier.{i}.ThreshXHighQ": [
        "RW",
        "unsignedInt[0:31]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.IdleMode.EUTRA.Carrier.{i}.ThreshXLowQ": [
        "RW",
        "unsignedInt[0:31]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.IdleMode.EUTRA.Carrier.{i}.AllowedMeasBandwidth": [
        "RW",
        "string(64)"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.IdleMode.EUTRA.Carrier.{i}.PresenceAntennaPort1": [
        "RW",
        "boolean"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.IdleMode.EUTRA.Carrier.{i}.BlackPhysCellIdStart": [
        "RW",
        "unsignedInt[0:503]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.IdleMode.EUTRA.Carrier.{i}.BlackPhysCellIdRange": [
        "RW",
        "unsignedInt[0:14]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.PeriodMeasCtrl.{i}.MeasurePurpose": [
        "R",
        "unsignedInt[1:4]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.PeriodMeasCtrl.{i}.ReportQuantity": [
        "RW",
        "string"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.PeriodMeasCtrl.{i}.MaxReportCells": [
        "RW",
        "unsignedInt[1:8]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.PeriodMeasCtrl.{i}.ReportInterval": [
        "RW",
        "unsignedInt[120, 240, 480, 640, 1024, 2048, 5120, 10240,60000,360000, 720000,1800000]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.PeriodMeasCtrl.{i}.ReportAmount": [
        "RW",
        "unsignedInt[0:2, 4, 8, 16, 32, 64]"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.ReportCGI.{i}.PhysCellId": [
        "RW",
        "unsignedInt[0:1007]"
    ],
    "Device.Services.FAPService.{i}.Transport.SCTP.Enable": [
        "RW",
        "Boolean"
    ],
    "Device.Services.FAPService.{i}.Transport.SCTP.RTOInitial": [
        "RW",
        "unsignedInt"
    ],
    "Device.Services.FAPService.{i}.Transport.SCTP.RTOMin": [
        "RW",
        "unsignedInt"
    ],
    "Device.Services.FAPService.{i}.Transport.SCTP.RTOMax": [
        "RW",
        "unsignedInt"
    ],
    "Device.Services.FAPService.{i}.Transport.SCTP.MaxInitRetransmits": [
        "RW",
        "unsignedInt"
    ],
    "Device.Services.FAPService.{i}.Transport.SCTP.HBInterval": [
        "RW",
        "unsignedInt[1:]"
    ],
    "Device.Services.FAPService.{i}.Transport.SCTP.MaxPathRetransmits": [
        "RW",
        "unsignedInt"
    ],
    "Device.Services.FAPService.{i}.Transport.SCTP.MaxAssociationRetransmits": [
        "RW",
        "unsignedInt"
    ],
    "Device.Services.FAPService.{i}.Transport.SCTP.ValCookieLife": [
        "RW",
        "unsignedInt"
    ],
    "Device.SoftwareCtrl.AutoActivateEnable": [
        "RW",
        "boolean"
    ],
    "Device.SoftwareCtrl.ActivateTime": [
        "RW",
        "dateTime"
    ],
    "Device.SoftwareCtrl.ActivateEnable": [
        "RW",
        "boolean"
    ],
    "Device.SoftwareCtrl.SystemCurrentVersion": [
        "R",
        "string(64)"
    ],
    "Device.SoftwareCtrl.SystemBackupVersion": [
        "R",
        "string(64)"
    ],
    "Device.Time.Enable": [
        "RW",
        "boolean"
    ],
    "Device.Time.NTPServer1": [
        "RW",
        "string(64)"
    ],
    "Device.Time.NTPServer2": [
        "RW",
        "string(64)"
    ],
    "Device.Time.NTPServer3": [
        "RW",
        "string(64)"
    ],
    "Device.Time.NTPServer4": [
        "RW",
        "string(64)"
    ],
    "Device.Time.NTPServer5": [
        "RW",
        "string(64)"
    ],
    "Device.Time.CurrentLocalTime": [
        "R",
        "dateTime"
    ],
    "Device.Time.LocalTimeZoneName": [
        "RW",
        "string(64)"
    ],
    "Device.DeviceInfo.MU.{i}.": [
        "RW",
        "null"
    ],
    "Device.DeviceInfo.MU.{i}.Slot.{i}.": [
        "R",
        "null"
    ],
    "Device.DeviceInfo.MU.{i}.Slot.{i}.EU.{i}.": [
        "RW",
        "null"
    ],
    "Device.DeviceInfo.MU.{i}.Slot.{i}.EU.{i}.RU.{i}.": [
        "RW",
        "null"
    ],
    "Device.FaultMgmt.SupportedAlarm.{i}.": [
        "R",
        "null"
    ],
    "Device.FaultMgmt.CurrentAlarm.{i}.": [
        "R",
        "null"
    ],
    "Device.FaultMgmt.HistoryEvent.{i}.": [
        "R",
        "null"
    ],
    "Device.FaultMgmt.ExpeditedEvent.{i}.": [
        "R",
        "null"
    ],
    "Device.FaultMgmt.QueuedEvent.{i}.": [
        "R",
        "null"
    ],
    "Device.FAP.MRMgmt.Config.{i}.": [
        "RW",
        "null"
    ],
    "Device.FAP.PerfMgmt.Config.{i}.": [
        "RW",
        "null"
    ],
    # 跟cmcc 不同，cmcc为R
    "Device.Services.FAPService.{i}.": [
        "RW",
        "null"
    ],
    "Device.Services.FAPService.{i}.FAPControl.NR.AMFPoolConfigParam.{i}.": [
        "RW",
        "null"
    ],
    "Device.Services.FAPService.{i}.FAPControl.NR.AMFPoolConfigParam.{i}.GUAMI.{i}.": [
        "R",
        "null"
    ],
    "Device.Services.FAPService.{i}.FAPControl.NR.XnIpAddrMapInfo.{i}.": [
        "RW",
        "null"
    ],
    "Device.Services.FAPService.{i}.FAPControl.LocalBreakout.IpRules.RuleList.{i}.": [
        "RW",
        "null"
    ],
    "Device.Services.FAPService.{i}.FAPControl.LocalBreakout.DnsRules.RuleList.{i}.": [
        "RW",
        "null"
    ],
    "Device.Services.FAPService.{i}.FAPControl.LocalBreakout.DnsRules.RuleList.{i}.DomainIpList.{i}.": [
        "RW",
        "null"
    ],
    "Device.Services.FAPService.{i}.FAPControl.LocalBreakout.PlmnRules.RuleList.{i}.": [
        "RW",
        "null"
    ],
    "Device.Services.FAPService.{i}.FAPControl.LocalBreakout.NssaiRules.RuleList.{i}.": [
        "RW",
        "null"
    ],
    "Device.Services.FAPService.{i}.FAPControl.LocalBreakout.TrafficRules.RuleList.{i}.": [
        "RW",
        "null"
    ],
    "Device.Services.FAPService.{i}.FAPControl.LocalBreakout.TrafficStatistics.IP.{i}.": [
        "RW",
        "null"
    ],
    "Device.Services.FAPService.{i}.FAPControl.LocalBreakout.TrafficStatistics.Dns.{i}.": [
        "RW",
        "null"
    ],
    "Device.Services.FAPService.{i}.FAPControl.LocalBreakout.TrafficStatistics.Plmn.{i}.": [
        "RW",
        "null"
    ],
    "Device.Services.FAPService.{i}.FAPControl.LocalBreakout.TrafficStatistics.Nssai.{i}.": [
        "RW",
        "null"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.": [
        "RW",
        "null"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.VoNR.PdcpInitParam.{i}.": [
        "RW",
        "null"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.NGC.TA.{i}.": [
        "RW",
        "null"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.NGC.TA.{i}.PLMNList.{i}.": [
        "RW",
        "null"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.NGC.TA.{i}.PLMNList.{i}.SliceList.{i}.": [
        "RW",
        "null"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.SharedCell.EquipList.{i}.": [
        "RW",
        "null"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PHY.FrequencyInfoDLSIB.MultiFrequencyBandListNRSIB.{i}.": [
        "RW",
        "null"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PHY.FrequencyInfoDLSIB.ScsSpecificCarrierList.{i}.": [
        "RW",
        "null"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PHY.BWP.BWPDL.{i}.": [
        "RW",
        "null"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PHY.BWP.BWPUL.{i}.": [
        "RW",
        "null"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PHY.BWP.BWPUL.{i}.PUSCHTimeDomainAllocationList.{i}.": [
        "RW",
        "null"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PHY.BWP.BWPDL.{i}.PDCCH.CommonSearchSpaceList.{i}.": [
        "RW",
        "null"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PHY.BWP.BWPDL.{i}.PDSCH.PDSCHTimeDomainResourceAllocationList.{i}.": [
        "RW",
        "null"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.NeighborList.NRCell.{i}.": [
        "RW",
        "null"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.NeighborList.LTECell.{i}.": [
        "RW",
        "null"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A1MeasureCtrl.{i}.": [
        "RW",
        "null"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A2MeasureCtrl.{i}.": [
        "RW",
        "null"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A3MeasureCtrl.{i}.": [
        "RW",
        "null"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A4MeasureCtrl.{i}.": [
        "RW",
        "null"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.A5MeasureCtrl.{i}.": [
        "RW",
        "null"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.IRAT.B1MeasureCtrl.{i}.": [
        "RW",
        "null"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.IRAT.B2MeasureCtrl.{i}.": [
        "RW",
        "null"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.IdleMode.InterFreq.Carrier.{i}.": [
        "RW",
        "null"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.PeriodMeasCtrl.{i}.": [
        "RW",
        "null"
    ],
    "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.Mobility.ConnMode.NR.ReportCGI.{i}.": [
        "RW",
        "null"
    ],
    "Device.Ethernet.Interface.{i}.": [
        "R",
        "null"
    ],
    "Device.Ethernet.Interface.{i}.IPv4Address.{i}.": [
        "RW",
        "null"
    ],
    "Device.Ethernet.Interface.{i}.IPv6Address.{i}.": [
        "RW",
        "null"
    ],
    "Device.Ethernet.Interface.{i}.VlanInterface.{i}.": [
        "RW",
        "null"
    ],
    "Device.Ethernet.IpRoute.{i}.": [
        "RW",
        "null"
    ],
    # 跟cmcc 不同，cmcc为R
    "Device.FAP.SCMgmt.Config.{i}.": [
        "RW",
        "null"
    ]
}