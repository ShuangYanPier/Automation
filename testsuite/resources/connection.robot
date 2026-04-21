*** Settings ***
Library               SSHLibrary


*** Keywords ***
Create Ssh Connection
    [Documentation]     open ssh connection and login, need colse later
	...                 \n${host}         (String)-host ip
	...                 \n${user}         (String)-user name
	...                 \n${password}     (String)-password
	...                 \n${expires}=30   (String)-command
	...                 \n${ssh_user_prompt}=$   (String)-SSH user prompt '\$' or '\#'
	...                 \n return:(String)-the index of this connection which can be used later to switch back to it
    ...                 \n e.g. ${ssh_index}  Create Ssh Connection         ${host}    ${user}    ${password}
    [Arguments]    ${host}    ${user}    ${password}    ${command}=ls       ${ssh_user_prompt}=${None}   ${port}=${22}    ${width}=1000    ${height}=9999    ${keep_alive_interval}=0
    ${ssh_index}            SSHLibrary.Open Connection         ${host}      timeout=30      prompt=${ssh_user_prompt}   port=${port}   width=${width}    height=${height}
    ${output}               SSHLibrary.Login                   ${user}        ${password}      ${keep_alive_interval}
    Should Contain          ${output}         Last login
    [Return]                ${ssh_index}

Ssh Execute Cmd
    [Documentation]     execute ssh cmd, need close
	...                 \n${ssh_index}   (String)-Switch Connection   {ssh_index}
	...                 \n${command}=ls  (String)-command
	...                 \n return:(String)-Command Output
    ...                 \n e.g. excute ssh cmd
    [Arguments]    ${ssh_index}         ${command}=ls
    SSHLibrary.Switch Connection        ${ssh_index}
    ${stdout}           ${stderr}       SSHLibrary.Execute Command       ${command}     return_stdout=${True}     return_stderr=${True}
    [Return]            ${stdout}    ${stderr}

Ssh Start Cmd
    [Documentation]     execute ssh cmd, need close
    ...                 \nstart ssh cmd, async mode, not waiting for response of cmd, need to close
	...                 \n${ssh_index}   (String)-Switch Connection   {ssh_index}
	...                 \n${command}=ls  (String)-command
	...                 \n return:(String)-Command Output
    ...                 \n e.g. Ssh Start Cmd
    [Arguments]    ${ssh_index}         ${command}=ls
    SSHLibrary.Switch Connection        ${ssh_index}
    SSHLibrary.Start Command            ${command}
    [Return]       ${ssh_index}

Ssh Write Cmd
    [Documentation]     execute ssh cmd with enter by the end.
    ...                 \nstart ssh cmd, async mode, not waiting for response of cmd, need to close
	...                 \n${ssh_index}   (String)-Switch Connection   {ssh_index}
	...                 \n${command}=ls  (String)-command
	...                 \n return:(String)-Command Output
    ...                 \n e.g. Ssh Write Cmd
    [Arguments]    ${ssh_index}         ${command}=ls
    SSHLibrary.Switch Connection        ${ssh_index}
    SSHLibrary.Write                    ${command}
    [Return]       ${ssh_index}

Ssh Close Connection
    [Documentation]     close ssh connection
	...                 \n${ssh_index}  (String)-Switch Connection   {ssh_index}
	...                 \n e.g. Ssh Close Connection              ${ssh_index}
    [Arguments]    ${ssh_index}
    SSHLibrary.Switch Connection        ${ssh_index}
    SSHLibrary.Close Connection

Ssh Close All Connections
	[Documentation]          close all ssh connection
	...                      \n e.g. Ssh Close Connection
	close all connections
	Log                      close all the connection successfully！
	sleep                    2s

