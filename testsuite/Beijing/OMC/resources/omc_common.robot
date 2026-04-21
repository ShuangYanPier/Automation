*** Settings ***
Documentation
...  Case name: common for omc
...  Author: chuj@certusnet.com.cn
...  *How To execute test case:*
...  - cd d:/bj_5g

Resource          ${EXECDIR}/testsuite/resources/common.robot


*** Keywords ***

add_check_nodes_ethernet
    # ethernet
    confd set parameter    flexoran-5gnr device-manager interfaces interface 99
    confd set parameter    flexoran-5gnr device-manager routes route 99
    confd set parameter    flexoran-5gnr device-manager interfaces interface 99 ipv4-list 0
    confd set parameter    flexoran-5gnr device-manager interfaces interface 99 ipv6-list 0
    confd set parameter    flexoran-5gnr device-manager interfaces interface 99 vlan-list 0
    confd set parameter    flexoran-5gnr device-manager interfaces interface 99 vlan-list 0 ipv4-list 0
    confd set parameter    flexoran-5gnr device-manager interfaces interface 99 vlan-list 0 ipv6-list 0

    # service
add_check_nodes_service
    confd set parameter    DU CELLCFG CELL 0 CELLDLSCS 0
    confd set parameter    DU CELLCFG CELL 0 CELLULSCS 0
    confd set parameter    CU ITFAPUP NGITF 1
    confd set parameter    CU ITFAPUP XNITF XNInterfaceId 0
    confd set parameter    CU CELLCFG CELL 0 B1MEASURECFG 1
    confd set parameter    CU CELLCFG CELL 0 B2MEASURECFG 1
    confd set parameter    CU CELLCFG CELL 0 B2MEASURECFG 2
    confd set parameter    CU CELLCFG CELL 0 A4MEASURECFG 1
    confd set parameter    CU CELLCFG CELL 0 A5MEASURECFG 1
    confd set parameter    CU CELLCFG CELL 0 A5MEASURECFG 2
    confd set parameter    CELLCFG CELL 0 EUTRAMEASOBJECT 0
    confd set parameter    CU CELLCFG CELL 0 EUTRANEIGHBORCELL 0
    confd set parameter    CU CELLCFG CELL 0 EUTRAMEASOBJECT 0
    confd set parameter    CU ITFAPUP XNITF 0


del_check_nodes
    Log To Console    del nodes
#    confd delete objects    flexoran-5gnr device-manager interfaces interface    99
#    confd delete objects    flexoran-5gnr device-manager routes route     99