*** Settings ***
Documentation
...  Case name: Query Value -> Ethernet
...  Author: chuj@certusnet.com.cn
...  *How To execute test case:*
...  - cd d:/robot5g
...  debug the logical OK or Not
...  robot -t test_tl_info --dryrun --variable CONFIGURATION:testsuite.config.bj_10 -b log -d d:/results testsuite/Beijing/OMC
...  Run the case command:
...  robot -t test_tl_info --variable CONFIGURATION:testsuite.config.bj_10 -b log -L TRACE -d d:/results testsuite/Beijing/OMC
...  robot -t test_tl_info -L TRACE --variable CONFIGURATION:testsuite.config.bj_10 -d d:/results testsuite/Beijing/OMC
...  robot -i OMC -L TRACE --variable CONFIGURATION:testsuite.config.bj_10 -d d:/results testsuite/Beijing/OMC/query_value

Resource          ./case_keyword.robot

Force Tags          BJ    OMC    Ethernet

Suite Setup         Run keywords     Suite Setup
...                 AND              add_check_nodes_ethernet
...                 AND              suite_setup_add
Test Setup          Run Keywords     TestCase Setup
Test Teardown       Run keywords     TestCase Teardown
Suite Teardown      Run keywords     suite_teardown_add
...                 AND              OMC Close Browser
...                 AND              Suite Teardown

Test Template        OMC_Query


*** Variables ***
${wireshark_name}       wireshark_omc
${wireshark_filter}     "http and xml"

*** Test Cases ***
#OMC_Query_DeviceInfo_3GPPSpecVersion
#    Start Wireshark
#    Query Value        Device.DeviceInfo.3GPPSpecVersion
#    Stop Wireshark
# # Ethernet
# Interface
Query_Value_Ethernet_Interface1                                   Device.Ethernet.Interface.1.
Query_Value_Ethernet_Interface_1_DuplexMode                       Device.Ethernet.Interface.1.DuplexMode
Query_Value_Ethernet_Interface_1_Enable                           Device.Ethernet.Interface.1.Enable
Query_Value_Ethernet_Interface_1_MACAddress                       Device.Ethernet.Interface.1.MACAddress
Query_Value_Ethernet_Interface_1_MaxBitRate                       Device.Ethernet.Interface.1.MaxBitRate
Query_Value_Ethernet_Interface_1_Name                             Device.Ethernet.Interface.1.Name
Query_Value_Ethernet_Interface_1_PortLocation                     Device.Ethernet.Interface.1.PortLocation
Query_Value_Ethernet_Interface_1_SignTransMedia                   Device.Ethernet.Interface.1.SignTransMedia
Query_Value_Ethernet_Interface_1_Status                           Device.Ethernet.Interface.1.Status
Query_Value_Ethernet_Interface_1_UserLabel                        Device.Ethernet.Interface.1.UserLabel
#Query_Value_Ethernet_Interface_1_VlanInterface                    Device.Ethernet.Interface.1.VlanInterface

# IPv4Address
Query_Value_Ethernet_Interface_1_IPv4Address1                     Device.Ethernet.Interface.1.IPv4Address.1.
Query_Value_Ethernet_Interface_1_IPv4Address_AddressingType       Device.Ethernet.Interface.1.IPv4Address.1.AddressingType
Query_Value_Ethernet_Interface_1_IPv4Address_DefaultGateway       Device.Ethernet.Interface.1.IPv4Address.1.DefaultGateway
Query_Value_Ethernet_Interface_1_IPv4Address_IPAddress            Device.Ethernet.Interface.1.IPv4Address.1.IPAddress
Query_Value_Ethernet_Interface_1_IPv4Address_PortType             Device.Ethernet.Interface.1.IPv4Address.1.PortType
Query_Value_Ethernet_Interface_1_IPv4Address_SubnetMask           Device.Ethernet.Interface.1.IPv4Address.1.SubnetMask

# IPv6Address
Query_Value_Ethernet_Interface_1_IPv6Address1                     Device.Ethernet.Interface.1.IPv6Address.1.
Query_Value_Ethernet_Interface_1_IPv6Address_DefaultGateway       Device.Ethernet.Interface.1.IPv6Address.1.DefaultGateway
Query_Value_Ethernet_Interface_1_IPv6Address_IPAddress            Device.Ethernet.Interface.1.IPv6Address.1.IPAddress
Query_Value_Ethernet_Interface_1_IPv6Address_Origin               Device.Ethernet.Interface.1.IPv6Address.1.Origin
Query_Value_Ethernet_Interface_1_IPv6Address_PortType             Device.Ethernet.Interface.1.IPv6Address.1.PortType
Query_Value_Ethernet_Interface_1_IPv6Address_PrefixLength         Device.Ethernet.Interface.1.IPv6Address.1.PrefixLength

Query_Value_Ethernet_Interface_2_DuplexMode                       Device.Ethernet.Interface.2.DuplexMode
Query_Value_Ethernet_Interface_2_Enable                           Device.Ethernet.Interface.2.Enable
Query_Value_Ethernet_Interface_2_MACAddress                       Device.Ethernet.Interface.2.MACAddress
Query_Value_Ethernet_Interface_2_MaxBitRate                       Device.Ethernet.Interface.2.MaxBitRate
Query_Value_Ethernet_Interface_2_Name                             Device.Ethernet.Interface.2.Name
Query_Value_Ethernet_Interface_2_PortLocation                     Device.Ethernet.Interface.2.PortLocation
Query_Value_Ethernet_Interface_2_SignTransMedia                   Device.Ethernet.Interface.2.SignTransMedia
Query_Value_Ethernet_Interface_2_Status                           Device.Ethernet.Interface.2.Status
Query_Value_Ethernet_Interface_2_UserLabel                        Device.Ethernet.Interface.2.UserLabel
#Query_Value_Ethernet_Interface_2_VlanInterface                    Device.Ethernet.Interface.2.VlanInterface

# IPv4Address
Query_Value_Ethernet_Interface_2_IPv4Address_AddressingType       Device.Ethernet.Interface.2.IPv4Address.1.AddressingType
Query_Value_Ethernet_Interface_2_IPv4Address_DefaultGateway       Device.Ethernet.Interface.2.IPv4Address.1.DefaultGateway
Query_Value_Ethernet_Interface_2_IPv4Address_IPAddress            Device.Ethernet.Interface.2.IPv4Address.1.IPAddress
Query_Value_Ethernet_Interface_2_IPv4Address_PortType             Device.Ethernet.Interface.2.IPv4Address.1.PortType
Query_Value_Ethernet_Interface_2_IPv4Address_SubnetMask           Device.Ethernet.Interface.2.IPv4Address.1.SubnetMask

# IPv6Address
Query_Value_Ethernet_Interface_2_IPv6Address_DefaultGateway       Device.Ethernet.Interface.2.IPv6Address.1.DefaultGateway
Query_Value_Ethernet_Interface_2_IPv6Address_IPAddress            Device.Ethernet.Interface.2.IPv6Address.1.IPAddress
Query_Value_Ethernet_Interface_2_IPv6Address_Origin               Device.Ethernet.Interface.2.IPv6Address.1.Origin
Query_Value_Ethernet_Interface_2_IPv6Address_PortType             Device.Ethernet.Interface.2.IPv6Address.1.PortType
Query_Value_Ethernet_Interface_2_IPv6Address_PrefixLength         Device.Ethernet.Interface.2.IPv6Address.1.PrefixLength

# Interface
Query_Value_Ethernet_Interface_3_DuplexMode                       Device.Ethernet.Interface.3.DuplexMode
Query_Value_Ethernet_Interface_3_Enable                           Device.Ethernet.Interface.3.Enable
Query_Value_Ethernet_Interface_3_MACAddress                       Device.Ethernet.Interface.3.MACAddress
Query_Value_Ethernet_Interface_3_MaxBitRate                       Device.Ethernet.Interface.3.MaxBitRate
Query_Value_Ethernet_Interface_3_Name                             Device.Ethernet.Interface.3.Name
Query_Value_Ethernet_Interface_3_PortLocation                     Device.Ethernet.Interface.3.PortLocation
Query_Value_Ethernet_Interface_3_SignTransMedia                   Device.Ethernet.Interface.3.SignTransMedia
Query_Value_Ethernet_Interface_3_Status                           Device.Ethernet.Interface.3.Status
Query_Value_Ethernet_Interface_3_UserLabel                        Device.Ethernet.Interface.3.UserLabel
#Query_Value_Ethernet_Interface_3_VlanInterface                    Device.Ethernet.Interface.3.VlanInterface

# IPv4Address
Query_Value_Ethernet_Interface_3_IPv4Address_AddressingType       Device.Ethernet.Interface.3.IPv4Address.1.AddressingType
Query_Value_Ethernet_Interface_3_IPv4Address_DefaultGateway       Device.Ethernet.Interface.3.IPv4Address.1.DefaultGateway
Query_Value_Ethernet_Interface_3_IPv4Address_IPAddress            Device.Ethernet.Interface.3.IPv4Address.1.IPAddress
Query_Value_Ethernet_Interface_3_IPv4Address_PortType             Device.Ethernet.Interface.3.IPv4Address.1.PortType
Query_Value_Ethernet_Interface_3_IPv4Address_SubnetMask           Device.Ethernet.Interface.3.IPv4Address.1.SubnetMask

# IPv6Address
Query_Value_Ethernet_Interface_6_IPv6Address_DefaultGateway       Device.Ethernet.Interface.6.IPv6Address.1.DefaultGateway
Query_Value_Ethernet_Interface_6_IPv6Address_IPAddress            Device.Ethernet.Interface.6.IPv6Address.1.IPAddress
Query_Value_Ethernet_Interface_6_IPv6Address_Origin               Device.Ethernet.Interface.6.IPv6Address.1.Origin
Query_Value_Ethernet_Interface_6_IPv6Address_PortType             Device.Ethernet.Interface.6.IPv6Address.1.PortType
Query_Value_Ethernet_Interface_6_IPv6Address_PrefixLength         Device.Ethernet.Interface.6.IPv6Address.1.PrefixLength

# Interface
Query_Value_Ethernet_Interface_4_DuplexMode                       Device.Ethernet.Interface.4.DuplexMode
Query_Value_Ethernet_Interface_4_Enable                           Device.Ethernet.Interface.4.Enable
Query_Value_Ethernet_Interface_4_MACAddress                       Device.Ethernet.Interface.4.MACAddress
Query_Value_Ethernet_Interface_4_MaxBitRate                       Device.Ethernet.Interface.4.MaxBitRate
Query_Value_Ethernet_Interface_4_Name                             Device.Ethernet.Interface.4.Name
Query_Value_Ethernet_Interface_4_PortLocation                     Device.Ethernet.Interface.4.PortLocation
Query_Value_Ethernet_Interface_4_SignTransMedia                   Device.Ethernet.Interface.4.SignTransMedia
Query_Value_Ethernet_Interface_4_Status                           Device.Ethernet.Interface.4.Status
Query_Value_Ethernet_Interface_4_UserLabel                        Device.Ethernet.Interface.4.UserLabel
#Query_Value_Ethernet_Interface_4_VlanInterface                    Device.Ethernet.Interface.4.VlanInterface

# IPv4Address
Query_Value_Ethernet_Interface_4_IPv4Address_AddressingType       Device.Ethernet.Interface.4.IPv4Address.1.AddressingType
Query_Value_Ethernet_Interface_4_IPv4Address_DefaultGateway       Device.Ethernet.Interface.4.IPv4Address.1.DefaultGateway
Query_Value_Ethernet_Interface_4_IPv4Address_IPAddress            Device.Ethernet.Interface.4.IPv4Address.1.IPAddress
Query_Value_Ethernet_Interface_4_IPv4Address_PortType             Device.Ethernet.Interface.4.IPv4Address.1.PortType
Query_Value_Ethernet_Interface_4_IPv4Address_SubnetMask           Device.Ethernet.Interface.4.IPv4Address.1.SubnetMask

# Interface
Query_Value_Ethernet_Interface_5_DuplexMode                       Device.Ethernet.Interface.5.DuplexMode
Query_Value_Ethernet_Interface_5_Enable                           Device.Ethernet.Interface.5.Enable
Query_Value_Ethernet_Interface_5_MACAddress                       Device.Ethernet.Interface.5.MACAddress
Query_Value_Ethernet_Interface_5_MaxBitRate                       Device.Ethernet.Interface.5.MaxBitRate
Query_Value_Ethernet_Interface_5_Name                             Device.Ethernet.Interface.5.Name
Query_Value_Ethernet_Interface_5_PortLocation                     Device.Ethernet.Interface.5.PortLocation
Query_Value_Ethernet_Interface_5_SignTransMedia                   Device.Ethernet.Interface.5.SignTransMedia
Query_Value_Ethernet_Interface_5_Status                           Device.Ethernet.Interface.5.Status
Query_Value_Ethernet_Interface_5_UserLabel                        Device.Ethernet.Interface.5.UserLabel
#Query_Value_Ethernet_Interface_5_VlanInterface                    Device.Ethernet.Interface.5.VlanInterface

# IPv4Address
Query_Value_Ethernet_Interface_5_IPv4Address_AddressingType       Device.Ethernet.Interface.5.IPv4Address.1.AddressingType
Query_Value_Ethernet_Interface_5_IPv4Address_DefaultGateway       Device.Ethernet.Interface.5.IPv4Address.1.DefaultGateway
Query_Value_Ethernet_Interface_5_IPv4Address_IPAddress            Device.Ethernet.Interface.5.IPv4Address.1.IPAddress
Query_Value_Ethernet_Interface_5_IPv4Address_PortType             Device.Ethernet.Interface.5.IPv4Address.1.PortType
Query_Value_Ethernet_Interface_5_IPv4Address_SubnetMask           Device.Ethernet.Interface.5.IPv4Address.1.SubnetMask

## Interface
#Query_Value_Ethernet_Interface_6_DuplexMode                       Device.Ethernet.Interface.6.DuplexMode
#Query_Value_Ethernet_Interface_6_Enable                           Device.Ethernet.Interface.6.Enable
#Query_Value_Ethernet_Interface_6_IPv4Address                      Device.Ethernet.Interface.6.IPv4Address
#Query_Value_Ethernet_Interface_6_IPv6Address                      Device.Ethernet.Interface.6.IPv6Address
#Query_Value_Ethernet_Interface_6_MACAddress                       Device.Ethernet.Interface.6.MACAddress
#Query_Value_Ethernet_Interface_6_MaxBitRate                       Device.Ethernet.Interface.6.MaxBitRate
#Query_Value_Ethernet_Interface_6_Name                             Device.Ethernet.Interface.6.Name
#Query_Value_Ethernet_Interface_6_PortLocation                     Device.Ethernet.Interface.6.PortLocation
#Query_Value_Ethernet_Interface_6_SignTransMedia                   Device.Ethernet.Interface.6.SignTransMedia
#Query_Value_Ethernet_Interface_6_Status                           Device.Ethernet.Interface.6.Status
#Query_Value_Ethernet_Interface_6_UserLabel                        Device.Ethernet.Interface.6.UserLabel
#Query_Value_Ethernet_Interface_6_VlanInterface                    Device.Ethernet.Interface.6.VlanInterface
#
## IPv4Address
#Query_Value_Ethernet_Interface_6_IPv4Address_AddressingType       Device.Ethernet.Interface.6.IPv4Address.1.AddressingType
#Query_Value_Ethernet_Interface_6_IPv4Address_DefaultGateway       Device.Ethernet.Interface.6.IPv4Address.1.DefaultGateway
#Query_Value_Ethernet_Interface_6_IPv4Address_IPAddress            Device.Ethernet.Interface.6.IPv4Address.1.IPAddress
#Query_Value_Ethernet_Interface_6_IPv4Address_PortType             Device.Ethernet.Interface.6.IPv4Address.1.PortType
#Query_Value_Ethernet_Interface_6_IPv4Address_SubnetMask           Device.Ethernet.Interface.6.IPv4Address.1.SubnetMask
#
## Interface
#Query_Value_Ethernet_Interface_7_DuplexMode                       Device.Ethernet.Interface.7.DuplexMode
#Query_Value_Ethernet_Interface_7_Enable                           Device.Ethernet.Interface.7.Enable
#Query_Value_Ethernet_Interface_7_IPv4Address                      Device.Ethernet.Interface.7.IPv4Address
#Query_Value_Ethernet_Interface_7_IPv6Address                      Device.Ethernet.Interface.7.IPv6Address
#Query_Value_Ethernet_Interface_7_MACAddress                       Device.Ethernet.Interface.7.MACAddress
#Query_Value_Ethernet_Interface_7_MaxBitRate                       Device.Ethernet.Interface.7.MaxBitRate
#Query_Value_Ethernet_Interface_7_Name                             Device.Ethernet.Interface.7.Name
#Query_Value_Ethernet_Interface_7_PortLocation                     Device.Ethernet.Interface.7.PortLocation
#Query_Value_Ethernet_Interface_7_SignTransMedia                   Device.Ethernet.Interface.7.SignTransMedia
#Query_Value_Ethernet_Interface_7_Status                           Device.Ethernet.Interface.7.Status
#Query_Value_Ethernet_Interface_7_UserLabel                        Device.Ethernet.Interface.7.UserLabel
#Query_Value_Ethernet_Interface_7_VlanInterface                    Device.Ethernet.Interface.7.VlanInterface
#
## IPv4Address
#Query_Value_Ethernet_Interface_7_IPv4Address_AddressingType       Device.Ethernet.Interface.7.IPv4Address.1.AddressingType
#Query_Value_Ethernet_Interface_7_IPv4Address_DefaultGateway       Device.Ethernet.Interface.7.IPv4Address.1.DefaultGateway
#Query_Value_Ethernet_Interface_7_IPv4Address_IPAddress            Device.Ethernet.Interface.7.IPv4Address.1.IPAddress
#Query_Value_Ethernet_Interface_7_IPv4Address_PortType             Device.Ethernet.Interface.7.IPv4Address.1.PortType
#Query_Value_Ethernet_Interface_7_IPv4Address_SubnetMask           Device.Ethernet.Interface.7.IPv4Address.1.SubnetMask
#
## Interface
#Query_Value_Ethernet_Interface_8_DuplexMode                       Device.Ethernet.Interface.8.DuplexMode
#Query_Value_Ethernet_Interface_8_Enable                           Device.Ethernet.Interface.8.Enable
#Query_Value_Ethernet_Interface_8_IPv4Address                      Device.Ethernet.Interface.8.IPv4Address
#Query_Value_Ethernet_Interface_8_IPv6Address                      Device.Ethernet.Interface.8.IPv6Address
#Query_Value_Ethernet_Interface_8_MACAddress                       Device.Ethernet.Interface.8.MACAddress
#Query_Value_Ethernet_Interface_8_MaxBitRate                       Device.Ethernet.Interface.8.MaxBitRate
#Query_Value_Ethernet_Interface_8_Name                             Device.Ethernet.Interface.8.Name
#Query_Value_Ethernet_Interface_8_PortLocation                     Device.Ethernet.Interface.8.PortLocation
#Query_Value_Ethernet_Interface_8_SignTransMedia                   Device.Ethernet.Interface.8.SignTransMedia
#Query_Value_Ethernet_Interface_8_Status                           Device.Ethernet.Interface.8.Status
#Query_Value_Ethernet_Interface_8_UserLabel                        Device.Ethernet.Interface.8.UserLabel
#Query_Value_Ethernet_Interface_8_VlanInterface                    Device.Ethernet.Interface.8.VlanInterface
#
## IPv4Address
#Query_Value_Ethernet_Interface_8_IPv4Address_AddressingType       Device.Ethernet.Interface.8.IPv4Address.1.AddressingType
#Query_Value_Ethernet_Interface_8_IPv4Address_DefaultGateway       Device.Ethernet.Interface.8.IPv4Address.1.DefaultGateway
#Query_Value_Ethernet_Interface_8_IPv4Address_IPAddress            Device.Ethernet.Interface.8.IPv4Address.1.IPAddress
#Query_Value_Ethernet_Interface_8_IPv4Address_PortType             Device.Ethernet.Interface.8.IPv4Address.1.PortType
#Query_Value_Ethernet_Interface_8_IPv4Address_SubnetMask           Device.Ethernet.Interface.8.IPv4Address.1.SubnetMask
#
## Interface
#Query_Value_Ethernet_Interface_9_DuplexMode                       Device.Ethernet.Interface.9.DuplexMode
#Query_Value_Ethernet_Interface_9_Enable                           Device.Ethernet.Interface.9.Enable
#Query_Value_Ethernet_Interface_9_IPv4Address                      Device.Ethernet.Interface.9.IPv4Address
#Query_Value_Ethernet_Interface_9_IPv6Address                      Device.Ethernet.Interface.9.IPv6Address
#Query_Value_Ethernet_Interface_9_MACAddress                       Device.Ethernet.Interface.9.MACAddress
#Query_Value_Ethernet_Interface_9_MaxBitRate                       Device.Ethernet.Interface.9.MaxBitRate
#Query_Value_Ethernet_Interface_9_Name                             Device.Ethernet.Interface.9.Name
#Query_Value_Ethernet_Interface_9_PortLocation                     Device.Ethernet.Interface.9.PortLocation
#Query_Value_Ethernet_Interface_9_SignTransMedia                   Device.Ethernet.Interface.9.SignTransMedia
#Query_Value_Ethernet_Interface_9_Status                           Device.Ethernet.Interface.9.Status
#Query_Value_Ethernet_Interface_9_UserLabel                        Device.Ethernet.Interface.9.UserLabel
#Query_Value_Ethernet_Interface_9_VlanInterface                    Device.Ethernet.Interface.9.VlanInterface
#
## IPv4Address
#Query_Value_Ethernet_Interface_9_IPv4Address_AddressingType       Device.Ethernet.Interface.9.IPv4Address.1.AddressingType
#Query_Value_Ethernet_Interface_9_IPv4Address_DefaultGateway       Device.Ethernet.Interface.9.IPv4Address.1.DefaultGateway
#Query_Value_Ethernet_Interface_9_IPv4Address_IPAddress            Device.Ethernet.Interface.9.IPv4Address.1.IPAddress
#Query_Value_Ethernet_Interface_9_IPv4Address_PortType             Device.Ethernet.Interface.9.IPv4Address.1.PortType
#Query_Value_Ethernet_Interface_9_IPv4Address_SubnetMask           Device.Ethernet.Interface.9.IPv4Address.1.SubnetMask

# IpRoute
Query_Value_Ethernet_IpRoute1                                     Device.Ethernet.IpRoute.1.
Query_Value_Ethernet_IpRoute_1_DstIpNetwork                       Device.Ethernet.IpRoute.1.DstIpNetwork
Query_Value_Ethernet_IpRoute_1_GatewayIpAddress                   Device.Ethernet.IpRoute.1.GatewayIpAddress
Query_Value_Ethernet_IpRoute_1_InterfaceName                      Device.Ethernet.IpRoute.1.InterfaceName
Query_Value_Ethernet_IpRoute_1_IpVer                              Device.Ethernet.IpRoute.1.IpVer
Query_Value_Ethernet_IpRoute_1_PrefixLength                       Device.Ethernet.IpRoute.1.PrefixLength

Query_Value_Ethernet_IpRoute2                                     Device.Ethernet.IpRoute.2.
Query_Value_Ethernet_IpRoute_2_DstIpNetwork                       Device.Ethernet.IpRoute.2.DstIpNetwork
Query_Value_Ethernet_IpRoute_2_GatewayIpAddress                   Device.Ethernet.IpRoute.2.GatewayIpAddress
Query_Value_Ethernet_IpRoute_2_InterfaceName                      Device.Ethernet.IpRoute.2.InterfaceName
Query_Value_Ethernet_IpRoute_2_IpVer                              Device.Ethernet.IpRoute.2.IpVer
Query_Value_Ethernet_IpRoute_2_PrefixLength                       Device.Ethernet.IpRoute.2.PrefixLength

Query_Value_Ethernet_IpRoute3                                     Device.Ethernet.IpRoute.3.
Query_Value_Ethernet_IpRoute_3_DstIpNetwork                       Device.Ethernet.IpRoute.3.DstIpNetwork
Query_Value_Ethernet_IpRoute_3_GatewayIpAddress                   Device.Ethernet.IpRoute.3.GatewayIpAddress
Query_Value_Ethernet_IpRoute_3_InterfaceName                      Device.Ethernet.IpRoute.3.InterfaceName
Query_Value_Ethernet_IpRoute_3_IpVer                              Device.Ethernet.IpRoute.3.IpVer
Query_Value_Ethernet_IpRoute_3_PrefixLength                       Device.Ethernet.IpRoute.3.PrefixLength

Query_Value_Ethernet_IpRoute4                                     Device.Ethernet.IpRoute.4.
Query_Value_Ethernet_IpRoute_4_DstIpNetwork                       Device.Ethernet.IpRoute.4.DstIpNetwork
Query_Value_Ethernet_IpRoute_4_GatewayIpAddress                   Device.Ethernet.IpRoute.4.GatewayIpAddress
Query_Value_Ethernet_IpRoute_4_InterfaceName                      Device.Ethernet.IpRoute.4.InterfaceName
Query_Value_Ethernet_IpRoute_4_IpVer                              Device.Ethernet.IpRoute.4.IpVer
Query_Value_Ethernet_IpRoute_4_PrefixLength                       Device.Ethernet.IpRoute.4.PrefixLength

Query_Value_Ethernet_IpRoute5                                     Device.Ethernet.IpRoute.5.
Query_Value_Ethernet_IpRoute_5_DstIpNetwork                       Device.Ethernet.IpRoute.5.DstIpNetwork
Query_Value_Ethernet_IpRoute_5_GatewayIpAddress                   Device.Ethernet.IpRoute.5.GatewayIpAddress
Query_Value_Ethernet_IpRoute_5_InterfaceName                      Device.Ethernet.IpRoute.5.InterfaceName
Query_Value_Ethernet_IpRoute_5_IpVer                              Device.Ethernet.IpRoute.5.IpVer
Query_Value_Ethernet_IpRoute_5_PrefixLength                       Device.Ethernet.IpRoute.5.PrefixLength
