*** Settings ***
Documentation
...  Case name: query value
...  Author: chuj@certusnet.com.cn
...  *How To execute test case:*
...  - cd d:/robot5g

Resource          ${EXECDIR}/testsuite/resources/common.robot
Resource          ${EXECDIR}/testsuite/Beijing/OMC/resources/omc_common.robot
Library           ${EXECDIR}/testsuite/Beijing/OMC/resources/lib/report_value_change_check.py


*** Keywords ***
Start Wireshark
#    Create BBU Server Ssh Connection
#    Log To Console               Create bbu ssh connection complate
    Start Catch Wireshark log    ${wireshark_name}
    Log To Console               ${\n}Start to catch wireshark log

Stop Wireshark
    Log To Console                     Stop and download wireshark log...
    Stop and Download Wireshark log    ${wireshark_name}
    Log To Console                     Convert wireshark log from pcap to txt
    Convert Wireshark log to Txt       ${wireshark_name}    ${wireshark_filter}

suite_setup_add
    OMC Login     ${true}
    OMC Open Parameter Query
    OMC Select TestLine for Parameter Query
    Create BBU Server Ssh Connection

suite_teardown_add
    del_check_nodes

Param recover by confd
    [Documentation]    Recover the site default data config.
    [Arguments]        ${xpaths}    ${values}
    Log To Console         Parameter recover...
    confd set multi parameter    para_paths=${xpaths}     values=${values}

Query_Status
    Log To Console            Check the query status...
    ${view_res}               OMC Paramserach View Check
    ${result}=                Set Variable          ${false}
    ${result_all}=            Set Variable          ${true}
    Log To Console            Cyclic check the result...
    Run Keyword If            ${view_res} != ${true}    Run Keywords    Log To Console    Fail: View click failure!
    ...                                                          AND    Fail
    ${result}=                Run Keyword If        ${view_res} == ${true}      OMC Paramsearch View Check Result
#    ${result}=                OMC Paramsearch View Check Result
    Run Keyword If            ${result} != ${true}    Log To Console    Fail: The status check failure!
    Log To Console            view window status: ${view_res}, query status:${result}
    ${result_all}=            Set Variable If    ${view_res} != ${true} or ${result} != ${true}   ${false}    ${true}
#    ${result_all}=            Set Variable If    ${result} != ${true}      ${false}    ${true}
    Log To Console            result_all:${result_all}
    [Return]    ${result_all}

omc value check
    [Documentation]    Recover the site default data config.
    [Arguments]        ${name}
    OMC Query Value    ${name}
    ${result}=         Query_Status
    ${value_omc}=      Run Keyword If       ${result} == ${true}    OMC Get value by Paramsearch
    OMC Paramsearch View Close
    [Return]    ${value_omc}

omc attr check
    [Documentation]    Recover the site default data config.
    [Arguments]        ${name}
    OMC Query Attr    ${name}
    ${result}=         Query_Status
    ${attr_omc}=       Run Keyword If       ${result} == ${true}    OMC Get attr by Paramsearch
    OMC Paramsearch View Close
    [Return]    ${attr_omc}


Value_Change
    [Arguments]    ${names}=DeviceInfo.MU.1.DnPrefix|DeviceInfo.MU.1.UserLabel|...
    ...            ${xpaths}=flexoran-5gnr device-manager DnPrefix|flexoran-5gnr device-manager UserLabel|...
    ...            ${value1}=CertusNet1|CertusNet1|...
    ...            ${value2}=CertusNet|CertusNet|...
    [Timeout]                 15 minutes
    ${wireshark_log}          Set Variable                    ${TC_OUTPUT_DIR}${/}${wireshark_name}.txt
    ${value_default_lst}      Set Variable                    ${EMPTY}
    ${value_omc_lst}          Create List
    ${attr_omc_lst}           Create List
    ${browser_exist}          OMC Is Browser Exist
    Run Keyword If            ${browser_exist} != ${true}        Run Keywords   OMC Login
    ...                                                          AND    OMC Open Parameter Query
    ...                                                          AND    OMC Select TestLine for Parameter Query
    Log To Console            Get the default setting parameter...
    @{query_param}=           confd show multi parameter    para_paths=${xpaths}
    FOR                       ${param}       IN       @{query_param}
        ${value_default}=         Set Variable        ${param[1]}
        ${value_default_lst}=     Run Keyword If      "${value_default_lst}"==""    Set Variable    ${value_default}
        ...                          ELSE                Set Variable    ${value_default_lst}|${value_default}
        Log To Console               default value list:${value_default_lst}
    END
    Log To Console                  Set the value:${value1}
    confd set multi parameter       para_paths=${xpaths}    values=${value1}
    sleep                           3     # recommend >= 3s
    Start Wireshark
    Log To Console                  Set the value:${value2}
    confd set multi parameter       para_paths=${xpaths}    values=${value2}
    sleep                           3    # recommend >= 3s
    Stop Wireshark
    ${names_length}=          Get Length    ${names}
    @{names_lst}=             Run Keyword If    ${names_length} > 0    Split String    ${names}    |
    FOR                       ${name}     IN     @{names_lst}
        ${value_omc}=         omc value check     ${name}
        ${attr_omc}=          omc attr check      ${name}
        Append To List        ${value_omc_lst}    ${value_omc}
        Append To List        ${attr_omc_lst}     ${attr_omc}
    END
    Log To Console            OMC Value lst:${value_omc_lst}
    Log To Console            OMC attr lst:${attr_omc_lst}
    Param recover by confd    ${xpaths}    ${value_default_lst}
#    ${names_len}=             Get Length       ${names}
    ${value_omc_lst_len}=     Get Length       ${value_omc_lst}
    Run Keyword If            ${value_omc_lst_len} > 0    Run Keywords
    ...                               Log To Console    Start to check the logs...
    ...                       AND     report_value_change_check_py       ${TC_OUTPUT_DIR}    ${wireshark_log}    name=${names}    value=${value2}    value_omc=${value_omc_lst}    attr_omc=${attr_omc_lst}
    Run Keyword If            ${value_omc_lst_len}==0     Run Keywords     Log To Console    Fail: report change value fail or not get the vale from OMC!
    ...                                                   AND              Fail

