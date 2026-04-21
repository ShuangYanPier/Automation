*** Settings ***
Documentation
...  Case name: Set attribute -> Ethernet
...  Author: chuj@certusnet.com.cn
...  *How To execute test case:*
...  - cd d:/5g_bj
...  debug the logical OK or Not
...  robot -t test_tl_info --dryrun --variable CONFIGURATION:testsuite.config.bj_10 -b log -d d:/results testsuite/Beijing/OMC
...  Run the case command:
...  robot -t test_tl_info --variable CONFIGURATION:testsuite.config.bj_10 -b log -L TRACE -d d:/results testsuite/Beijing/OMC
...  robot -t test_tl_info -L TRACE --variable CONFIGURATION:testsuite.config.bj_10 -d d:/results testsuite/Beijing/OMC
...  robot -t Modify_Attribute_Ethernet_Interface_1_DuplexMode-2 -L TRACE --variable CONFIGURATION:testsuite.config.bj_162 -d d:/results testsuite/Beijing/OMC/modify_attr
...  robot -i omc --variable CONFIGURATION:testsuite.config.bj_6_10 -d d:/results testsuite/Beijing/OMC/modify_attr/ethernet_cases.robot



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

Test Template        OMC_Modify_Attribute


*** Variables ***
${wireshark_name}       wireshark_omc
${wireshark_filter}     "http and xml"

*** Test Cases ***

## Ethernet
#Mo fuction of attribute mofitication   Ethernet.Interface.1.MACAddress,Name,PortLocation,SignTransMedia,Status,VlanInterface
## Notice:Please adjust parts of IPv4Address and IPv6Address according to actual xml or configuration

##########Interface1 start
Modify_Attribute_Ethernet_Interface_1_DuplexMode-1_accesslist_noti0                       Ethernet.Interface.1.DuplexMode                       1          auto        0
Modify_Attribute_Ethernet_Interface_1_DuplexMode-2                       Ethernet.Interface.1.DuplexMode                       2
Modify_Attribute_Ethernet_Interface_1_DuplexMode-1                       Ethernet.Interface.1.DuplexMode                       1
Modify_Attribute_Ethernet_Interface_1_DuplexMode-0                       Ethernet.Interface.1.DuplexMode                       0
Modify_Attribute_Ethernet_Interface_1_Enable-2                           Ethernet.Interface.1.Enable                           2
Modify_Attribute_Ethernet_Interface_1_Enable-1                           Ethernet.Interface.1.Enable                           1
Modify_Attribute_Ethernet_Interface_1_Enable-0                           Ethernet.Interface.1.Enable                           0
## IPv4Address
Modify_Attribute_Ethernet_Interface_1_IPv4Address_AddressingType-2       Ethernet.Interface.1.IPv4Address.1.AddressingType     2
Modify_Attribute_Ethernet_Interface_1_IPv4Address_AddressingType-1       Ethernet.Interface.1.IPv4Address.1.AddressingType     1
Modify_Attribute_Ethernet_Interface_1_IPv4Address_AddressingType-0       Ethernet.Interface.1.IPv4Address.1.AddressingType     0
Modify_Attribute_Ethernet_Interface_1_IPv4Address_DefaultGateway-2       Ethernet.Interface.1.IPv4Address.1.DefaultGateway     2
Modify_Attribute_Ethernet_Interface_1_IPv4Address_DefaultGateway-1       Ethernet.Interface.1.IPv4Address.1.DefaultGateway     1
Modify_Attribute_Ethernet_Interface_1_IPv4Address_DefaultGateway-0       Ethernet.Interface.1.IPv4Address.1.DefaultGateway     0
Modify_Attribute_Ethernet_Interface_1_IPv4Address_IPAddress-2            Ethernet.Interface.1.IPv4Address.1.IPAddress          2
Modify_Attribute_Ethernet_Interface_1_IPv4Address_IPAddress-1            Ethernet.Interface.1.IPv4Address.1.IPAddress          1
Modify_Attribute_Ethernet_Interface_1_IPv4Address_IPAddress-0            Ethernet.Interface.1.IPv4Address.1.IPAddress          0
#Modify_Attribute_Ethernet_Interface_1_IPv4Address_PortType-2             Ethernet.Interface.1.IPv4Address.1.PortType           2
#Modify_Attribute_Ethernet_Interface_1_IPv4Address_PortType-1             Ethernet.Interface.1.IPv4Address.1.PortType           1
#Modify_Attribute_Ethernet_Interface_1_IPv4Address_PortType-0             Ethernet.Interface.1.IPv4Address.1.PortType           0
Modify_Attribute_Ethernet_Interface_1_IPv4Address_SubnetMask-2           Ethernet.Interface.1.IPv4Address.1.SubnetMask         2
Modify_Attribute_Ethernet_Interface_1_IPv4Address_SubnetMask-1           Ethernet.Interface.1.IPv4Address.1.SubnetMask         1
Modify_Attribute_Ethernet_Interface_1_IPv4Address_SubnetMask-0           Ethernet.Interface.1.IPv4Address.1.SubnetMask         0
## IPv6Address
Modify_Attribute_Ethernet_Interface_1_IPv6Address_DefaultGateway-2       Ethernet.Interface.1.IPv6Address.1.DefaultGateway     2
Modify_Attribute_Ethernet_Interface_1_IPv6Address_DefaultGateway-1       Ethernet.Interface.1.IPv6Address.1.DefaultGateway     1
Modify_Attribute_Ethernet_Interface_1_IPv6Address_DefaultGateway-0       Ethernet.Interface.1.IPv6Address.1.DefaultGateway     0
Modify_Attribute_Ethernet_Interface_1_IPv6Address_IPAddress-2            Ethernet.Interface.1.IPv6Address.1.IPAddress          2
Modify_Attribute_Ethernet_Interface_1_IPv6Address_IPAddress-1            Ethernet.Interface.1.IPv6Address.1.IPAddress          1
Modify_Attribute_Ethernet_Interface_1_IPv6Address_IPAddress-0            Ethernet.Interface.1.IPv6Address.1.IPAddress          0
Modify_Attribute_Ethernet_Interface_1_IPv6Address_Origin-2               Ethernet.Interface.1.IPv6Address.1.Origin             2
Modify_Attribute_Ethernet_Interface_1_IPv6Address_Origin-1               Ethernet.Interface.1.IPv6Address.1.Origin             1
Modify_Attribute_Ethernet_Interface_1_IPv6Address_Origin-0               Ethernet.Interface.1.IPv6Address.1.Origin             0
#Modify_Attribute_Ethernet_Interface_1_IPv6Address_PortType-2             Ethernet.Interface.1.IPv6Address.1.PortType           2
#Modify_Attribute_Ethernet_Interface_1_IPv6Address_PortType-1             Ethernet.Interface.1.IPv6Address.1.PortType           1
#Modify_Attribute_Ethernet_Interface_1_IPv6Address_PortType-0             Ethernet.Interface.1.IPv6Address.1.PortType           0
Modify_Attribute_Ethernet_Interface_1_IPv6Address_PrefixLength-2         Ethernet.Interface.1.IPv6Address.1.PrefixLength       2
Modify_Attribute_Ethernet_Interface_1_IPv6Address_PrefixLength-1         Ethernet.Interface.1.IPv6Address.1.PrefixLength       1
Modify_Attribute_Ethernet_Interface_1_IPv6Address_PrefixLength-0         Ethernet.Interface.1.IPv6Address.1.PrefixLength       0

Modify_Attribute_Ethernet_Interface_1_MaxBitRate-2                       Ethernet.Interface.1.MaxBitRate                       2
Modify_Attribute_Ethernet_Interface_1_MaxBitRate-1                       Ethernet.Interface.1.MaxBitRate                       1
Modify_Attribute_Ethernet_Interface_1_MaxBitRate-0                       Ethernet.Interface.1.MaxBitRate                       0
Modify_Attribute_Ethernet_Interface_1_UserLabe-2                         Ethernet.Interface.1.UserLabel                        2
Modify_Attribute_Ethernet_Interface_1_UserLabe-1                         Ethernet.Interface.1.UserLabel                        1
Modify_Attribute_Ethernet_Interface_1_UserLabe-0                         Ethernet.Interface.1.UserLabel                        0
##########Interface1 end

##########Interface2 start
Modify_Attribute_Ethernet_Interface_2_DuplexMode-2                       Ethernet.Interface.2.DuplexMode                       2
Modify_Attribute_Ethernet_Interface_2_DuplexMode-1                       Ethernet.Interface.2.DuplexMode                       1
Modify_Attribute_Ethernet_Interface_2_DuplexMode-0                       Ethernet.Interface.2.DuplexMode                       0
Modify_Attribute_Ethernet_Interface_2_Enable-2                           Ethernet.Interface.2.Enable                           2
Modify_Attribute_Ethernet_Interface_2_Enable-1                           Ethernet.Interface.2.Enable                           1
Modify_Attribute_Ethernet_Interface_2_Enable-0                           Ethernet.Interface.2.Enable                           0
## IPv4Address
Modify_Attribute_Ethernet_Interface_2_IPv4Address_AddressingType-2       Ethernet.Interface.2.IPv4Address.1.AddressingType     2
Modify_Attribute_Ethernet_Interface_2_IPv4Address_AddressingType-1       Ethernet.Interface.2.IPv4Address.1.AddressingType     1
Modify_Attribute_Ethernet_Interface_2_IPv4Address_AddressingType-0       Ethernet.Interface.2.IPv4Address.1.AddressingType     0
Modify_Attribute_Ethernet_Interface_2_IPv4Address_DefaultGateway-2       Ethernet.Interface.2.IPv4Address.1.DefaultGateway     2
Modify_Attribute_Ethernet_Interface_2_IPv4Address_DefaultGateway-1       Ethernet.Interface.2.IPv4Address.1.DefaultGateway     1
Modify_Attribute_Ethernet_Interface_2_IPv4Address_DefaultGateway-0       Ethernet.Interface.2.IPv4Address.1.DefaultGateway     0
Modify_Attribute_Ethernet_Interface_2_IPv4Address_IPAddress-2            Ethernet.Interface.2.IPv4Address.1.IPAddress          2
Modify_Attribute_Ethernet_Interface_2_IPv4Address_IPAddress-1            Ethernet.Interface.2.IPv4Address.1.IPAddress          1
Modify_Attribute_Ethernet_Interface_2_IPv4Address_IPAddress-0            Ethernet.Interface.2.IPv4Address.1.IPAddress          0
#Modify_Attribute_Ethernet_Interface_2_IPv4Address_PortType-2             Ethernet.Interface.2.IPv4Address.1.PortType           2
#Modify_Attribute_Ethernet_Interface_2_IPv4Address_PortType-1             Ethernet.Interface.2.IPv4Address.1.PortType           1
#Modify_Attribute_Ethernet_Interface_2_IPv4Address_PortType-0             Ethernet.Interface.2.IPv4Address.1.PortType           0
Modify_Attribute_Ethernet_Interface_2_IPv4Address_SubnetMask-2           Ethernet.Interface.2.IPv4Address.1.SubnetMask         2
Modify_Attribute_Ethernet_Interface_2_IPv4Address_SubnetMask-1           Ethernet.Interface.2.IPv4Address.1.SubnetMask         1
Modify_Attribute_Ethernet_Interface_2_IPv4Address_SubnetMask-0           Ethernet.Interface.2.IPv4Address.1.SubnetMask         0
## IPv6Address
#Modify_Attribute_Ethernet_Interface_2_IPv6Address_DefaultGateway-2       Ethernet.Interface.2.IPv6Address.1.DefaultGateway     2
#Modify_Attribute_Ethernet_Interface_2_IPv6Address_DefaultGateway-1       Ethernet.Interface.2.IPv6Address.1.DefaultGateway     1
#Modify_Attribute_Ethernet_Interface_2_IPv6Address_DefaultGateway-0       Ethernet.Interface.2.IPv6Address.1.DefaultGateway     0
#Modify_Attribute_Ethernet_Interface_2_IPv6Address_IPAddress-2            Ethernet.Interface.2.IPv6Address.1.IPAddress          2
#Modify_Attribute_Ethernet_Interface_2_IPv6Address_IPAddress-1            Ethernet.Interface.2.IPv6Address.1.IPAddress          1
#Modify_Attribute_Ethernet_Interface_2_IPv6Address_IPAddress-0            Ethernet.Interface.2.IPv6Address.1.IPAddress          0
#Modify_Attribute_Ethernet_Interface_2_IPv6Address_Origin-2               Ethernet.Interface.2.IPv6Address.1.Origin             2
#Modify_Attribute_Ethernet_Interface_2_IPv6Address_Origin-1               Ethernet.Interface.2.IPv6Address.1.Origin             1
#Modify_Attribute_Ethernet_Interface_2_IPv6Address_Origin-0               Ethernet.Interface.2.IPv6Address.1.Origin             0
#Modify_Attribute_Ethernet_Interface_2_IPv6Address_PortType-2             Ethernet.Interface.2.IPv6Address.1.PortType           2
#Modify_Attribute_Ethernet_Interface_2_IPv6Address_PortType-1             Ethernet.Interface.2.IPv6Address.1.PortType           1
#Modify_Attribute_Ethernet_Interface_2_IPv6Address_PortType-0             Ethernet.Interface.2.IPv6Address.1.PortType           0
#Modify_Attribute_Ethernet_Interface_2_IPv6Address_PrefixLength-2         Ethernet.Interface.2.IPv6Address.1.PrefixLength       2
#Modify_Attribute_Ethernet_Interface_2_IPv6Address_PrefixLength-1         Ethernet.Interface.2.IPv6Address.1.PrefixLength       1
#Modify_Attribute_Ethernet_Interface_2_IPv6Address_PrefixLength-0         Ethernet.Interface.2.IPv6Address.1.PrefixLength       0

Modify_Attribute_Ethernet_Interface_2_MaxBitRate-2                       Ethernet.Interface.2.MaxBitRate                       2
Modify_Attribute_Ethernet_Interface_2_MaxBitRate-1                       Ethernet.Interface.2.MaxBitRate                       1
Modify_Attribute_Ethernet_Interface_2_MaxBitRate-0                       Ethernet.Interface.2.MaxBitRate                       0
Modify_Attribute_Ethernet_Interface_2_UserLabe-2                         Ethernet.Interface.2.UserLabel                        2
Modify_Attribute_Ethernet_Interface_2_UserLabe-1                         Ethernet.Interface.2.UserLabel                        1
Modify_Attribute_Ethernet_Interface_2_UserLabe-0                         Ethernet.Interface.2.UserLabel                        0
##########Interface2 end

##########Interface3 start
#Mo fuction of attribute mofitication no IPv6Address
Modify_Attribute_Ethernet_Interface_3_DuplexMode-2                       Ethernet.Interface.3.DuplexMode                       2
Modify_Attribute_Ethernet_Interface_3_DuplexMode-1                       Ethernet.Interface.3.DuplexMode                       1
Modify_Attribute_Ethernet_Interface_3_DuplexMode-0                       Ethernet.Interface.3.DuplexMode                       0
Modify_Attribute_Ethernet_Interface_3_Enable-2                           Ethernet.Interface.3.Enable                           2
Modify_Attribute_Ethernet_Interface_3_Enable-1                           Ethernet.Interface.3.Enable                           1
Modify_Attribute_Ethernet_Interface_3_Enable-0                           Ethernet.Interface.3.Enable                           0
## IPv4Address
Modify_Attribute_Ethernet_Interface_3_IPv4Address_AddressingType-2       Ethernet.Interface.3.IPv4Address.1.AddressingType     2
Modify_Attribute_Ethernet_Interface_3_IPv4Address_AddressingType-1       Ethernet.Interface.3.IPv4Address.1.AddressingType     1
Modify_Attribute_Ethernet_Interface_3_IPv4Address_AddressingType-0       Ethernet.Interface.3.IPv4Address.1.AddressingType     0
Modify_Attribute_Ethernet_Interface_3_IPv4Address_DefaultGateway-2       Ethernet.Interface.3.IPv4Address.1.DefaultGateway     2
Modify_Attribute_Ethernet_Interface_3_IPv4Address_DefaultGateway-1       Ethernet.Interface.3.IPv4Address.1.DefaultGateway     1
Modify_Attribute_Ethernet_Interface_3_IPv4Address_DefaultGateway-0       Ethernet.Interface.3.IPv4Address.1.DefaultGateway     0
Modify_Attribute_Ethernet_Interface_3_IPv4Address_IPAddress-2            Ethernet.Interface.3.IPv4Address.1.IPAddress          2
Modify_Attribute_Ethernet_Interface_3_IPv4Address_IPAddress-1            Ethernet.Interface.3.IPv4Address.1.IPAddress          1
Modify_Attribute_Ethernet_Interface_3_IPv4Address_IPAddress-0            Ethernet.Interface.3.IPv4Address.1.IPAddress          0
#Modify_Attribute_Ethernet_Interface_3_IPv4Address_PortType-2             Ethernet.Interface.3.IPv4Address.1.PortType           2
#Modify_Attribute_Ethernet_Interface_3_IPv4Address_PortType-1             Ethernet.Interface.3.IPv4Address.1.PortType           1
#Modify_Attribute_Ethernet_Interface_3_IPv4Address_PortType-0             Ethernet.Interface.3.IPv4Address.1.PortType           0
Modify_Attribute_Ethernet_Interface_3_IPv4Address_SubnetMask-2           Ethernet.Interface.3.IPv4Address.1.SubnetMask         2
Modify_Attribute_Ethernet_Interface_3_IPv4Address_SubnetMask-1           Ethernet.Interface.3.IPv4Address.1.SubnetMask         1
Modify_Attribute_Ethernet_Interface_3_IPv4Address_SubnetMask-0           Ethernet.Interface.3.IPv4Address.1.SubnetMask         0

Modify_Attribute_Ethernet_Interface_3_MaxBitRate-2                       Ethernet.Interface.3.MaxBitRate                       2
Modify_Attribute_Ethernet_Interface_3_MaxBitRate-1                       Ethernet.Interface.3.MaxBitRate                       1
Modify_Attribute_Ethernet_Interface_3_MaxBitRate-0                       Ethernet.Interface.3.MaxBitRate                       0
Modify_Attribute_Ethernet_Interface_3_UserLabe-2                         Ethernet.Interface.3.UserLabel                        2
Modify_Attribute_Ethernet_Interface_3_UserLabe-1                         Ethernet.Interface.3.UserLabel                        1
Modify_Attribute_Ethernet_Interface_3_UserLabe-0                         Ethernet.Interface.3.UserLabel                        0
##########Interface3 end

##########Interface4 start
#Mo fuction of attribute mofitication no IPv6Address
Modify_Attribute_Ethernet_Interface_4_DuplexMode-2                       Ethernet.Interface.4.DuplexMode                       2
Modify_Attribute_Ethernet_Interface_4_DuplexMode-1                       Ethernet.Interface.4.DuplexMode                       1
Modify_Attribute_Ethernet_Interface_4_DuplexMode-0                       Ethernet.Interface.4.DuplexMode                       0
Modify_Attribute_Ethernet_Interface_4_Enable-2                           Ethernet.Interface.4.Enable                           2
Modify_Attribute_Ethernet_Interface_4_Enable-1                           Ethernet.Interface.4.Enable                           1
Modify_Attribute_Ethernet_Interface_4_Enable-0                           Ethernet.Interface.4.Enable                           0
## IPv4Address
Modify_Attribute_Ethernet_Interface_4_IPv4Address_AddressingType-2       Ethernet.Interface.4.IPv4Address.1.AddressingType     2
Modify_Attribute_Ethernet_Interface_4_IPv4Address_AddressingType-1       Ethernet.Interface.4.IPv4Address.1.AddressingType     1
Modify_Attribute_Ethernet_Interface_4_IPv4Address_AddressingType-0       Ethernet.Interface.4.IPv4Address.1.AddressingType     0
Modify_Attribute_Ethernet_Interface_4_IPv4Address_DefaultGateway-2       Ethernet.Interface.4.IPv4Address.1.DefaultGateway     2
Modify_Attribute_Ethernet_Interface_4_IPv4Address_DefaultGateway-1       Ethernet.Interface.4.IPv4Address.1.DefaultGateway     1
Modify_Attribute_Ethernet_Interface_4_IPv4Address_DefaultGateway-0       Ethernet.Interface.4.IPv4Address.1.DefaultGateway     0
Modify_Attribute_Ethernet_Interface_4_IPv4Address_IPAddress-2            Ethernet.Interface.4.IPv4Address.1.IPAddress          2
Modify_Attribute_Ethernet_Interface_4_IPv4Address_IPAddress-1            Ethernet.Interface.4.IPv4Address.1.IPAddress          1
Modify_Attribute_Ethernet_Interface_4_IPv4Address_IPAddress-0            Ethernet.Interface.4.IPv4Address.1.IPAddress          0
#Modify_Attribute_Ethernet_Interface_4_IPv4Address_PortType-2             Ethernet.Interface.4.IPv4Address.1.PortType           2
#Modify_Attribute_Ethernet_Interface_4_IPv4Address_PortType-1             Ethernet.Interface.4.IPv4Address.1.PortType           1
#Modify_Attribute_Ethernet_Interface_4_IPv4Address_PortType-0             Ethernet.Interface.4.IPv4Address.1.PortType           0
Modify_Attribute_Ethernet_Interface_4_IPv4Address_SubnetMask-2           Ethernet.Interface.4.IPv4Address.1.SubnetMask         2
Modify_Attribute_Ethernet_Interface_4_IPv4Address_SubnetMask-1           Ethernet.Interface.4.IPv4Address.1.SubnetMask         1
Modify_Attribute_Ethernet_Interface_4_IPv4Address_SubnetMask-0           Ethernet.Interface.4.IPv4Address.1.SubnetMask         0

Modify_Attribute_Ethernet_Interface_4_MaxBitRate-2                       Ethernet.Interface.4.MaxBitRate                       2
Modify_Attribute_Ethernet_Interface_4_MaxBitRate-1                       Ethernet.Interface.4.MaxBitRate                       1
Modify_Attribute_Ethernet_Interface_4_MaxBitRate-0                       Ethernet.Interface.4.MaxBitRate                       0
Modify_Attribute_Ethernet_Interface_4_UserLabe-2                         Ethernet.Interface.4.UserLabel                        2
Modify_Attribute_Ethernet_Interface_4_UserLabe-1                         Ethernet.Interface.4.UserLabel                        1
Modify_Attribute_Ethernet_Interface_4_UserLabe-0                         Ethernet.Interface.4.UserLabel                        0
##########Interface4 end

##########Interface100 start
Modify_Attribute_Ethernet_Interface_100_DuplexMode-2                       Ethernet.Interface.100.DuplexMode                       2
Modify_Attribute_Ethernet_Interface_100_DuplexMode-1                       Ethernet.Interface.100.DuplexMode                       1
Modify_Attribute_Ethernet_Interface_100_DuplexMode-0                       Ethernet.Interface.100.DuplexMode                       0
Modify_Attribute_Ethernet_Interface_100_Enable-2                           Ethernet.Interface.100.Enable                           2
Modify_Attribute_Ethernet_Interface_100_Enable-1                           Ethernet.Interface.100.Enable                           1
Modify_Attribute_Ethernet_Interface_100_Enable-0                           Ethernet.Interface.100.Enable                           0
## IPv4Address
Modify_Attribute_Ethernet_Interface_100_IPv4Address_AddressingType-2       Ethernet.Interface.100.IPv4Address.1.AddressingType     2
Modify_Attribute_Ethernet_Interface_100_IPv4Address_AddressingType-1       Ethernet.Interface.100.IPv4Address.1.AddressingType     1
Modify_Attribute_Ethernet_Interface_100_IPv4Address_AddressingType-0       Ethernet.Interface.100.IPv4Address.1.AddressingType     0
Modify_Attribute_Ethernet_Interface_100_IPv4Address_DefaultGateway-2       Ethernet.Interface.100.IPv4Address.1.DefaultGateway     2
Modify_Attribute_Ethernet_Interface_100_IPv4Address_DefaultGateway-1       Ethernet.Interface.100.IPv4Address.1.DefaultGateway     1
Modify_Attribute_Ethernet_Interface_100_IPv4Address_DefaultGateway-0       Ethernet.Interface.100.IPv4Address.1.DefaultGateway     0
Modify_Attribute_Ethernet_Interface_100_IPv4Address_IPAddress-2            Ethernet.Interface.100.IPv4Address.1.IPAddress          2
Modify_Attribute_Ethernet_Interface_100_IPv4Address_IPAddress-1            Ethernet.Interface.100.IPv4Address.1.IPAddress          1
Modify_Attribute_Ethernet_Interface_100_IPv4Address_IPAddress-0            Ethernet.Interface.100.IPv4Address.1.IPAddress          0
#Modify_Attribute_Ethernet_Interface_100_IPv4Address_PortType-2             Ethernet.Interface.100.IPv4Address.1.PortType           2
#Modify_Attribute_Ethernet_Interface_100_IPv4Address_PortType-1             Ethernet.Interface.100.IPv4Address.1.PortType           1
#Modify_Attribute_Ethernet_Interface_100_IPv4Address_PortType-0             Ethernet.Interface.100.IPv4Address.1.PortType           0
Modify_Attribute_Ethernet_Interface_100_IPv4Address_SubnetMask-2           Ethernet.Interface.100.IPv4Address.1.SubnetMask         2
Modify_Attribute_Ethernet_Interface_100_IPv4Address_SubnetMask-1           Ethernet.Interface.100.IPv4Address.1.SubnetMask         1
Modify_Attribute_Ethernet_Interface_100_IPv4Address_SubnetMask-0           Ethernet.Interface.100.IPv4Address.1.SubnetMask         0
## IPv6Address
Modify_Attribute_Ethernet_Interface_100_IPv6Address_DefaultGateway-2       Ethernet.Interface.100.IPv6Address.1.DefaultGateway     2
Modify_Attribute_Ethernet_Interface_100_IPv6Address_DefaultGateway-1       Ethernet.Interface.100.IPv6Address.1.DefaultGateway     1
Modify_Attribute_Ethernet_Interface_100_IPv6Address_DefaultGateway-0       Ethernet.Interface.100.IPv6Address.1.DefaultGateway     0
Modify_Attribute_Ethernet_Interface_100_IPv6Address_IPAddress-2            Ethernet.Interface.100.IPv6Address.1.IPAddress          2
Modify_Attribute_Ethernet_Interface_100_IPv6Address_IPAddress-1            Ethernet.Interface.100.IPv6Address.1.IPAddress          1
Modify_Attribute_Ethernet_Interface_100_IPv6Address_IPAddress-0            Ethernet.Interface.100.IPv6Address.1.IPAddress          0
Modify_Attribute_Ethernet_Interface_100_IPv6Address_Origin-2               Ethernet.Interface.100.IPv6Address.1.Origin             2
Modify_Attribute_Ethernet_Interface_100_IPv6Address_Origin-1               Ethernet.Interface.100.IPv6Address.1.Origin             1
Modify_Attribute_Ethernet_Interface_100_IPv6Address_Origin-0               Ethernet.Interface.100.IPv6Address.1.Origin             0
#Modify_Attribute_Ethernet_Interface_100_IPv6Address_PortType-2             Ethernet.Interface.100.IPv6Address.1.PortType           2
#Modify_Attribute_Ethernet_Interface_100_IPv6Address_PortType-1             Ethernet.Interface.100.IPv6Address.1.PortType           1
#Modify_Attribute_Ethernet_Interface_100_IPv6Address_PortType-0             Ethernet.Interface.100.IPv6Address.1.PortType           0
Modify_Attribute_Ethernet_Interface_100_IPv6Address_PrefixLength-2         Ethernet.Interface.100.IPv6Address.1.PrefixLength       2
Modify_Attribute_Ethernet_Interface_100_IPv6Address_PrefixLength-1         Ethernet.Interface.100.IPv6Address.1.PrefixLength       1
Modify_Attribute_Ethernet_Interface_100_IPv6Address_PrefixLength-0         Ethernet.Interface.100.IPv6Address.1.PrefixLength       0

Modify_Attribute_Ethernet_Interface_100_MaxBitRate-2                       Ethernet.Interface.100.MaxBitRate                       2
Modify_Attribute_Ethernet_Interface_100_MaxBitRate-1                       Ethernet.Interface.100.MaxBitRate                       1
Modify_Attribute_Ethernet_Interface_100_MaxBitRate-0                       Ethernet.Interface.100.MaxBitRate                       0
Modify_Attribute_Ethernet_Interface_100_UserLabe-2                         Ethernet.Interface.100.UserLabel                        2
Modify_Attribute_Ethernet_Interface_100_UserLabe-1                         Ethernet.Interface.100.UserLabel                        1
Modify_Attribute_Ethernet_Interface_100_UserLabe-0                         Ethernet.Interface.100.UserLabel                        0
##########Interface5 end

#interface accesslist
Modify_Attribute_Ethernet_Interface_1_DuplexMode-2_accesslist                       Ethernet.Interface.1.DuplexMode                       2		    autotest
Modify_Attribute_Ethernet_Interface_1_DuplexMode-1_accesslist                       Ethernet.Interface.1.DuplexMode                       1		    auto
Modify_Attribute_Ethernet_Interface_1_DuplexMode-0_accesslist                       Ethernet.Interface.1.DuplexMode                       0		    test
Modify_Attribute_Ethernet_Interface_1_Enable-2_accesslist                           Ethernet.Interface.1.Enable                           2		    autotest
Modify_Attribute_Ethernet_Interface_1_Enable-1_accesslist                           Ethernet.Interface.1.Enable                           1		    auto
Modify_Attribute_Ethernet_Interface_1_Enable-0_accesslist                           Ethernet.Interface.1.Enable                           0		    test

## IPv4Address
Modify_Attribute_Ethernet_Interface_1_IPv4Address_AddressingType-2_accesslist       Ethernet.Interface.1.IPv4Address.1.AddressingType     2			autotest
Modify_Attribute_Ethernet_Interface_1_IPv4Address_AddressingType-1_accesslist       Ethernet.Interface.1.IPv4Address.1.AddressingType     1         auto
Modify_Attribute_Ethernet_Interface_1_IPv4Address_AddressingType-0_accesslist       Ethernet.Interface.1.IPv4Address.1.AddressingType     0         test
Modify_Attribute_Ethernet_Interface_1_IPv4Address_DefaultGateway-2_accesslist       Ethernet.Interface.1.IPv4Address.1.DefaultGateway     2         autotest
Modify_Attribute_Ethernet_Interface_1_IPv4Address_DefaultGateway-1_accesslist       Ethernet.Interface.1.IPv4Address.1.DefaultGateway     1         auto
Modify_Attribute_Ethernet_Interface_1_IPv4Address_DefaultGateway-0_accesslist       Ethernet.Interface.1.IPv4Address.1.DefaultGateway     0         test
Modify_Attribute_Ethernet_Interface_1_IPv4Address_IPAddress-2_accesslist       		Ethernet.Interface.1.IPv4Address.1.IPAddress          2         autotest
Modify_Attribute_Ethernet_Interface_1_IPv4Address_IPAddress-1_accesslist       		Ethernet.Interface.1.IPv4Address.1.IPAddress          1         auto
Modify_Attribute_Ethernet_Interface_1_IPv4Address_IPAddress-0_accesslist       		Ethernet.Interface.1.IPv4Address.1.IPAddress          0         test
#Modify_Attribute_Ethernet_Interface_1_IPv4Address_PortType-2_accesslist       		Ethernet.Interface.1.IPv4Address.1.PortType           2         autotest
#Modify_Attribute_Ethernet_Interface_1_IPv4Address_PortType-1_accesslist       		Ethernet.Interface.1.IPv4Address.1.PortType           1         auto
#Modify_Attribute_Ethernet_Interface_1_IPv4Address_PortType-0_accesslist       		Ethernet.Interface.1.IPv4Address.1.PortType           0         test
Modify_Attribute_Ethernet_Interface_1_IPv4Address_SubnetMask-2_accesslist     		Ethernet.Interface.1.IPv4Address.1.SubnetMask         2         autotest
Modify_Attribute_Ethernet_Interface_1_IPv4Address_SubnetMask-1_accesslist     		Ethernet.Interface.1.IPv4Address.1.SubnetMask         1         auto
Modify_Attribute_Ethernet_Interface_1_IPv4Address_SubnetMask-0_accesslist     		Ethernet.Interface.1.IPv4Address.1.SubnetMask         0         test
## IPv6Address
Modify_Attribute_Ethernet_Interface_1_IPv6Address_DefaultGateway-2_accesslist       Ethernet.Interface.1.IPv6Address.1.DefaultGateway     2         autotest
Modify_Attribute_Ethernet_Interface_1_IPv6Address_DefaultGateway-1_accesslist       Ethernet.Interface.1.IPv6Address.1.DefaultGateway     1         auto
Modify_Attribute_Ethernet_Interface_1_IPv6Address_DefaultGateway-0_accesslist       Ethernet.Interface.1.IPv6Address.1.DefaultGateway     0         test
Modify_Attribute_Ethernet_Interface_1_IPv6Address_IPAddress-2_accesslist       		Ethernet.Interface.1.IPv6Address.1.IPAddress          2         autotest
Modify_Attribute_Ethernet_Interface_1_IPv6Address_IPAddress-1_accesslist       		Ethernet.Interface.1.IPv6Address.1.IPAddress          1         auto
Modify_Attribute_Ethernet_Interface_1_IPv6Address_IPAddress-0_accesslist       		Ethernet.Interface.1.IPv6Address.1.IPAddress          0         test
Modify_Attribute_Ethernet_Interface_1_IPv6Address_Origin-2_accesslist       		Ethernet.Interface.1.IPv6Address.1.Origin             2         autotest
Modify_Attribute_Ethernet_Interface_1_IPv6Address_Origin-1_accesslist       		Ethernet.Interface.1.IPv6Address.1.Origin             1         auto
Modify_Attribute_Ethernet_Interface_1_IPv6Address_Origin-0_accesslist       		Ethernet.Interface.1.IPv6Address.1.Origin             0         test
#Modify_Attribute_Ethernet_Interface_1_IPv6Address_PortType-2_accesslist       		Ethernet.Interface.1.IPv6Address.1.PortType           2         autotest
#Modify_Attribute_Ethernet_Interface_1_IPv6Address_PortType-1_accesslist       		Ethernet.Interface.1.IPv6Address.1.PortType           1         auto
#Modify_Attribute_Ethernet_Interface_1_IPv6Address_PortType-0_accesslist       		Ethernet.Interface.1.IPv6Address.1.PortType           0         test
Modify_Attribute_Ethernet_Interface_1_IPv6Address_PrefixLength-2_accesslist      	Ethernet.Interface.1.IPv6Address.1.PrefixLength       2         autotest
Modify_Attribute_Ethernet_Interface_1_IPv6Address_PrefixLength-1_accesslist      	Ethernet.Interface.1.IPv6Address.1.PrefixLength       1         auto
Modify_Attribute_Ethernet_Interface_1_IPv6Address_PrefixLength-0_accesslist      	Ethernet.Interface.1.IPv6Address.1.PrefixLength       0         test
Modify_Attribute_Ethernet_Interface_1_MaxBitRate-2_accesslist                       Ethernet.Interface.1.MaxBitRate                       2         autotest
Modify_Attribute_Ethernet_Interface_1_MaxBitRate-1_accesslist                       Ethernet.Interface.1.MaxBitRate                       1         auto
Modify_Attribute_Ethernet_Interface_1_MaxBitRate-0_accesslist                       Ethernet.Interface.1.MaxBitRate                       0         test
Modify_Attribute_Ethernet_Interface_1_UserLabe-2_accesslist                         Ethernet.Interface.1.UserLabel                        2         autotest
Modify_Attribute_Ethernet_Interface_1_UserLabe-1_accesslist                         Ethernet.Interface.1.UserLabel                        1         auto
Modify_Attribute_Ethernet_Interface_1_UserLabe-0_accesslist                         Ethernet.Interface.1.UserLabel                        0         test
##########Interface1 end

##########Interface2 start
Modify_Attribute_Ethernet_Interface_2_DuplexMode-2_accesslist                  		Ethernet.Interface.2.DuplexMode                       2			autotest
Modify_Attribute_Ethernet_Interface_2_DuplexMode-1_accesslist                  		Ethernet.Interface.2.DuplexMode                       1			auto
Modify_Attribute_Ethernet_Interface_2_DuplexMode-0_accesslist                  		Ethernet.Interface.2.DuplexMode                       0			test
Modify_Attribute_Ethernet_Interface_2_Enable-2_accesslist                      		Ethernet.Interface.2.Enable                           2			autotest
Modify_Attribute_Ethernet_Interface_2_Enable-1_accesslist                      		Ethernet.Interface.2.Enable                           1			auto
Modify_Attribute_Ethernet_Interface_2_Enable-0_accesslist                      		Ethernet.Interface.2.Enable                           0			test

## IPv4Address
Modify_Attribute_Ethernet_Interface_2_IPv4Address_AddressingType-2_accesslist       Ethernet.Interface.2.IPv4Address.1.AddressingType     2			autotest
Modify_Attribute_Ethernet_Interface_2_IPv4Address_AddressingType-1_accesslist       Ethernet.Interface.2.IPv4Address.1.AddressingType     1         auto
Modify_Attribute_Ethernet_Interface_2_IPv4Address_AddressingType-0_accesslist       Ethernet.Interface.2.IPv4Address.1.AddressingType     0         test
Modify_Attribute_Ethernet_Interface_2_IPv4Address_DefaultGateway-2_accesslist       Ethernet.Interface.2.IPv4Address.1.DefaultGateway     2         autotest
Modify_Attribute_Ethernet_Interface_2_IPv4Address_DefaultGateway-1_accesslist       Ethernet.Interface.2.IPv4Address.1.DefaultGateway     1         auto
Modify_Attribute_Ethernet_Interface_2_IPv4Address_DefaultGateway-0_accesslist       Ethernet.Interface.2.IPv4Address.1.DefaultGateway     0         test
Modify_Attribute_Ethernet_Interface_2_IPv4Address_IPAddress-2_accesslist       		Ethernet.Interface.2.IPv4Address.1.IPAddress          2         autotest
Modify_Attribute_Ethernet_Interface_2_IPv4Address_IPAddress-1_accesslist       		Ethernet.Interface.2.IPv4Address.1.IPAddress          1         auto
Modify_Attribute_Ethernet_Interface_2_IPv4Address_IPAddress-0_accesslist       		Ethernet.Interface.2.IPv4Address.1.IPAddress          0         test
#Modify_Attribute_Ethernet_Interface_2_IPv4Address_PortType-2_accesslist       		Ethernet.Interface.2.IPv4Address.1.PortType           2         autotest
#Modify_Attribute_Ethernet_Interface_2_IPv4Address_PortType-1_accesslist       		Ethernet.Interface.2.IPv4Address.1.PortType           1         auto
#Modify_Attribute_Ethernet_Interface_2_IPv4Address_PortType-0_accesslist       		Ethernet.Interface.2.IPv4Address.1.PortType           0         test
Modify_Attribute_Ethernet_Interface_2_IPv4Address_SubnetMask-2_accesslist     		Ethernet.Interface.2.IPv4Address.1.SubnetMask         2         autotest
Modify_Attribute_Ethernet_Interface_2_IPv4Address_SubnetMask-1_accesslist     		Ethernet.Interface.2.IPv4Address.1.SubnetMask         1         auto
Modify_Attribute_Ethernet_Interface_2_IPv4Address_SubnetMask-0_accesslist     		Ethernet.Interface.2.IPv4Address.1.SubnetMask         0         test
## IPv6Address
#Modify_Attribute_Ethernet_Interface_2_IPv6Address_DefaultGateway-2_accesslist       Ethernet.Interface.2.IPv6Address.1.DefaultGateway     2         autotest
#Modify_Attribute_Ethernet_Interface_2_IPv6Address_DefaultGateway-1_accesslist       Ethernet.Interface.2.IPv6Address.1.DefaultGateway     1         auto
#Modify_Attribute_Ethernet_Interface_2_IPv6Address_DefaultGateway-0_accesslist       Ethernet.Interface.2.IPv6Address.1.DefaultGateway     0         test
#Modify_Attribute_Ethernet_Interface_2_IPv6Address_IPAddress-2_accesslist       		Ethernet.Interface.2.IPv6Address.1.IPAddress          2         autotest
#Modify_Attribute_Ethernet_Interface_2_IPv6Address_IPAddress-1_accesslist       		Ethernet.Interface.2.IPv6Address.1.IPAddress          1         auto
#Modify_Attribute_Ethernet_Interface_2_IPv6Address_IPAddress-0_accesslist       		Ethernet.Interface.2.IPv6Address.1.IPAddress          0         test
#Modify_Attribute_Ethernet_Interface_2_IPv6Address_Origin-2_accesslist       		Ethernet.Interface.2.IPv6Address.1.Origin             2         autotest
#Modify_Attribute_Ethernet_Interface_2_IPv6Address_Origin-1_accesslist       		Ethernet.Interface.2.IPv6Address.1.Origin             1         auto
#Modify_Attribute_Ethernet_Interface_2_IPv6Address_Origin-0_accesslist       		Ethernet.Interface.2.IPv6Address.1.Origin             0         test
#Modify_Attribute_Ethernet_Interface_2_IPv6Address_PortType-2_accesslist       		Ethernet.Interface.2.IPv6Address.1.PortType           2         autotest
#Modify_Attribute_Ethernet_Interface_2_IPv6Address_PortType-1_accesslist       		Ethernet.Interface.2.IPv6Address.1.PortType           1         auto
#Modify_Attribute_Ethernet_Interface_2_IPv6Address_PortType-0_accesslist       		Ethernet.Interface.2.IPv6Address.1.PortType           0         test
#Modify_Attribute_Ethernet_Interface_2_IPv6Address_PrefixLength-2_accesslist      	Ethernet.Interface.2.IPv6Address.1.PrefixLength       2         autotest
#Modify_Attribute_Ethernet_Interface_2_IPv6Address_PrefixLength-1_accesslist      	Ethernet.Interface.2.IPv6Address.1.PrefixLength       1         auto
#Modify_Attribute_Ethernet_Interface_2_IPv6Address_PrefixLength-0_accesslist      	Ethernet.Interface.2.IPv6Address.1.PrefixLength       0         test
Modify_Attribute_Ethernet_Interface_2_MaxBitRate-2_accesslist                       Ethernet.Interface.2.MaxBitRate                       2         autotest
Modify_Attribute_Ethernet_Interface_2_MaxBitRate-1_accesslist                       Ethernet.Interface.2.MaxBitRate                       1         auto
Modify_Attribute_Ethernet_Interface_2_MaxBitRate-0_accesslist                       Ethernet.Interface.2.MaxBitRate                       0         test
Modify_Attribute_Ethernet_Interface_2_UserLabe-2_accesslist                         Ethernet.Interface.2.UserLabel                        2         autotest
Modify_Attribute_Ethernet_Interface_2_UserLabe-1_accesslist                         Ethernet.Interface.2.UserLabel                        1         auto
Modify_Attribute_Ethernet_Interface_2_UserLabe-0_accesslist                         Ethernet.Interface.2.UserLabel                        0         test
##########Interface2 end

##########Interface3 start
Modify_Attribute_Ethernet_Interface_3_DuplexMode-2_accesslist                  		Ethernet.Interface.3.DuplexMode                       2			autotest
Modify_Attribute_Ethernet_Interface_3_DuplexMode-1_accesslist                  		Ethernet.Interface.3.DuplexMode                       1			auto
Modify_Attribute_Ethernet_Interface_3_DuplexMode-0_accesslist                  		Ethernet.Interface.3.DuplexMode                       0			test
Modify_Attribute_Ethernet_Interface_3_Enable-2_accesslist                      		Ethernet.Interface.3.Enable                           2			autotest
Modify_Attribute_Ethernet_Interface_3_Enable-1_accesslist                      		Ethernet.Interface.3.Enable                           1			auto
Modify_Attribute_Ethernet_Interface_3_Enable-0_accesslist                      		Ethernet.Interface.3.Enable                           0			test

## IPv4Address
Modify_Attribute_Ethernet_Interface_3_IPv4Address_AddressingType-2_accesslist       Ethernet.Interface.3.IPv4Address.1.AddressingType     2			autotest
Modify_Attribute_Ethernet_Interface_3_IPv4Address_AddressingType-1_accesslist       Ethernet.Interface.3.IPv4Address.1.AddressingType     1         auto
Modify_Attribute_Ethernet_Interface_3_IPv4Address_AddressingType-0_accesslist       Ethernet.Interface.3.IPv4Address.1.AddressingType     0         test
Modify_Attribute_Ethernet_Interface_3_IPv4Address_DefaultGateway-2_accesslist       Ethernet.Interface.3.IPv4Address.1.DefaultGateway     2         autotest
Modify_Attribute_Ethernet_Interface_3_IPv4Address_DefaultGateway-1_accesslist       Ethernet.Interface.3.IPv4Address.1.DefaultGateway     1         auto
Modify_Attribute_Ethernet_Interface_3_IPv4Address_DefaultGateway-0_accesslist       Ethernet.Interface.3.IPv4Address.1.DefaultGateway     0         test
Modify_Attribute_Ethernet_Interface_3_IPv4Address_IPAddress-2_accesslist       		Ethernet.Interface.3.IPv4Address.1.IPAddress          2         autotest
Modify_Attribute_Ethernet_Interface_3_IPv4Address_IPAddress-1_accesslist       		Ethernet.Interface.3.IPv4Address.1.IPAddress          1         auto
Modify_Attribute_Ethernet_Interface_3_IPv4Address_IPAddress-0_accesslist       		Ethernet.Interface.3.IPv4Address.1.IPAddress          0         test
#Modify_Attribute_Ethernet_Interface_3_IPv4Address_PortType-2_accesslist       		Ethernet.Interface.3.IPv4Address.1.PortType           2         autotest
#Modify_Attribute_Ethernet_Interface_3_IPv4Address_PortType-1_accesslist       		Ethernet.Interface.3.IPv4Address.1.PortType           1         auto
#Modify_Attribute_Ethernet_Interface_3_IPv4Address_PortType-0_accesslist       		Ethernet.Interface.3.IPv4Address.1.PortType           0         test
Modify_Attribute_Ethernet_Interface_3_IPv4Address_SubnetMask-2_accesslist     		Ethernet.Interface.3.IPv4Address.1.SubnetMask         2         autotest
Modify_Attribute_Ethernet_Interface_3_IPv4Address_SubnetMask-1_accesslist     		Ethernet.Interface.3.IPv4Address.1.SubnetMask         1         auto
Modify_Attribute_Ethernet_Interface_3_IPv4Address_SubnetMask-0_accesslist     		Ethernet.Interface.3.IPv4Address.1.SubnetMask         0         test
## IPv6Address
#Modify_Attribute_Ethernet_Interface_3_IPv6Address_DefaultGateway-2_accesslist       Ethernet.Interface.3.IPv6Address.1.DefaultGateway     2         autotest
#Modify_Attribute_Ethernet_Interface_3_IPv6Address_DefaultGateway-1_accesslist       Ethernet.Interface.3.IPv6Address.1.DefaultGateway     1         auto
#Modify_Attribute_Ethernet_Interface_3_IPv6Address_DefaultGateway-0_accesslist       Ethernet.Interface.3.IPv6Address.1.DefaultGateway     0         test
#Modify_Attribute_Ethernet_Interface_3_IPv6Address_IPAddress-2_accesslist       		Ethernet.Interface.3.IPv6Address.1.IPAddress          2         autotest
#Modify_Attribute_Ethernet_Interface_3_IPv6Address_IPAddress-1_accesslist       		Ethernet.Interface.3.IPv6Address.1.IPAddress          1         auto
#Modify_Attribute_Ethernet_Interface_3_IPv6Address_IPAddress-0_accesslist       		Ethernet.Interface.3.IPv6Address.1.IPAddress          0         test
#Modify_Attribute_Ethernet_Interface_3_IPv6Address_Origin-2_accesslist       		Ethernet.Interface.3.IPv6Address.1.Origin             2         autotest
#Modify_Attribute_Ethernet_Interface_3_IPv6Address_Origin-1_accesslist       		Ethernet.Interface.3.IPv6Address.1.Origin             1         auto
#Modify_Attribute_Ethernet_Interface_3_IPv6Address_Origin-0_accesslist       		Ethernet.Interface.3.IPv6Address.1.Origin             0         test
##Modify_Attribute_Ethernet_Interface_3_IPv6Address_PortType-2_accesslist       		Ethernet.Interface.3.IPv6Address.1.PortType           2         autotest
##Modify_Attribute_Ethernet_Interface_3_IPv6Address_PortType-1_accesslist       		Ethernet.Interface.3.IPv6Address.1.PortType           1         auto
##Modify_Attribute_Ethernet_Interface_3_IPv6Address_PortType-0_accesslist       		Ethernet.Interface.3.IPv6Address.1.PortType           0         test
#Modify_Attribute_Ethernet_Interface_3_IPv6Address_PrefixLength-2_accesslist      	Ethernet.Interface.3.IPv6Address.1.PrefixLength       2         autotest
#Modify_Attribute_Ethernet_Interface_3_IPv6Address_PrefixLength-1_accesslist      	Ethernet.Interface.3.IPv6Address.1.PrefixLength       1         auto
#Modify_Attribute_Ethernet_Interface_3_IPv6Address_PrefixLength-0_accesslist      	Ethernet.Interface.3.IPv6Address.1.PrefixLength       0         test
Modify_Attribute_Ethernet_Interface_3_MaxBitRate-2_accesslist                       Ethernet.Interface.3.MaxBitRate                       2         autotest
Modify_Attribute_Ethernet_Interface_3_MaxBitRate-1_accesslist                       Ethernet.Interface.3.MaxBitRate                       1         auto
Modify_Attribute_Ethernet_Interface_3_MaxBitRate-0_accesslist                       Ethernet.Interface.3.MaxBitRate                       0         test
Modify_Attribute_Ethernet_Interface_3_UserLabe-2_accesslist                         Ethernet.Interface.3.UserLabel                        2         autotest
Modify_Attribute_Ethernet_Interface_3_UserLabe-1_accesslist                         Ethernet.Interface.3.UserLabel                        1         auto
Modify_Attribute_Ethernet_Interface_3_UserLabe-0_accesslist                         Ethernet.Interface.3.UserLabel                        0         test
##########Interface3 end

##########Interface4 start
Modify_Attribute_Ethernet_Interface_4_DuplexMode-2_accesslist                  		Ethernet.Interface.4.DuplexMode                       2			autotest
Modify_Attribute_Ethernet_Interface_4_DuplexMode-1_accesslist                  		Ethernet.Interface.4.DuplexMode                       1			auto
Modify_Attribute_Ethernet_Interface_4_DuplexMode-0_accesslist                  		Ethernet.Interface.4.DuplexMode                       0			test
Modify_Attribute_Ethernet_Interface_4_Enable-2_accesslist                      		Ethernet.Interface.4.Enable                           2			autotest
Modify_Attribute_Ethernet_Interface_4_Enable-1_accesslist                      		Ethernet.Interface.4.Enable                           1			auto
Modify_Attribute_Ethernet_Interface_4_Enable-0_accesslist                      		Ethernet.Interface.4.Enable                           0			test

## IPv4Address
Modify_Attribute_Ethernet_Interface_4_IPv4Address_AddressingType-2_accesslist       Ethernet.Interface.4.IPv4Address.1.AddressingType     2			autotest
Modify_Attribute_Ethernet_Interface_4_IPv4Address_AddressingType-1_accesslist       Ethernet.Interface.4.IPv4Address.1.AddressingType     1         auto
Modify_Attribute_Ethernet_Interface_4_IPv4Address_AddressingType-0_accesslist       Ethernet.Interface.4.IPv4Address.1.AddressingType     0         test
Modify_Attribute_Ethernet_Interface_4_IPv4Address_DefaultGateway-2_accesslist       Ethernet.Interface.4.IPv4Address.1.DefaultGateway     2         autotest
Modify_Attribute_Ethernet_Interface_4_IPv4Address_DefaultGateway-1_accesslist       Ethernet.Interface.4.IPv4Address.1.DefaultGateway     1         auto
Modify_Attribute_Ethernet_Interface_4_IPv4Address_DefaultGateway-0_accesslist       Ethernet.Interface.4.IPv4Address.1.DefaultGateway     0         test
Modify_Attribute_Ethernet_Interface_4_IPv4Address_IPAddress-2_accesslist       		Ethernet.Interface.4.IPv4Address.1.IPAddress          2         autotest
Modify_Attribute_Ethernet_Interface_4_IPv4Address_IPAddress-1_accesslist       		Ethernet.Interface.4.IPv4Address.1.IPAddress          1         auto
Modify_Attribute_Ethernet_Interface_4_IPv4Address_IPAddress-0_accesslist       		Ethernet.Interface.4.IPv4Address.1.IPAddress          0         test
#Modify_Attribute_Ethernet_Interface_4_IPv4Address_PortType-2_accesslist       		Ethernet.Interface.4.IPv4Address.1.PortType           2         autotest
#Modify_Attribute_Ethernet_Interface_4_IPv4Address_PortType-1_accesslist       		Ethernet.Interface.4.IPv4Address.1.PortType           1         auto
#Modify_Attribute_Ethernet_Interface_4_IPv4Address_PortType-0_accesslist       		Ethernet.Interface.4.IPv4Address.1.PortType           0         test
Modify_Attribute_Ethernet_Interface_4_IPv4Address_SubnetMask-2_accesslist     		Ethernet.Interface.4.IPv4Address.1.SubnetMask         2         autotest
Modify_Attribute_Ethernet_Interface_4_IPv4Address_SubnetMask-1_accesslist     		Ethernet.Interface.4.IPv4Address.1.SubnetMask         1         auto
Modify_Attribute_Ethernet_Interface_4_IPv4Address_SubnetMask-0_accesslist     		Ethernet.Interface.4.IPv4Address.1.SubnetMask         0         test
## IPv6Address
#Modify_Attribute_Ethernet_Interface_4_IPv6Address_DefaultGateway-2_accesslist       Ethernet.Interface.4.IPv6Address.1.DefaultGateway     2         autotest
#Modify_Attribute_Ethernet_Interface_4_IPv6Address_DefaultGateway-1_accesslist       Ethernet.Interface.4.IPv6Address.1.DefaultGateway     1         auto
#Modify_Attribute_Ethernet_Interface_4_IPv6Address_DefaultGateway-0_accesslist       Ethernet.Interface.4.IPv6Address.1.DefaultGateway     0         test
#Modify_Attribute_Ethernet_Interface_4_IPv6Address_IPAddress-2_accesslist       		Ethernet.Interface.4.IPv6Address.1.IPAddress          2         autotest
#Modify_Attribute_Ethernet_Interface_4_IPv6Address_IPAddress-1_accesslist       		Ethernet.Interface.4.IPv6Address.1.IPAddress          1         auto
#Modify_Attribute_Ethernet_Interface_4_IPv6Address_IPAddress-0_accesslist       		Ethernet.Interface.4.IPv6Address.1.IPAddress          0         test
#Modify_Attribute_Ethernet_Interface_4_IPv6Address_Origin-2_accesslist       		Ethernet.Interface.4.IPv6Address.1.Origin             2         autotest
#Modify_Attribute_Ethernet_Interface_4_IPv6Address_Origin-1_accesslist       		Ethernet.Interface.4.IPv6Address.1.Origin             1         auto
#Modify_Attribute_Ethernet_Interface_4_IPv6Address_Origin-0_accesslist       		Ethernet.Interface.4.IPv6Address.1.Origin             0         test
#Modify_Attribute_Ethernet_Interface_4_IPv6Address_PortType-2_accesslist       		Ethernet.Interface.4.IPv6Address.1.PortType           2         autotest
#Modify_Attribute_Ethernet_Interface_4_IPv6Address_PortType-1_accesslist       		Ethernet.Interface.4.IPv6Address.1.PortType           1         auto
#Modify_Attribute_Ethernet_Interface_4_IPv6Address_PortType-0_accesslist       		Ethernet.Interface.4.IPv6Address.1.PortType           0         test
#Modify_Attribute_Ethernet_Interface_4_IPv6Address_PrefixLength-2_accesslist      	Ethernet.Interface.4.IPv6Address.1.PrefixLength       2         autotest
#Modify_Attribute_Ethernet_Interface_4_IPv6Address_PrefixLength-1_accesslist      	Ethernet.Interface.4.IPv6Address.1.PrefixLength       1         auto
#Modify_Attribute_Ethernet_Interface_4_IPv6Address_PrefixLength-0_accesslist      	Ethernet.Interface.4.IPv6Address.1.PrefixLength       0         test
Modify_Attribute_Ethernet_Interface_4_MaxBitRate-2_accesslist                       Ethernet.Interface.4.MaxBitRate                       2         autotest
Modify_Attribute_Ethernet_Interface_4_MaxBitRate-1_accesslist                       Ethernet.Interface.4.MaxBitRate                       1         auto
Modify_Attribute_Ethernet_Interface_4_MaxBitRate-0_accesslist                       Ethernet.Interface.4.MaxBitRate                       0         test
Modify_Attribute_Ethernet_Interface_4_UserLabe-2_accesslist                         Ethernet.Interface.4.UserLabel                        2         autotest
Modify_Attribute_Ethernet_Interface_4_UserLabe-1_accesslist                         Ethernet.Interface.4.UserLabel                        1         auto
Modify_Attribute_Ethernet_Interface_4_UserLabe-0_accesslist                         Ethernet.Interface.4.UserLabel                        0         test
##########Interface4 end

##########Interface5 start
Modify_Attribute_Ethernet_Interface_100_DuplexMode-2_accesslist                  		Ethernet.Interface.100.DuplexMode                       2			autotest
Modify_Attribute_Ethernet_Interface_100_DuplexMode-1_accesslist                  		Ethernet.Interface.100.DuplexMode                       1			auto
Modify_Attribute_Ethernet_Interface_100_DuplexMode-0_accesslist                  		Ethernet.Interface.100.DuplexMode                       0			test
Modify_Attribute_Ethernet_Interface_100_Enable-2_accesslist                      		Ethernet.Interface.100.Enable                           2			autotest
Modify_Attribute_Ethernet_Interface_100_Enable-1_accesslist                      		Ethernet.Interface.100.Enable                           1			auto
Modify_Attribute_Ethernet_Interface_100_Enable-0_accesslist                      		Ethernet.Interface.100.Enable                           0			test

## IPv4Address
Modify_Attribute_Ethernet_Interface_100_IPv4Address_AddressingType-2_accesslist       Ethernet.Interface.100.IPv4Address.1.AddressingType     2			autotest
Modify_Attribute_Ethernet_Interface_100_IPv4Address_AddressingType-1_accesslist       Ethernet.Interface.100.IPv4Address.1.AddressingType     1         auto
Modify_Attribute_Ethernet_Interface_100_IPv4Address_AddressingType-0_accesslist       Ethernet.Interface.100.IPv4Address.1.AddressingType     0         test
Modify_Attribute_Ethernet_Interface_100_IPv4Address_DefaultGateway-2_accesslist       Ethernet.Interface.100.IPv4Address.1.DefaultGateway     2         autotest
Modify_Attribute_Ethernet_Interface_100_IPv4Address_DefaultGateway-1_accesslist       Ethernet.Interface.100.IPv4Address.1.DefaultGateway     1         auto
Modify_Attribute_Ethernet_Interface_100_IPv4Address_DefaultGateway-0_accesslist       Ethernet.Interface.100.IPv4Address.1.DefaultGateway     0         test
Modify_Attribute_Ethernet_Interface_100_IPv4Address_IPAddress-2_accesslist       		Ethernet.Interface.100.IPv4Address.1.IPAddress          2         autotest
Modify_Attribute_Ethernet_Interface_100_IPv4Address_IPAddress-1_accesslist       		Ethernet.Interface.100.IPv4Address.1.IPAddress          1         auto
Modify_Attribute_Ethernet_Interface_100_IPv4Address_IPAddress-0_accesslist       		Ethernet.Interface.100.IPv4Address.1.IPAddress          0         test
#Modify_Attribute_Ethernet_Interface_100_IPv4Address_PortType-2_accesslist       		Ethernet.Interface.100.IPv4Address.1.PortType           2         autotest
#Modify_Attribute_Ethernet_Interface_100_IPv4Address_PortType-1_accesslist       		Ethernet.Interface.100.IPv4Address.1.PortType           1         auto
#Modify_Attribute_Ethernet_Interface_100_IPv4Address_PortType-0_accesslist       		Ethernet.Interface.100.IPv4Address.1.PortType           0         test
Modify_Attribute_Ethernet_Interface_100_IPv4Address_SubnetMask-2_accesslist     		Ethernet.Interface.100.IPv4Address.1.SubnetMask         2         autotest
Modify_Attribute_Ethernet_Interface_100_IPv4Address_SubnetMask-1_accesslist     		Ethernet.Interface.100.IPv4Address.1.SubnetMask         1         auto
Modify_Attribute_Ethernet_Interface_100_IPv4Address_SubnetMask-0_accesslist     		Ethernet.Interface.100.IPv4Address.1.SubnetMask         0         test
## IPv6Address
Modify_Attribute_Ethernet_Interface_100_IPv6Address_DefaultGateway-2_accesslist       Ethernet.Interface.100.IPv6Address.1.DefaultGateway     2         autotest
Modify_Attribute_Ethernet_Interface_100_IPv6Address_DefaultGateway-1_accesslist       Ethernet.Interface.100.IPv6Address.1.DefaultGateway     1         auto
Modify_Attribute_Ethernet_Interface_100_IPv6Address_DefaultGateway-0_accesslist       Ethernet.Interface.100.IPv6Address.1.DefaultGateway     0         test
Modify_Attribute_Ethernet_Interface_100_IPv6Address_IPAddress-2_accesslist       		Ethernet.Interface.100.IPv6Address.1.IPAddress          2         autotest
Modify_Attribute_Ethernet_Interface_100_IPv6Address_IPAddress-1_accesslist       		Ethernet.Interface.100.IPv6Address.1.IPAddress          1         auto
Modify_Attribute_Ethernet_Interface_100_IPv6Address_IPAddress-0_accesslist       		Ethernet.Interface.100.IPv6Address.1.IPAddress          0         test
Modify_Attribute_Ethernet_Interface_100_IPv6Address_Origin-2_accesslist       		Ethernet.Interface.100.IPv6Address.1.Origin             2         autotest
Modify_Attribute_Ethernet_Interface_100_IPv6Address_Origin-1_accesslist       		Ethernet.Interface.100.IPv6Address.1.Origin             1         auto
Modify_Attribute_Ethernet_Interface_100_IPv6Address_Origin-0_accesslist       		Ethernet.Interface.100.IPv6Address.1.Origin             0         test
#Modify_Attribute_Ethernet_Interface_100_IPv6Address_PortType-2_accesslist       		Ethernet.Interface.100.IPv6Address.1.PortType           2         autotest
#Modify_Attribute_Ethernet_Interface_100_IPv6Address_PortType-1_accesslist       		Ethernet.Interface.100.IPv6Address.1.PortType           1         auto
#Modify_Attribute_Ethernet_Interface_100_IPv6Address_PortType-0_accesslist       		Ethernet.Interface.100.IPv6Address.1.PortType           0         test
Modify_Attribute_Ethernet_Interface_100_IPv6Address_PrefixLength-2_accesslist      	Ethernet.Interface.100.IPv6Address.1.PrefixLength       2         autotest
Modify_Attribute_Ethernet_Interface_100_IPv6Address_PrefixLength-1_accesslist      	Ethernet.Interface.100.IPv6Address.1.PrefixLength       1         auto
Modify_Attribute_Ethernet_Interface_100_IPv6Address_PrefixLength-0_accesslist      	Ethernet.Interface.100.IPv6Address.1.PrefixLength       0         test
Modify_Attribute_Ethernet_Interface_100_MaxBitRate-2_accesslist                       Ethernet.Interface.100.MaxBitRate                       2         autotest
Modify_Attribute_Ethernet_Interface_100_MaxBitRate-1_accesslist                       Ethernet.Interface.100.MaxBitRate                       1         auto
Modify_Attribute_Ethernet_Interface_100_MaxBitRate-0_accesslist                       Ethernet.Interface.100.MaxBitRate                       0         test
Modify_Attribute_Ethernet_Interface_100_UserLabe-2_accesslist                         Ethernet.Interface.100.UserLabel                        2         autotest
Modify_Attribute_Ethernet_Interface_100_UserLabe-1_accesslist                         Ethernet.Interface.100.UserLabel                        1         auto
Modify_Attribute_Ethernet_Interface_100_UserLabe-0_accesslist                         Ethernet.Interface.100.UserLabel                        0         test





## IpRoute
#Modify_Attribute_Ethernet_IpRoute1                                     Ethernet.IpRoute.1.
Modify_Attribute_Ethernet_IpRoute_1_DstIpNetwork_0                       Ethernet.IpRoute.1.DstIpNetwork			0
Modify_Attribute_Ethernet_IpRoute_1_DstIpNetwork_1                       Ethernet.IpRoute.1.DstIpNetwork			1
Modify_Attribute_Ethernet_IpRoute_1_DstIpNetwork_2                       Ethernet.IpRoute.1.DstIpNetwork			2
Modify_Attribute_Ethernet_IpRoute_1_GatewayIpAddress_0                   Ethernet.IpRoute.1.GatewayIpAddress		0
Modify_Attribute_Ethernet_IpRoute_1_GatewayIpAddress_1                   Ethernet.IpRoute.1.GatewayIpAddress		1
Modify_Attribute_Ethernet_IpRoute_1_GatewayIpAddress_2                   Ethernet.IpRoute.1.GatewayIpAddress		2
Modify_Attribute_Ethernet_IpRoute_1_InterfaceName_0                      Ethernet.IpRoute.1.InterfaceName			0
Modify_Attribute_Ethernet_IpRoute_1_InterfaceName_1                      Ethernet.IpRoute.1.InterfaceName			1
Modify_Attribute_Ethernet_IpRoute_1_InterfaceName_2                      Ethernet.IpRoute.1.InterfaceName			2
Modify_Attribute_Ethernet_IpRoute_1_IpVer_0                              Ethernet.IpRoute.1.IpVer					0
Modify_Attribute_Ethernet_IpRoute_1_IpVer_1                              Ethernet.IpRoute.1.IpVer					1
Modify_Attribute_Ethernet_IpRoute_1_IpVer_2                              Ethernet.IpRoute.1.IpVer					2
Modify_Attribute_Ethernet_IpRoute_1_PrefixLength_0                       Ethernet.IpRoute.1.PrefixLength			0
Modify_Attribute_Ethernet_IpRoute_1_PrefixLength_1                       Ethernet.IpRoute.1.PrefixLength			1
Modify_Attribute_Ethernet_IpRoute_1_PrefixLength_2                       Ethernet.IpRoute.1.PrefixLength			2
#
#Modify_Attribute_Ethernet_IpRoute2                                     Ethernet.IpRoute.2.
Modify_Attribute_Ethernet_IpRoute_2_DstIpNetwork_0                       Ethernet.IpRoute.2.DstIpNetwork			 0
Modify_Attribute_Ethernet_IpRoute_2_DstIpNetwork_1                       Ethernet.IpRoute.2.DstIpNetwork             1
Modify_Attribute_Ethernet_IpRoute_2_DstIpNetwork_2                       Ethernet.IpRoute.2.DstIpNetwork             2
Modify_Attribute_Ethernet_IpRoute_2_GatewayIpAddress_0                   Ethernet.IpRoute.2.GatewayIpAddress         0
Modify_Attribute_Ethernet_IpRoute_2_GatewayIpAddress_1                   Ethernet.IpRoute.2.GatewayIpAddress         1
Modify_Attribute_Ethernet_IpRoute_2_GatewayIpAddress_2                   Ethernet.IpRoute.2.GatewayIpAddress         2
Modify_Attribute_Ethernet_IpRoute_2_InterfaceName_0                      Ethernet.IpRoute.2.InterfaceName            0
Modify_Attribute_Ethernet_IpRoute_2_InterfaceName_1                      Ethernet.IpRoute.2.InterfaceName            1
Modify_Attribute_Ethernet_IpRoute_2_InterfaceName_2                      Ethernet.IpRoute.2.InterfaceName            2
Modify_Attribute_Ethernet_IpRoute_2_IpVer_0                              Ethernet.IpRoute.2.IpVer                    0
Modify_Attribute_Ethernet_IpRoute_2_IpVer_1                              Ethernet.IpRoute.2.IpVer                    1
Modify_Attribute_Ethernet_IpRoute_2_IpVer_2                              Ethernet.IpRoute.2.IpVer                    2
Modify_Attribute_Ethernet_IpRoute_2_PrefixLength_0                       Ethernet.IpRoute.2.PrefixLength             0
Modify_Attribute_Ethernet_IpRoute_2_PrefixLength_1                       Ethernet.IpRoute.2.PrefixLength             1
Modify_Attribute_Ethernet_IpRoute_2_PrefixLength_2                       Ethernet.IpRoute.2.PrefixLength             2
#
#Modify_Attribute_Ethernet_IpRoute3                                     Ethernet.IpRoute.3.
Modify_Attribute_Ethernet_IpRoute_3_DstIpNetwork_0                       Ethernet.IpRoute.3.DstIpNetwork             0
Modify_Attribute_Ethernet_IpRoute_3_DstIpNetwork_1                       Ethernet.IpRoute.3.DstIpNetwork             1
Modify_Attribute_Ethernet_IpRoute_3_DstIpNetwork_2                       Ethernet.IpRoute.3.DstIpNetwork             2
Modify_Attribute_Ethernet_IpRoute_3_GatewayIpAddress_0                   Ethernet.IpRoute.3.GatewayIpAddress         0
Modify_Attribute_Ethernet_IpRoute_3_GatewayIpAddress_1                   Ethernet.IpRoute.3.GatewayIpAddress         1
Modify_Attribute_Ethernet_IpRoute_3_GatewayIpAddress_2                   Ethernet.IpRoute.3.GatewayIpAddress         2
Modify_Attribute_Ethernet_IpRoute_3_InterfaceName_0                      Ethernet.IpRoute.3.InterfaceName            0
Modify_Attribute_Ethernet_IpRoute_3_InterfaceName_1                      Ethernet.IpRoute.3.InterfaceName            1
Modify_Attribute_Ethernet_IpRoute_3_InterfaceName_2                      Ethernet.IpRoute.3.InterfaceName            2
Modify_Attribute_Ethernet_IpRoute_3_IpVer_0                              Ethernet.IpRoute.3.IpVer                    0
Modify_Attribute_Ethernet_IpRoute_3_IpVer_1                              Ethernet.IpRoute.3.IpVer                    1
Modify_Attribute_Ethernet_IpRoute_3_IpVer_2                              Ethernet.IpRoute.3.IpVer                    2
Modify_Attribute_Ethernet_IpRoute_3_PrefixLength_0                       Ethernet.IpRoute.3.PrefixLength             0
Modify_Attribute_Ethernet_IpRoute_3_PrefixLength_1                       Ethernet.IpRoute.3.PrefixLength             1
Modify_Attribute_Ethernet_IpRoute_3_PrefixLength_2                       Ethernet.IpRoute.3.PrefixLength             2
#
#Modify_Attribute_Ethernet_IpRoute4                                     Ethernet.IpRoute.4.
Modify_Attribute_Ethernet_IpRoute_4_DstIpNetwork_0                       Ethernet.IpRoute.4.DstIpNetwork             0
Modify_Attribute_Ethernet_IpRoute_4_DstIpNetwork_1                       Ethernet.IpRoute.4.DstIpNetwork             1
Modify_Attribute_Ethernet_IpRoute_4_DstIpNetwork_2                       Ethernet.IpRoute.4.DstIpNetwork             2
Modify_Attribute_Ethernet_IpRoute_4_GatewayIpAddress_0                   Ethernet.IpRoute.4.GatewayIpAddress         0
Modify_Attribute_Ethernet_IpRoute_4_GatewayIpAddress_1                   Ethernet.IpRoute.4.GatewayIpAddress         1
Modify_Attribute_Ethernet_IpRoute_4_GatewayIpAddress_2                   Ethernet.IpRoute.4.GatewayIpAddress         2
Modify_Attribute_Ethernet_IpRoute_4_InterfaceName_0                      Ethernet.IpRoute.4.InterfaceName            0
Modify_Attribute_Ethernet_IpRoute_4_InterfaceName_1                      Ethernet.IpRoute.4.InterfaceName            1
Modify_Attribute_Ethernet_IpRoute_4_InterfaceName_2                      Ethernet.IpRoute.4.InterfaceName            2
Modify_Attribute_Ethernet_IpRoute_4_IpVer_0                              Ethernet.IpRoute.4.IpVer                    0
Modify_Attribute_Ethernet_IpRoute_4_IpVer_1                              Ethernet.IpRoute.4.IpVer                    1
Modify_Attribute_Ethernet_IpRoute_4_IpVer_2                              Ethernet.IpRoute.4.IpVer                    2
Modify_Attribute_Ethernet_IpRoute_4_PrefixLength_0                       Ethernet.IpRoute.4.PrefixLength             0
Modify_Attribute_Ethernet_IpRoute_4_PrefixLength_1                       Ethernet.IpRoute.4.PrefixLength             1
Modify_Attribute_Ethernet_IpRoute_4_PrefixLength_2                       Ethernet.IpRoute.4.PrefixLength             2
#
#Modify_Attribute_Ethernet_IpRoute5                                     Ethernet.IpRoute.5.
Modify_Attribute_Ethernet_IpRoute_100_DstIpNetwork_0                       Ethernet.IpRoute.100.DstIpNetwork             0
Modify_Attribute_Ethernet_IpRoute_100_DstIpNetwork_1                       Ethernet.IpRoute.100.DstIpNetwork             1
Modify_Attribute_Ethernet_IpRoute_100_DstIpNetwork_2                       Ethernet.IpRoute.100.DstIpNetwork             2
Modify_Attribute_Ethernet_IpRoute_100_GatewayIpAddress_0                   Ethernet.IpRoute.100.GatewayIpAddress         0
Modify_Attribute_Ethernet_IpRoute_100_GatewayIpAddress_1                   Ethernet.IpRoute.100.GatewayIpAddress         1
Modify_Attribute_Ethernet_IpRoute_100_GatewayIpAddress_2                   Ethernet.IpRoute.100.GatewayIpAddress         2
Modify_Attribute_Ethernet_IpRoute_100_InterfaceName_0                      Ethernet.IpRoute.100.InterfaceName            0
Modify_Attribute_Ethernet_IpRoute_100_InterfaceName_1                      Ethernet.IpRoute.100.InterfaceName            1
Modify_Attribute_Ethernet_IpRoute_100_InterfaceName_2                      Ethernet.IpRoute.100.InterfaceName            2
Modify_Attribute_Ethernet_IpRoute_100_IpVer_0                              Ethernet.IpRoute.100.IpVer                    0
Modify_Attribute_Ethernet_IpRoute_100_IpVer_1                              Ethernet.IpRoute.100.IpVer                    1
Modify_Attribute_Ethernet_IpRoute_100_IpVer_2                              Ethernet.IpRoute.100.IpVer                    2
Modify_Attribute_Ethernet_IpRoute_100_PrefixLength_0                       Ethernet.IpRoute.100.PrefixLength             0
Modify_Attribute_Ethernet_IpRoute_100_PrefixLength_1                       Ethernet.IpRoute.100.PrefixLength             1
Modify_Attribute_Ethernet_IpRoute_100_PrefixLength_2                       Ethernet.IpRoute.100.PrefixLength             2

#accesslist cases

#Modify_Attribute_Ethernet_IpRoute1                                     Ethernet.IpRoute.1.
Modify_Attribute_Ethernet_IpRoute_1_DstIpNetwork_0_accesslist                   	Ethernet.IpRoute.1.DstIpNetwork				0		test
Modify_Attribute_Ethernet_IpRoute_1_DstIpNetwork_1_accesslist                   	Ethernet.IpRoute.1.DstIpNetwork				1		auto
Modify_Attribute_Ethernet_IpRoute_1_DstIpNetwork_2_accesslist                   	Ethernet.IpRoute.1.DstIpNetwork				2		autotest
Modify_Attribute_Ethernet_IpRoute_1_GatewayIpAddress_0_accesslist                   Ethernet.IpRoute.1.GatewayIpAddress			0       test
Modify_Attribute_Ethernet_IpRoute_1_GatewayIpAddress_1_accesslist                   Ethernet.IpRoute.1.GatewayIpAddress			1       auto
Modify_Attribute_Ethernet_IpRoute_1_GatewayIpAddress_2_accesslist                   Ethernet.IpRoute.1.GatewayIpAddress			2       autotest
Modify_Attribute_Ethernet_IpRoute_1_InterfaceName_0_accesslist                   	Ethernet.IpRoute.1.InterfaceName			0       test
Modify_Attribute_Ethernet_IpRoute_1_InterfaceName_1_accesslist                   	Ethernet.IpRoute.1.InterfaceName			1       auto
Modify_Attribute_Ethernet_IpRoute_1_InterfaceName_2_accesslist                   	Ethernet.IpRoute.1.InterfaceName			2       autotest
Modify_Attribute_Ethernet_IpRoute_1_IpVer_0_accesslist                  			Ethernet.IpRoute.1.IpVer					0       test
Modify_Attribute_Ethernet_IpRoute_1_IpVer_1_accesslist                  			Ethernet.IpRoute.1.IpVer					1       auto
Modify_Attribute_Ethernet_IpRoute_1_IpVer_2_accesslist                  			Ethernet.IpRoute.1.IpVer					2       autotest
Modify_Attribute_Ethernet_IpRoute_1_PrefixLength_0_accesslist                  		Ethernet.IpRoute.1.PrefixLength				0       test
Modify_Attribute_Ethernet_IpRoute_1_PrefixLength_1_accesslist                  		Ethernet.IpRoute.1.PrefixLength				1       auto
Modify_Attribute_Ethernet_IpRoute_1_PrefixLength_2_accesslist                  		Ethernet.IpRoute.1.PrefixLength				2       autotest
#
#Modify_Attribute_Ethernet_IpRoute2                                     Ethernet.IpRoute.2.
Modify_Attribute_Ethernet_IpRoute_2_DstIpNetwork_0_accesslist                   	Ethernet.IpRoute.2.DstIpNetwork			 	0       test
Modify_Attribute_Ethernet_IpRoute_2_DstIpNetwork_1_accesslist                   	Ethernet.IpRoute.2.DstIpNetwork             1       auto
Modify_Attribute_Ethernet_IpRoute_2_DstIpNetwork_2_accesslist                   	Ethernet.IpRoute.2.DstIpNetwork             2       autotest
Modify_Attribute_Ethernet_IpRoute_2_GatewayIpAddress_0_accesslist                   Ethernet.IpRoute.2.GatewayIpAddress         0       test
Modify_Attribute_Ethernet_IpRoute_2_GatewayIpAddress_1_accesslist                   Ethernet.IpRoute.2.GatewayIpAddress         1       auto
Modify_Attribute_Ethernet_IpRoute_2_GatewayIpAddress_2_accesslist                   Ethernet.IpRoute.2.GatewayIpAddress         2       autotest
Modify_Attribute_Ethernet_IpRoute_2_InterfaceName_0_accesslist                  	Ethernet.IpRoute.2.InterfaceName            0       test
Modify_Attribute_Ethernet_IpRoute_2_InterfaceName_1_accesslist                  	Ethernet.IpRoute.2.InterfaceName            1       auto
Modify_Attribute_Ethernet_IpRoute_2_InterfaceName_2_accesslist                  	Ethernet.IpRoute.2.InterfaceName            2       autotest
Modify_Attribute_Ethernet_IpRoute_2_IpVer_0_accesslist                   			Ethernet.IpRoute.2.IpVer                    0       test
Modify_Attribute_Ethernet_IpRoute_2_IpVer_1_accesslist                   			Ethernet.IpRoute.2.IpVer                    1       auto
Modify_Attribute_Ethernet_IpRoute_2_IpVer_2_accesslist                   			Ethernet.IpRoute.2.IpVer                    2       autotest
Modify_Attribute_Ethernet_IpRoute_2_PrefixLength_0_accesslist                   	Ethernet.IpRoute.2.PrefixLength             0       test
Modify_Attribute_Ethernet_IpRoute_2_PrefixLength_1_accesslist                   	Ethernet.IpRoute.2.PrefixLength             1       auto
Modify_Attribute_Ethernet_IpRoute_2_PrefixLength_2_accesslist                   	Ethernet.IpRoute.2.PrefixLength             2       autotest
#
#Modify_Attribute_Ethernet_IpRoute3                                     Ethernet.IpRoute.3.
Modify_Attribute_Ethernet_IpRoute_3_DstIpNetwork_0_accesslist                   	Ethernet.IpRoute.3.DstIpNetwork             0       test
Modify_Attribute_Ethernet_IpRoute_3_DstIpNetwork_1_accesslist                   	Ethernet.IpRoute.3.DstIpNetwork             1       auto
Modify_Attribute_Ethernet_IpRoute_3_DstIpNetwork_2_accesslist                   	Ethernet.IpRoute.3.DstIpNetwork             2       autotest
Modify_Attribute_Ethernet_IpRoute_3_GatewayIpAddress_0_accesslist                   Ethernet.IpRoute.3.GatewayIpAddress         0       test
Modify_Attribute_Ethernet_IpRoute_3_GatewayIpAddress_1_accesslist                   Ethernet.IpRoute.3.GatewayIpAddress         1       auto
Modify_Attribute_Ethernet_IpRoute_3_GatewayIpAddress_2_accesslist                   Ethernet.IpRoute.3.GatewayIpAddress         2       autotest
Modify_Attribute_Ethernet_IpRoute_3_InterfaceName_0_accesslist                  	Ethernet.IpRoute.3.InterfaceName            0       test
Modify_Attribute_Ethernet_IpRoute_3_InterfaceName_1_accesslist                  	Ethernet.IpRoute.3.InterfaceName            1       auto
Modify_Attribute_Ethernet_IpRoute_3_InterfaceName_2_accesslist                  	Ethernet.IpRoute.3.InterfaceName            2       autotest
Modify_Attribute_Ethernet_IpRoute_3_IpVer_0_accesslist                   			Ethernet.IpRoute.3.IpVer                    0       test
Modify_Attribute_Ethernet_IpRoute_3_IpVer_1_accesslist                   			Ethernet.IpRoute.3.IpVer                    1       auto
Modify_Attribute_Ethernet_IpRoute_3_IpVer_2_accesslist                   			Ethernet.IpRoute.3.IpVer                    2       autotest
Modify_Attribute_Ethernet_IpRoute_3_PrefixLength_0_accesslist                   	Ethernet.IpRoute.3.PrefixLength             0       test
Modify_Attribute_Ethernet_IpRoute_3_PrefixLength_1_accesslist                   	Ethernet.IpRoute.3.PrefixLength             1       auto
Modify_Attribute_Ethernet_IpRoute_3_PrefixLength_2_accesslist                   	Ethernet.IpRoute.3.PrefixLength             2       autotest
#
#Modify_Attribute_Ethernet_IpRoute4                                     Ethernet.IpRoute.4.
Modify_Attribute_Ethernet_IpRoute_4_DstIpNetwork_0_accesslist                   	Ethernet.IpRoute.4.DstIpNetwork             0       test
Modify_Attribute_Ethernet_IpRoute_4_DstIpNetwork_1_accesslist                   	Ethernet.IpRoute.4.DstIpNetwork             1       auto
Modify_Attribute_Ethernet_IpRoute_4_DstIpNetwork_2_accesslist                   	Ethernet.IpRoute.4.DstIpNetwork             2       autotest
Modify_Attribute_Ethernet_IpRoute_4_GatewayIpAddress_0_accesslist                   Ethernet.IpRoute.4.GatewayIpAddress         0       test
Modify_Attribute_Ethernet_IpRoute_4_GatewayIpAddress_1_accesslist                   Ethernet.IpRoute.4.GatewayIpAddress         1       auto
Modify_Attribute_Ethernet_IpRoute_4_GatewayIpAddress_2_accesslist                   Ethernet.IpRoute.4.GatewayIpAddress         2       autotest
Modify_Attribute_Ethernet_IpRoute_4_InterfaceName_0_accesslist                  	Ethernet.IpRoute.4.InterfaceName            0       test
Modify_Attribute_Ethernet_IpRoute_4_InterfaceName_1_accesslist                  	Ethernet.IpRoute.4.InterfaceName            1       auto
Modify_Attribute_Ethernet_IpRoute_4_InterfaceName_2_accesslist                  	Ethernet.IpRoute.4.InterfaceName            2       autotest
Modify_Attribute_Ethernet_IpRoute_4_IpVer_0_accesslist                   			Ethernet.IpRoute.4.IpVer                    0       test
Modify_Attribute_Ethernet_IpRoute_4_IpVer_1_accesslist                   			Ethernet.IpRoute.4.IpVer                    1       auto
Modify_Attribute_Ethernet_IpRoute_4_IpVer_2_accesslist                   			Ethernet.IpRoute.4.IpVer                    2       autotest
Modify_Attribute_Ethernet_IpRoute_4_PrefixLength_0_accesslist                   	Ethernet.IpRoute.4.PrefixLength             0       test
Modify_Attribute_Ethernet_IpRoute_4_PrefixLength_1_accesslist                   	Ethernet.IpRoute.4.PrefixLength             1       auto
Modify_Attribute_Ethernet_IpRoute_4_PrefixLength_2_accesslist                   	Ethernet.IpRoute.4.PrefixLength             2       autotest
#
#Modify_Attribute_Ethernet_IpRoute5                                     Ethernet.IpRoute.5.
Modify_Attribute_Ethernet_IpRoute_100_DstIpNetwork_0_accesslist                  		Ethernet.IpRoute.100.DstIpNetwork             0       test
Modify_Attribute_Ethernet_IpRoute_100_DstIpNetwork_1_accesslist                  		Ethernet.IpRoute.100.DstIpNetwork             1       auto
Modify_Attribute_Ethernet_IpRoute_100_DstIpNetwork_2_accesslist                  		Ethernet.IpRoute.100.DstIpNetwork             2       autotest
Modify_Attribute_Ethernet_IpRoute_100_GatewayIpAddress_0_accesslist                  	Ethernet.IpRoute.100.GatewayIpAddress         0       test
Modify_Attribute_Ethernet_IpRoute_100_GatewayIpAddress_1_accesslist                  	Ethernet.IpRoute.100.GatewayIpAddress         1       auto
Modify_Attribute_Ethernet_IpRoute_100_GatewayIpAddress_2_accesslist                  	Ethernet.IpRoute.100.GatewayIpAddress         2       autotest
Modify_Attribute_Ethernet_IpRoute_100_InterfaceName_0_accesslist                  	Ethernet.IpRoute.100.InterfaceName            0       test
Modify_Attribute_Ethernet_IpRoute_100_InterfaceName_1_accesslist                  	Ethernet.IpRoute.100.InterfaceName            1       auto
Modify_Attribute_Ethernet_IpRoute_100_InterfaceName_2_accesslist                  	Ethernet.IpRoute.100.InterfaceName            2       autotest
Modify_Attribute_Ethernet_IpRoute_100_IpVer_0_accesslist                  			Ethernet.IpRoute.100.IpVer                    0       test
Modify_Attribute_Ethernet_IpRoute_100_IpVer_1_accesslist                  			Ethernet.IpRoute.100.IpVer                    1       auto
Modify_Attribute_Ethernet_IpRoute_100_IpVer_2_accesslist                  			Ethernet.IpRoute.100.IpVer                    2       autotest
Modify_Attribute_Ethernet_IpRoute_100_PrefixLength_0_accesslist                  		Ethernet.IpRoute.100.PrefixLength             0       test
Modify_Attribute_Ethernet_IpRoute_100_PrefixLength_1_accesslist                  		Ethernet.IpRoute.100.PrefixLength             1       auto
Modify_Attribute_Ethernet_IpRoute_100_PrefixLength_2_accesslist                  		Ethernet.IpRoute.100.PrefixLength             2       autotest
