*** Settings ***
Library           BuiltIn
Library           OperatingSystem
Library           String
Library           Collections
Library           SSHLibrary

Resource          testline.robot
Resource          connection.robot
Resource          confd.robot
Library           ${EXECDIR}//testsuite/libraries/bbu.py
Library           ${EXECDIR}//testsuite/libraries/NrLmtRequests.py
Library           ${EXECDIR}//testsuite/libraries/NrLoadRequests.py

*** Variables ***
${bbu_ps}      ps -ef | egrep 'plant|confd|flexez_ran_d|plane|gnb|l1console|l1app|manage|certuscwmp|log_daemon|omtrans|om_trans|lte|client_FDD' | grep -v grep | grep -v tail



*** Keywords ***
BBU Create BBU Server Ssh Connection
    [Documentation]     open ssh connection to BBU Server
    ${bbu_index}            Create Ssh Connection              ${bbu_hostip}    ${bbu_hostuser}     ${bbu_hostpasswd}
    Set Suite Variable      ${bbu_index}           ${bbu_index}
    Log To Console          Create bbu ssh connection complate...
    [Return]                ${bbu_index}

BBU Restart by Ipmitool
    [Documentation]     execute ssh cmd, restart by ipmitool.
	...                 \n${ssh_index}=${bbu_index}   (String)-Switch Connection   {ssh_index}
	...                 \n${command}=ipmitool chassis power cycle   (String)-command
    ...                 \n e.g.
    ...                 | Stop Plane | ${ssh_index}=${bbu_index} | ${command}=ipmitool chassis power cycle |
    [Arguments]         ${ssh_index}=${bbu_index}    ${bbu}=bbu_hostip    ${has_lte}=1
    ...                 ${stability}=${False}    ${command}=ipmitool chassis power cycle
    Log To Console      Try to restart bbu by ipmitool...
    Ssh Start Cmd       ${ssh_index}        ${command}
    ${reset_flag}=      Set Variable    ${False}
    FOR  ${i}  IN RANGE    20
        ${ping_bbu}=     Com Ping BBU Ip    bbu=${bbu}
        IF    ${ping_bbu} == ${False}
            ${reset_flag}=      Set Variable    ${True}
            Log To Console    The bbu reboot successfully!
            BREAK
        ELSE
            Log To Console    The bbu not reboot, wait 10s, check again
            sleep             10
        END
    END
    IF    ${reset_flag} == ${False}
        Fail    The BBU not restart!
    ELSE
        FOR    ${i}  IN RANGE    20
            ${ping_bbu}=     Com Ping BBU Ip    bbu=${bbu}
            IF    ${ping_bbu} == ${True}
                sleep    120
                BBU Create BBU Server Ssh Connection
                BREAK
            ELSE
                sleep    10
            END
        END
    END
    BBU Check Processes Cycle    has_lte=1   stability=${False}

BBU Stop by Plane
    [Documentation]     execute ssh cmd, stop the site with plane type.
	...                 \n${ssh_index}=${bbu_index}   (String)-Switch Connection   {ssh_index}
	...                 \n${command}=ls  (String)-command
	...                 \n${expect_str}=Stop process ok  (String)-expect the stop print include:Stop process ok!
	...                 \n return:(String)-The result True/False
    ...                 \n e.g.
    ...                 | Stop Plane | ${ssh_index}=${bbu_index} | ${command}=cd /home/plane/comm/cfg/; ./cts_daemon.sh stop | ${expect_str}=Stop process ok |
    [Arguments]         ${ssh_index}=${bbu_index}    ${command}=cd /home/plane/comm/cfg/; ./cts_daemon.sh stop     ${expect_str}=Stop process ok
    Log To Console      Try to stop bbu by plane stop...
    FOR                 ${i}       IN RANGE      1       4
    ${lines}  ${lineNum}  ${result}=        Set Variable        ${EMPTY}    0    ${False}
    ${stdout}=          Ssh Execute Cmd     ${ssh_index}        ${command}
    ${lines}=           String.Get Lines Containing String      ${stdout}       ${expect_str}
#    Should Contain      ${stdout}       ${check_words}
    ${lineNum}=         String.Get Line Count                   ${lines}
    sleep               1
    ${stdout}=          Ssh Execute Cmd     ${ssh_index}        ${command}
    sleep               1
    ${stdout}=          Ssh Execute Cmd     ${ssh_index}        ${command}
#    Log To Console      lines:${lines},linenum:${lineNum}
    ${result}=          Run Keyword If     ${lineNum} != 0     Set Variable      ${True}
    Exit For Loop If    ${lineNum} != 0
    END
    sleep               10     # wait for all the processes are end.
    [Return]            ${result}

BBU Start by Plane with log
    [Documentation]     execute ssh cmd, start the site with plane type and save the print to /tmp/syslog.log.
	...                 \n${ssh_index}=${bbu_index}   (String)-Switch Connection   {ssh_index}
	...                 \n${command}=ls  (String)-command
	...                 \n return:(String)-Command Output
    ...                 \n e.g.
    ...                  | Start BBU by Plane with log | ${bbu_index} | cd /home/plane/comm/cfg/; ./cts_daemon.sh start > /tmp/syslog.log 2>&1 & |
    [Arguments]         ${ssh_index}=${bbu_index}    ${command}=cd /home/plane/comm/cfg/; ./cts_daemon.sh start > /tmp/syslog.log 2>&1 &
#    Ssh Execute Cmd     ${ssh_index}    ${command}
    Log To Console      Try to start bbu by plane w log...
    ${start_index}            Create Ssh Connection              ${bbu_hostip}    ${bbu_hostuser}     ${bbu_hostpasswd}    keep_alive_interval=36000
    SSHLibrary.Switch Connection        ${start_index}
    SSHLibrary.Write                    ${command}
#    Ssh start Cmd                ${ssh_index}     command=ping 127.0.0.1 -i 10
    Sleep               180s
    [Return]            ${True}

BBU Start by Plane
    [Documentation]     execute ssh cmd, start the site with plane type.
	...                 \n${ssh_index}=${bbu_index}   (String)-Switch Connection   {ssh_index}
	...                 \n${command}=ls  (String)-command
	...                 \n return:(String)-Command Output
    ...                 \n e.g.
    ...                  | Stop Plane | ${bbu_index} | cd /home/plane/comm/cfg/; ./cts_daemon.sh start &' |  wait time=300
    [Arguments]         ${ssh_index}=${bbu_index}    ${command}=cd /home/plane/comm/cfg/; ./cts_daemon.sh start &'    ${wait_time}=300s
#    Ssh Execute Cmd     ${ssh_index}    ${command}
    Log To Console      Try to start bbu by plane w/o log...
    ${start_index}            Create Ssh Connection              ${bbu_hostip}    ${bbu_hostuser}     ${bbu_hostpasswd}    keep_alive_interval=36000
    SSHLibrary.Switch Connection        ${start_index}
    SSHLibrary.Write                    ${command}
    ${result}=    BBU Check Processes Cycle
    IF    ${result} == ${False}
        Log To Console    [ERROR] Start bbu failure!
    ELSE
        Log To Console    [OK] Start bbu successfully!
    RETURN    ${result}

BBU Stop by Systemctl
    [Documentation]     execute ssh cmd, stop the site with systemctl.
	...                 \n${ssh_index}=${bbu_index}   (String)-Switch Connection   {ssh_index}
	...                 \n${command}=ls  (String)-command
	...                 \n${expect_str}=Stop process ok  (String)-expect the stop print include:Stop process ok!
	...                 \n return:(String)-The result True/False
    ...                 \n e.g.
    ...                 | Stop Plane | ${ssh_index}=${bbu_index} | ${command}=systemctl stop bbu-isp.service | ${expect_str}=Stopped BBU ISP. |
    [Arguments]         ${ssh_index}=${bbu_index}    ${command}=systemctl stop bbu-isp.service
    Log To Console      Try to stop the BBU by stop bbu-isp.srvice
    Ssh start Cmd       ${ssh_index}    ${command}
    ${result}           Set Variable    ${False}
    FOR     ${i}    IN RANGE     10
        ${res}=    BBU Get Processes Num
        IF    ${res} == 0
            Log To Console    Stop BBU processes successfully!
            ${result}           Set Variable    ${False}
            BREAK
        ELSE
            sleep            5
        END
    END
    IF    ${res} > 0
        Log To Console    Stop BBU processes failure!
    END
    RETURN    ${result}

BBU Start by Systemctl
    [Documentation]     execute ssh cmd, stop the site with systemctl.
	...                 \n${ssh_index}=${bbu_index}   (String)-Switch Connection   {ssh_index}
	...                 \n${command}=ls  (String)-command
	...                 \n${expect_str}=Stop process ok  (String)-expect the stop print include:Stop process ok!
	...                 \n return:(String)-The result True/False
    ...                 \n e.g.
    ...                 | Stop Plane | ${ssh_index}=${bbu_index} | ${command}=systemctl start bbu-isp.service | ${expect_str}=Stopped BBU ISP. |
    [Arguments]         ${ssh_index}=${bbu_index}    ${has_lte}=0    ${stability}=${False}    ${command}=systemctl start bbu-isp.service
#    ${lines}  ${lineNum}  ${result}=        Set Variable        ${EMPTY}    0    ${False}
#    SSHLibrary.Switch Connection        ${ssh_index}
    Log To Console      Try to start bbu by bbu-isp.service ...
    Ssh Execute Cmd     ${ssh_index}     ${command}
    ${result}=    BBU Check Processes Cycle    has_lte=${has_lte}   stability=${stability}
    IF    ${stability}==${False}
        sleep      60
        ${result}=    BBU Check Processes Cycle    has_lte=${has_lte}   stability=${stability}
    END
    IF    ${result} == ${False}
        Log To Console    [ERROR] Start bbu failure!
    ELSE
        Log To Console    [OK] Start bbu successfully!
    END
    RETURN    ${result}

BBU Replane by Systemctl
    [Documentation]     execute ssh cmd, stop the site with systemctl.
	...                 \n${has_lte}=0/1 0: no lte 1: has lte
	...                 \n${stability}=${True}/${False} check the process is ok
	...                 \n return:(String)-The result True/False
    ...                 \n e.g.
    ...                 | BBU Replane by Systemctl |${has_lte}=0 | ${stability}=${True}|
    [Arguments]         ${has_lte}=0    ${stability}=${False}
    BBU Stop by Systemctl
    BBU Start by Systemctl    has_lte=${has_lte}    stability=${stability}

BBU Compare The List is Contain
    [Documentation]    check the list1 contain list2 or not.
    [Arguments]         ${list1}    ${list2}
    ${res}=     bbu.compare_the_list_is_contain    ${list1}    ${list2}
    RETURN    ${res}


BBU Check EU RRU Topo Cycle
       [Documentation]     Check the topo is not smaller than before.
	...                 \n${ssh_index}=${bbu_index}   (String)-Switch Connection   {ssh_index}
	...                 \n return:(True or False)
    ...                 \n e.g.
    ...                  | BBU Check EU RRU Topo Cycle | ${ssh_index}=${bbu_index} |
    [Arguments]         ${pre_topo}=[1.1, 1.1+1]    ${cycle_times}=20
    Log To Console      Try to loop checking EU/RRU topo ...
    ${cycle}=       Convert To Integer    ${cycle_times}
    ${result}=      Set Variable    ${False}
    @{topo_cfg}=    Confd Get Cfg Topo Index List
    @{topo}=        Confd Combine Topo Index List    ${pre_topo}    ${topo_cfg}
    FOR     ${i}    IN RANGE     ${cycle}
        ${cur_topo}=    Confd Get Cur Topo Index List
        ${res}=    BBU Compare The List is Contain    ${cur_topo}    ${topo}
        IF    ${res} == ${True}
            ${result}=    Set Variable    ${True}
            Log To Console    Current topo:${cur_topo}
            Log To Console    Check the topy successfully!
            BREAK
        ELSE
            Log To Console     Check the topology failure, times:${i}, wait 60s and check again.
            sleep    60
        END
    END
    Run Keyword If    ${result} == ${False}    Fail    [ERROR] The Topo check failure!
    RETURN    ${result}

BBU Get Processes Num
    [Documentation]     Get the current processes num
	...                 \n ${ssh_index}=${bbu_index}   (String)-Switch Connection   {ssh_index}
	...                 \n ${is_lte}="0"/"1"   "0":no lte, "1":hase lte
	...                 \n return:(status)
    ...                 \n e.g.
    ...                 \n | BBU Get Processes Num | ${ssh_index}=${bbu_index} |
    [Arguments]         ${ssh_index}=${bbu_index}
    ...                 ${cmd}=${bbu_ps}

    ${ssh_index}=        Create Ssh Connection              ${bbu_hostip}    ${bbu_hostuser}     ${bbu_hostpasswd}
    SSHLibrary.Switch Connection        ${ssh_index}
#    SSHLibrary.Start Command     ${cmd}
#    ${output}=    SSHLibrary.Read Command Output     timeout=60
    ${output}=    SSHLibrary.Execute Command    ${cmd}
    ${output_num}=    bbu.get_processes_pid_num_py     ${output}
    Log To Console      Get the bbu processes num:${output_num}...
    RETURN    ${output_num}

#BBU Get Processes
#    [Documentation]     Get the current processes.
#	...                 \n ${ssh_index}=${bbu_index}   (String)-Switch Connection   {ssh_index}
#	...                 \n ${is_lte}=0/1   0:no lte, 1:hase lte
#	...                 \n return:(status)
#    ...                 \n e.g.
#    ...                 \n | BBU Get Processes | ${ssh_index}=${bbu_index} |
#    [Arguments]         ${ssh_index}=${bbu_index}
#    ...                 ${cmd}=${bbu_ps}
#    Log To Console      Get the bbu processes ...
#    ${ssh_index}=        Create Ssh Connection              ${bbu_hostip}    ${bbu_hostuser}     ${bbu_hostpasswd}
#    SSHLibrary.Switch Connection        ${ssh_index}
#    SSHLibrary.Write     ${cmd}
#    sleep                1
##    Set Client Configuration    prompt=#
##    ${output}=    SSHLibrary.Read Until Prompt
#    ${output}=    SSHLibrary.Read
#    FOR    ${i}    IN RANGE     20
#        ${output_tmp}=    SSHLibrary.Read
#        ${output}=        catenate    ${output}    ${output_tmp}
#        ${output_num}=      Get Line Count    ${output}
#        IF    ${output_num} < 8
#            sleep    0.5
#        ELSE
#            BREAK
#        END
#    END
#    Ssh Close Connection    ${ssh_index}
#    RETURN    ${output}

BBU Get Processes
    [Documentation]     Get the current processes.
	...                 \n ${ssh_index}=${bbu_index}   (String)-Switch Connection   {ssh_index}
	...                 \n ${is_lte}=0/1   0:no lte, 1:hase lte
	...                 \n return:(status)
    ...                 \n e.g.
    ...                 \n | BBU Get Processes | ${ssh_index}=${bbu_index} |
    [Arguments]         ${ssh_index}=${bbu_index}
    ...                 ${cmd}=${bbu_ps}
    Log To Console      Get the bbu processes ...
    ${ssh_index}=        Create Ssh Connection              ${bbu_hostip}    ${bbu_hostuser}     ${bbu_hostpasswd}
    SSHLibrary.Switch Connection        ${ssh_index}
#    ${output}  ${err}=    Ssh Execute Cmd    ${ssh_index}    ${cmd}
    ${output}=    SSHLibrary.Execute Command     ${cmd}
    sleep                1
#    Log To Console        output:${output}
    Ssh Close Connection    ${ssh_index}
    RETURN    ${output}


BBU Is Processes PID Diff
    [Documentation]     Get the current processes.
	...                 \n ${ssh_index}=${bbu_index}   (String)-Switch Connection   {ssh_index}
	...                 \n ${is_lte}="0"/"1"   "0":no lte, "1":hase lte
	...                 \n return:(status)
    ...                 \n e.g.
    ...                 \n | BBU Is Processes PID Diff | ${pre_processes} | ${has_lte}=0
    [Arguments]         ${pre_processes}=${EMPTY}    ${cycle_times}=60     ${bbu}=bbu_hostip    ${has_lte}=0
    Log To Console      Check the processes pid is different with befor upgrade.
    ${res}=      Set Variable    ${False}
    ${cycle}=    Convert To Integer    ${cycle_times}
    ${cur_processes_num_empty_times}    Set Variable    0
    FOR  ${i}  IN RANGE    ${cycle}
        ${ping_bbu}=     Com Ping BBU Ip    bbu=${bbu}
        IF    ${ping_bbu} == ${True}
            ${cur_processes}=    Run Keyword And Continue On Failure      BBU Get Processes
            ${cmp_result}=   bbu.is_processes_id_diff_py    ${pre_processes}    ${cur_processes}    ${has_lte}
            ${cur_processes_num}=     bbu.get_processes_pid_num_py     ${cur_processes}
            IF    ${cmp_result} == ${True}
                ${res}=    Set Variable    ${True}
                Log To Console     The processes PID is refreshed, times:${i}
                BREAK
            ELSE
                Log To Console     The processes PID is same as before, times:${i}, waite 120s and check again.
                sleep     120
            END
            ## if bbu plane fail
            IF    ${cur_processes_num_empty_times} < 3
                ${cur_processes_num_empty_times}=     Evaluate    ${cur_processes_num_empty_times}+1
                IF    ${cur_processes_num_empty_times} == 5
                    ${res}    Set Variable    ${False}
                    Fatal Error    [ERROR] The BBU start failure after 180*${cycle_times} seconds!
                END
            END
        ELSE
            sleep     180
            Log To Console     The bbu:${bbu}, ping failure, times:${i}
        END
    END
    Run Keyword If    ${res} == ${False}    Fatal Error    [ERROR] The processes PID is same after 180*${cycle_times} seconds!
    RETURN    ${res}

BBU Check Processes Cycle
    [Documentation]     Cycle check the process until cycle times end.
	...                 \n ${ssh_index}=${bbu_index}   (String)-Switch Connection   {ssh_index}
	...                 \n ${is_lte}="0"/"1"   "0":no lte, "1":hase lte
	...                 \n return:(status)
    ...                 \n e.g.
    ...                 \n | BBU Check Processes Cycle | ${ssh_index}=${bbu_index} | ${has_lte}=0
    [Arguments]         ${ssh_index}=${bbu_index}    ${has_lte}=0    ${cycle_times}=60
    ...                 ${cmd}=${bbu_ps}    ${stability}=${False}
    Log To Console      Try to loop checking BBU started processes status ...
    ${cycle}=    Convert To Integer    ${cycle_times}
    ${res}    Set Variable    ${False}
    ${pid_same_times}    Set Variable    0
    FOR  ${i}  IN RANGE    ${cycle}
        ${output}=    Run Keyword And Continue On Failure      BBU Get Processes
        ${result}=    bbu.check_processes_py    ${output}    ${has_lte}
        ${ii}=      Evaluate    ${i}+1
        IF    ${result} == ${True}
            ${pid_same_times}=      Evaluate    ${pid_same_times}+1
        ELSE IF    ${ii} == ${cycle}
            BREAK
        ELSE
            ${res}=    Set Variable    ${False}
            ${pid_same_times}    Set Variable    0
            Log To Console     BBU processes check failure, times:${i}, wait 60s and check again.
            sleep     60
        END
        IF    ${stability}
            IF    ${pid_same_times} == 5
                ${res}=    Set Variable    ${True}
                Log To Console    BBU processes check successfully!
                BREAK
            ELSE
                Log To Console     BBU processes check successfully, for stability, wait 60s and check again.
                sleep      60
            END
        ELSE IF    ${pid_same_times} == 1
            ${res}=    Set Variable    ${True}
            Log To Console    BBU processes check successfully!
            BREAK
        END
    END
    Run Keyword If    ${res} == ${False}    Fail    [ERROR] The process check failure!
    RETURN    ${res}

BBU Is Slot Change after Upgrade
    [Documentation]     Check the slot is chaange after upgrade.
	...                 \n ${pre_slot}=/home/MasterSlot   (String)-Switch Connection   {ssh_index}
	...                 \n return:(status)
    ...                 \n e.g.
    ...                 \n | BBU Is Slot Change after Upgrade | ${ssh_index}=${bbu_index} | ${has_lte}="0"
    [Arguments]         ${pre_slot}=''
    ${cur_slot}=    Confd Get BBU Cur Slot
    ${result}    Set Variable    ${False}
    IF     "${pre_slot}" != "${cur_slot}"
        ${result}    Set Variable    ${True}
    END
    IF    ${result} == ${False}
        Fail    The slot is not change after upgrade!!!
    END
    RETURN    ${result}

BBU Is Slot Same after Replane
    [Documentation]     Check the slot is same after replane.
	...                 \n ${pre_slot}=/home/MasterSlot   (String)-Switch Connection   {ssh_index}
	...                 \n return:(status)
    ...                 \n e.g.
    ...                 \n | BBU Is Slot Change after Upgrade | ${ssh_index}=${bbu_index} | ${has_lte}="0"
    [Arguments]         ${pre_slot}=''
    ${cur_slot}=    Confd Get BBU Cur Slot
    ${result}    Set Variable    ${False}
    IF     "${pre_slot}" != "${cur_slot}"
        ${result}    Set Variable    ${True}
    END
    IF    ${result} == ${True}
        Fail    The slot is change after rplane!!!
    END
    RETURN    ${result}


BBU Check Upgrade Stage and Status
    [Documentation]     Check the upgrade stage and status, defalut wait 40*180s = 120mins.
	...                 \n return:(status)
    ...                 \n e.g.
    ...                 \n | BBU Put Config Xml to Cur Slot | ${ssh_index}=${bbu_index} |
    [Arguments]         ${cycle_times}=3
    ${stage}=     Set Variable    ${EMPTY}
    ${status}=    Set Variable    ${EMPTY}
    ${cycle}=     Convert To Integer    ${cycle_times}
    FOR  ${i}  IN RANGE    ${cycle}
        ${process_status}=    BBU Check Processes Cycle    cycle_times=1
        IF    ${process_status} == ${True}
            ${stage}=    confd show parameter    flexoran-5gnr device-manager base-info software-upgrade stage
            ${status}=    confd show parameter    flexoran-5gnr device-manager base-info software-upgrade status
            IF     "${stage[1]}" == "ACTIVATED" and "${status[1]}" == "SUCCESS"
                BREAK
            END
        ELSE
            sleep     60
        END
    END
    Should Be Equal       "${stage[1]}"    "ACTIVATED"
    Should Be Equal       "${status[1]}"   "SUCCESS"
    RETURN    ${stage}   ${status}

BBU Check Cells Status
    [Documentation]     check the Cell status from the bbu log. need to setting cellids in testline info'.
	...                 \n${ssh_index}=${bbu_index}   (String)-Switch Connection   {ssh_index}
	...                 \n return:(status)
	...                 \n expect all the cells status!
    ...                 \n e.g.
    ...                 \n | Check cells status | ${ssh_index}=${bbu_index} |
    [Arguments]         ${ssh_index}=${bbu_index}    ${cellids}=[0,1]
    Log To Console      Try to check cells status...
    SSHLibrary.Switch Connection        ${ssh_index}
    FOR                 ${i}     IN RANGE     0     12
    @{status_lst}       Create List
    Log To Console      cellids:${cellids}
        FOR                 ${cellid}     IN          @{cellids}
            ${cellid}=          Convert To String     ${cellid}
#            Log To Console      cellid:${cellid}
            ${cmd}=             Set Variable    CU CELLCFG CELL ${cellid} CellActFlag
#            Log To Console      cmd:${cmd}
            ${status}=          confd show parameter    para_path=${cmd}
            Append To List      ${status_lst}           ${status[1]}
        END
    ${len_status}           Evaluate                len(set(@{status_lst}))
    Exit For Loop If    ${len_status} == 1 and '${status_lst[0]}' == 'CELL_ACTIVE'
    sleep               10s
    END
    Log To Console          The cells status:${status_lst}
#    FOR                 ${cell}    ${status}     IN ZIP            ${cellids}    ${status_lst}
#        Log To Console    \tCellid ${cell}:${status}
#    END
    Run Keyword If      ${len_status} != 1 or '${status_lst[0]}' != 'CELL_ACTIVE'    Fail
    [Return]            ${status_lst}

BBU Get Package from Robot Cmd
    [Documentation]     Get the package try to upgrade from robot config if configed.
    ${package}=       bbu.get_package_name_from_cmd_py
    Log To Console    Robot cmd config the upgrade package: ${package}
    RETURN            ${package}

BBU Get pkgflag from Robot Cmd
    [Documentation]     Get the pkgflag try to upgrade from robot config if configed.
    ${pkgflag}=       bbu.get_package_flag_from_cmd_py
    Log To Console    Robot cmd config the upgrade PKGFLAG: ${pkgflag}
    RETURN            ${pkg_flag}


BBU Upgrade from Web
    [Documentation]     Check the upgrade stage and status, defalut wait 40*180s = 120mins.
	...                 \n return:(status)
	...                 \n ${package}=flexEzRAN-R4-Build04A-DM-ERU-1103-1708.tgz, 优先级robot cmd > BBU Upgrade from Web
    ...                 \n ${pre_version}=flexEzRAN-R4-Build04A-DM-ERU-1103-1708
    ...                 \n ${target_pkg_type} e.g. flexEzRAN-R4-Build04A-DM-ERU
    ...                 \n ${pkgflag}=R4_Daily_CI/R4_2T2R
    ...                 \n e.g.
    ...                 \n | BBU Upgrade from Web | ${package}=${EMPTY} |  ${pre_version}=${EMPTY} |
    [Arguments]         ${package}=${EMPTY}    ${pre_version}=${EMPTY}     ${target_pkg_type}=${EMPTY}    ${pkgflag}="R4_Daily_CI"
    Log To Console     Start download and install the package...
    ${upgrade_flag}=     Set Variable    ${True}
    IF    "${pre_version}" == "${EMPTY}"
        ${pre_version}=    Confd Get BBU Cur Version
    END
    ${package_cmd}=    BBU Get Package from Robot Cmd
    ${pkgflag_cmd}=    BBU Get pkgflag from Robot Cmd
    IF   "${package_cmd}" != ""
        ${package}=     Set Variable    ${package_cmd}
    END
    IF   "${pkgflag_cmd}" != ""
        ${pkgflag}=     Set Variable    ${pkgflag_cmd}
    END
    IF    "${pkgflag}"=="R4_Daily_CI"
        ${package}    ${packageurl}    ${md5sum}    NrLoadRequests.get_r4_daily_ci_package_info_py    package=${package}    pre_version=${pre_version}    target_pkg_type=${target_pkg_type}
    ELSE IF    "${pkgflag}"=="R4_2T2R"
        ${package}    ${packageurl}    ${md5sum}    NrLoadRequests.get_r4_2t2r_package_info_py    package=${package}    pre_version=${pre_version}    target_pkg_type=${target_pkg_type}
    ELSE
        Log To Console    The package web not exist, please check the pkgflag!
        ${package}=    Set Variable    ${EMPTY}
    END
    IF    "${package}" == "${EMPTY}"
        Log To Console    The version is latest or not found. No need to upgrade!
        ${upgrade_flag}=     Set Variable    ${False}
    ELSE
        Log To Console    Start to upgrade the version from ${pre_version} to ${package}
        NrLmtRequests.nr_create_and_save_session
        Log To Console    Down load package form url:${packageurl}
        NrLmtRequests.nr_download_network_package    ${packageurl}    ${md5sum}
        Log To Console    Install the package ...
        NrLmtRequests.nr_install_package    ${package}
        Log To Console       BBU upgrade steps execute end!
    END
    RETURN    ${upgrade_flag}    ${package}

BBU Upgrade from Local
    [Documentation]     Check the upgrade stage and status, defalut wait 40*180s = 120mins.
	...                 \n return:(status)
	...                 \n ${package}=d:\load\flexEzRAN-R4-Build04A-DM-ERU-1103-1708.tgz, should end with .tgz.

    ...                 \n e.g.
    ...                 \n | BBU Upgrade from Web | ${package_path}=${EMPTY} |
    [Arguments]         ${package_path}=${EMPTY}   ${md5sum}=${EMPTY}    ${pkgflag}="R4_Daily_CI"
    Log To Console     Start download and install the package...
    ${package}=        Evaluate     os.path.basename("${package_path}")
    Log To Console     package:${package}
    ${pre_version}=    Confd Get BBU Cur Version
    ${upgrade_flag}=     Set Variable    ${True}
    IF    "${package_path}" == "${EMPTY}" or "${md5sum}"=="${EMPTY}"
        Log To Console    No need to upgrade, not get the package path or md5sum.
        ${upgrade_flag}=     Set Variable    ${False}
    ELSE
        Log To Console    Start to upgrade the version from ${pre_version} to ${package}
        NrLmtRequests.nr_create_and_save_session
        Log To Console    Down load package form path:${package_path}
        NrLmtRequests.nr_download_local_package    ${package_path}    ${md5sum}
        Log To Console    Install the package ...
        NrLmtRequests.nr_install_package    ${package}
        Log To Console       BBU upgrade steps execute end!
    END
    RETURN    ${upgrade_flag}


BBU Put Nr Config Xml to Cur Slot
    [Documentation]     Put the case config to the config.
	...                 \n${ssh_index}=${bbu_index}   (String)-Switch Connection   {ssh_index}
	...                 \n return:(status)
    ...                 \n e.g.
    ...                 \n | BBU Put Config Nr Xml to Cur Slot | nr_xml_name=all-xxxx.xml |
    [Arguments]         ${ssh_index}=${bbu_index}    ${nr_xml_name}=${EMPTY}
    Log To Console      Try to put config from case to bbu...
    ${cur_version}=    Confd Get BBU Cur Version
    ${cur_slot} =      Confd Get BBU Cur Slot
    ${cur_confd_cdb_dir}=     Set Variable         ${cur_slot}confd/data_model_def/confd-cdb/${nr_xml_name}
    SSHLibrary.Switch Connection        ${ssh_index}
    ${config_file}=    bbu.get_case_config_xml_path_py    ${nr_xml_name}   ${SUITE SOURCE}   ${cur_version}
    IF    "${config_file}" != ""
        Log To Console        Put the config file to confd folder:${cur_confd_cdb_dir}
        SSHLibrary.Put File    ${config_file}    ${cur_confd_cdb_dir}
    ELSE
        Fail        Not Find the config xml file from case config folder.
    END
    SSHLibrary.Execute Command    command=sync
    sleep    2
    SSHLibrary.Execute Command    command=sync
    sleep    2
    SSHLibrary.Execute Command    command=sync
    sleep    2

BBU Load Upgrade From Web
    [Documentation]     Put the case config to the config.
	...                 \n${package}   package name
	...                 \n${pkgflag}   package branch
	...                 \n${pid_check_times}   check the pid is ok , recommand > 5
	...                 \n return:(status)
    ...                 \n e.g.
    ...                 \n | BBU Put Config Xml to Cur Slot | ${ssh_index}=${bbu_index} |
    [Arguments]         ${bbu}=${EMPTY}
    ...                 ${package}=${EMPTY}
    ...                 ${target_pkg_type}=${EMPTY}
    ...                 ${pkgflag}=R4_Daily_CI
    ...                 ${pid_check_times}=15
    ...                 ${has_lte}=0
    Log To Console    Start to upgrade load...
    Remove File     ${VER_DIR}/*.txt
    ${pre_topo}=    Confd Get Cur Topo Index List
    ${pre_version}=    Confd Get BBU Cur Version    save_name=ver_pre_test.txt
    ${pre_slot}=     Confd Get BBU Cur Slot
    ${pre_processes}=    BBU Get Processes
    Log To Console    pre_topo:${pre_topo}, pre_version:${pre_version}, pre_slot:${pre_slot}
    ${upgrade_flag}    ${package_upgrade}=    BBU Upgrade from Web    package=${package}    target_pkg_type=${target_pkg_type}    pkgflag=${pkgflag}
    IF    ${upgrade_flag} == ${True}
        Log To Console   Checck processes status after upgraded...
        BBU Is Processes PID Diff    pre_processes=${pre_processes}    has_lte=${has_lte}
        # recreate the bbu ssh connection
        Create BBU Server Ssh Connection
        ${res}=    BBU Check Processes Cycle     cycle_times=${pid_check_times}    has_lte=${has_lte}    stability=${True}
        IF    ${res}==${False}
            BBU Stop by systemctl
            BBU Start by systemctl
            ${res}=    BBU Check Processes Cycle     cycle_times=${pid_check_times}    has_lte=${has_lte}    stability=${True}
        END
        sleep                         60
        BBU Is Slot Change after Upgrade   pre_slot=${pre_slot}
        BBU Check EU RRU Topo Cycle    pre_topo=${pre_topo}
        ${aft_version}=    Confd Get BBU Cur Version    save_name=ver_aft_test.txt
        Log To Console     version after upgrade:${aft_version}
        Should Contain     ${package_upgrade}    ${aft_version}    The current version(${aft_version}) is not expect(${package_upgrade})!
        BBU Check Cells Status    cellids=${nr_cellids}
    ELSE
        Log To Console    Checck whitout upgraded!
        ${aft_version}=    Confd Get BBU Cur Version    save_name=ver_aft_test.txt
        BBU Check Processes Cycle     cycle_times=2    has_lte=${has_lte}
    END

BBU Collect logs
    [Documentation]     Collect the bbu logs.
	...                 \n${ssh_index}   SSH Index
	...                 \n return:(status)
    ...                 \n e.g.
    ...                 \n | BBU Collect logs | ${ssh_index}=${bbu_index} |
    [Arguments]         ${ssh_index}=${bbu_index}
    ${cur_slot}=        Confd Get BBU Cur Slot
    ${testtool}=        Set Variable    sh ${cur_slot}testlog/testtool/testtool.sh -c
    Switch Connection    ${ssh_index}
    SSHLibrary.Write     ${testtool}
    sleep                1
    ${output}=    SSHLibrary.Read
    FOR    ${i}    IN RANGE     600
        ${output_tmp}=    SSHLibrary.Read
        ${output}=        catenate    ${output}    ${output_tmp}
        ${flag}=          bbu.is_string_contain_py    ${output}    /home/logs/_log_
        IF    ${flag} == ${False}
            sleep    1
        ELSE
            Log To Console    BBU log save complete!
            BREAK
        END
    END
    Log To Console       ${output}

BBU Check Core
    [Documentation]     Check the bbu log have core or not.
	...                 \n${ssh_index}   SSH Index
	...                 \n return:(status)
    ...                 \n e.g.
    ...                 \n | BBU Check Core | ${ssh_index}=${bbu_index} |
    [Arguments]         ${ssh_index}=${bbu_index}
    ${cur_slot}=        Confd Get BBU Cur Slot
    ${testtool}=        Set Variable    sh ${cur_slot}testlog/testtool/testtool.sh -C
    Switch Connection    ${ssh_index}
    SSHLibrary.Write     ${testtool}
    sleep                10
    ${output}=           SSHLibrary.Read
    ${flag}=             bbu.is_string_contain_py    ${output}    core.
#    Log To Console       ${output}
    IF    ${flag} == ${True}
        Log    Core was found!    level=WARN    console=True
        Fail    [ ERROR ]Core was found!
    ELSE
        Log To Console    No core found.
    END
    RETURN   ${flag}

BBU Modify Default Config Name
    [Documentation]     Modify the default xml file name in active slot, such as cu.xml, du.xml
    ...                 \n output:cu.xml--, du.xml--
    ...                 \n e.g.
    ...                 | Confd Get Topo IP List |
#    [Arguments]        ${para_path}=all flexoran-5gnr software-manager software-slot
    ${cur_slot}=         Confd Get BBU Cur Slot
    Set Suite Variable    ${cur_confd_cdb_dir}     ${cur_slot}confd/data_model_def/confd-cdb/
    ${ssh_index}=        Create Ssh Connection      ${bbu_hostip}    ${bbu_hostuser}     ${bbu_hostpasswd}
    Switch Connection    ${ssh_index}
    SSHLibrary.Execute Command    command=mv ${cur_confd_cdb_dir}${/}cu.xml ${cur_confd_cdb_dir}${/}cu.xml--
    SSHLibrary.Execute Command    command=mv ${cur_confd_cdb_dir}${/}du.xml ${cur_confd_cdb_dir}${/}du.xml--
    SSHLibrary.Execute Command    command=mv ${cur_confd_cdb_dir}${/}phy.xml ${cur_confd_cdb_dir}${/}phy.xml--
    SSHLibrary.Execute Command    command=mv ${cur_confd_cdb_dir}${/}oam.xml ${cur_confd_cdb_dir}${/}oam.xml--
    SSHLibrary.Execute Command    command=mv ${cur_confd_cdb_dir}${/}lte.xml ${cur_confd_cdb_dir}${/}lte.xml--
    Ssh Close Connection    ${ssh_index}

BBU Nr Backup Cur Config
    [Documentation]     Back the current config and save to the case log.
    ...                 \n output:ver
    ...                 \n e.g.
    ...                 | Confd Backup Cur Config | path=/home/backup/xml |
    [Arguments]        ${backup_dir}=/home/backup/nr_backup
    ${cur_slot}=         Confd Get BBU Cur Slot
    Set Suite Variable    ${cur_confd_cdb_dir}     ${cur_slot}/confd/data_model_def/confd-cdb/
    ${ssh_index}=        Create Ssh Connection     ${bbu_hostip}    ${bbu_hostuser}     ${bbu_hostpasswd}
    Switch Connection    ${ssh_index}
    SSHLibrary.Execute Command    command=mkdir -p ${backup_dir}
    SSHLibrary.Execute Command    command=rm -rf ${backup_dir}/*.cdb
    SSHLibrary.Execute Command    command=rm -rf ${backup_dir}/*.db
    SSHLibrary.Execute Command    command=rm -rf ${backup_dir}/*.xml
#    @{files}=     SSHLibrary.List Directory    ${backup_dir}
#    ${output}=    Com Is List Contain Value    ${files}    NR_backup.xml
    Log To Console                Generate the xml file:NR_backup.xml
    SSHLibrary.Execute Command    confd_load -d -F p -W ${backup_dir}/NR_backup.xml    return_stdout=True
    SSHLibrary.Get File     ${backup_dir}/NR_backup.xml    ${NR_BACKUP_DIR}
    ${cfg_files}=    SSHLibrary.Execute Command    command=ls ${cur_slot}/confd/data_model_def/confd-cdb/
    ${res}=    bbu.is_config_xml_exist    ${cfg_files}
    IF    "${res}" == "${False}"
        SSHLibrary.Execute Command    command=rm -rf *.xml
        SSHLibrary.Execute Command    confd_load -d -F p -W ${cur_confd_cdb_dir}/NR_backup.xml    return_stdout=True
        sleep                         10
    END
    ${res}=    bbu.is_config_db_exist    ${cfg_files}
    IF    "${res}" == "${True}"
        SSHLibrary.Execute Command    command=cp ${cur_confd_cdb_dir}/*.cdb ${backup_dir}
        SSHLibrary.Execute Command    command=cp ${cur_confd_cdb_dir}/*.db ${backup_dir}
        # save back config to the case

        SSHLibrary.Get File     ${backup_dir}/*.db    ${NR_BACKUP_DIR}
        SSHLibrary.Get File     ${backup_dir}/*.cdb    ${NR_BACKUP_DIR}
    END
    Ssh Close Connection    ${ssh_index}
    Log To Console      Backup config successfull!

BBU Nr Save Case Config
    [Documentation]     Back the current config and save to the case log.
    ...                 \n output:ver
    ...                 \n e.g.
    ...                 | Confd Backup Cur Config | path=/home/backup/xml |
    [Arguments]        ${backup_dir}=/home/backup/nr_backup
    ${cur_slot}=         Confd Get BBU Cur Slot
    Set Suite Variable    ${cur_confd_cdb_dir}     ${cur_slot}/confd/data_model_def/confd-cdb/
    ${ssh_index}=        Create Ssh Connection     ${bbu_hostip}    ${bbu_hostuser}     ${bbu_hostpasswd}
    Switch Connection    ${ssh_index}
    # save current config to the case
    SSHLibrary.Get File     ${cur_confd_cdb_dir}/*.xml    ${NR_CFG_DIR}
    SSHLibrary.Get File     ${cur_confd_cdb_dir}/*.db    ${NR_CFG_DIR}
    SSHLibrary.Get File     ${cur_confd_cdb_dir}/*.cdb    ${NR_CFG_DIR}
    Ssh Close Connection    ${ssh_index}
    Log To Console      Save current config successfull!

BBU Restore Config
    [Documentation]     Restore the config xml file.
    ...                 \n e.g.
    ...                 | Confd Restore Config on BBU | path=/home/backup/xml |
#    [Arguments]        ${file}=/home/backup/xml/NR_backup.xml
    [Arguments]        ${config_file}=/home/backup/nr_backup/NR_backup.xml
    ${ssh_index}=        Create Ssh Connection      ${bbu_hostip}    ${bbu_hostuser}     ${bbu_hostpasswd}
    Switch Connection    ${ssh_index}
    Run Keyword And Continue On Failure    SSHLibrary.File Should Exist    ${config_file}
    ${output}    SSHLibrary.Execute Command    command= confd_load -d -l -r ${config_file}    return_stdout=True
    sleep        3
    Ssh Close Connection    ${ssh_index}
    Log To Console      Restore the xlm config file successfull!

BBU Recover Config xml to cur Folder
    [Documentation]     Copy the config xml file to the active slot confd-cdb folder.
    ...                 \n e.g.
    ...                 | Confd Copy Backup Config and db to Confd Folder | path=/home/backup/xml |
    [Arguments]        ${backup_dir}=/home/backup/nr_backup
    ${cur_slot}=         Confd Get BBU Cur Slot
    Set Suite Variable    ${cur_confd_cdb_dir}     ${cur_slot}/confd/data_model_def/confd-cdb/
    ${ssh_index}=        Create Ssh Connection      ${bbu_hostip}    ${bbu_hostuser}     ${bbu_hostpasswd}
    Switch Connection    ${ssh_index}
    ${cfg_files}=    SSHLibrary.Execute Command    command=ls ${backup_dir}
    ${res_xml}=    bbu.is_config_xml_exist    ${cfg_files}
    IF    "${res_xml}"=="${True}"
        SSHLibrary.Execute Command    command=rm -rf ${cur_confd_cdb_dir}/*.xml
        SSHLibrary.Execute Command    command=cp ${backup_dir}/NR_backup.xml ${cur_confd_cdb_dir}
    ELSE
        SSHLibrary.Execute Command    confd_load -d -F p -W ${cur_confd_cdb_dir}/NR_backup.xml    return_stdout=True
    END
#    ${res_db}=    bbu.is_config_db_exist    ${cfg_files}
#    SSHLibrary.Execute Command    command=rm -rf ${cur_confd_cdb_dir}/*.cdb
#    SSHLibrary.Execute Command    command=rm -rf ${cur_confd_cdb_dir}/*.db
#    IF    "${res_db}" == "${True}"
#        SSHLibrary.Execute Command    command=cp ${backup_dir}/*.cdb ${cur_confd_cdb_dir}
#        SSHLibrary.Execute Command    command=cp ${backup_dir}/*.db ${cur_confd_cdb_dir}
#    END


BBU Clear Cur db Files
    [Documentation]     clear the db files in current slot.
    ...                 \n e.g.
    ...                 | BBU Clear Cur db Files | path=/home/SlaveSlot/confd/data_model_def/clear_db.sh |
    ${cur_slot}=         Confd Get BBU Cur Slot
    ${cur_confd_data_model}=    Set Variable         ${cur_slot}/confd/data_model_def/clear_db.sh
    ${ssh_index}=        Create Ssh Connection      ${bbu_hostip}    ${bbu_hostuser}     ${bbu_hostpasswd}
    Switch Connection    ${ssh_index}
    SSHLibrary.Execute Command    command=sh ${cur_confd_data_model}
    sleep    2
    Ssh Close Connection    ${ssh_index}

BBU Clear Cur Config Files
    [Documentation]     clear the db and xml files in current slot.
    ...                 \n e.g.
    ...                 | BBU Clear Cur xml Files | path=/home/SlaveSlot/confd/data_model_def/confd-cdb/ |
    ${cur_slot}=         Confd Get BBU Cur Slot
    ${cur_confd}=    Set Variable         ${cur_slot}/confd/data_model_def/confd-cdb/
    ${ssh_index}=        Create Ssh Connection      ${bbu_hostip}    ${bbu_hostuser}     ${bbu_hostpasswd}
    Switch Connection    ${ssh_index}
    SSHLibrary.Execute Command    command=rm -rf ${cur_confd}/*.cdb
    sleep    1
    SSHLibrary.Execute Command    command=rm -rf ${cur_confd}/*.xml
    sleep    1
    SSHLibrary.Execute Command    command=rm -rf ${cur_confd}/*.db
    Ssh Close Connection    ${ssh_index}

