*** Settings ***
Library           Collections
Resource          connection.robot






*** Keywords ***
traffic_udp_dl_thr_start
    [Documentation]     start dl traffic from traffic server.
    ...                 \n${ue_id}         (list)- ue id
    ...                 \n iperf -u -c 30.2.67.1 -B 10.10.8.61 -p 5001 -b 300M -l 1360 -t 999999 -i 1 -C -P 3 > /tmp/xxx &
    ...                 \n e.g.
    ...                 \n spark_rrc_status
    [Arguments]    ${client}=30.2.67.1    ${bind}=10.10.8.61   ${bandwidth}= 10M    ${time}=999999    ${parallel}=3
    ...            ${len}=1360    ${port}=5001    ${interval}=1    ${ssh_index}=${udp_index}
    Switch Connection    ${ssh_index}
    ${iperf_cmd}         Set Variable    iperf -u -c ${client} -B ${bind} -b ${bandwidth} -t ${time} -l ${len} -p ${port} -i ${interval} -C -P ${parallel} >/tmp/${client} 2>&1 &
    Log To Console       iperf cmd:${iperf_cmd}
    Ssh Write Cmd        ${ssh_index}    ${iperf_cmd}
    sleep                1s


traffic_udp_dl_thr_stop
    [Documentation]     stop dl traffic from traffic server.
    ...                 \n${ue_id}         (list)- ue id
    ...                 \n ps -ef | grep iperf | grep -v grep | grep ip | awk '{print $2}' | xargs kill -9
    ...                 \n e.g.
    ...                 \n spark_rrc_status
    [Arguments]    ${grep_keyword}='30.0.67.1'    ${ssh_index}=${udp_index}
    Switch Connection    ${ssh_index}
    ${iperf_cmd}         Set Variable    ps -ef | grep iperf | grep -v grep | grep ${grep_keyword} | awk '{print $2}' | xargs kill -9
    Ssh Write Cmd        ${ssh_index}    ${iperf_cmd}
    sleep                1s

start_ues_ul_dl_udp_traffic
    [Documentation]    Use to start the ul or dl traffic
    ...                ${ues}  the ues that need to start traffic
    ...                ${ul}   List such as ['auto_UDP_UL_250M']
    ...                ${dl}   one parallel traffic by iperf from udp server
    ...                ${udp_bind}  The bind ip use to send the downlink udp traffic.
    ...                ${ssh_index}  The ssh index saved by suite setup.
    ...                ${parallel}  Number of the thread for the traffic.
    [Arguments]    ${ues}    ${ul}=@{EMPTY}     ${dl}=${EMPTY}    ${udp_bind}=${udp_server_bind_ip}    ${ssh_index}=${udp_index}    ${parallel}=5    ${len}=1360    ${port}=5001    ${interval}=1
    @{all_ue_ips}=    Create List    @{EMPTY}
    FOR    ${ue}    IN     @{ues}
        IF     @{ul} != @{EMPTY}
            spark_startTestByName    ${ue}    ${ul}
        END
        IF     "${dl}" != "${EMPTY}"
            ${ue_ip}=    spark_get_ue_ip_by_at_cmd    ${ue}
            Append To List        ${all_ue_ips}    ${ue_ip}
            Log To Console        UE IP:${ue_ip}
#            start_ue_dl_udp_traffic      ${ue_ip}    ${dl}    ${udp_bind}   ssh_index=${ssh_index}    parallel=${parallel}
            IF     "${ue_ip}"!="${EMPTY}"
                traffic_udp_dl_thr_start    ${ue_ip}    ${udp_bind}    ${dl}   ssh_index=${ssh_index}    parallel=${parallel}
            END
            sleep                        2
        END
    END
    RETURN    ${all_ue_ips}

stop_all_ues_ul_udp_traffic
#    [Arguments]    ${ues}
    Log To Console       Stop all ues ul traffic ...
    spark_stopTest       -1

stop_all_ues_dl_udp_traffic
    [Arguments]    ${ue_ips}=@{EMPTY}    ${ssh_index}=1
    FOR    ${ue_ip}    IN    @{ue_ips}
        traffic_udp_dl_thr_stop    ${ue_ip}    ssh_index=${ssh_index}
    END
