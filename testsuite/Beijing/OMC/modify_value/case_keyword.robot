*** Settings ***
Documentation
...  Case name: query value
...  Author: chuj@certusnet.com.cn
...  *How To execute test case:*
...  - cd d:/robot5g

Resource          ${EXECDIR}/testsuite/resources/common.robot
Resource          ${EXECDIR}/testsuite/Beijing/OMC/resources/omc_common.robot
Library           ${EXECDIR}/testsuite/Beijing/OMC/resources/lib/set_value_check.py
Library           ${EXECDIR}/testsuite/Beijing/OMC/resources/lib/set_value_invalid_check.py

*** Variables ***
#
${eus}     EU-1\\.1.*ONLINE
${rrus}    Rru-1\\.1\\+1.*ONLINE
${plane_log}    /var/log/messages


*** Keywords ***
Start Wireshark
#    Create BBU Server Ssh Connection
#    Log To Console               Create bbu ssh connection complate
    Log To Console               Start to catch wireshark log...
    Start Catch Wireshark log    ${wireshark_name}

Stop Wireshark
    Log To Console                     Stop and download wireshark log...
    Stop and Download Wireshark log    ${wireshark_name}
    Log To Console                     Convert wireshark log from pcap to txt...
    Convert Wireshark log to Txt       ${wireshark_name}    ${wireshark_filter}

suite_setup_add
    OMC Login    ${True}
    OMC Open Device Info
    OMC Select TestLine and Parameter Setting in DeviceInfo
    Create BBU Server Ssh Connection

suite_teardown_add
    del_check_nodes

Replane Site
    Log To Console      \n Start to replane the site...

Param Set Status
    [Documentation]    Check the parameter set result.
    [Arguments]        ${xpath}=flexoran-5gnr device-manager DnPrefix    ${value}=CertusNet    ${value_type}=string
    Log To Console     Check the parameter set status...
    @{query_param}=    confd show parameter    para_path=${xpath}
#    ${value}=          Run Keyword If          '${value_type}' == 'boolean' and ${value} == 0  Set Variable  false
#    ...                       ELSE IF          '${value_type}' == 'boolean' and ${value} == 1   Set Variable    true
#    ...                          ELSE          Set Variable    ${value}
#    Log To Console     value:${value}
    ${result}=         Run Keyword If          '${query_param[1]}' == '${value}'    Set Variable    ${True}
    ...                          ELSE          Set Variable    ${False}
    Log To Console     Param Set Status:${result},Query result:${query_param[1]},expected:${value}
    sleep              2
    [Return]           ${result}

Param recover by confd
    [Documentation]    Recover the site default data config.
    [Arguments]        ${xpath}    ${value}
    Log To Console         Parameter recover...
    ${res}=    Evaluate       '${value}'.startswith('"')
    IF    ${res}
        IF    ${value}!="${EMPTY}"
            confd set parameter    para_path=${xpath} ${value}
        END
    ELSE IF    "${value}"!="${EMPTY}"
        confd set parameter    para_path=${xpath} ${value}
    END

OMC Param Set
    [Arguments]    ${name}=DeviceInfo.MU.1.DnPrefix    ${xpath}=flexoran-5gnr device-manager DnPrefix
    ...            ${value}=CertusNet    ${confd_value}=CertusNet    ${value_type}=string    ${replane}=0
    [Timeout]                 15 minutes
    ${random_int}             Evaluate    random.randint(1,127)    random
#    Set Suite Variable        ${random_int_1_127}    ${random_int}
    ${random_int_1_127}=      Evaluate          str(${random_int})
#    Log To Console            random_int_1_127:${random_int_1_127}
    ${wireshark_log}          Set Variable                    ${TC_OUTPUT_DIR}${/}${wireshark_name}.txt
    ${browser_exist}          OMC Is Browser Exist
    Run Keyword If            ${browser_exist} != ${true}        Run Keywords   OMC Login
    ...                                                          AND    OMC Open Device Info
    ...                                                          AND    OMC Select TestLine and Parameter Setting in DeviceInfo
    Log To Console            Read the setting parameter...
    @{query_param}=           confd show parameter    para_path=${xpath}
    ${value_default}=          Set Variable            ${query_param[1]}
    Log To Console            default value:${value_default}
    ${value}=                 Run Keyword If        '${value}' == 'confdValue'     Set Variable    ${value_default}
    ...                                 ELSE        Set Variable               ${value}
    ${confd_value}=           Run Keyword If        '${confd_value}' == 'confdValue'     Set Variable    ${value_default}
    ...                                 ELSE        Set Variable               ${confd_value}
    ${value}=                 Run Keyword If        '${value}' == 'random_int_1_127'     Set Variable    ${random_int_1_127}
    ...                                 ELSE        Set Variable               ${value}
    ${confd_value}=           Run Keyword If        '${confd_value}' == 'random_int_1_127'     Set Variable    ${random_int_1_127}
    ...                                 ELSE        Set Variable               ${confd_value}
    Start Wireshark
    OMC Set Parameter for Value Modify             ${name}    ${value}
    sleep                                          1
    Stop Wireshark
    Run Keyword If            ${replane} == 2          Replane Site
    ${result}                 Param Set Status         ${xpath}    ${confd_value}    ${value_type}
    Param recover by confd    ${xpath}    ${value_default}
    Run Keyword If            ${result} == ${true}
    ...                       set_value_check_py       ${TC_OUTPUT_DIR}    ${wireshark_log}    ${name}    ${value}    ${value_type}    ${replane}
    Run Keyword If            ${result} != ${true}     Run Keywords     Log To Console    Fail: query value not same with expected!
    ...                                                AND              Fail

OMC Invalid Param Set
    [Arguments]    ${name}=DeviceInfo.MU.1.Reboot    ${xpath}=flexoran-5gnr device-manager base-info reboot
    ...            ${value}=2
    [Timeout]                 15 minutes
    ${wireshark_log}          Set Variable                    ${TC_OUTPUT_DIR}${/}${wireshark_name}.txt
    ${browser_exist}          OMC Is Browser Exist
    Run Keyword If            ${browser_exist} != ${true}        Run Keywords   OMC Login
    ...                                                          AND    OMC Open Device Info
    ...                                                          AND    OMC Select TestLine and Parameter Setting in DeviceInfo
    @{query_param}=           confd show parameter    para_path=${xpath}
    ${value_default}=          Set Variable            ${query_param[1]}
    Log To Console            default value:${value_default}
    Start Wireshark
    OMC Set Parameter for Value Modify             ${name}    ${value}
    Stop Wireshark
#    ${value_default}=         Run Keyword If    "${xpath}"=="flexoran-5gnr cell-manager localcell-config 0 capabilities PrbNum"     Set Variable    "${value_default}"
    ${result}                 Param Set Status              ${xpath}    ${value_default}
    Run Keyword If            ${result} == ${true}
    ...                       set_value_invalid_check_py    ${TC_OUTPUT_DIR}    ${wireshark_log}    ${name}    ${value}
    Run Keyword If            ${result} != ${true}     Run Keywords     Log To Console    Fail: The invalid value was setted!
    ...                                                AND              Param recover by confd    ${xpath}    ${value_default}
    ...                                                AND              Fail


