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
...  robot -t Set_Value_Ethernet_Interface_100_IPv6Address_1_Origin2 -L TRACE --variable CONFIGURATION:testsuite.config.bj_6_10 -d d:/results testsuite/Beijing/OMC/modify_value/ethernet_invalid_cases.robot
...  robot -i OMC -L TRACE --variable CONFIGURATION:testsuite.config.bj_6_10 -d d:/results testsuite/Beijing/OMC/Query_Attr

Resource          ./case_keyword.robot

Force Tags          BJ    OMC    DeviceInfo

Suite Setup         Run keywords     Suite Setup
...                 AND              add_check_nodes_ethernet
...                 AND              suite_setup_add
Test Setup          Run Keywords     TestCase Setup
Test Teardown       Run keywords     TestCase Teardown
Suite Teardown      Run keywords     Suite Teardown
...                 AND              OMC Close Browser
...                 AND              suite_teardown_add

Test Template        OMC Invalid Param Set


*** Variables ***
${wireshark_name}       wireshark_omc
${wireshark_filter}     "http and xml"

*** Test Cases ***
# case name  ->  omc path  ->  confd path  ->  modify value
# # Ethernet
Set_Value_Ethernet_Interface_100_DuplexMode1                             Ethernet.Interface.100.DuplexMode    flexoran-5gnr device-manager interfaces interface 99 duplex    True
Set_Value_Ethernet_Interface_100_DuplexMode2                             Ethernet.Interface.100.DuplexMode    flexoran-5gnr device-manager interfaces interface 99 duplex    Haf
Set_Value_Ethernet_Interface_100_DuplexMode3                             Ethernet.Interface.100.DuplexMode    flexoran-5gnr device-manager interfaces interface 99 duplex    Ful
Set_Value_Ethernet_Interface_100_Enable1                                  Ethernet.Interface.100.Enable     flexoran-5gnr device-manager interfaces interface 99 enable    -1
Set_Value_Ethernet_Interface_100_Enable2                                  Ethernet.Interface.100.Enable     flexoran-5gnr device-manager interfaces interface 99 enable    2
Set_Value_Ethernet_Interface_100_Enable3                                  Ethernet.Interface.100.Enable     flexoran-5gnr device-manager interfaces interface 99 enable    a
Set_Value_Ethernet_Interface_100_Enable4                                  Ethernet.Interface.100.Enable     flexoran-5gnr device-manager interfaces interface 99 enable    1.0
Set_Value_Ethernet_Interface_100_Enable5                                  Ethernet.Interface.100.Enable     flexoran-5gnr device-manager interfaces interface 99 enable    01
Set_Value_Ethernet_Interface_100_MaxBitRate1                             Ethernet.Interface.100.MaxBitRate   flexoran-5gnr device-manager interfaces interface 99 speed    15
Set_Value_Ethernet_Interface_100_MaxBitRate2                             Ethernet.Interface.100.MaxBitRate   flexoran-5gnr device-manager interfaces interface 99 speed    11000

Set_Value_Ethernet_Interface_100_IPv4Address_1_AddressingType1            Ethernet.Interface.100.IPv4Address.1.AddressingType    flexoran-5gnr device-manager interfaces interface 99 ipv4-list 0 origin     DHCPv6
Set_Value_Ethernet_Interface_100_IPv4Address_1_AddressingType2            Ethernet.Interface.100.IPv4Address.1.AddressingType    flexoran-5gnr device-manager interfaces interface 99 ipv4-list 0 origin     SLAAC
# not confirmed
#Set_Value_Ethernet_Interface_100_IPv4Address_1_AddressingType3            Ethernet.Interface.100.IPv4Address.1.AddressingType    flexoran-5gnr device-manager interfaces interface 99 ipv4-list 0 origin     DHCP6
Set_Value_Ethernet_Interface_100_IPv4Address_1_DefaultGateway1            Ethernet.Interface.100.IPv4Address.1.DefaultGateway    flexoran-5gnr device-manager interfaces interface 99 ipv4-list 0 gateway    0.0.0.
Set_Value_Ethernet_Interface_100_IPv4Address_1_DefaultGateway2            Ethernet.Interface.100.IPv4Address.1.DefaultGateway    flexoran-5gnr device-manager interfaces interface 99 ipv4-list 0 gateway    a.b.c.d
Set_Value_Ethernet_Interface_100_IPv4Address_1_DefaultGateway3            Ethernet.Interface.100.IPv4Address.1.DefaultGateway    flexoran-5gnr device-manager interfaces interface 99 ipv4-list 0 gateway    256.255.255.0
Set_Value_Ethernet_Interface_100_IPv4Address_1_IPAddress1                 Ethernet.Interface.100.IPv4Address.1.IPAddress    flexoran-5gnr device-manager interfaces interface 99 ipv4-list 0 ip    172.21.17  #  10.10.10.30
Set_Value_Ethernet_Interface_100_IPv4Address_1_IPAddress2                 Ethernet.Interface.100.IPv4Address.1.IPAddress    flexoran-5gnr device-manager interfaces interface 99 ipv4-list 0 ip    a.b.c.d  #  10.10.10.30
Set_Value_Ethernet_Interface_100_IPv4Address_1_IPAddress3                 Ethernet.Interface.100.IPv4Address.1.IPAddress    flexoran-5gnr device-manager interfaces interface 99 ipv4-list 0 ip    256.21.17.101  #  10.10.10.30
# not confirmed
#Set_Value_Ethernet_Interface_100_IPv6Address_1_DefaultGateway1            Ethernet.Interface.100.IPv6Address.1.DefaultGateway   flexoran-5gnr device-manager interfaces interface 99 ipv6-list 0 gateway    0.0.0.
#Set_Value_Ethernet_Interface_100_IPv6Address_1_DefaultGateway2            Ethernet.Interface.100.IPv6Address.1.DefaultGateway   flexoran-5gnr device-manager interfaces interface 99 ipv6-list 0 gateway    a.b.c.d
#Set_Value_Ethernet_Interface_100_IPv6Address_1_DefaultGateway3            Ethernet.Interface.100.IPv6Address.1.DefaultGateway   flexoran-5gnr device-manager interfaces interface 99 ipv6-list 0 gateway    256.0.0.1
Set_Value_Ethernet_Interface_100_IPv6Address_1_IPAddress1                 Ethernet.Interface.100.IPv6Address.1.IPAddress   flexoran-5gnr device-manager interfaces interface 99 ipv6-list 0 ip    a.b.c.d
Set_Value_Ethernet_Interface_100_IPv6Address_1_IPAddress2                 Ethernet.Interface.100.IPv6Address.1.IPAddress   flexoran-5gnr device-manager interfaces interface 99 ipv6-list 0 ip    10.8.8.
Set_Value_Ethernet_Interface_100_IPv6Address_1_IPAddress3                 Ethernet.Interface.100.IPv6Address.1.IPAddress   flexoran-5gnr device-manager interfaces interface 99 ipv6-list 0 ip    256.110.1.2
# not confirmed
#Set_Value_Ethernet_Interface_100_IPv6Address_1_Origin1                   Ethernet.Interface.100.IPv6Address.1.Origin   flexoran-5gnr device-manager interfaces interface 99 ipv6-list 0 origin    DHCP
Set_Value_Ethernet_Interface_100_IPv6Address_1_Origin2                   Ethernet.Interface.100.IPv6Address.1.Origin   flexoran-5gnr device-manager interfaces interface 99 ipv6-list 0 origin    SLAAC
#Set_Value_Ethernet_Interface_100_IPv6Address_1_Origin3                   Ethernet.Interface.100.IPv6Address.1.Origin   flexoran-5gnr device-manager interfaces interface 99 ipv6-list 0 origin    dhcp
#Set_Value_Ethernet_Interface_100_IPv6Address_1_PrefixLength1             Ethernet.Interface.100.IPv6Address.1.PrefixLength   flexoran-5gnr device-manager interfaces interface 99 ipv6-list 0 prefix-length    0    # unsignedInt[1:128]    0
Set_Value_Ethernet_Interface_100_IPv6Address_1_PrefixLength2             Ethernet.Interface.100.IPv6Address.1.PrefixLength   flexoran-5gnr device-manager interfaces interface 99 ipv6-list 0 prefix-length    true    # unsignedInt[1:128]    0
#Set_Value_Ethernet_Interface_100_IPv6Address_1_PrefixLength3             Ethernet.Interface.100.IPv6Address.1.PrefixLength   flexoran-5gnr device-manager interfaces interface 99 ipv6-list 0 prefix-length    129     # unsignedInt[1:128]    0

Set_Value_Ethernet_Interface_100_VlanInterface_1_Enable1         Ethernet.Interface.100.VlanInterface.1.Enable    flexoran-5gnr device-manager interfaces interface 99 vlan-list 0 enable    -1      # boolean    0
Set_Value_Ethernet_Interface_100_VlanInterface_1_Enable2         Ethernet.Interface.100.VlanInterface.1.Enable    flexoran-5gnr device-manager interfaces interface 99 vlan-list 0 enable    2     #  boolean    0
Set_Value_Ethernet_Interface_100_VlanInterface_1_Id1             Ethernet.Interface.100.VlanInterface.1.Id    flexoran-5gnr device-manager interfaces interface 99 vlan-list 0 vlan-id    -1     # interger    0
Set_Value_Ethernet_Interface_100_VlanInterface_1_Id2             Ethernet.Interface.100.VlanInterface.1.Id    flexoran-5gnr device-manager interfaces interface 99 vlan-list 0 vlan-id    a      # interger    0
Set_Value_Ethernet_Interface_100_VlanInterface_1_Id3             Ethernet.Interface.100.VlanInterface.1.Id    flexoran-5gnr device-manager interfaces interface 99 vlan-list 0 vlan-id    4095      # interger    0
# not confirmed
#Set_Value_Ethernet_Interface_100_VlanInterface_1_Name           Ethernet.Interface.100.VlanInterface.1.Name    flexoran-5gnr device-manager interfaces interface 99 vlan-list 0 name    valn1111111111111     # string    0   # default length 16

Set_Value_Ethernet_Interface_100_VlanInterface_1_IPv4Address_1_AddressingType1           Ethernet.Interface.100.VlanInterface.1.IPv4Address.1.AddressingType    flexoran-5gnr device-manager interfaces interface 99 vlan-list 0 ipv4-list 0 origin    DHCPv6      # string    0
Set_Value_Ethernet_Interface_100_VlanInterface_1_IPv4Address_1_AddressingType2           Ethernet.Interface.100.VlanInterface.1.IPv4Address.1.AddressingType    flexoran-5gnr device-manager interfaces interface 99 vlan-list 0 ipv4-list 0 origin    SLAAC      # string    0
Set_Value_Ethernet_Interface_100_VlanInterface_1_IPv4Address_1_DefaultGateway1            Ethernet.Interface.100.VlanInterface.1.IPv4Address.1.DefaultGateway    flexoran-5gnr device-manager interfaces interface 99 vlan-list 0 ipv4-list 0 gateway    0.0.0.      # string(15)    0
Set_Value_Ethernet_Interface_100_VlanInterface_1_IPv4Address_1_DefaultGateway2            Ethernet.Interface.100.VlanInterface.1.IPv4Address.1.DefaultGateway    flexoran-5gnr device-manager interfaces interface 99 vlan-list 0 ipv4-list 0 gateway    a.b.c.d      # string(15)    0
Set_Value_Ethernet_Interface_100_VlanInterface_1_IPv4Address_1_DefaultGateway3            Ethernet.Interface.100.VlanInterface.1.IPv4Address.1.DefaultGateway    flexoran-5gnr device-manager interfaces interface 99 vlan-list 0 ipv4-list 0 gateway    256.110.1.1     # string(15)    0
# not confirmed
#Set_Value_Ethernet_Interface_100_VlanInterface_1_IPv4Address_1_IPAddress1                 Ethernet.Interface.100.VlanInterface.1.IPv4Address.1.IPAddress    flexoran-5gnr device-manager interfaces interface 99 vlan-list 0 ipv4-list 0 ip    0.0.0.     # string(15)    0
#Set_Value_Ethernet_Interface_100_VlanInterface_1_IPv4Address_1_IPAddress2                 Ethernet.Interface.100.VlanInterface.1.IPv4Address.1.IPAddress    flexoran-5gnr device-manager interfaces interface 99 vlan-list 0 ipv4-list 0 ip    a.b.c.d     # string(15)    0
#Set_Value_Ethernet_Interface_100_VlanInterface_1_IPv4Address_1_IPAddress3                 Ethernet.Interface.100.VlanInterface.1.IPv4Address.1.IPAddress    flexoran-5gnr device-manager interfaces interface 99 vlan-list 0 ipv4-list 0 ip    256.110.1.2    # string(15)    0

Set_Value_Ethernet_Interface_100_VlanInterface_1_IPv4Address_1_SubnetMask1                Ethernet.Interface.100.VlanInterface.1.IPv4Address.1.SubnetMask    flexoran-5gnr device-manager interfaces interface 99 vlan-list 0 ipv4-list 0 netmask    0.0.0.     # string    0
Set_Value_Ethernet_Interface_100_VlanInterface_1_IPv4Address_1_SubnetMask2                Ethernet.Interface.100.VlanInterface.1.IPv4Address.1.SubnetMask    flexoran-5gnr device-manager interfaces interface 99 vlan-list 0 ipv4-list 0 netmask    256.256.256.0     # string    0
# not confirmed
#Set_Value_Ethernet_Interface_100_VlanInterface_1_IPv4Address_1_SubnetMask3                Ethernet.Interface.100.VlanInterface.1.IPv4Address.1.SubnetMask    flexoran-5gnr device-manager interfaces interface 99 vlan-list 0 ipv4-list 0 netmask    0.255.255.0    # string    0
Set_Value_Ethernet_Interface_100_VlanInterface_1_IPv4Address_1_SubnetMask4                Ethernet.Interface.100.VlanInterface.1.IPv4Address.1.SubnetMask    flexoran-5gnr device-manager interfaces interface 99 vlan-list 0 ipv4-list 0 netmask    a.b.c.d    # string    0
#Set_Value_Ethernet_Interface_100_VlanInterface_1_IPv6Address_1_DefaultGateway            Ethernet.Interface.100.VlanInterface.1.IPv6Address.1.DefaultGateway   flexoran-5gnr device-manager interfaces interface 99 vlan-list 0 ipv6-list 0 gateway    confdValue        # string(64)    0
#Set_Value_Ethernet_Interface_100_VlanInterface_1_IPv6Address_1_IPAddress                 Ethernet.Interface.100.VlanInterface.1.IPv6Address.1.IPAddress   flexoran-5gnr device-manager interfaces interface 99 vlan-list 0 ipv6-list 0 ip    confdValue    confdValue    string(64)    0
#Set_Value_Ethernet_Interface_100_VlanInterface_1_IPv6Address_1_Origin1                   Ethernet.Interface.100.VlanInterface.1.IPv6Address.1.Origin   flexoran-5gnr device-manager interfaces interface 99 vlan-list 0 ipv6-list 0 origin    DHCP        # string    0
#Set_Value_Ethernet_Interface_100_VlanInterface_1_IPv6Address_1_Origin2                   Ethernet.Interface.100.VlanInterface.1.IPv6Address.1.Origin   flexoran-5gnr device-manager interfaces interface 99 vlan-list 0 ipv6-list 0 origin    DHCP6        # string    0
#Set_Value_Ethernet_Interface_100_VlanInterface_1_IPv6Address_1_PrefixLength1             Ethernet.Interface.100.VlanInterface.1.IPv6Address.1.PrefixLength   flexoran-5gnr device-manager interfaces interface 99 vlan-list 0 ipv6-list 0 prefix-length    0        # unsignedInt[1:128]    0
Set_Value_Ethernet_Interface_100_VlanInterface_1_IPv6Address_1_PrefixLength2             Ethernet.Interface.100.VlanInterface.1.IPv6Address.1.PrefixLength   flexoran-5gnr device-manager interfaces interface 99 vlan-list 0 ipv6-list 0 prefix-length    a        # unsignedInt[1:128]    0
#Set_Value_Ethernet_Interface_100_VlanInterface_1_IPv6Address_1_PrefixLength3             Ethernet.Interface.100.VlanInterface.1.IPv6Address.1.PrefixLength   flexoran-5gnr device-manager interfaces interface 99 vlan-list 0 ipv6-list 0 prefix-length    129       # unsignedInt[1:128]    0
# not confirmed
#Set_Value_Ethernet_IpRoute_100_DstIpNetwork1                              Ethernet.IpRoute.100.DstIpNetwork    flexoran-5gnr device-manager routes route 99 dst-ip-network    10.10.8  # 10.10.9.0
#Set_Value_Ethernet_IpRoute_100_DstIpNetwork2                              Ethernet.IpRoute.100.DstIpNetwork    flexoran-5gnr device-manager routes route 99 dst-ip-network    a.b.c.d   # 10.10.9.0
#Set_Value_Ethernet_IpRoute_100_DstIpNetwork3                              Ethernet.IpRoute.100.DstIpNetwork    flexoran-5gnr device-manager routes route 99 dst-ip-network    256.10.8.0   # 10.10.9.0
#Set_Value_Ethernet_IpRoute_100_GatewayIpAddress1                          Ethernet.IpRoute.100.GatewayIpAddress    flexoran-5gnr device-manager routes route 99 gateway-ip-address    0.0.0
#Set_Value_Ethernet_IpRoute_100_GatewayIpAddress2                          Ethernet.IpRoute.100.GatewayIpAddress    flexoran-5gnr device-manager routes route 99 gateway-ip-address    0.b.c.0
#Set_Value_Ethernet_IpRoute_100_GatewayIpAddress3                          Ethernet.IpRoute.100.GatewayIpAddress    flexoran-5gnr device-manager routes route 99 gateway-ip-address    256.255.255.0

Set_Value_Ethernet_IpRoute_100_IpVer1                                     Ethernet.IpRoute.100.IpVer    flexoran-5gnr device-manager routes route 99 ip-version    0
Set_Value_Ethernet_IpRoute_100_IpVer2                                     Ethernet.IpRoute.100.IpVer    flexoran-5gnr device-manager routes route 99 ip-version    3
Set_Value_Ethernet_IpRoute_100_IpVer3                                     Ethernet.IpRoute.100.IpVer    flexoran-5gnr device-manager routes route 99 ip-version    a
#ethernet_test
#    Log To Console    111:Ethernet.Interface.${certus_tap0_interface_i}.IPv4Address.1.AddressingType
#    Log To Console    222:flexoran-5gnr device-manager interfaces interface ${certus_tap0_interface_i} ipv4-list 0 origin
#
