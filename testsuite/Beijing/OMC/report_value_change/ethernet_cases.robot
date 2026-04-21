*** Settings ***
Documentation
...  Case name: Ethernet Set Value Change
...  Author: wuzh1@certusnet.com.cn
...  *How To execute test case:*
...  - cd d:/robot5g
...  debug the logical OK or Not
...  robot -t test_tl_info --dryrun --variable CONFIGURATION:testsuite.config.bj_137 -b log -d d:/results testsuite/Beijing/OMC
...  Run the case command:
...  robot -t test_tl_info --variable CONFIGURATION:testsuite.config.bj_137 -b log -L TRACE -d d:/results testsuite/Beijing/OMC
...  robot -t test_tl_info -L TRACE --variable CONFIGURATION:testsuite.config.bj_137 -d d:/results testsuite/Beijing/OMC
...  robot -i OMC -L TRACE --variable CONFIGURATION:testsuite.config.bj_137 -d d:/results testsuite/Beijing/OMC/report_value_change

Resource          ./case_keyword.robot

Force Tags          BJ    OMC    DeviceInfo

Suite Setup         Run keywords     Suite Setup
...                 AND              add_check_nodes_ethernet
...                 AND              suite_setup_add
Test Setup          Run Keywords     TestCase Setup
Test Teardown       Run keywords     TestCase Teardown
Suite Teardown      Run keywords     suite_teardown_add
...                 AND              OMC Close Browser
...                 AND              Suite Teardown

Test Template        Value_Change


*** Variables ***
${wireshark_name}       wireshark_omc
${wireshark_filter}     "http and xml"

*** Test Cases ***
#veth_0
Value_Change_Ethernet_interface_DuplexMode                                  Device.Ethernet.Interface.100.DuplexMode
...                                                                         flexoran-5gnr device-manager interfaces interface 99 duplex
...                                                                         full
...                                                                         Unknown
Value_Change_Ethernet_interface_Enable                                      Device.Ethernet.Interface.100.Enable
...                                                                         flexoran-5gnr device-manager interfaces interface 99 enable
...                                                                         false
...                                                                         true
Value_Change_Ethernet_interface_MaxBitRate                                  Device.Ethernet.Interface.100.MaxBitRate
...                                                                         flexoran-5gnr device-manager interfaces interface 99 speed
...                                                                         10Mbps
...                                                                         Auto
Value_Change_Ethernet_interface_UserLabel                                   Device.Ethernet.Interface.1.UserLabel
...                                                                         flexoran-5gnr device-manager interfaces interface 0 user-label
...                                                                         veth_10
...                                                                         veth_0

Value_Change_Ethernet_interface_IPv4Address_AddressingType                  Device.Ethernet.Interface.100.IPv4Address.100.AddressingType
...                                                                         flexoran-5gnr device-manager interfaces interface 99 ipv4-list 0 origin
...                                                                         dhcp
...                                                                         static
Value_Change_Ethernet_interface_IPv4Address_DefaultGateway                  Device.Ethernet.Interface.1.IPv4Address.100.DefaultGateway
...                                                                         flexoran-5gnr device-manager interfaces interface 99 ipv4-list 0 gateway
...                                                                         255.255.255.255
...                                                                         0.0.0.0
Value_Change_Ethernet_interface_IPv4Address_IPAddress                       Device.Ethernet.Interface.1.IPv4Address.100.IPAddress
...                                                                         flexoran-5gnr device-manager interfaces interface 0 ipv4-list 0 ip
...                                                                         10.10.9.112
...                                                                         10.10.8.112
Value_Change_Ethernet_interface_IPv4Address_SubnetMask                      Device.Ethernet.Interface.100.IPv4Address.1.SubnetMask
...                                                                         flexoran-5gnr device-manager interfaces interface 99 ipv4-list 0 netmask
...                                                                         255.0.0.0
...                                                                         255.255.255.0
Value_Change_Ethernet_interface_IPv6Address_DefaultGateway                  Device.Ethernet.Interface.100.IPv6Address.1.DefaultGateway
...                                                                         flexoran-5gnr device-manager interfaces interface 99 ipv6-list 0 gateway
...                                                                         2001:da8:207::9401
...                                                                         ::
Value_Change_Ethernet_interface_IPv6Address_IPAddress                       Device.Ethernet.Interface.100.IPv6Address.1.IPAddress
...                                                                         flexoran-5gnr device-manager interfaces interface 99 ipv6-list 0 ip
...                                                                         fe80:0000:0000:0000:0000:0000:0000:0000
...                                                                         fe80:0000:0000:0000:9ec2:c4ff:fe09:9ca4
Value_Change_Ethernet_interface_IPv6Address_Origin                          Device.Ethernet.Interface.100.IPv6Address.1.Origin
...                                                                         flexoran-5gnr device-manager interfaces interface 99 ipv6-list 0 origin
...                                                                         dhcp
...                                                                         static
Value_Change_Ethernet_interface_IPv6Address_PrefixLength                    Device.Ethernet.Interface.100.IPv6Address.1.PrefixLength
...                                                                         flexoran-5gnr device-manager interfaces interface 99 ipv6-list 0 prefix-length
...                                                                         0
...                                                                         64

# vlanInterface
Set_Value_Ethernet_Interface_100_VlanInterface_1_Enable         Device.Ethernet.Interface.100.VlanInterface.1.Enable    flexoran-5gnr device-manager interfaces interface 99 vlan-list 0 enable    0    1
Set_Value_Ethernet_Interface_100_VlanInterface_1_Id             Device.Ethernet.Interface.100.VlanInterface.1.Id    flexoran-5gnr device-manager interfaces interface 99 vlan-list 0 vlan-id    0    10
Set_Value_Ethernet_Interface_100_VlanInterface_1_Name           Device.Ethernet.Interface.100.VlanInterface.1.Name    flexoran-5gnr device-manager interfaces interface 99 vlan-list 0 name    vlan1    vlan2

Set_Value_Ethernet_Interface_100_VlanInterface_1_IPv4Address_1_AddressingType1   Device.Ethernet.Interface.100.VlanInterface.1.IPv4Address.1.AddressingType    flexoran-5gnr device-manager interfaces interface 99 vlan-list 0 ipv4-list 0 origin    DHCP    Static
Set_Value_Ethernet_Interface_100_VlanInterface_1_IPv4Address_1_DefaultGateway    Device.Ethernet.Interface.100.VlanInterface.1.IPv4Address.1.DefaultGateway    flexoran-5gnr device-manager interfaces interface 99 vlan-list 0 ipv4-list 0 gateway    255.255.255.255    255.255.255.1
Set_Value_Ethernet_Interface_100_VlanInterface_1_IPv4Address_1_IPAddress    Device.Ethernet.Interface.100.VlanInterface.1.IPv4Address.1.IPAddress    flexoran-5gnr device-manager interfaces interface 99 vlan-list 0 vlan-list 0 ipv4-list 0 ip    172.21.0.1    172.21.0.3
Set_Value_Ethernet_Interface_100_VlanInterface_1_IPv4Address_1_SubnetMask    Device.Ethernet.Interface.100.VlanInterface.1.IPv4Address.1.SubnetMask    flexoran-5gnr device-manager interfaces interface 99 vlan-list 0 ipv4-list 0 netmask    255.255.255.255    255.255.255.0
Set_Value_Ethernet_Interface_100_VlanInterface_1_IPv6Address_1_DefaultGateway    Device.Ethernet.Interface.100.VlanInterface.1.IPv6Address.1.DefaultGateway   flexoran-5gnr device-manager interfaces interface 99 vlan-list 0 ipv6-list 0 gateway    255.255.255.255    255.255.255.1
Set_Value_Ethernet_Interface_100_VlanInterface_1_IPv6Address_1_IPAddress    Device.Ethernet.Interface.100.VlanInterface.1.IPv6Address.1.IPAddress   flexoran-5gnr device-manager interfaces interface 99 vlan-list 0 ipv6-list 0 ip    172.21.0.1    172.21.0.3
Set_Value_Ethernet_Interface_100_VlanInterface_1_IPv6Address_1_Origin1    Device.Ethernet.Interface.100.VlanInterface.1.IPv6Address.1.Origin   flexoran-5gnr device-manager interfaces interface 99 vlan-list 0 ipv6-list 0 origin    DHCPv6    Static
Set_Value_Ethernet_Interface_100_VlanInterface_1_IPv6Address_1_PrefixLength1    Device.Ethernet.Interface.100.VlanInterface.1.IPv6Address.1.PrefixLength   flexoran-5gnr device-manager interfaces interface 99 vlan-list 0 ipv6-list 0 prefix-length    1    8



#IpRoute
Value_Change_Device_Ethernet_IpRoute_DstIpNetwork                           Device.Ethernet.IpRoute.100.DstIpNetwork
...                                                                         flexoran-5gnr device-manager routes route 99 dst-ip-network
...                                                                         10.10.9.0
...                                                                         10.10.8.0
Value_Change_Device_Ethernet_IpRoute_GatewayIpAddress                       Device.Ethernet.IpRoute.100.GatewayIpAddress
...                                                                         flexoran-5gnr device-manager routes route 99 gateway-ip-address
...                                                                         255.255.255.0
...                                                                         0.0.0.0
Value_Change_Device_Ethernet_IpRoute_InterfaceName                          Device.Ethernet.IpRoute.100.InterfaceName
...                                                                         flexoran-5gnr device-manager routes route 99 interface-name
...                                                                         enp179s0f0
...                                                                         veth_0
Value_Change_Device_Ethernet_IpRoute_IpVer                                  Device.Ethernet.IpRoute.100.IpVer
...                                                                         flexoran-5gnr device-manager routes route 99 ip-version
...                                                                         ipv6
...                                                                         ipv4
Value_Change_Device_Ethernet_IpRoute_PrefixLength                           Device.Ethernet.IpRoute.100.PrefixLength
...                                                                         flexoran-5gnr device-manager routes route 99 prefix-length
...                                                                         0
...                                                                         24

#多个参数传递
Value_Change_Device_Ethernet_IpRoute_DstIpNetwork_GatewayIpAddress                          Device.Ethernet.IpRoute.100.DstIpNetwork|Device.Ethernet.IpRoute.100.GatewayIpAddress
...                                                                         				flexoran-5gnr device-manager routes route 99 dst-ip-network|flexoran-5gnr device-manager routes route 99 gateway-ip-address
...                                                                         				10.10.9.0|255.255.255.0
...                                                                         				10.10.8.0|0.0.0.0
Value_Change_Device_Ethernet_IpRoute_InterfaceName_IpVer_PrefixLength                       Device.Ethernet.IpRoute.100.InterfaceName|Device.Ethernet.IpRoute.100.IpVer|Device.Ethernet.IpRoute.100.PrefixLength
...                                                                         				flexoran-5gnr device-manager routes route 99 interface-name|flexoran-5gnr device-manager routes route 99 ip-version|flexoran-5gnr device-manager routes route 99 prefix-length
...                                                                         				enp179s0f0|ipv6|0
...                                                                         				veth_0|ipv4|24

Value_Change_Ethernet_interface_DuplexMode_Enable_AddressingType            Device.Ethernet.Interface.100.DuplexMode|Device.Ethernet.Interface.100.Enable|Device.Ethernet.Interface.100.IPv4Address.1.AddressingType
...                                                                         flexoran-5gnr device-manager interfaces interface 99 duplex|flexoran-5gnr device-manager interfaces interface 99 enable|flexoran-5gnr device-manager interfaces interface 99 ipv4-list 0 origin
...                                                                         full|false|dhcp
...                                                                         Unknown|true|static
Value_Change_Ethernet_interface_IPv4Address_DefaultGateway_IPAddress_SubnetMask                  	Device.Ethernet.Interface.100.IPv4Address.1.DefaultGateway|Device.Ethernet.Interface.100.IPv4Address.1.IPAddress|Device.Ethernet.Interface.100.IPv4Address.1.SubnetMask
...                                                                         								flexoran-5gnr device-manager interfaces interface 99 ipv4-list 0 gateway|flexoran-5gnr device-manager interfaces interface 99 ipv4-list 0 ip|flexoran-5gnr device-manager interfaces interface 99 ipv4-list 0 netmask
...                                                                         								255.255.255.255|10.10.9.112|255.0.0.0
...                                                                         								0.0.0.0|10.10.8.112|255.255.255.0
Value_Change_Ethernet_interface_IPv6Address_DefaultGateway_IPAddress_Origin_PrefixLength_MaxBitRate_UserLabel                  Device.Ethernet.Interface.100.IPv6Address.1.DefaultGateway|Device.Ethernet.Interface.100.IPv6Address.1.IPAddress|Device.Ethernet.Interface.100.IPv6Address.1.Origin|Device.Ethernet.Interface.100.IPv6Address.1.PrefixLength|Device.Ethernet.Interface.100.MaxBitRate|Device.Ethernet.Interface.100.UserLabel
...                                                                         															flexoran-5gnr device-manager interfaces interface 99 ipv6-list 0 gateway|flexoran-5gnr device-manager interfaces interface 99 ipv6-list 0 ip|flexoran-5gnr device-manager interfaces interface 99 ipv6-list 0 origin|flexoran-5gnr device-manager interfaces interface 99 ipv6-list 0 prefix-length|flexoran-5gnr device-manager interfaces interface 99 speed|flexoran-5gnr device-manager interfaces interface 99 user-label
...                                                                         															2001:da8:207::9401|fe80:0000:0000:0000:0000:0000:0000:0000|dhcp|0|5Gbps|veth_10
...                                                                         															::|fe80:0000:0000:0000:9ec2:c4ff:fe09:9ca4|static|64|5000|veth_0