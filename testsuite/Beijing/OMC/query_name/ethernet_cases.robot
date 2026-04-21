*** Settings ***
Documentation
...  Case name: Query Name -> Ethernet
...  Author: chuj@certusnet.com.cn
...  *How To execute test case:*
...  - cd d:/robot5g
...  debug the logical OK or Not
...  robot -t test_tl_info --dryrun --variable CONFIGURATION:testsuite.config.bj_10 -b log -d d:/results testsuite/Beijing/OMC
...  Run the case command:
...  robot -t Query_Name_Ethernet_Interface_1_DuplexMode --variable CONFIGURATION:testsuite.config.bj_10 -b log -L TRACE -d d:/results testsuite/Beijing/OMC
...  robot -t Query_Name_Ethernet_Interface_1_DuplexMode -L TRACE --variable CONFIGURATION:testsuite.config.bj_10 -d d:/results testsuite/Beijing/OMC/query_name
...  robot -i OMC -L TRACE --variable CONFIGURATION:testsuite.config.bj_10 -d d:/results testsuite/Beijing/OMC/Query_Name

Resource          ./case_keyword.robot

Force Tags          BJ    OMC    Ethernet    nextLevelFalse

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
#Query_Name_Ethernet                                              Device.Ethernet                                       282
Query_Name_Ethernet1                                             Device.Ethernet.                                      282
#Query_Name_Ethernet_Interface                                    Device.Ethernet.Interface                             190
Query_Name_Ethernet_Interface1                                   Device.Ethernet.Interface.                            190
#Query_Name_Ethernet_Interface_1                                  Device.Ethernet.Interface.1                           25
Query_Name_Ethernet_Interface_11                                 Device.Ethernet.Interface.1.                          25
Query_Name_Ethernet_Interface_1_DuplexMode                       Device.Ethernet.Interface.1.DuplexMode                1
Query_Name_Ethernet_Interface_1_Enable                           Device.Ethernet.Interface.1.Enable                    1
Query_Name_Ethernet_Interface_1_MACAddress                       Device.Ethernet.Interface.1.MACAddress                1
Query_Name_Ethernet_Interface_1_MaxBitRate                       Device.Ethernet.Interface.1.MaxBitRate                1
Query_Name_Ethernet_Interface_1_Name                             Device.Ethernet.Interface.1.Name                      1
Query_Name_Ethernet_Interface_1_PortLocation                     Device.Ethernet.Interface.1.PortLocation              1
Query_Name_Ethernet_Interface_1_SignTransMedia                   Device.Ethernet.Interface.1.SignTransMedia            1
Query_Name_Ethernet_Interface_1_Status                           Device.Ethernet.Interface.1.Status                    1
Query_Name_Ethernet_Interface_1_UserLabel                        Device.Ethernet.Interface.1.UserLabel                 1
#Query_Name_Ethernet_Interface_1_VlanInterface                    Device.Ethernet.Interface.1.VlanInterface

# IPv4Address
#Query_Name_Ethernet_Interface_1_IPv4Address                      Device.Ethernet.Interface.1.IPv4Address.1                         6
Query_Name_Ethernet_Interface_1_IPv4Address1                     Device.Ethernet.Interface.1.IPv4Address.1.                        6
Query_Name_Ethernet_Interface_1_IPv4Address_AddressingType       Device.Ethernet.Interface.1.IPv4Address.1.AddressingType          1
Query_Name_Ethernet_Interface_1_IPv4Address_DefaultGateway       Device.Ethernet.Interface.1.IPv4Address.1.DefaultGateway          1
Query_Name_Ethernet_Interface_1_IPv4Address_IPAddress            Device.Ethernet.Interface.1.IPv4Address.1.IPAddress               1
Query_Name_Ethernet_Interface_1_IPv4Address_PortType             Device.Ethernet.Interface.1.IPv4Address.1.PortType                1
Query_Name_Ethernet_Interface_1_IPv4Address_SubnetMask           Device.Ethernet.Interface.1.IPv4Address.1.SubnetMask              1

# IPv6Address
#Query_Name_Ethernet_Interface_1_IPv6Address                      Device.Ethernet.Interface.1.IPv6Address.1                         6
Query_Name_Ethernet_Interface_1_IPv6Address1                     Device.Ethernet.Interface.1.IPv6Address.1.                        6
Query_Name_Ethernet_Interface_1_IPv6Address_DefaultGateway       Device.Ethernet.Interface.1.IPv6Address.1.DefaultGateway          1
Query_Name_Ethernet_Interface_1_IPv6Address_IPAddress            Device.Ethernet.Interface.1.IPv6Address.1.IPAddress               1
Query_Name_Ethernet_Interface_1_IPv6Address_Origin               Device.Ethernet.Interface.1.IPv6Address.1.Origin                  1
Query_Name_Ethernet_Interface_1_IPv6Address_PortType             Device.Ethernet.Interface.1.IPv6Address.1.PortType                1
Query_Name_Ethernet_Interface_1_IPv6Address_PrefixLength         Device.Ethernet.Interface.1.IPv6Address.1.PrefixLength            1

Query_Name_Ethernet_Interface_2_DuplexMode                       Device.Ethernet.Interface.2.DuplexMode                           1
Query_Name_Ethernet_Interface_2_Enable                           Device.Ethernet.Interface.2.Enable                               1
Query_Name_Ethernet_Interface_2_MACAddress                       Device.Ethernet.Interface.2.MACAddress                           1
Query_Name_Ethernet_Interface_2_MaxBitRate                       Device.Ethernet.Interface.2.MaxBitRate                           1
Query_Name_Ethernet_Interface_2_Name                             Device.Ethernet.Interface.2.Name                                 1
Query_Name_Ethernet_Interface_2_PortLocation                     Device.Ethernet.Interface.2.PortLocation                         1
Query_Name_Ethernet_Interface_2_SignTransMedia                   Device.Ethernet.Interface.2.SignTransMedia                       1
Query_Name_Ethernet_Interface_2_Status                           Device.Ethernet.Interface.2.Status                               1
Query_Name_Ethernet_Interface_2_UserLabel                        Device.Ethernet.Interface.2.UserLabel                            1
#Query_Name_Ethernet_Interface_2_VlanInterface                    Device.Ethernet.Interface.2.VlanInterface

# IPv4Address
Query_Name_Ethernet_Interface_2_IPv4Address_AddressingType       Device.Ethernet.Interface.2.IPv4Address.1.AddressingType         1
Query_Name_Ethernet_Interface_2_IPv4Address_DefaultGateway       Device.Ethernet.Interface.2.IPv4Address.1.DefaultGateway         1
Query_Name_Ethernet_Interface_2_IPv4Address_IPAddress            Device.Ethernet.Interface.2.IPv4Address.1.IPAddress              1
Query_Name_Ethernet_Interface_2_IPv4Address_PortType             Device.Ethernet.Interface.2.IPv4Address.1.PortType               1
Query_Name_Ethernet_Interface_2_IPv4Address_SubnetMask           Device.Ethernet.Interface.2.IPv4Address.1.SubnetMask             1

# IPv6Address
#Query_Name_Ethernet_Interface_2_IPv6Address_DefaultGateway       Device.Ethernet.Interface.2.IPv6Address.1.DefaultGateway         1
#Query_Name_Ethernet_Interface_2_IPv6Address_IPAddress            Device.Ethernet.Interface.2.IPv6Address.1.IPAddress              1
#Query_Name_Ethernet_Interface_2_IPv6Address_Origin               Device.Ethernet.Interface.2.IPv6Address.1.Origin                 1
#Query_Name_Ethernet_Interface_2_IPv6Address_PortType             Device.Ethernet.Interface.2.IPv6Address.1.PortType               1
#Query_Name_Ethernet_Interface_2_IPv6Address_PrefixLength         Device.Ethernet.Interface.2.IPv6Address.1.PrefixLength           1

# Interface
Query_Name_Ethernet_Interface_3_DuplexMode                       Device.Ethernet.Interface.3.DuplexMode                           1
Query_Name_Ethernet_Interface_3_Enable                           Device.Ethernet.Interface.3.Enable                               1
Query_Name_Ethernet_Interface_3_MACAddress                       Device.Ethernet.Interface.3.MACAddress                           1
Query_Name_Ethernet_Interface_3_MaxBitRate                       Device.Ethernet.Interface.3.MaxBitRate                           1
Query_Name_Ethernet_Interface_3_Name                             Device.Ethernet.Interface.3.Name                                 1
Query_Name_Ethernet_Interface_3_PortLocation                     Device.Ethernet.Interface.3.PortLocation                         1
Query_Name_Ethernet_Interface_3_SignTransMedia                   Device.Ethernet.Interface.3.SignTransMedia                       1
Query_Name_Ethernet_Interface_3_Status                           Device.Ethernet.Interface.3.Status                               1
Query_Name_Ethernet_Interface_3_UserLabel                        Device.Ethernet.Interface.3.UserLabel                            1
#Query_Name_Ethernet_Interface_3_VlanInterface                    Device.Ethernet.Interface.3.VlanInterface

# IPv4Address
Query_Name_Ethernet_Interface_3_IPv4Address_AddressingType       Device.Ethernet.Interface.3.IPv4Address.1.AddressingType         1
Query_Name_Ethernet_Interface_3_IPv4Address_DefaultGateway       Device.Ethernet.Interface.3.IPv4Address.1.DefaultGateway         1
Query_Name_Ethernet_Interface_3_IPv4Address_IPAddress            Device.Ethernet.Interface.3.IPv4Address.1.IPAddress              1
Query_Name_Ethernet_Interface_3_IPv4Address_PortType             Device.Ethernet.Interface.3.IPv4Address.1.PortType               1
Query_Name_Ethernet_Interface_3_IPv4Address_SubnetMask           Device.Ethernet.Interface.3.IPv4Address.1.SubnetMask             1

# IPv6Address
Query_Name_Ethernet_Interface_6_IPv6Address_DefaultGateway       Device.Ethernet.Interface.6.IPv6Address.1.DefaultGateway         1
Query_Name_Ethernet_Interface_6_IPv6Address_IPAddress            Device.Ethernet.Interface.6.IPv6Address.1.IPAddress              1
Query_Name_Ethernet_Interface_6_IPv6Address_Origin               Device.Ethernet.Interface.6.IPv6Address.1.Origin                 1
Query_Name_Ethernet_Interface_6_IPv6Address_PortType             Device.Ethernet.Interface.6.IPv6Address.1.PortType               1
Query_Name_Ethernet_Interface_6_IPv6Address_PrefixLength         Device.Ethernet.Interface.6.IPv6Address.1.PrefixLength           1

# Interface
Query_Name_Ethernet_Interface_4_DuplexMode                       Device.Ethernet.Interface.4.DuplexMode                           1
Query_Name_Ethernet_Interface_4_Enable                           Device.Ethernet.Interface.4.Enable                               1
Query_Name_Ethernet_Interface_4_MACAddress                       Device.Ethernet.Interface.4.MACAddress                           1
Query_Name_Ethernet_Interface_4_MaxBitRate                       Device.Ethernet.Interface.4.MaxBitRate                           1
Query_Name_Ethernet_Interface_4_Name                             Device.Ethernet.Interface.4.Name                                 1
Query_Name_Ethernet_Interface_4_PortLocation                     Device.Ethernet.Interface.4.PortLocation                         1
Query_Name_Ethernet_Interface_4_SignTransMedia                   Device.Ethernet.Interface.4.SignTransMedia                       1
Query_Name_Ethernet_Interface_4_Status                           Device.Ethernet.Interface.4.Status                               1
Query_Name_Ethernet_Interface_4_UserLabel                        Device.Ethernet.Interface.4.UserLabel                            1
#Query_Name_Ethernet_Interface_4_VlanInterface                    Device.Ethernet.Interface.4.VlanInterface

# IPv4Address
Query_Name_Ethernet_Interface_4_IPv4Address_AddressingType       Device.Ethernet.Interface.4.IPv4Address.1.AddressingType         1
Query_Name_Ethernet_Interface_4_IPv4Address_DefaultGateway       Device.Ethernet.Interface.4.IPv4Address.1.DefaultGateway         1
Query_Name_Ethernet_Interface_4_IPv4Address_IPAddress            Device.Ethernet.Interface.4.IPv4Address.1.IPAddress              1
Query_Name_Ethernet_Interface_4_IPv4Address_PortType             Device.Ethernet.Interface.4.IPv4Address.1.PortType               1
Query_Name_Ethernet_Interface_4_IPv4Address_SubnetMask           Device.Ethernet.Interface.4.IPv4Address.1.SubnetMask             1

# Interface
Query_Name_Ethernet_Interface_5_DuplexMode                       Device.Ethernet.Interface.5.DuplexMode                           1
Query_Name_Ethernet_Interface_5_Enable                           Device.Ethernet.Interface.5.Enable                               1
Query_Name_Ethernet_Interface_5_MACAddress                       Device.Ethernet.Interface.5.MACAddress                           1
Query_Name_Ethernet_Interface_5_MaxBitRate                       Device.Ethernet.Interface.5.MaxBitRate                           1
Query_Name_Ethernet_Interface_5_Name                             Device.Ethernet.Interface.5.Name                                 1
Query_Name_Ethernet_Interface_5_PortLocation                     Device.Ethernet.Interface.5.PortLocation                         1
Query_Name_Ethernet_Interface_5_SignTransMedia                   Device.Ethernet.Interface.5.SignTransMedia                       1
Query_Name_Ethernet_Interface_5_Status                           Device.Ethernet.Interface.5.Status                               1
Query_Name_Ethernet_Interface_5_UserLabel                        Device.Ethernet.Interface.5.UserLabel                            1
#Query_Name_Ethernet_Interface_5_VlanInterface                    Device.Ethernet.Interface.5.VlanInterface

# IPv4Address
Query_Name_Ethernet_Interface_5_IPv4Address_AddressingType       Device.Ethernet.Interface.5.IPv4Address.1.AddressingType         1
Query_Name_Ethernet_Interface_5_IPv4Address_DefaultGateway       Device.Ethernet.Interface.5.IPv4Address.1.DefaultGateway         1
Query_Name_Ethernet_Interface_5_IPv4Address_IPAddress            Device.Ethernet.Interface.5.IPv4Address.1.IPAddress              1
Query_Name_Ethernet_Interface_5_IPv4Address_PortType             Device.Ethernet.Interface.5.IPv4Address.1.PortType               1
Query_Name_Ethernet_Interface_5_IPv4Address_SubnetMask           Device.Ethernet.Interface.5.IPv4Address.1.SubnetMask             1

## Interface
#Query_Name_Ethernet_Interface_6_DuplexMode                       Device.Ethernet.Interface.6.DuplexMode
#Query_Name_Ethernet_Interface_6_Enable                           Device.Ethernet.Interface.6.Enable
#Query_Name_Ethernet_Interface_6_IPv4Address                      Device.Ethernet.Interface.6.IPv4Address
#Query_Name_Ethernet_Interface_6_IPv6Address                      Device.Ethernet.Interface.6.IPv6Address
#Query_Name_Ethernet_Interface_6_MACAddress                       Device.Ethernet.Interface.6.MACAddress
#Query_Name_Ethernet_Interface_6_MaxBitRate                       Device.Ethernet.Interface.6.MaxBitRate
#Query_Name_Ethernet_Interface_6_Name                             Device.Ethernet.Interface.6.Name
#Query_Name_Ethernet_Interface_6_PortLocation                     Device.Ethernet.Interface.6.PortLocation
#Query_Name_Ethernet_Interface_6_SignTransMedia                   Device.Ethernet.Interface.6.SignTransMedia
#Query_Name_Ethernet_Interface_6_Status                           Device.Ethernet.Interface.6.Status
#Query_Name_Ethernet_Interface_6_UserLabel                        Device.Ethernet.Interface.6.UserLabel
#Query_Name_Ethernet_Interface_6_VlanInterface                    Device.Ethernet.Interface.6.VlanInterface
#
## IPv4Address
#Query_Name_Ethernet_Interface_6_IPv4Address_AddressingType       Device.Ethernet.Interface.6.IPv4Address.1.AddressingType
#Query_Name_Ethernet_Interface_6_IPv4Address_DefaultGateway       Device.Ethernet.Interface.6.IPv4Address.1.DefaultGateway
#Query_Name_Ethernet_Interface_6_IPv4Address_IPAddress            Device.Ethernet.Interface.6.IPv4Address.1.IPAddress
#Query_Name_Ethernet_Interface_6_IPv4Address_PortType             Device.Ethernet.Interface.6.IPv4Address.1.PortType
#Query_Name_Ethernet_Interface_6_IPv4Address_SubnetMask           Device.Ethernet.Interface.6.IPv4Address.1.SubnetMask
#
## Interface
#Query_Name_Ethernet_Interface_7_DuplexMode                       Device.Ethernet.Interface.7.DuplexMode
#Query_Name_Ethernet_Interface_7_Enable                           Device.Ethernet.Interface.7.Enable
#Query_Name_Ethernet_Interface_7_IPv4Address                      Device.Ethernet.Interface.7.IPv4Address
#Query_Name_Ethernet_Interface_7_IPv6Address                      Device.Ethernet.Interface.7.IPv6Address
#Query_Name_Ethernet_Interface_7_MACAddress                       Device.Ethernet.Interface.7.MACAddress
#Query_Name_Ethernet_Interface_7_MaxBitRate                       Device.Ethernet.Interface.7.MaxBitRate
#Query_Name_Ethernet_Interface_7_Name                             Device.Ethernet.Interface.7.Name
#Query_Name_Ethernet_Interface_7_PortLocation                     Device.Ethernet.Interface.7.PortLocation
#Query_Name_Ethernet_Interface_7_SignTransMedia                   Device.Ethernet.Interface.7.SignTransMedia
#Query_Name_Ethernet_Interface_7_Status                           Device.Ethernet.Interface.7.Status
#Query_Name_Ethernet_Interface_7_UserLabel                        Device.Ethernet.Interface.7.UserLabel
#Query_Name_Ethernet_Interface_7_VlanInterface                    Device.Ethernet.Interface.7.VlanInterface
#
## IPv4Address
#Query_Name_Ethernet_Interface_7_IPv4Address_AddressingType       Device.Ethernet.Interface.7.IPv4Address.1.AddressingType
#Query_Name_Ethernet_Interface_7_IPv4Address_DefaultGateway       Device.Ethernet.Interface.7.IPv4Address.1.DefaultGateway
#Query_Name_Ethernet_Interface_7_IPv4Address_IPAddress            Device.Ethernet.Interface.7.IPv4Address.1.IPAddress
#Query_Name_Ethernet_Interface_7_IPv4Address_PortType             Device.Ethernet.Interface.7.IPv4Address.1.PortType
#Query_Name_Ethernet_Interface_7_IPv4Address_SubnetMask           Device.Ethernet.Interface.7.IPv4Address.1.SubnetMask
#
## Interface
#Query_Name_Ethernet_Interface_8_DuplexMode                       Device.Ethernet.Interface.8.DuplexMode
#Query_Name_Ethernet_Interface_8_Enable                           Device.Ethernet.Interface.8.Enable
#Query_Name_Ethernet_Interface_8_IPv4Address                      Device.Ethernet.Interface.8.IPv4Address
#Query_Name_Ethernet_Interface_8_IPv6Address                      Device.Ethernet.Interface.8.IPv6Address
#Query_Name_Ethernet_Interface_8_MACAddress                       Device.Ethernet.Interface.8.MACAddress
#Query_Name_Ethernet_Interface_8_MaxBitRate                       Device.Ethernet.Interface.8.MaxBitRate
#Query_Name_Ethernet_Interface_8_Name                             Device.Ethernet.Interface.8.Name
#Query_Name_Ethernet_Interface_8_PortLocation                     Device.Ethernet.Interface.8.PortLocation
#Query_Name_Ethernet_Interface_8_SignTransMedia                   Device.Ethernet.Interface.8.SignTransMedia
#Query_Name_Ethernet_Interface_8_Status                           Device.Ethernet.Interface.8.Status
#Query_Name_Ethernet_Interface_8_UserLabel                        Device.Ethernet.Interface.8.UserLabel
#Query_Name_Ethernet_Interface_8_VlanInterface                    Device.Ethernet.Interface.8.VlanInterface
#
## IPv4Address
#Query_Name_Ethernet_Interface_8_IPv4Address_AddressingType       Device.Ethernet.Interface.8.IPv4Address.1.AddressingType
#Query_Name_Ethernet_Interface_8_IPv4Address_DefaultGateway       Device.Ethernet.Interface.8.IPv4Address.1.DefaultGateway
#Query_Name_Ethernet_Interface_8_IPv4Address_IPAddress            Device.Ethernet.Interface.8.IPv4Address.1.IPAddress
#Query_Name_Ethernet_Interface_8_IPv4Address_PortType             Device.Ethernet.Interface.8.IPv4Address.1.PortType
#Query_Name_Ethernet_Interface_8_IPv4Address_SubnetMask           Device.Ethernet.Interface.8.IPv4Address.1.SubnetMask
#
## Interface
#Query_Name_Ethernet_Interface_9_DuplexMode                       Device.Ethernet.Interface.9.DuplexMode
#Query_Name_Ethernet_Interface_9_Enable                           Device.Ethernet.Interface.9.Enable
#Query_Name_Ethernet_Interface_9_IPv4Address                      Device.Ethernet.Interface.9.IPv4Address
#Query_Name_Ethernet_Interface_9_IPv6Address                      Device.Ethernet.Interface.9.IPv6Address
#Query_Name_Ethernet_Interface_9_MACAddress                       Device.Ethernet.Interface.9.MACAddress
#Query_Name_Ethernet_Interface_9_MaxBitRate                       Device.Ethernet.Interface.9.MaxBitRate
#Query_Name_Ethernet_Interface_9_Name                             Device.Ethernet.Interface.9.Name
#Query_Name_Ethernet_Interface_9_PortLocation                     Device.Ethernet.Interface.9.PortLocation
#Query_Name_Ethernet_Interface_9_SignTransMedia                   Device.Ethernet.Interface.9.SignTransMedia
#Query_Name_Ethernet_Interface_9_Status                           Device.Ethernet.Interface.9.Status
#Query_Name_Ethernet_Interface_9_UserLabel                        Device.Ethernet.Interface.9.UserLabel
#Query_Name_Ethernet_Interface_9_VlanInterface                    Device.Ethernet.Interface.9.VlanInterface
#
## IPv4Address
#Query_Name_Ethernet_Interface_9_IPv4Address_AddressingType       Device.Ethernet.Interface.9.IPv4Address.1.AddressingType
#Query_Name_Ethernet_Interface_9_IPv4Address_DefaultGateway       Device.Ethernet.Interface.9.IPv4Address.1.DefaultGateway
#Query_Name_Ethernet_Interface_9_IPv4Address_IPAddress            Device.Ethernet.Interface.9.IPv4Address.1.IPAddress
#Query_Name_Ethernet_Interface_9_IPv4Address_PortType             Device.Ethernet.Interface.9.IPv4Address.1.PortType
#Query_Name_Ethernet_Interface_9_IPv4Address_SubnetMask           Device.Ethernet.Interface.9.IPv4Address.1.SubnetMask

# IpRoute
Query_Name_Ethernet_IpRoute                                      Device.Ethernet.IpRoute.                                         91
Query_Name_Ethernet_IpRoute1                                     Device.Ethernet.IpRoute.1.                                       6
Query_Name_Ethernet_IpRoute_1_DstIpNetwork                       Device.Ethernet.IpRoute.1.DstIpNetwork                           1
Query_Name_Ethernet_IpRoute_1_GatewayIpAddress                   Device.Ethernet.IpRoute.1.GatewayIpAddress                       1
Query_Name_Ethernet_IpRoute_1_InterfaceName                      Device.Ethernet.IpRoute.1.InterfaceName                          1
Query_Name_Ethernet_IpRoute_1_IpVer                              Device.Ethernet.IpRoute.1.IpVer                                  1
Query_Name_Ethernet_IpRoute_1_PrefixLength                       Device.Ethernet.IpRoute.1.PrefixLength                           1

Query_Name_Ethernet_IpRoute2                                     Device.Ethernet.IpRoute.2.                                       6
Query_Name_Ethernet_IpRoute_2_DstIpNetwork                       Device.Ethernet.IpRoute.2.DstIpNetwork                           1
Query_Name_Ethernet_IpRoute_2_GatewayIpAddress                   Device.Ethernet.IpRoute.2.GatewayIpAddress                       1
Query_Name_Ethernet_IpRoute_2_InterfaceName                      Device.Ethernet.IpRoute.2.InterfaceName                          1
Query_Name_Ethernet_IpRoute_2_IpVer                              Device.Ethernet.IpRoute.2.IpVer                                  1
Query_Name_Ethernet_IpRoute_2_PrefixLength                       Device.Ethernet.IpRoute.2.PrefixLength                           1

Query_Name_Ethernet_IpRoute3                                     Device.Ethernet.IpRoute.3.                                       6
Query_Name_Ethernet_IpRoute_3_DstIpNetwork                       Device.Ethernet.IpRoute.3.DstIpNetwork                           1
Query_Name_Ethernet_IpRoute_3_GatewayIpAddress                   Device.Ethernet.IpRoute.3.GatewayIpAddress                       1
Query_Name_Ethernet_IpRoute_3_InterfaceName                      Device.Ethernet.IpRoute.3.InterfaceName                          1
Query_Name_Ethernet_IpRoute_3_IpVer                              Device.Ethernet.IpRoute.3.IpVer                                  1
Query_Name_Ethernet_IpRoute_3_PrefixLength                       Device.Ethernet.IpRoute.3.PrefixLength                           1

Query_Name_Ethernet_IpRoute4                                     Device.Ethernet.IpRoute.4.                                       6
Query_Name_Ethernet_IpRoute_4_DstIpNetwork                       Device.Ethernet.IpRoute.4.DstIpNetwork                           1
Query_Name_Ethernet_IpRoute_4_GatewayIpAddress                   Device.Ethernet.IpRoute.4.GatewayIpAddress                       1
Query_Name_Ethernet_IpRoute_4_InterfaceName                      Device.Ethernet.IpRoute.4.InterfaceName                          1
Query_Name_Ethernet_IpRoute_4_IpVer                              Device.Ethernet.IpRoute.4.IpVer                                  1
Query_Name_Ethernet_IpRoute_4_PrefixLength                       Device.Ethernet.IpRoute.4.PrefixLength                           1

Query_Name_Ethernet_IpRoute5                                     Device.Ethernet.IpRoute.5.                                       6
Query_Name_Ethernet_IpRoute_5_DstIpNetwork                       Device.Ethernet.IpRoute.5.DstIpNetwork                           1
Query_Name_Ethernet_IpRoute_5_GatewayIpAddress                   Device.Ethernet.IpRoute.5.GatewayIpAddress                       1
Query_Name_Ethernet_IpRoute_5_InterfaceName                      Device.Ethernet.IpRoute.5.InterfaceName                          1
Query_Name_Ethernet_IpRoute_5_IpVer                              Device.Ethernet.IpRoute.5.IpVer                                  1
Query_Name_Ethernet_IpRoute_5_PrefixLength                       Device.Ethernet.IpRoute.5.PrefixLength                           1