*** Settings ***
Documentation
...  Case name: management object add and delete.
...  Author: chuj@certusnet.com.cn
...  *How To execute test case:*
...  - cd d:/robot5g

Resource          ${EXECDIR}/testsuite/resources/common.robot
Library           ${EXECDIR}/testsuite/Beijing/OMC/resources/lib/report_object_add_check.py
Library           ${EXECDIR}/testsuite/Beijing/OMC/resources/lib/report_object_del_check.py


*** Keywords ***
Start Wireshark
    [Arguments]    ${wireshark_name}=wireshark_omc
#    Create BBU Server Ssh Connection
#    Log To Console               Create bbu ssh connection complate
    Log To Console               Collect Wireshark log with name:${wireshark_name}
    Start Catch Wireshark log    ${wireshark_name}
    Log To Console               ${\n}Start to catch wireshark log:${wireshark_name} ...

Stop Wireshark
    [Arguments]    ${wireshark_name}=wireshark_omc
    Log To Console                     Stop and download wireshark log with name:${wireshark_name} ...
    Stop and Download Wireshark log    ${wireshark_name}
    Log To Console                     Convert wireshark log from pcap to txt ...
    Convert Wireshark log to Txt       ${wireshark_name}    ${wireshark_filter}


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

omc name nextlevel check
    [Documentation]    Recover the site default data config.
    [Arguments]        ${name}
    OMC Query Name nextlevel1    ${name}
    ${result}=         Query_Status
    ${value_omc}=      Run Keyword If       ${result} == ${true}    OMC Get name by Paramsearch
    OMC Paramsearch View Close
    [Return]    ${value_omc}

object_Change
    [Arguments]    ${names}=Device.DeviceInfo.MU.1.Slot.1.EU.|Device.DeviceInfo.MU.1.Slot.1.EU.
    ...            ${xpaths}=flexoran-5gnr device-manager slot|flexoran-5gnr device-manager slot
    ...            ${values}=2|3
    [Timeout]                 15 minutes
    ${wireshark_log_add}      Set Variable                    ${TC_OUTPUT_DIR}${/}${wireshark_name_add}.txt
    ${wireshark_log_del}      Set Variable                    ${TC_OUTPUT_DIR}${/}${wireshark_name_del}.txt
    ${value_default_lst}      Set Variable                    ${EMPTY}
    ${value_omc_lst}          Create List
    ${browser_exist}          OMC Is Browser Exist
    Run Keyword If            ${browser_exist} != ${true}        Run Keywords   OMC Login
    ...                                                          AND    OMC Open Parameter Query
    ...                                                          AND    OMC Select TestLine for Parameter Query
    Log To Console                      Delete the exist objets...
    confd delete objects wo check       para_paths=${xpaths}    values=${values}
    sleep                               3    # recommend >= 3s

    Log To Console                      Add object ...
    Start Wireshark                     wireshark_name=${wireshark_name_add}
#    sleep                               1    # recommend >= 3s
    confd add objects                   para_paths=${xpaths}    values=${values}
#    sleep                               10    # recommend >= 3s
#    Stop Wireshark                      wireshark_name=${wireshark_name_add}
#    sleep                               3    # recommend >= 3s

    Log To Console                      Query the add object on omc ...
    ${names_length}=                    Get Length    ${names}
    ${values_length}=                   Get Length    ${values}
    @{names_lst}=                       Run Keyword If    ${names_length} > 0    Split String    ${names}    |
    @{values_lst}=                      Run Keyword If    ${values_length} > 0    Split String    ${values}    |
    Log To Console                      names_lst:@{names_lst}
    Log To Console                      values_lst:@{values_lst}
    FOR                       ${name}    ${value}     IN ZIP     ${names_lst}    ${values_lst}
        ${value_valid}        Evaluate    ${value}+1
        Log To Console        value_valid for omc:${value_valid}
        ${value_omc}=         omc name nextlevel check     ${name}${value_valid}
        Append To List        ${value_omc_lst}    ${value_omc}
    END
    Stop Wireshark                      wireshark_name=${wireshark_name_add}
    sleep                               1

    Log To Console                      OMC name lst:${value_omc_lst}
    Start Wireshark                     wireshark_name=${wireshark_name_del}
#    sleep                               1    # recommend >= 3s
    confd delete objects                   para_paths=${xpaths}    values=${values}
    sleep                               5    # recommend >= 3s
    Stop Wireshark                      wireshark_name=${wireshark_name_del}
#    sleep                               3    # recommend >= 3s
    ${value_omc_lst_len}=               Get Length       ${value_omc_lst}
    Run Keyword If                      ${value_omc_lst_len} > 0    Run Keywords
    ...                                 Log To Console    Start to check add object ...
    ...                                 AND     report_object_add_check_py       ${TC_OUTPUT_DIR}    ${wireshark_log_add}    name=${names}    value=${values}    value_omc=${value_omc_lst}
    ...                                 AND     Log To Console                   Start to checke delete object...
    ...                                 AND     report_object_del_check_py       ${TC_OUTPUT_DIR}    ${wireshark_log_del}    name=${names}    value=${values}    value_omc=${value_omc_lst}
    Run Keyword If                      ${value_omc_lst_len}==0     Run Keywords     Log To Console    Fail: report change value fail or not get the vale from OMC!
    ...                                                   AND              Fail
#


