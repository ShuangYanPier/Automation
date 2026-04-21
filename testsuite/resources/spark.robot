*** Settings ***
Library           Collections

Resource          connection.robot
Library           ${EXECDIR}${/}testsuite/libraries/spark/spark.py
#Library           ${EXECDIR}${/}testsuite/libraries/ClientSpark.py
*** Variables ***
@{task_BandwidthTest}      Bandwidth Test
@{task_dl_ul_ftp}          FTP下载    ftp上传
@{task_ping}               Ping
@{ue_list}



*** Keywords ***
# ========================Common=======================
spark_is_in_lst
    [Documentation]     check the value is in the list or not
    [Arguments]    ${value}=1      ${lst}=[1, 2]
    ${res}=     is_in_lst    ${value}    ${lst}
    RETURN    ${res}



generate_ue_list
    [Documentation]     Generate a list from start index to end index-1, default generate 1-16
	...                 \n${start_index}         (String)-start ue id
	...                 \n${end_index}         (String)-end ue id
    ...                 \n e.g.
    ...                 \n generate_ue_list         ${start_index}    ${end_index}
    [Arguments]    ${start_index}=1      ${enc_index}=17
    FOR    ${i}    IN RANGE    ${start_index}   ${enc_index}
        Append To List    ${ue_list}    ${i}
    END
#    Log To Console    ue_list:${ue_list}
    [Return]    ${ue_list}

random_choice_ueid_from_ue_list
    [Documentation]     choice one ue id form given ue id list. default,choice from 1 to 4
	...                 \n${ue_list}         (list)- ue ids
    ...                 \n e.g.
    ...                 \n random_choice_ueid_from_ue_list         ${ue_list}    ${end_index}
    [Arguments]    ${ue_list}=[1, 2, 3, 4]
    ${ue_id}=     Evaluate      random.choice(${ue_list})
#    Log To Console    ue_id:${ue_id}
    [Return]    ${ue_id}


spark_autoCheck
    autoCheck

spark_startOneLog
    [Arguments]    ${ue_id}=1
    @{log_file}=    startOneLog     ${ue_id}
#    Log To Console    log_file:${log_file}
    RETURN    ${log_file}

spark_lockBand
    [Arguments]    ${ue_id}=1   ${bandStr}=41    ${netType}=8
    [Documentation]    netType:高通不支持该字段，海思： 0:"5G NSA", 8:"5G SA",3:"4G", 2:"3G", 1:"2G", 11:"5G SA + LTE"
    lockBand    ${ue_id}   ${bandStr}    ${netType}

spark_lte_lockCell
    [Arguments]    ${ue_id}=1   ${bandStr}=41    ${netType}=8
    lockCell    ${ue_id}   ${bandStr}    ${netType}

spark_lte_unlockCell
    [Arguments]    ${ue_id}=1    ${EARFCN}=1300    ${pci}=1
    unlockCell    ${ue_id}    ${EARFCN}    ${pci}

spark_getUeCellPCI
    [Arguments]    ${ue_id}=1
    FOR    ${i}    IN RANGE    1    4
        ${rsp}=   getUeCellPCI    ${ue_id}
        Exit For Loop If        ${rsp} != ""
    END
    RETURN    ${rsp}

spark_startTestByName
    [Arguments]    ${ue_id}=1    ${taskList}=["udp_ul"]
    Log To Console    UE ID:${ue_id},taskList:${taskList}
    startTestByName      ueid=${ue_id}    taskList=${taskList}

spark_getUeIP
    [Arguments]    ${ue_id}=1    ${anp}=cmnet
    ${rsp}=    getPDUInfo_ip    ${ue_id}    ${anp}
    RETURN    ${rsp}


spark_stopTest
    [Arguments]    ${ue_id}=1
    stopTest    ${ue_id}

spark_stopOneLog
    [Arguments]    ${ue_id}=1
    stopOneLog    ${ue_id}

spark_outPutLTEResult
    [Arguments]    ${ue_id}=1
    ${rsp}=    outPutLTEResult    ${ue_id}
    RETURN    ${rsp}

spark_getDlUdpResult
    [Arguments]    ${ue_id}=1
    ${rsp}=    getDlUdpResult    ${ue_id}
    RETURN    ${rsp}

spark_connectEQ
    [Documentation]     ConnectEQ for all UEs
    ...                 \n e.g.
    ...                 \n spark_connectEQ
    FOR    ${i}    IN RANGE    1   4
        Log To Console          ${\n}Try to ConnectEQ, times: ${i}
        ${rsp}=    connectEQ
#        Log To Console         rsp:${rsp}
        Run Keyword If          ${rsp}==0    Run Keywords     Log To Console    ConnectEQ Success!
        ...                                          AND     Exit For Loop
        Continue For Loop If    ${rsp}!=0
    END

spark_disConnectEQ
    [Documentation]     disConnectEQ for all UEs
    ...                 \n e.g.
    ...                 \n spark_connectEQ
    FOR    ${i}    IN RANGE    1   4
        Log To Console          ${\n}Try to disconnectEQ, times: ${i}
        ${rsp}=    disConnectEQ
#        Log To Console          rsp:${rsp}
        Run Keyword If          ${rsp}==0    Run Keywords     Log To Console    disConnectEQ Success!
        ...                                           AND     Exit For Loop
        Continue For Loop If    ${rsp}!=0
    END

spark_powerOn
    [Documentation]     powerOn the UE.
    ...                 \n${ue_id}         (list)- ue id
    ...                 \n e.g.
    ...                 \n spark_connectEQ
    [Arguments]    ${ue_id}=1
    FOR    ${i}    IN RANGE    1   4
        Log To Console          ${\n}Try to powerOn ue:${ue_id}, times: ${i}
        ${rsp}=    powerOn      ${ue_id}
#        Log To Console          rsp:${rsp}
        Run Keyword If          ${rsp}==0    Run Keywords     Log To Console    powerOn UE: Success!
        ...                                           AND     Exit For Loop
        Continue For Loop If    ${rsp}!=0
    END

spark_powerOff
    [Documentation]     powerOff the UE.
    ...                 \n${ue_id}         (list)- ue id
    ...                 \n e.g.
    ...                 \n spark_powerOff
    [Arguments]    ${ue_id}=1
    FOR    ${i}    IN RANGE    1   3
        Log To Console          ${\n}Try to powerOff ue:${ue_id}, times: ${i}
        ${rsp}=    powerOff     ${ue_id}
        Run Keyword If          ${rsp}==0    Log To Console    powerOff UE: Success!
        Exit For Loop If        ${rsp}==0
        Continue For Loop If    ${rsp}!=0
    END

spark_powerOffwithSleep
    [Documentation]     powerOff for all UEs
    ...                 \n${ue_id}         (list)- ue id
    ...                 \n e.g.
    ...                 \n spark_powerOff
    [Arguments]    ${ue_id}=1    ${sleep_dur}=2
    powerOffwithSleep    ueid=${ue_id}    sleep_dur=${sleep_dur}

spark_rrc_status
    [Documentation]     spark_rrc_status
    ...                 \n${ue_id}         (list)- ue id
    ...                 \n e.g.
    ...                 \n spark_rrc_status
    [Arguments]    ${ue_id}=1
    ${result}=    getRRCStatus    ${ue_id}
    [Return]      ${result}

# ======================================at cmd==========================================

spark_get_ue_ip_by_at_cmd
    [Documentation]    Get ue ip by at command "At+gtrndis?"
    ...                 \n${ue_id}         (list)- ue id
    ...                 \n e.g.
    ...                 \n spark_rrc_status
    [Arguments]    ${ue_id}=1    ${cmd}=At+gtrndis?
    ${result}=    getUEIPbyATCmd    ${ue_id}
    Log To Console      ue ip:${result}
    [Return]      ${result}

spark_poweroff_by_at_cmd
    [Documentation]    Get ue ip by at command "AT+CFUN=0"
    ...                 \n${ue_id}         (list)- ue id
    ...                 \n e.g.
    ...                 \n spark_rrc_status
    [Arguments]    ${ue_id}=1
    ${rsp}=    execPoweroffbyATCmd    ${ue_id}
    sleep      2
    RETURN    ${rsp}

spark_poweron_by_at_cmd
    [Documentation]    Get ue ip by at command "AT+CFUN=1"
    ...                 \n${ue_id}         (str)- ue id
    ...                 \n e.g.
    ...                 \n spark_rrc_status
    [Arguments]    ${ue_id}=1
    ${rsp}=    execPoweronbyATCmd
    sleep      2
    RETURN    ${rsp}

spark_ue_restart_by_at_cmd
    [Documentation]    Get ue ip by at command "AT+CFUN=0,1"
    ...                 \n${ue_id}         (str)- ue id
    ...                 \n e.g.
    ...                 \n spark_rrc_status
    [Arguments]    ${ue_id}=1
    ${rsp}=    execUeRestartbyATCmd    ${ue_id}
    sleep      2
    RETURN    ${rsp}

spark_nr_lockcell_by_at_cmd
    [Documentation]    Lock nr ue frequency and pci. <是否执行0/1><模式NR-1，LTE-0><0><频点><PCI><0 SCS15KHZ 1 SCS30KHZ><50+Band号>
    ...                 \n${ue_id}         (str)- ue id
    ...                 \n e.g. nr:1,1,0,504990,48,1,5041
    ...                 \n spark_nr_lockband_by_at_cmd
    [Arguments]    ${ue_id}=1    ${fre}=504990   ${pci}=48    ${scs}=1    ${band}=41
    execNrLockcellbyATCmd    ueid=${ue_id}    fre=${fre}    pci=${pci}     scs=${scs}    band=${band}


spark_lte_lockcell_by_at_cmd
    [Documentation]    Lock lte ue fre and pci. <是否执行0/1><模式NR-1，LTE-0><0><频点><PCI>
    ...                 \n${ue_id}         (str)- ue id
    ...                 \n e.g. lte:1,0,0,1300,52
    ...                 \n spark_nr_lockband_by_at_cmd
    [Arguments]    ${ue_id}=1    ${fre}=1300   ${pci}=52
    execLteLockcellbyATCmd    ueid=${ue_id}    fre=${fre}    pci=${pci}

spark_lock_band_sa_by_at_cmd
    [Documentation]    Lock SA band. AT+GTACT=14,,,5028;锁band n28   NR-RAN，即SA模式
    ...                 \n${ue_id}         (str)- ue id
    ...                 \n e.g. lte:1,0,0,1300,52
    ...                 \n spark_nr_lockband_by_at_cmd
    [Arguments]    ${band}=5041
    execLockbandSAbyATCmd    band=${band}

spark_lock_band_nsa_by_at_cmd
    [Documentation]    Lock NSA band. AT+GTACT=17,,,103,5028;锁LTE b3和NR n28
    ...                 \n${ue_id}         (str)- ue id
    ...                 \n e.g. lte:1,0,0,1300,52
    ...                 \n spark_nr_lockband_by_at_cmd
    [Arguments]    ${band}=103,5041
    execLockbandNSAbyATCmd    band=${band}

# ======================================spark log==========================================

spark_export_message_detail
    [Documentation]    Export the log from saf to xml.
    ...                 \n${log_saf}         string
    ...                 \n e.g.
    ...                 \n spark_export_message_detail
    [Arguments]    ${log_saf}=${EMPTY}
    ${rsp}    ${log_xml_name}    exportMessageDetail     ${log_saf}
    RETURN    ${log_xml_name}

spark_get_events_details
    [Documentation]     Check the bbu log have core or not.
	...                 \n${ue_id}
	...                 \n return:(list)
    ...                 \n e.g.
    ...                 \n | spark_get_events_details | ue_id=${ue_id} |
    [Arguments]         ${ue_id}=${ue_id}
    ${event_lst}    ${event_fail}    getEventsDetails    ${ue_id}
    RETURN    ${event_lst}    ${event_fail}

spark_copy_ue_saf_file
    [Documentation]     Copy the ue l3 log from spark pc to local.
	...                 \n${ue_id}
	...                 \n return:(list)
    ...                 \n e.g.
    ...                 \n | spark_copy_ue_xml_file | ue_id=${ue_id} |
    [Arguments]         ${ue_saf_name}=${EMPTY}    ${ue_xml_local}=${UE_LOG_DIR}
#    ${xml_path_spark}=    spark.get_ue_l3_xml_py    ${ue_xml_spark}
    ${xml_path_spark}=     Set Variable     \\\\${spark_ip}\\autoLogs\\${ue_saf_name}
    Copy File      ${xml_path_spark}       ${UE_LOG_DIR}${/}${ue_saf_name}

spark_copy_ue_xml_file
    [Documentation]     Copy the ue l3 log from spark pc to local.
	...                 \n${ue_id}
	...                 \n return:(list)
    ...                 \n e.g.
    ...                 \n | spark_copy_ue_xml_file | ue_id=${ue_id} |
    [Arguments]         ${ue_xml_name}=${EMPTY}    ${ue_xml_local}=${UE_LOG_DIR}
#    ${xml_path_spark}=    spark.get_ue_l3_xml_py    ${ue_xml_spark}
    ${xml_path_spark}=     Set Variable     \\\\${spark_ip}\\autoLogs\\${ue_xml_name}
    Copy File      ${xml_path_spark}       ${UE_LOG_DIR}${/}${ue_xml_name}


# ======================================lte==========================================
spark_getUeCellPCI4lte
    [Arguments]    ${ue_id}=1
    FOR    ${i}    IN RANGE    1    4
        ${rsp}=   getUeCellPCI4lte    ${ue_id}
        Exit For Loop If        ${rsp} != ""
    END
    RETURN    ${rsp}




# ======================================Function==========================================
poweroff_ues
    [Arguments]    ${ues}
    Log To Console    Try to power off ues before case test...
    FOR    ${ue}   IN     @{ues}
        ${res}=     spark_rrc_status    ${ue}
        Log To Console    ue:${ue} rrc status:${res}
        IF    ${res} not in [7, 255]
            spark_powerOff      ${ue}
        END
        sleep        1
    END

ue_restart_by_power
    [Documentation]    Use powerOff/powerOn restart ue.
	[Arguments]    ${ues}
    Log To Console    Restart spark ue by power on/off...
    FOR    ${ue}     IN     @{ues}
        Log To Console    restart ue:${ue}
        spark_powerOff    ${ue}
        sleep             2
        spark_powerOn    ${ue}
    END
    is_ues_rrc_connected       ${ues}

ue_restart_by_at_cmd
    [Documentation]    Use at+cfun=15 restart ue.
    [Arguments]    ${ues}
    Log To Console    Restart spark ue...
    FOR    ${ue}     IN     @{ues}
        Log To Console    restart ue:${ue}
        spark_ue_restart_by_at_cmd    ${ue}
        sleep     1
    END
    is_ues_rrc_connected       ${ues}

is_ues_rrc_connected
    [Arguments]    ${ues}
    Log To Console    Start loop checking UE RRC status...
    FOR    ${i}     IN RANGE   10
        ${is_not_connected}=    Set Variable    ${False}
        FOR    ${ue}     IN     @{ues}
            ${res}=     spark_rrc_status    ${ue}
            IF    ${res} != 4
                ${is_not_connected}=    Set Variable    ${True}
            END
        END
        IF    ${is_not_connected} == ${True}
            sleep   10
        END
    END

check_ues_rrc_status_and_restart
    [Documentation]        0 Inactive, 1 Idle Not Camped,2 Idle Camped,3 Connecting (RRC Request),
    ...                    4 Connected (RRC Complete),5 Suspended,6 IRAT To LTE Started,7 Closing,255 Unknow
    [Arguments]    ${ues}
    ${is_not_rrc}=    Set Variable    ${False}
    FOR    ${i}     IN RANGE   2
        FOR    ${ue}     IN     @{ues}
            ${res}=     spark_rrc_status    ${ue}
            Log To Console    ue:${ue} rrc status:${res}
            IF    ${res} != 4
                IF    ${i}==0
                    spark_ue_restart_by_at_cmd    ${ue}
                END
                IF    ${i}==1
                    spark_powerOff    ${ue}
                    sleep             2
                    spark_powerOn    ${ue}
                END
                ${is_not_rrc}=    Set Variable    ${True}
                Sleep    2
            END
        END
        IF    ${is_not_rrc} == ${True}
            is_ues_rrc_connected       ${ues}
        END
    END

check_nr_ue_pci_and_restart_ue
    [Documentation]        Check the NR ue get the PCI or not, if not get the pci then restart the ue.
    [Arguments]    ${nr_ues}
    ${is_restart}=    Set Variable    ${False}
    FOR    ${ue}     IN     @{nr_ues}
        ${pci}=    spark_getUeCellPCI    ${ue}
        ${pci}=    Evaluate    int(${pci})
        ${res}=    spark_is_in_lst    ${pci}    ${nr_pci_lst}
        IF    ${res} == ${False}
            spark_powerOff    ${ue}
            sleep             2
            spark_ue_restart_by_at_cmd    ${ue}
            ${is_restart}=    Set Variable    ${True}
        END
    END
    IF    ${is_restart} == ${True}
        sleep       60
    END

check_LTE_ue_pci_and_restart_ue
    [Documentation]        Check the LTE ue get the PCI or not, if not get the pci then restart the ue.
    [Arguments]    ${lte_ues}
    ${is_restart}=    Set Variable    ${False}
    FOR    ${ue}     IN     @{lte_ues}
        ${pci}=    spark_getUeCellPCI4lte    ${ue}
        ${pci}=    Evaluate    int(${pci})
        ${res}=    spark_is_in_lst    ${pci}    ${lte_pci_lst}
        IF    ${res} == ${False}
            spark_powerOff    ${ue}
            sleep             2
            spark_ue_restart_by_at_cmd    ${ue}
            ${is_restart}=    Set Variable    ${True}
        END
    END
    IF    ${is_restart} == ${True}
        sleep       60
    END

start_ues_log
    [Arguments]     ${ues}
    Set Suite Variable    @{ue_log_names}    @{EMPTY}
    FOR    ${ue}    IN     @{ues}
        Log To Console        UE ${ue} start log...
        @{logFile}    spark_startOneLog    ${ue}
        Append To List    ${ue_log_names}    ${logFile[1]}
    END

collect_ues_log
    FOR    ${log}    IN    @{ue_log_names}
        ${xml_name}=    spark_export_message_detail    ${log}
        sleep                          1
        spark_copy_ue_saf_file         ${log}
        sleep                          1
        spark_copy_ue_xml_file         ${xml_name}
        sleep                          1
    END

lockcell_lte_ues
    [Documentation]    Lock frequency and pci
    [Arguments]     ${lte_ues}
    FOR    ${ue}    IN     @{lte_ues}
        Log To Console    LTE UE:${ue} lock cell.
        spark_lte_lockcell_by_at_cmd    ue_id=${ue}    fre=${lte_fre}   pci=${lte_pci}
    END

lockband_nr_ues
        [Arguments]     ${nr_ues}
    FOR    ${ue}    IN     @{nr_ues}
        Log To Console    NR UE ${ue} lock band
        spark_lockBand    ${ue}    ${BandStr}    ${NRNetType}
        BuiltIn.Sleep     1
    END

verdict_lte_ues_throughput_and_bler
    [Arguments]     ${lte_ues}    ${thr_dl}=120    ${thr_ul}=60    ${bler_dl}=10    ${bler_ul}=10
    FOR    ${ue}    IN    @{lte_ues}
        @{UDPResult_LTE}    spark_outPutLTEResult    ${ue}
        log   result for lte ue=${ue}:${UDPResult_LTE}    # 返回的列表是平均值
        ${length}=    Get Length   ${UDPResult_LTE}
        ${len_setting}=    Evaluate    int(4)
        Should Be Equal    ${length}     ${len_setting}    LTE UE:${ue},throughtput result should cantain 4 values.
        should be true    ${UDPResult_LTE[0]} >= ${thr_dl}    LTE UE:${ue} DL throughput:${UDPResult_LTE[0]} Mpbs not meet the threshold:${thr_dl} Mpbs    # thrDLList
        should be true    ${UDPResult_LTE[1]} >= ${thr_ul}    LTE UE:${ue} UL throughput:${UDPResult_LTE[1]} Mpbs not meet the threshold:${thr_ul} Mpbs    # thrULList
        should be true    ${UDPResult_LTE[2]} < ${bler_dl}    LTE UE:${ue} DL bler:${UDPResult_LTE[2]} should less than the threshold:${bler_dl}%    # pDSCHBlerList
        should be true    ${UDPResult_LTE[3]} < ${bler_ul}    LTE UE:${ue} UL bler:${UDPResult_LTE[3]} should less than the threshold:${bler_ul}%    # pUSCHBlerList
    END
    Log To Console    Verdict the LTE ues throughput end.

verdict_nr_ues_throughput_and_bler
    [Arguments]     ${nr_ues}    ${thr_dl}=680    ${thr_ul}=176    ${bler_dl}=10    ${bler_ul}=10
    FOR    ${ue}    IN     @{nr_ues}
        @{UDPResult_NR}    spark_getDlUdpResult    ${ue}
        log    result for nr ue=${ue}:${UDPResult_NR}    # 返回的列表是平均值
        ${length}=    Get Length    ${UDPResult_NR}
        ${len_setting}=    Evaluate    int(4)
        Should Be Equal    ${length}    ${len_setting}    NR UE:${ue},throughtput result should cantain 4 values.
        should be true    ${UDPResult_NR[0]} >= ${thr_dl}    NR UE:${ue} DL throughput:${UDPResult_NR[0]} Mpbs not meet the threshold:${thr_dl} Mpbs    # thrDLList 608
        should be true    ${UDPResult_NR[1]} >= ${thr_ul}    NR UE:${ue} UL throughput:${UDPResult_NR[1]} Mpbs not meet the threshold:${thr_ul} Mpbs    # thrULList 118
        should be true    ${UDPResult_NR[2]} < ${bler_dl}    NR UE:${ue} DL bler:${UDPResult_NR[2]} should less than the threshold:${bler_dl}%    # pDSCHBlerList 10
        should be true    ${UDPResult_NR[3]} < ${bler_ul}    NR UE:${ue} UL bler:${UDPResult_NR[3]} should less than the threshold:${bler_ul}%    # pUSCHBlerList 10
    END
    Log To Console    Verdict the NR ues throughput end.

########################################################################################################################################################################

NR_PowerOffAndOn
    [Documentation]     powerOff the UE.
    ...                 \n${nr_ues}        (list)- ue id
    ...                 \n${BandStr}
    ...                 \n${NRNetType}
    ...                 \n spark_powerOff
    [Arguments]    ${nr_ues}=1    ${BandStr}=41    ${NRNetType}=8
    FOR    ${ue}    IN     @{nr_ues}
        powerOff     ${ue}
        BuiltIn.Sleep    1
        Log To Console    NR UE ${ue} lock band
        spark_lockBand    ${ue}    ${BandStr}    ${NRNetType}
        BuiltIn.Sleep     1
        powerOn     ${ue}
        BuiltIn.Sleep     10
        ${ueCellPCI}    getUeCellPCI    ${ue}
        log to console    UE ${UE} PCI is ${ueCellPCI}
    END

NR_PowerOff
    [Documentation]     powerOff the UE.
    ...                 \n${nr_ues}        (list)- ue id
    ...                 \n${BandStr}
    ...                 \n${NRNetType}
    ...                 \n spark_powerOff
    [Arguments]    ${nr_ues}=14
    FOR    ${ue}    IN     @{nr_ues}
        powerOff     ${ue}
        BuiltIn.Sleep    1
    END


#fiona add
stopUeLog
    stopLog

start_1ue_log      #fiona
    [Arguments]     ${ues}
    Set Suite Variable    @{ue_log_names}    @{EMPTY}
    FOR    ${ue}    IN     @{ues}
        Log To Console        UE ${ue} start log...
        @{logFile}    spark_startOneLog    ${ue}
        Append To List    ${ue_log_names}    ${logFile[1]}
    END
    [Return]    ${ue_log_names}[0]

copy_ue_saf_file
    [Documentation]     Copy the ue l3 log from spark pc to local.
	...                 \n${ue_id}
	...                 \n return:(list)
    ...                 \n e.g.
    ...                 \n | spark_copy_ue_xml_file | ue_id=${ue_id} |
    [Arguments]         ${ue_saf_name}=${EMPTY}    ${ue_xml_local}=${UE_LOG_DIR}
#    ${xml_path_spark}=    spark.get_ue_l3_xml_py    ${ue_xml_spark}
    ${xml_path_spark}=     Set Variable     \\\\${spark_ip}\\autoLogs\\${ue_saf_name}[0]
    Copy File      ${xml_path_spark}       ${UE_LOG_DIR}${/}${ue_saf_name}

copy_ue_xml_file
    [Documentation]     Copy the ue l3 log from spark pc to local.
	...                 \n${ue_id}
	...                 \n return:(list)
    ...                 \n e.g.
    ...                 \n | spark_copy_ue_xml_file | ue_id=${ue_id} |
    [Arguments]         ${ue_xml_name}=${EMPTY}    ${ue_xml_local}=${UE_LOG_DIR}
#    ${xml_path_spark}=    spark.get_ue_l3_xml_py    ${ue_xml_spark}
    ${xml_path_spark}=     Set Variable     \\\\${spark_ip}\\autoLogs\\${ue_xml_name}[0]
    Copy File      ${xml_path_spark}       ${UE_LOG_DIR}${/}${ue_xml_name}

collect_1ue_log
    [Arguments]    ${log}
    ${xml_name}=    spark_export_message_detail    ${log}
#    BuiltIn.Sleep                         1
#    spark_copy_ue_saf_file         ${log}
    BuiltIn.Sleep                         1
    #spark_copy_ue_xml_file         ${xml_name}[0]
    spark_copy_ue_xml_file         ${xml_name}
    BuiltIn.Sleep                          1
    #[Return]    ${xml_name}[1]
    [Return]    ${xml_name}