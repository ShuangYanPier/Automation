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
...                 AND              add_check_nodes_ethernet
...                 AND              suite_setup_add
Test Setup          Run Keywords     TestCase Setup
Test Teardown       Run keywords     TestCase Teardown
Suite Teardown      Run keywords     suite_teardown_add
...                 AND              OMC Close Browser
...                 AND              Suite Teardown

Test Template        OMC Param Set


*** Variables ***
${wireshark_name}       wireshark_omc
${wireshark_filter}     "http and xml"

*** Test Cases ***
# case name  ->  omc path  ->  confd path  ->  modify value  -> confd value  ->  value type  ->  replane(0:false, 1:true)
# confdValue -> use the value query from confd
# # Ethernet
Set_Value_Ethernet_Interface_100_DuplexMode1                             Ethernet.Interface.100.DuplexMode    flexoran-5gnr device-manager interfaces interface 99 duplex    Auto    Auto    string    0  # current not supported
Set_Value_Ethernet_Interface_100_DuplexMode2                             Ethernet.Interface.100.DuplexMode    flexoran-5gnr device-manager interfaces interface 99 duplex    Half    Half    string    0
Set_Value_Ethernet_Interface_100_DuplexMode3                             Ethernet.Interface.100.DuplexMode    flexoran-5gnr device-manager interfaces interface 99 duplex    Full   Full    string    0
# cause the core network break if Set_Value_Ethernet_Interface_100_Enable seting false
Set_Value_Ethernet_Interface_100_Enable                                  Ethernet.Interface.100.Enable     flexoran-5gnr device-manager interfaces interface 99 enable    1    true    boolean    0
Set_Value_Ethernet_Interface_100_MaxBitRate1                             Ethernet.Interface.100.MaxBitRate   flexoran-5gnr device-manager interfaces interface 99 speed    100    100Mbps    string    0
# not confirmed
#Set_Value_Ethernet_Interface_100_MaxBitRate2                             Ethernet.Interface.100.MaxBitRate   flexoran-5gnr device-manager interfaces interface 99 speed    1000    1Gbps    string    0
Set_Value_Ethernet_Interface_100_MaxBitRate3                             Ethernet.Interface.100.MaxBitRate   flexoran-5gnr device-manager interfaces interface 99 speed    56000    56Gbps    string    0
# not confirmed
#Set_Value_Ethernet_Interface_100_MaxBitRate4                             Ethernet.Interface.100.MaxBitRate   flexoran-5gnr device-manager interfaces interface 99 speed    Auto    Auto    string    0
Set_Value_Ethernet_Interface_100_UserLabel                               Ethernet.Interface.100.UserLabel   flexoran-5gnr device-manager interfaces interface 99 user-label    veth_1    veth_1    string    0
# certus_tap0 different for different site.
Set_Value_Ethernet_Interface_100_IPv4Address_1_AddressingType1            Ethernet.Interface.100.IPv4Address.1.AddressingType    flexoran-5gnr device-manager interfaces interface 99 ipv4-list 0 origin    DHCP    dhcp   string    0
Set_Value_Ethernet_Interface_100_IPv4Address_1_AddressingType2            Ethernet.Interface.100.IPv4Address.1.AddressingType    flexoran-5gnr device-manager interfaces interface 99 ipv4-list 0 origin    Static    static   string    0
Set_Value_Ethernet_Interface_100_IPv4Address_1_DefaultGateway            Ethernet.Interface.100.IPv4Address.1.DefaultGateway    flexoran-5gnr device-manager interfaces interface 99 ipv4-list 0 gateway    192.168.1.1    192.168.1.1    string(15)    0
Set_Value_Ethernet_Interface_100_IPv4Address_1_IPAddress                 Ethernet.Interface.100.IPv4Address.1.IPAddress    flexoran-5gnr device-manager interfaces interface 99 ipv4-list 0 ip    192.168.1.100    192.168.1.100    string(15)    0
Set_Value_Ethernet_Interface_100_IPv4Address_1_SubnetMask                Ethernet.Interface.100.IPv4Address.1.SubnetMask    flexoran-5gnr device-manager interfaces interface 99 ipv4-list 0 netmask    confdValue    confdValue    string    0
Set_Value_Ethernet_Interface_100_IPv6Address_1_DefaultGateway            Ethernet.Interface.100.IPv6Address.1.DefaultGateway   flexoran-5gnr device-manager interfaces interface 99 ipv6-list 0 gateway    ABCD::6666    ABCD::6666    string(64)    0
Set_Value_Ethernet_Interface_100_IPv6Address_1_IPAddress                 Ethernet.Interface.100.IPv6Address.1.IPAddress   flexoran-5gnr device-manager interfaces interface 99 ipv6-list 0 ip    ABCD:EF01:2345:6789:ABCD:EF01:2345:6789    ABCD:EF01:2345:6789:ABCD:EF01:2345:6789    string(64)    0
# not confirmed
#Set_Value_Ethernet_Interface_100_IPv6Address_1_Origin1                   Ethernet.Interface.100.IPv6Address.1.Origin   flexoran-5gnr device-manager interfaces interface 99 ipv6-list 0 origin    DHCPv6    dhcpv6    string    0
Set_Value_Ethernet_Interface_100_IPv6Address_1_Origin2                   Ethernet.Interface.100.IPv6Address.1.Origin   flexoran-5gnr device-manager interfaces interface 99 ipv6-list 0 origin    Static    static    string    0
Set_Value_Ethernet_Interface_100_IPv6Address_1_PrefixLength1             Ethernet.Interface.100.IPv6Address.1.PrefixLength   flexoran-5gnr device-manager interfaces interface 99 ipv6-list 0 prefix-length    1    1    unsignedInt    0    # unsignedInt[1:128]
Set_Value_Ethernet_Interface_100_IPv6Address_1_PrefixLength2             Ethernet.Interface.100.IPv6Address.1.PrefixLength   flexoran-5gnr device-manager interfaces interface 99 ipv6-list 0 prefix-length    8    8    unsignedInt    0    # unsignedInt[1:128]
Set_Value_Ethernet_Interface_100_IPv6Address_1_PrefixLength3             Ethernet.Interface.100.IPv6Address.1.PrefixLength   flexoran-5gnr device-manager interfaces interface 99 ipv6-list 0 prefix-length    128    128    unsignedInt    0    # unsignedInt[1:128]
# vlanInterface
Set_Value_Ethernet_Interface_100_VlanInterface_1_Enable1         Ethernet.Interface.100.VlanInterface.1.Enable    flexoran-5gnr device-manager interfaces interface 99 vlan-list 0 enable    0    false    boolean    0
Set_Value_Ethernet_Interface_100_VlanInterface_1_Enable2         Ethernet.Interface.100.VlanInterface.1.Enable    flexoran-5gnr device-manager interfaces interface 99 vlan-list 0 enable    1    true    boolean    0
Set_Value_Ethernet_Interface_100_VlanInterface_1_Id1             Ethernet.Interface.100.VlanInterface.1.Id    flexoran-5gnr device-manager interfaces interface 99 vlan-list 0 vlan-id    0    0    interger    0
Set_Value_Ethernet_Interface_100_VlanInterface_1_Id2             Ethernet.Interface.100.VlanInterface.1.Id    flexoran-5gnr device-manager interfaces interface 99 vlan-list 0 vlan-id    10    10    interger    0
Set_Value_Ethernet_Interface_100_VlanInterface_1_Id3             Ethernet.Interface.100.VlanInterface.1.Id    flexoran-5gnr device-manager interfaces interface 99 vlan-list 0 vlan-id    4094    4094    interger    0
Set_Value_Ethernet_Interface_100_VlanInterface_1_Name1           Ethernet.Interface.100.VlanInterface.1.Name    flexoran-5gnr device-manager interfaces interface 99 vlan-list 0 name    vlan1    vlan1    string    0   # default length 16
Set_Value_Ethernet_Interface_100_VlanInterface_1_Name2           Ethernet.Interface.100.VlanInterface.1.Name    flexoran-5gnr device-manager interfaces interface 99 vlan-list 0 name    1    1    string    0   # default length 16
Set_Value_Ethernet_Interface_100_VlanInterface_1_Name3           Ethernet.Interface.100.VlanInterface.1.Name    flexoran-5gnr device-manager interfaces interface 99 vlan-list 0 name    valn111111111111    valn111111111111    string    0   # default length 16

Set_Value_Ethernet_Interface_100_VlanInterface_1_IPv4Address_1_AddressingType1           Ethernet.Interface.100.VlanInterface.1.IPv4Address.1.AddressingType    flexoran-5gnr device-manager interfaces interface 99 vlan-list 0 ipv4-list 0 origin    DHCP    dhcp   string    0
Set_Value_Ethernet_Interface_100_VlanInterface_1_IPv4Address_1_AddressingType2           Ethernet.Interface.100.VlanInterface.1.IPv4Address.1.AddressingType    flexoran-5gnr device-manager interfaces interface 99 vlan-list 0 ipv4-list 0 origin    Static    static   string    0
Set_Value_Ethernet_Interface_100_VlanInterface_1_IPv4Address_1_DefaultGateway            Ethernet.Interface.100.VlanInterface.1.IPv4Address.1.DefaultGateway    flexoran-5gnr device-manager interfaces interface 99 vlan-list 0 ipv4-list 0 gateway    192.168.1.1    192.168.1.1    string(15)    0
Set_Value_Ethernet_Interface_100_VlanInterface_1_IPv4Address_1_IPAddress                 Ethernet.Interface.100.VlanInterface.1.IPv4Address.1.IPAddress         flexoran-5gnr device-manager interfaces interface 99 vlan-list 0 ipv4-list 0 ip    192.168.1.100    192.168.1.100    string(15)    0
Set_Value_Ethernet_Interface_100_VlanInterface_1_IPv4Address_1_SubnetMask                Ethernet.Interface.100.VlanInterface.1.IPv4Address.1.SubnetMask    flexoran-5gnr device-manager interfaces interface 99 vlan-list 0 ipv4-list 0 netmask    confdValue    confdValue    string    0
Set_Value_Ethernet_Interface_100_VlanInterface_1_IPv6Address_1_DefaultGateway            Ethernet.Interface.100.VlanInterface.1.IPv6Address.1.DefaultGateway   flexoran-5gnr device-manager interfaces interface 99 vlan-list 0 ipv6-list 0 gateway    ABCD::6666    ABCD::6666    string(64)    0
Set_Value_Ethernet_Interface_100_VlanInterface_1_IPv6Address_1_IPAddress                 Ethernet.Interface.100.VlanInterface.1.IPv6Address.1.IPAddress   flexoran-5gnr device-manager interfaces interface 99 vlan-list 0 ipv6-list 0 ip    ABCD:EF01:2345:6789:ABCD:EF01:2345:6789    ABCD:EF01:2345:6789:ABCD:EF01:2345:6789    string(64)    0
# not confirmed
#Set_Value_Ethernet_Interface_100_VlanInterface_1_IPv6Address_1_Origin1                   Ethernet.Interface.100.VlanInterface.1.IPv6Address.1.Origin   flexoran-5gnr device-manager interfaces interface 99 vlan-list 0 ipv6-list 0 origin    DHCPv6    dhcpv6    string    0
#Set_Value_Ethernet_Interface_100_VlanInterface_1_IPv6Address_1_Origin2                   Ethernet.Interface.100.VlanInterface.1.IPv6Address.1.Origin   flexoran-5gnr device-manager interfaces interface 99 vlan-list 0 ipv6-list 0 origin    Static    static    string    0
Set_Value_Ethernet_Interface_100_VlanInterface_1_IPv6Address_1_PrefixLength1             Ethernet.Interface.100.VlanInterface.1.IPv6Address.1.PrefixLength   flexoran-5gnr device-manager interfaces interface 99 vlan-list 0 ipv6-list 0 prefix-length    1    1    unsignedInt[1:128]    0
Set_Value_Ethernet_Interface_100_VlanInterface_1_IPv6Address_1_PrefixLength2             Ethernet.Interface.100.VlanInterface.1.IPv6Address.1.PrefixLength   flexoran-5gnr device-manager interfaces interface 99 vlan-list 0 ipv6-list 0 prefix-length    8    8    unsignedInt[1:128]    0
Set_Value_Ethernet_Interface_100_VlanInterface_1_IPv6Address_1_PrefixLength3             Ethernet.Interface.100.VlanInterface.1.IPv6Address.1.PrefixLength   flexoran-5gnr device-manager interfaces interface 99 vlan-list 0 ipv6-list 0 prefix-length    128    128    unsignedInt[1:128]    0

# IpRoute
Set_Value_Ethernet_IpRoute_100_DstIpNetwork                              Ethernet.IpRoute.100.DstIpNetwork    flexoran-5gnr device-manager routes route 99 dst-ip-network    172.168.100.211    172.168.100.211    string(64)    0    # 10.10.9.0
Set_Value_Ethernet_IpRoute_100_GatewayIpAddress                          Ethernet.IpRoute.100.GatewayIpAddress    flexoran-5gnr device-manager routes route 99 gateway-ip-address    0.0.0.0    0.0.0.0    string(64)    0    ## 0.0.0.0
Set_Value_Ethernet_IpRoute_100_InterfaceName                             Ethernet.IpRoute.100.InterfaceName    flexoran-5gnr device-manager routes route 99 interface-name    veth_1    veth_1    string    0  ## F1UDU
Set_Value_Ethernet_IpRoute_100_IpVer1                                     Ethernet.IpRoute.100.IpVer    flexoran-5gnr device-manager routes route 99 ip-version    1    ipv4    unsignedInt    0   #unsignedInt[1:2]
Set_Value_Ethernet_IpRoute_100_IpVer2                                     Ethernet.IpRoute.100.IpVer    flexoran-5gnr device-manager routes route 99 ip-version    2    ipv6    unsignedInt    0   #unsignedInt[1:2]
Set_Value_Ethernet_IpRoute_100_PrefixLength1                              Ethernet.IpRoute.100.PrefixLength    flexoran-5gnr device-manager routes route 99 prefix-length    0    0    unsignedInt    0    # unsignedInt[0:128]
Set_Value_Ethernet_IpRoute_100_PrefixLength2                              Ethernet.IpRoute.100.PrefixLength    flexoran-5gnr device-manager routes route 99 prefix-length    8    8    unsignedInt    0    # unsignedInt[0:128]
Set_Value_Ethernet_IpRoute_100_PrefixLength3                              Ethernet.IpRoute.100.PrefixLength    flexoran-5gnr device-manager routes route 99 prefix-length    128    128    unsignedInt    0    # unsignedInt[0:128]


#ethernet_test
#    Log To Console    111:Ethernet.Interface.${certus_tap0_interface_i}.IPv4Address.1.AddressingType
#    Log To Console    222:flexoran-5gnr device-manager interfaces interface ${certus_tap0_interface_i} ipv4-list 0 origin
#
