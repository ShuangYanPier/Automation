*** Settings ***
Documentation
...  Case name: query value
...  Author: chuj@certusnet.com.cn
...  *How To execute test case:*
...  - cd d:/robot5g

Resource          ${EXECDIR}/testsuite/resources/common.robot
Resource          ${EXECDIR}/testsuite/Beijing/OMC/resources/omc_common.robot
Library           ${EXECDIR}/testsuite/Beijing/OMC/resources/lib/query_name_check.py


*** Keywords ***
Start Wireshark
#    Create BBU Server Ssh Connection
#    Log To Console               Create bbu ssh connection complate
    Start Catch Wireshark log    ${wireshark_name}
    Log To Console               Start to catch wireshark log...

Stop Wireshark
    Log To Console                     Stop and download wireshark log...
    Stop and Download Wireshark log    ${wireshark_name}
    Log To Console                     Convert wireshark log from pcap to txt
    Convert Wireshark log to Txt       ${wireshark_name}    ${wireshark_filter}

suite_setup_add
    OMC Login     ${true}
    OMC Open Device Info
    OMC Select TestLine and Parameter Setting in DeviceInfo
    OMC Close Browser
    OMC Login     ${true}
    OMC Open Parameter Query
    OMC Select TestLine for Parameter Query
    Create BBU Server Ssh Connection

suite_teardown_add
    del_check_nodes

Query_Status
    Log To Console                  Check the query status...
    ${view_res}               OMC Paramserach View Check
    Log To Console            Click view button:${view_res}
    ${result}=                Set Variable          ${false}
    ${result_all}=            Set Variable          ${true}
    Run Keyword If            ${view_res} != ${true}    Run Keywords    Log To Console    Fail: View click failure!
    ...                                                          AND    Fail
    Log To Console            Cyclic check the view list...
    ${result}=                Run Keyword If        ${view_res} == ${true}      OMC Paramsearch View Check Result
    Run Keyword If            ${result} != ${true}    Log To Console    Fail: The status check failure!
    Log To Console            Close the view window...
                              OMC Paramsearch View Close
    Log To Console            view window status: ${view_res}, query status:${result}
    ${result_all}=            Set Variable If    ${view_res} != ${true}    ${false}    ${true}
    ${result_all}=            Set Variable If    ${result} != ${true}      ${false}    ${true}
    Log To Console            result_all:${result_all}
    [Return]    ${result_all}

OMC_Query
    [Documentation]    NextLevel is False
    [Arguments]    ${name}=Device.DeviceInfo.3GPPSpecVersion     ${name_cnt}=${EMPTY}
    [Timeout]                 10 minutes
    ${wireshark_log}          Set Variable                    ${TC_OUTPUT_DIR}${/}${wireshark_name}.txt
    ${browser_exist}          OMC Is Browser Exist
    Run Keyword If            ${browser_exist} != ${true}        Run Keywords   OMC Login
    ...                                                          AND    OMC Open Parameter Query
    ...                                                          AND    OMC Select TestLine for Parameter Query
    Start Wireshark
    OMC Query Name nextlevel0               ${name}
#    Run Keyword And Continue On Failure                Query_Status
    ${result}                 Query_Status
    Stop Wireshark
    Log To Console            Start to check the logs ...
    Run Keyword If            ${result} == ${true}
    ...                       query_name_check_py      ${TC_OUTPUT_DIR}    ${wireshark_log}    name=${name}    name_cnt=${name_cnt}    next_level=0
    Run Keyword If            ${result} != ${true}     Run Keywords           OMC Paramsearch View Close
    ...                                                         AND           Fail    query results is empty!

OMC_Query_NextLevel
    [Documentation]    NextLevel is True
    [Arguments]    ${name}=Device.DeviceInfo.3GPPSpecVersion     ${name_cnt}=${EMPTY}
    [Timeout]                 10 minutes
    ${wireshark_log}          Set Variable                    ${TC_OUTPUT_DIR}${/}${wireshark_name}.txt
    ${browser_exist}          OMC Is Browser Exist
    Run Keyword If            ${browser_exist} != ${true}        Run Keywords   OMC Login
    ...                                                          AND    OMC Open Parameter Query
    ...                                                          AND    OMC Select TestLine for Parameter Query
    Start Wireshark
    OMC Query Name nextlevel1               ${name}
#    Run Keyword And Continue On Failure                Query_Status
    ${result}                 Query_Status
    Stop Wireshark
    Run Keyword If            ${result} == ${true}
    ...                       query_name_check_py      ${TC_OUTPUT_DIR}    ${wireshark_log}    name=${name}    name_cnt=${name_cnt}    next_level=1
    Run Keyword If            ${result} != ${true}     Run Keywords     OMC Paramsearch View Close
    ...                                                AND              Fail    query results is empty!
