*** Settings ***
Resource    connection.robot
Library     SSHLibrary

*** Keywords ***
Start Catch Wireshark log
    [Documentation]     execute ssh cmd and start to catch wireshark logs.
    ...                 \n${wireshark_name}=wirshark  (String)-command
	...                 \n${ssh_index}   (String)-Switch Connection   {ssh_index}
	...                 \n return:(String)-Command Output
    ...                 \n e.g.
    ...                 | Catch Wireshark log |  ${wireshark_name} | ${ssh_index} |
    [Arguments]    ${wireshark_name}=wireshark       ${ssh_index}=${bbu_index}
    ${ssh_index}=        Create Ssh Connection        ${bbu_hostip}    ${bbu_hostuser}     ${bbu_hostpasswd}
    Switch Connection    ${ssh_index}
    Execute Command      rm -rf /tmp/*.pcap*
    Start Command        tcpdump -v -i ${bbu_hosteth} -C 100 host ${bbu_hostip} -w /tmp/${wireshark_name}.pcap
#    SSHLibrary.Write     tcpdump -v -i ${bbu_hosteth} -w /tmp/${wireshark_name}.pcap
    sleep                1

Stop and Download Wireshark log
    [Documentation]     execute ssh cmd and stop to wireshark logs.
    ...                 \n e.g.
    ...                 | Catch Wireshark log |  ${wireshark_name} | ${ssh_index} |
    [Arguments]    ${wireshark_name}=wireshark       ${ssh_index}=${bbu_index}
    Switch Connection    ${ssh_index}
#    ${pid}=              Execute Command      ${ssh_index}      pgrep tcpdump
#                         Execute Command      ${ssh_index}      kill -2 ${pid}
    Execute Command      ps -ef | grep tcpdump | grep -v grep | awk '"'"'{print $2}'"'"' | xargs kill
    sleep                2
    SSHLibrary.Get File           /tmp/${wireshark_name}.pcap         ${TC_OUTPUT_DIR}${/}${wireshark_name}.pcap
    sleep                1

Download Wireshark Log
    [Documentation]     execute ssh cmd and catch wireshark logs.
    ...                 \n${wireshark_name}=wirshark  (String)-command
	...                 \n${ssh_index}   (String)-Switch Connection   {ssh_index}
	...                 \n return:(String)-Command Output
    ...                 \n e.g.
    ...                 | Download Wireshark Log | ${wireshark_name} | ${ssh_index} |
    [Arguments]    ${wireshark_name}=wireshark       ${ssh_index}=${bbu_index}
    Switch Connection    ${ssh_index}
    SSHLibrary.Get File           /tmp/${wireshark_name}.pcap         ${TC_OUTPUT_DIR}${/}${wireshark_name}.pcap

Convert Wireshark log to Txt
    [Documentation]     execute ssh cmd and catch wireshark logs.
    ...                 \n${wireshark_name}=wirshark  (String)-command
	...                 \n${filter}   (String)- filter for tshark convert.
	...                 \n return:(String)-Command Output
    ...                 \n e.g.
    ...                 | Convert Wireshark log to Text | ${wireshark_name} |
    [Arguments]    ${wireshark_name}=wireshark    ${filter}=""
    Run     tshark -r ${TC_OUTPUT_DIR}${/}${wireshark_name}.pcap -V -Y ${filter} > ${TC_OUTPUT_DIR}${/}${wireshark_name}.txt
