*** Settings ***
Documentation
...  Case name: set attribute
...  Author: chuj@certusnet.com.cn
...  *How To execute test case:*
...  - cd d:/5g_bj

Resource          ${EXECDIR}/testsuite/resources/common.robot
Resource          ${EXECDIR}/testsuite/Beijing/OMC/resources/omc_common.robot
Library           ${EXECDIR}/testsuite/Beijing/OMC/resources/lib/set_attr_check.py


*** Keywords ***
Start Wireshark
    Start Catch Wireshark log    ${wireshark_name}
    Log To Console               ${\n}Start to catch wireshark log...

Stop Wireshark
    Log To Console                     Stop and download wireshark log...
    Stop and Download Wireshark log    ${wireshark_name}
    Log To Console                     Convert wireshark log from pcap to txt
    Convert Wireshark log to Txt       ${wireshark_name}    ${wireshark_filter}

suite_setup_add
    OMC Login    ${True}
    OMC Open Device Info
    OMC Select TestLine and Parameter Setting in DeviceInfo
    Create BBU Server Ssh Connection


suite_teardown_add
    del_check_nodes

OMC_Modify_Attribute
    [Arguments]    ${name}=DeviceInfo.3GPPSpecVersion   ${notification}=0   ${accessList}=omc,admin    ${NotificationType}=2    ${value}=1
    [Timeout]                 10 minutes
    ${wireshark_log}          Set Variable                       ${TC_OUTPUT_DIR}${/}${wireshark_name}.txt
    ${browser_exist}          OMC Is Browser Exist
    Run Keyword If            ${browser_exist} != ${true}        Run Keywords   OMC Login
    ...                                                          AND    OMC Open Parameter Query
    ...                                                          AND    OMC Select TestLine and Parameter Setting in DeviceInfo
    Start Wireshark
    OMC setCmAttribute Modification               ${name}        ${notification}      ${accessList}
    Stop Wireshark
    Param attribute recovery                      ${accessList}      ${NotificationType}
    ${check_name}             catenate            Device.${name}
    Run Keyword               set_attr_check_py      ${TC_OUTPUT_DIR}    ${wireshark_log}     ${check_name}     ${notification}     ${accessList}    ${value}