*** Settings ***
Library           BuiltIn
Library           OperatingSystem
Library           String
Library           Collections


Resource          testline.robot
Resource          connection.robot
Resource          wireshark.robot
Resource          confd.robot
Resource          bbu.robot
Resource          spark.robot
Resource          omc.robot
Resource          traffic.robot
Library           ${EXECDIR}/testsuite/libraries/common.py


*** Keywords ***
Suite Setup
    Add root path
    Get Tl Info
    Set Suite Variables and Init
    Set Suite TL Variables

TestCase Setup
    Set Test Case Variables and Init

TestCase Teardown
    # Not close the ssh connection.
    Log To Console    cast teardown...


Suite Teardown
    Ssh Close All Connections

Add root path
    ${result}    Evaluate    sys.path.insert(0,$EXECDIR)

Get Timestamp String
    [Documentation]          get current timestamp information
    ...                      \n return:(String)-current timestamp in YYYYMMDD_HHMMSS type
	...                      \n e.g.
	...                      | ${date_time} | Get Timestamp String |

    ${date_time}             Builtin.Get Time
    ${date_time}             Replace String            ${date_time}    -          ${EMPTY}   6
    ${date_time}             Replace String            ${date_time}    ${SPACE}   _          2
    ${date_time}             Replace String            ${date_time}    :          ${EMPTY}   3
    [Return]                 ${date_time}

Set Common Variables
    [Documentation]          one case's global variable content ,which set some variables
    ...                      \n e.g.
    ...                      | Set Common Variables |
    Set Global Variable                  ${OMC_URL}                  http://${tl.omcip}:9999/login
    Set Global Variable                  ${OMC_USERNAME}             admin
    Set Global Variable                  ${OMC_PASSWD}               adminadmin

Set Suite Variables and Init
    [Documentation]          one case's "Suite Setup" content ,which set some variables
    ...                      \n e.g. Set Suite Variables And Init
    ${date_time}             Get Timestamp string
    Set Common Variables
    ${output_dir_name}       Set Variable                         ${date_time}
                             Set Global Variable                  ${OUTPUT_DIR_NAME}                  ${output_dir_name}
                             Set Global Variable                  ${REPORT_DIR}                       ${OUTPUT_DIR}
                             Set Global Variable                  ${VER_DIR}                          ${OUTPUT_DIR}${/}ver
                             Create Directory                     ${VER_DIR}
                             Set Global Variable                  ${SUITE_OUTPUT_DIR}                 ${OUTPUT_DIR}${/}${OUTPUT_DIR_NAME}
                             log to console                       suite_output_dir:${SUITE_OUTPUT_DIR}
                             log                                  suite_output_dir log:${SUITE_OUTPUT_DIR}
                             Create Directory                     ${SUITE_OUTPUT_DIR}
                             Set Suite Variable                   ${SUITE_NAME}                       ${SUITE_NAME.replace(" ","_")}
                             Set Suite Variable                   ${TS_OUTPUT_DIR}                    ${SUITE_OUTPUT_DIR}${/}${SUITE_NAME}
                             Create Directory                     ${TS_OUTPUT_DIR}
    Set Suite Variable       ${backup_dir}                        /home/backup/xml

Set Suite TL Variables
    [Documentation]          one case's "Suite Setup" content ,which set some testline variables
    ...                      \n e.g. Set
	...                      | Set Suite TL Variables |
    Set Suite Variable       ${bbu_hostip}                         ${tl.bbu_hostip}
    Set Suite Variable       ${bbu_hostuser}                       ${tl.bbu_hostuser}
    Set Suite Variable       ${bbu_hostpasswd}                     ${tl.bbu_hostpasswd}
    Set Suite Variable       ${omcip}                              ${tl.omcip}
    Set Suite Variable       ${fecip}                              ${tl.fecip}
    Set Suite Variable       ${fhip}                               ${tl.fhip}
    Set Suite Variable       ${bbu_hosteth}                        ${tl.bbu_hosteth}
    Set Suite Variable       ${tl_name_on_omc}                     ${tl.tl_name_on_omc}
#    Set Suite Variable       ${cellids}                            ${tl.cellids}
#    Set Suite Variable       ${certus_tap0_interface}              ${tl.certus_tap0_interface}
#    Set Suite Variable       ${certus_tap0_interface_i}            ${tl.certus_tap0_interface_i}
    Set Suite Variable       ${spark_ip}                           ${tl.spark_ip}
    Set Suite Variable       ${spark_port}                         ${tl.spark_port}
    Set Suite Variable       ${udp_server_ip}                      ${tl.udp_server_ip}
    Set Suite Variable       ${udp_server_user}                    ${tl.udp_server_user}
    Set Suite Variable       ${udp_server_passwd}                  ${tl.udp_server_passwd}
    Set Suite Variable       ${udp_server_bind_ip}                 ${tl.udp_server_bind_ip}
    Set Suite Variable       ${udp_server_ip1}                     ${tl.udp_server_ip1}
    Set Suite Variable       ${udp_server_user1}                   ${tl.udp_server_user1}
    Set Suite Variable       ${udp_server_passwd1}                 ${tl.udp_server_passwd1}
    Set Suite Variable       ${udp_server_bind_ip1}                ${tl.udp_server_bind_ip1}

#    Log                      ${bbu_hostip},${bbu_hostuser},${bbu_hostpasswd},${omcip},${fecip},${fhip}

Set Test Case Variables and Init
    [Documentation]          one case's "Test Setup" content, which set common test case variables
	...                      \n e.g. Set
	...                      | Common Test Case Variables |

#    ${tir_y}    ${tir_mon}  ${tir_d}    ${tir_h}    ${tir_min}  ${tir_s}    BuiltIn.Get Time    year month day hour min sec
    Set Test Variable        ${TEST_NAME_ORIGINAL}                ${TEST_NAME}
    Set Test Variable        ${TEST_NAME}                         ${TEST_NAME.replace(" ","_")}
    Set Test Variable        ${TEST_NAME}                         ${TEST_NAME.replace(".","_")}
    Set Test Variable        ${TC_OUTPUT_DIR_NAME}                ${TEST_NAME}
    Set Test Variable        ${TC_OUTPUT_DIR}                     ${TS_OUTPUT_DIR}${/}${TEST_NAME}
    Create Directory         ${TC_OUTPUT_DIR}
    Set Suite Variable       ${NR_BACKUP_DIR}                     ${TC_OUTPUT_DIR}${/}nr_backup${/}
    Create Directory         ${NR_BACKUP_DIR}
    Set Suite Variable       ${NR_CFG_DIR}                        ${TC_OUTPUT_DIR}${/}nr_cfg${/}
    Create Directory         ${NR_CFG_DIR}
    Set Suite Variable       ${UE_LOG_DIR}                        ${TC_OUTPUT_DIR}${/}ue_logs${/}
    Create Directory         ${UE_LOG_DIR}


Create BBU Server Ssh Connection
    [Documentation]     open ssh connection to BBU Server
    ${bbu_index}            Create Ssh Connection              ${bbu_hostip}    ${bbu_hostuser}     ${bbu_hostpasswd}
    Set Suite Variable      ${bbu_index}           ${bbu_index}
    Log To Console          Create bbu ssh connection complate...
    [Return]                ${bbu_index}

Create UDP Server Ssh Connection
    [Documentation]     open ssh connection to UDP Server
    ${udp_index}            Create Ssh Connection              ${udp_server_ip}    ${udp_server_user}     ${udp_server_passwd}
    Set Suite Variable      ${udp_index}           ${udp_index}
    Log To Console          Create bbu ssh connection complate...
    [Return]                ${udp_index}

Create UDP Server1 Ssh Connection
    [Documentation]     open ssh connection to UDP Server
    ${udp_index}            Create Ssh Connection              ${udp_server_ip1}    ${udp_server_user1}     ${udp_server_passwd1}
    Set Suite Variable      ${udp_index1}           ${udp_index}
    Log To Console          Create bbu ssh connection complate...
    [Return]                ${udp_index1}

Com Ping BBU Ip
    [Documentation]     Ping the bbu server.
    [Arguments]         ${bbu}=bbu_hostip
    ${output}=    Set Variable    ${False}
    IF    "${bbu}" == "bbu_hostip"
        ${output}=     ping_ip_py      ${bbu_hostip}
    ELSE IF    ${bbu} == "bbu_hostip1"
        ${output}=     ping_ip_py      ${bbu_hostip1}
    END
    Log To Console    \nping ${bbu} result:${output}
    RETURN    ${output}


Com Is List Contain Value
    [Documentation]     Check the list contain the value or not.
    ...                 /n return True / False
    [Arguments]         ${input_lst}    ${expect_value}
    ${result}=    Set Variable    ${False}
    FOR   ${item}   IN   @{input_lst}
        IF    "${item}" == "${expect_value}"
            ${result}=    Set Variable    ${True}
            BREAK
        END
    END
    [Return]    ${result}


