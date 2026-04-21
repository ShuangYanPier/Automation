*** Settings ***
Documentation
...  Case name: set attribute
...  Author: chuj@certusnet.com.cn
...  *How To execute test case:*
...  - cd d:/5g_bj

Resource          ${EXECDIR}/testsuite/resources/common.robot
Library           ${EXECDIR}/testsuite/Beijing/OMC/resources/lib/add_object_check.py
#Library           ${EXECDIR}/testsuite/Beijing/OMC/resources/lib/set_value_check.py
#Library           ${EXECDIR}/testsuite/Beijing/OMC/resources/lib/query_value_check.py    # fiona
Library           ${EXECDIR}/testsuite/Beijing/OMC/resources/lib/add_object_set_check.py
Library           ${EXECDIR}/testsuite/Beijing/OMC/resources/lib/del_object_check.py

*** Keywords ***
Start Wireshark
    Start Catch Wireshark log    ${wireshark_name}
    Log To Console               ${\n}Start to catch wireshark log...
    sleep                               2          # avoiding start wireshark immediately so that get cmpletely log. Totol waiting time 3s

Stop Wireshark
    Log To Console                     Stop and download wireshark log...
    Stop and Download Wireshark log    ${wireshark_name}
    Log To Console                     Convert wireshark log from pcap to txt
    Convert Wireshark log to Txt       ${wireshark_name}    ${wireshark_filter}
    sleep                               1

Start Wireshark1
    Start Catch Wireshark log    ${wireshark_name1}
    Log To Console               ${\n}Start to catch wireshark log...
    sleep                               1          # avoiding start wireshark immediately so that get cmpletely log. Totol waiting time 3s

Stop Wireshark1
    Log To Console                     Stop and download wireshark log...
    Stop and Download Wireshark log    ${wireshark_name1}
    Log To Console                     Convert wireshark log from pcap to txt
    Convert Wireshark log to Txt       ${wireshark_name1}    ${wireshark_filter}
    sleep                               1

Start Wireshark2
    Start Catch Wireshark log    ${wireshark_name2}
    Log To Console               ${\n}Start to catch wireshark log...
    sleep                               1          # avoiding start wireshark immediately so that get cmpletely log. Totol waiting time 3s

Stop Wireshark2
    Log To Console                     Stop and download wireshark log...
    Stop and Download Wireshark log    ${wireshark_name2}
    Log To Console                     Convert wireshark log from pcap to txt
    Convert Wireshark log to Txt       ${wireshark_name2}    ${wireshark_filter}
    sleep                               1

OMC_Add_and_Del_Object
    [Arguments]    ${name}=FAP.MRMgmt.Config.          ${paraname}=MaxBitRate              ${set_para_value}=confdValue     ${value_type}=string
    [Timeout]                 10 minutes
    ${wireshark_log}          Set Variable                       ${TC_OUTPUT_DIR}${/}${wireshark_name}.txt
    ${wireshark_log1}          Set Variable                       ${TC_OUTPUT_DIR}${/}${wireshark_name1}.txt
    ${wireshark_log2}          Set Variable                       ${TC_OUTPUT_DIR}${/}${wireshark_name2}.txt
    ${browser_exist}          OMC Is Browser Exist
    ${full_name}              catenate            Device.${name}
    Run Keyword If            ${browser_exist} != ${true}        Run Keywords   OMC Login
    ...                                                          AND    OMC Open Device Info
    ...                                                          AND    OMC Select TestLine and Parameter Setting in DeviceInfo
    Start Wireshark
    OMC Add Config Object               ${full_name}
    sleep                     1
    Stop Wireshark
    ${instanceNumber}         Run Keyword                       add_object_check_py      ${TC_OUTPUT_DIR}    ${wireshark_log}     ${full_name}
    ${check_name}             catenate            ${name}${instanceNumber}.${paraname}
    OMC_synchronize_refresh
    Start Wireshark1
    OMC Set Parameter for Value Modify                           ${check_name}                     ${set_para_value}
    Stop Wireshark1
    Run Keyword              add_object_set_check_py         ${TC_OUTPUT_DIR}    ${wireshark_log1}     ${check_name}   ${set_para_value}    ${value_type}
    sleep    2
    OMC_synchronize_refresh
    ${delname}                   catenate                ${full_name}${instanceNumber}
    ${check_delname}             catenate                ${full_name}${instanceNumber}.
    Start Wireshark2
    OMC Del Config Object               ${delname}
    sleep    3
    Stop Wireshark2
    ${replaneStatus}     Run Keyword              del_object_check_py         ${TC_OUTPUT_DIR}    ${wireshark_log2}     ${check_delname}
#    Run Keyword If            ${replaneStatus} == 1      Replane Site
    OMC_Check_Deleted_Object_Not_Exist                    ${delname}


OMC_Add_Object
    [Arguments]    ${name}=FAP.MRMgmt.Config.          ${paraname}=MaxBitRate              ${set_para_value}=confdValue     ${value_type}=string
    [Timeout]                 10 minutes
    ${wireshark_log}          Set Variable                       ${TC_OUTPUT_DIR}${/}${wireshark_name}.txt
    ${wireshark_log1}          Set Variable                       ${TC_OUTPUT_DIR}${/}${wireshark_name1}.txt
    ${wireshark_log2}          Set Variable                       ${TC_OUTPUT_DIR}${/}${wireshark_name2}.txt
    ${browser_exist}          OMC Is Browser Exist
    ${full_name}              catenate            Device.${name}
    Run Keyword If            ${browser_exist} != ${true}        Run Keywords   OMC Login
    ...                                                          AND    OMC Open Device Info
    ...                                                          AND    OMC Select TestLine and Parameter Setting in DeviceInfo
    Start Wireshark
    OMC Add Config Object               ${full_name}
    sleep                     1
    Stop Wireshark
    ${instanceNumber}         Run Keyword                       add_object_check_py      ${TC_OUTPUT_DIR}    ${wireshark_log}     ${full_name}
    OMC Close Browser
## pass  ${instanceNumber}         Run Keyword                       add_object_check_py      d:\\results\\20230906_100106\\Add_Object.FAP_cases\\Add_Object_FAP_MRMgmt_Config    d:\\results\\20230906_100106\\Add_Object.FAP_cases\\Add_Object_FAP_MRMgmt_Config\\wireshark_omc.txt    Deivce.FAP.MRMgmt.Config.
    sleep    10     #wait adding to take effect
    ${check_name}             catenate            ${name}${instanceNumber}.${paraname}
## #   ${check_name}             catenate            ${name}2.${paraname}
    OMC Login
    OMC Open Device Info
    OMC Select TestLine and Parameter Setting in DeviceInfo
    sleep    3     #waiting for refreshing
    Start Wireshark1
    OMC Set Parameter for Value Modify                           ${check_name}                     ${set_para_value}
    Stop Wireshark1
    OMC Close Browser
    Run Keyword              add_object_set_check_py         ${TC_OUTPUT_DIR}    ${wireshark_log1}     ${check_name}   ${set_para_value}    ${value_type}
    sleep    2
    OMC Login
    OMC Open Device Info
    OMC Select TestLine and Parameter Setting in DeviceInfo
    sleep    3     #waiting for refreshing
    ${delname}                   catenate                ${full_name}${instanceNumber}
    ${check_delname}             catenate                ${full_name}${instanceNumber}.
#pass     ${delname}             catenate                ${full_name}2
#pass    ${check_delname}             catenate                ${full_name}2..
    Start Wireshark2
    OMC Del Config Object               ${delname}
    sleep    3
    Stop Wireshark2
    OMC Close Browser
    ${replaneStatus}     Run Keyword              del_object_check_py         ${TC_OUTPUT_DIR}    ${wireshark_log2}     ${check_delname}
#pass     ${replaneStatus}       Run Keyword              del_object_check_py         d:\\results\\20231008_101527\\Add_Object.FAP_cases\\Add_Object_FAP_MRMgmt_Config     d:\\results\\20231008_101527\\Add_Object.FAP_cases\\Add_Object_FAP_MRMgmt_Config\\wireshark_omc2.txt         ${check_delname}
    Run Keyword If            ${replaneStatus} == 1      Replane Site
    sleep    240
    OMC Login
    OMC Open Device Info
    OMC Select TestLine and Parameter Setting in DeviceInfo
    OMC_Check_Deleted_Object_Not_Exist                    ${delname}
    #OMC_Check_Deleted_Object_Not_Exist                    Device.FAP.MRMgmt.Config.2