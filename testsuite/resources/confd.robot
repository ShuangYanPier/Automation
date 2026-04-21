*** Settings ***
Resource    connection.robot
Library     SSHLibrary
Library     String

Library    ${EXECDIR}/testsuite/libraries/confd.py

*** Keywords ***
split data for confd
    [Documentation]     Split the parameters by |.
    ...                 \n${para}=DU CELLCFG CELL 0 CELLULBWP 0 PRACHCFG PreambleRcvdTgtPwr|flexoran-5gnr device-manager DnPrefix
    ...                 \n e.g.
    ...                 | split data for confd | ${para} |
    [Arguments]         ${para_path}=${EMPTY}
    ${flag}=            Set Variable     |
    ${length}=          Get Length    ${para_path}
    @{para_lst}=        Run Keyword If    ${length} > 0    Split String    ${para_path}    ${flag}
    Log                 split data for confd->para_lst:@{para_lst}
    [Return]            ${para_lst}

confd show result parser
    [Documentation]     execute ssh bbu and exec confd command.
    ...                 \n${output}   (String)-show out put result.
    [Arguments]         ${output}=''    ${para_path}=flexoran-5gnr software-manager software-ctrl SystemCurrentVersion
    ${name}=            Set Variable    ''
    ${value}=           Set Variable    ''
    ${output}=          cut_redundancy_from_output_py    ${output}    ${para_path}
    ${output_num}=      String.Get Line Count    ${output}
    Log                 output line numbers:${output_num}
    ${no_entries}           confd.confd_is_string_contain_py        ${output}     No entries found
    ${has_error}            confd.confd_is_string_contain_py        ${output}     Error
    IF    ${no_entries}==${True}
        ${name}=                String.Fetch From Right       ${para_path}    ${SPACE}
        ${value}=               Set Variable                  ${EMPTY}
    ELSE IF    ${has_error}==${True}
        ${name}=                String.Fetch From Right       ${para_path}    ${SPACE}
        ${value}=               Set Variable                  ${EMPTY}
    ELSE IF    ${output_num} <= 3
        ${output}=              String.Get Line              ${output}    -2
        ${output}=              String.Split String  	     ${output}    ;
        ${name}=                String.Fetch From Left       ${output[0]}    ${SPACE}
        ${value}=               String.Replace String        ${output[0]}    ${name}${SPACE}    ${EMPTY}    count=1
        Log                     name:${name},value:${value}
    ELSE IF    ${output_num} > 3
        Log                     Multi lines output .....
        Log                     para path:${para_path}
        ${name}=                String.Fetch From Right       ${para_path}    ${SPACE}
        ${value}=               Set Variable                 ${output}
        Log                     name:${name}
    ELSE
        Log To Console    Error:Not get the parameter(${para_path})value!
    END
    ${output_lst}=              Create List    ${name}    ${value}
    [Return]                    ${output_lst}

confd cli write
    [Documentation]     execute exec confd command: confd_cli.
    Log                 Start confd_cli...
    SSHLibrary.Write    confd_cli
    sleep               0.5
    Set Client Configuration     prompt=>
    ${output}=          SSHLibrary.Read Until Prompt
#    ${output}=          SSHLibrary.Read
#    Log To Console      cli output:${output}
    should contain      ${output}       connected
#    Log To Console      confd confd_cli set successfully ...

confd configure write
    [Documentation]     execute exec confd command: configure.
    Log                 Start configure...
    SSHLibrary.Write    configure
    sleep               0.5
    Set Client Configuration     prompt=%
    ${output}=          SSHLibrary.Read Until Prompt
    should contain      ${output}       [ok]
#    Log To Console      confd configure set successfully...

confd show write
    [Documentation]     execute exec confd command: show or show all.
    [Arguments]        ${para_path}=flexoran-5gnr software-manager software-ctrl SystemCurrentVersion
    Log                 Show the parameter...
    SSHLibrary.Write    show ${para_path}
    sleep               0.5
    ${output}=	        Read Until               [ok]
    ${output1}=         SSHLibrary.Read          # use to read the lines after [ok]
#    Log To Console      Show the parameter successfully...
    [Return]            ${output}

confd set write
    [Documentation]     execute exec confd command: set.
    [Arguments]         ${para_path}=flexoran-5gnr software-manager software-ctrl SystemCurrentVersion
    Log                 Set the parameter...
#    Log To Console      para_path:${para_path}
    SSHLibrary.Write    set ${para_path}
    ${output}=    SSHLibrary.Read
    sleep         0.1
    FOR    ${i}    IN RANGE     20
        ${output_tmp}=    SSHLibrary.Read
        ${output}=        catenate    ${output}    ${output_tmp}
        ${linses}=          Get Lines Containing String    ${output}       [ok]
        ${line_num}=        Get Line Count    ${linses}
        IF    ${line_num} > 0
            Log    Set parameter SUCCESS...
            BREAK
        ELSE
            sleep    0.5
        END
    END

#    sleep               5
#    ${output}=          SSHLibrary.Read
#    ${linses}=          Get Lines Containing String    ${output}       [ok]
#    ${line_num}=        Get Line Count    ${linses}
#    Log To Console      line number:${line_num}
#    Run Keyword If      ${line_num} > 0    Log To Console    Set parameter SUCCESS...
#    ...                 ELSE               Log To Console    Set parameter FAIL...
#    Log To Console      Set the parameter successfully ...


confd delete write
    [Documentation]     execute exec confd command: delete.
    [Arguments]        ${para_path}=flexoran-5gnr software-manager software-ctrl SystemCurrentVersion
    Log                 Delete the parameter...
    SSHLibrary.Write    delete ${para_path}
    ${output}=    SSHLibrary.Read
    sleep         0.1
    FOR    ${i}    IN RANGE     20
        ${output_tmp}=    SSHLibrary.Read
        ${output}=        catenate    ${output}    ${output_tmp}
        ${linses}=          Get Lines Containing String    ${output}       [ok]
        ${line_num}=        Get Line Count    ${linses}
        IF    ${line_num} > 0
            Log    Delete parameter SUCCESS...
            BREAK
        ELSE
            sleep    0.5
        END
    END
#    sleep               5
#    ${output}=          SSHLibrary.Read
#    ${linses}=          Get Lines Containing String    ${output}       [ok]
#    ${line_num}=        Get Line Count    ${linses}
#    Log To Console      line number:${line_num}
#    Run Keyword If      ${line_num} > 0    Log To Console    Set parameter SUCCESS...
#    ...                 ELSE               Log To Console    Set parameter FAIL...

confd delete write wo check
    [Documentation]     execute exec confd command: delete.
    [Arguments]        ${para_path}=flexoran-5gnr software-manager software-ctrl SystemCurrentVersion
    Log                 Delete the parameter...
    SSHLibrary.Write    delete ${para_path}
    sleep               3

Confd Commit Write
    [Documentation]     execute exec confd command: commit.
    Log                 Commit parameter...
    SSHLibrary.Write    commit
        ${output}=    SSHLibrary.Read
    sleep         0.1
    FOR    ${i}    IN RANGE     20
        ${output_tmp}=    SSHLibrary.Read
        ${output}=        catenate    ${output}    ${output_tmp}
        ${linses}=          Get Lines Containing String    ${output}       [ok]
        ${line_num}=        Get Line Count    ${linses}
        IF    ${line_num} > 0
            Log    Commit parameter SUCCESS...
            BREAK
        ELSE
            sleep    0.5
        END
    END
    Run Keyword If      ${line_num} == 0    Log To Console    Commit parameter FAIL...
#    sleep               1
#    ${output}=          SSHLibrary.Read
#    ${linses}=          Get Lines Containing String    ${output}       [ok]
#    ${line_num}=        Get Line Count    ${linses}
#    Run Keyword If      ${line_num} > 0    Log To Console    Commit parameter SUCCESS...
#    ...                 ELSE               Log To Console    Commit parameter FAIL...


Confd Quit Write
    [Documentation]     execute exec confd command: quit.
    Log       Quite the confd...
    SSHLibrary.Write    quit
    Sleep               0.2
    SSHLibrary.Write    quit
    Sleep               0.2
#    Log To Console       Quite the successful...

confd show parameter
    [Documentation]     execute ssh bbu and exec confd command.
    ...                 \n${para_path}=flexoran-5gnr software-manager software-ctrl SystemCurrentVersion
    ...                 \n e.g.
    ...                 | confd show parameter | ${ssh_index} | ${para_path} |
    [Arguments]         ${para_path}=flexoran-5gnr software-manager software-ctrl SystemCurrentVersion
    ${ssh_index}=           Create Ssh Connection              ${bbu_hostip}    ${bbu_hostuser}     ${bbu_hostpasswd}
    Switch Connection       ${ssh_index}
    sleep                   1s
    confd cli write
    confd configure write
    ${output}=	            confd show write              ${para_path}
    ${output_lst}=          confd show result parser      ${output}    ${para_path}
    confd quit write
    Ssh Close Connection    ${ssh_index}
    Log To Console      Show the parameter successfully!
    [Return]    ${output_lst}

confd show parameter wo configure
    [Documentation]     execute ssh bbu and exec confd command.
    ...                 \n${para_path}=flexoran-5gnr software-manager software-ctrl SystemCurrentVersion
    ...                 \n e.g.
    ...                 | confd show parameter wo configure | ${para_path} |
    [Arguments]        ${para_path}=flexoran-5gnr software-manager software-ctrl SystemCurrentVersion
    ${ssh_index}=           Create Ssh Connection              ${bbu_hostip}    ${bbu_hostuser}     ${bbu_hostpasswd}
    Switch Connection       ${ssh_index}
    sleep                   1s
    confd cli write
    ${output}=	            confd show write              ${para_path}
    ${output_lst}=          confd show result parser      ${output}    ${para_path}
    SSHLibrary.Write    quit
    Sleep               0.2
    Ssh Close Connection    ${ssh_index}
    Log To Console      Show the parameter successfully!
    [Return]    ${output_lst}

confd show multi parameter
    [Documentation]     execute ssh bbu and exec confd command.
    ...                 \n${para_paths}    flexoran-5gnr software-manager software-ctrl SystemCurrentVersion
    ...                 \nShow result is list,eg.[['PreambleRcvdTgtPwr', '-76'], ['DnPrefix', 'CertusNet-DnPrefix']]
    ...                 \n e.g.
    ...                 | confd show multi parameter | ${para_path} |
    [Arguments]          ${para_paths}=flexoran-5gnr software-manager software-ctrl SystemCurrentVersion
    ${output_lst}=       Create List
    ${ssh_index}=        Create Ssh Connection              ${bbu_hostip}    ${bbu_hostuser}     ${bbu_hostpasswd}
    Switch Connection    ${ssh_index}
    sleep                1s
    confd cli write
    confd configure write
    Log To Console      Show  multi the parameter...
    ${para_paths_lst}=        split data for confd       ${para_paths}
    FOR                 ${para_path}    IN         @{para_paths_lst}
#        Log To Console             para_path:${para_path}
        ${output}=                 confd show write    ${para_path}
        ${output_lst_sub}=         confd show result parser      ${output}    ${para_path}
#        Log To Console             output_lst_sub:${output_lst_sub}
        Append To List             ${output_lst}    ${output_lst_sub}
    END
    confd quit write
    Ssh Close Connection    ${ssh_index}
    Log To Console      Show multi parameters successfully!
    [Return]    ${output_lst}

confd set parameter
    [Documentation]     execute ssh bbu and exec confd command to set parameter.
    ...                 \n${para_path}=flexoran-5gnr software-manager software-ctrl SystemCurrentVersion
    ...                 \n e.g.
    ...                 | confd set parameter | ${para_path} |
    [Arguments]         ${para_path}=DU CELLCFG CELL 0 CELLULBWP 0 PRACHCFG PreambleRcvdTgtPwr -76
    ${ssh_index}=           Create Ssh Connection              ${bbu_hostip}    ${bbu_hostuser}     ${bbu_hostpasswd}
    Switch Connection       ${ssh_index}
    sleep                   1s
    confd cli write
    confd configure write
    confd set write         ${para_path}
    confd commit write
    Confd Quit Write
    Ssh Close Connection    ${ssh_index}
    Log To Console      Set the parameter successfull!

confd set multi parameter
    [Documentation]     execute ssh bbu and exec confd command.
    ...                 \n${para_paths}=flexoran-5gnr software-manager software-ctrl SystemCurrentVersion
    ...                 \n${values} = CertusNet
    ...                 \n e.g.
    ...                 | confd set multi parameter | ${para_paths} | ${values} |
    [Arguments]         ${para_paths}=DU CELLCFG CELL 0 CELLULBWP 0 PRACHCFG PreambleRcvdTgtPwr|flexoran-5gnr device-manager DnPrefix
    ...            ${values}=-76|CertusNet1
    ${ssh_index}=        Create Ssh Connection              ${bbu_hostip}    ${bbu_hostuser}     ${bbu_hostpasswd}
    Switch Connection    ${ssh_index}
    sleep                1s
    confd cli write
    confd configure write
    Log To Console      Set the parameter...
    ${para_lst}=      split data for confd       ${para_paths}
    ${value_lst}=     split data for confd       ${values}
    ${len_path}=      Get Length               ${para_lst}
    ${len_value}=     Get Length               ${value_lst}
    Run Keyword If    ${len_path} != ${len_value}    Run keywords     Log To Console    The number of given xpath and modify value are not equal.
    ...                                                       AND     Fail
    FOR                 ${i}       IN RANGE     0     ${len_path}
        ${path}=            Set Variable    ${para_lst[${i}]} ${value_lst[${i}]}
#        Log To Console      Set para_path:${path}
        Confd Set Write     ${path}
    END
    Confd Commit Write
    Confd Quit Write
    Ssh Close Connection    ${ssh_index}
    Log To Console      Set multi parameters successfull!

confd add objects
    [Documentation]     execute ssh bbu and exec confd command.
    ...                 \n${para_paths}=flexoran-5gnr device-manager slot|flexoran-5gnr device-manager slot
	...                 \n${values} = 2|3
    ...                 | confd add objects | ${para_paths} | ${values} |
    [Arguments]        ${para_paths}=flexoran-5gnr device-manager slot|flexoran-5gnr device-manager slot
    ...            ${values}=2|3
    ${ssh_index}=        Create Ssh Connection              ${bbu_hostip}    ${bbu_hostuser}     ${bbu_hostpasswd}
    Switch Connection    ${ssh_index}
    sleep                1s
    confd cli write
    confd configure write
    Log To Console      Set the parameter...
    ${para_lst}=      split data for confd       ${para_paths}
    ${value_lst}=     split data for confd       ${values}
    ${len_path}=      Get Length               ${para_lst}
    ${len_value}=     Get Length               ${value_lst}
    Run Keyword If    ${len_path} != ${len_value}    Run keywords     Log To Console    The number of given xpath and modify value are not equal.
    ...                                                       AND     Fail
    FOR                 ${i}       IN RANGE     0     ${len_path}
        ${path}=            Set Variable    ${para_lst[${i}]} ${value_lst[${i}]}
#        Log To Console      set object para_path:${path}
        Confd Set Write     ${path}
        Sleep               0.5
    END
    Confd Commit Write
    Confd Quit Write
    Ssh Close Connection    ${ssh_index}
    Log To Console      Set multi parameters successfull!

confd add objects wo check
    [Documentation]     execute ssh bbu and exec confd command.
    ...                 \n${para_paths}=flexoran-5gnr device-manager slot|flexoran-5gnr device-manager slot
	...                 \n${values} = 2|3
    ...                 | confd add objects | ${para_paths} | ${values} |
    [Arguments]        ${para_paths}=flexoran-5gnr device-manager slot|flexoran-5gnr device-manager slot
    ...            ${values}=2|3
    ${ssh_index}=        Create Ssh Connection              ${bbu_hostip}    ${bbu_hostuser}     ${bbu_hostpasswd}
    Switch Connection    ${ssh_index}
    sleep                1s
    confd cli write
    confd configure write
    Log To Console      Set the parameter...
    ${para_lst}=      split data for confd       ${para_paths}
    ${value_lst}=     split data for confd       ${values}
    ${len_path}=      Get Length               ${para_lst}
    ${len_value}=     Get Length               ${value_lst}
    Run Keyword If    ${len_path} != ${len_value}    Run keywords     Log To Console    The number of given xpath and modify value are not equal.
    ...                                                       AND     Fail
    FOR                 ${i}       IN RANGE     0     ${len_path}
        ${path}=            Set Variable    ${para_lst[${i}]} ${value_lst[${i}]}
#        Log To Console      set object para_path:${path}
        SSHLibrary.Write    set ${path}
        Sleep               0.5
    END
    Confd Commit Write
    Confd Quit Write
    Ssh Close Connection    ${ssh_index}
    Log To Console      Set multi parameters successfull!

confd delete objects
    [Documentation]     execute ssh bbu and exec confd command.
    ...                 \n${para_paths}=flexoran-5gnr device-manager slot|flexoran-5gnr device-manager slot
	...                 \n${values} = 2|3
    ...                 \n e.g.
    ...                 | confd delete objects | ${para_path} |
    [Arguments]        ${para_paths}=flexoran-5gnr device-manager slot|flexoran-5gnr device-manager slot
    ...            ${values}=2|3
    ${ssh_index}=        Create Ssh Connection              ${bbu_hostip}    ${bbu_hostuser}     ${bbu_hostpasswd}
    Switch Connection    ${ssh_index}
    sleep                1s
    confd cli write
    confd configure write
    Log To Console      del the parameter...
    ${para_lst}=      split data for confd       ${para_paths}
    ${value_lst}=     split data for confd       ${values}
    ${len_path}=      Get Length               ${para_lst}
    ${len_value}=     Get Length               ${value_lst}
    Run Keyword If    ${len_path} != ${len_value}    Run keywords     Log To Console    The number of given xpath and modify value are not equal.
    ...                                                       AND     Fail
    FOR                 ${i}       IN RANGE     0     ${len_path}
        ${para_path}=            Set Variable    ${para_lst[${i}]} ${value_lst[${i}]}
#        Log To Console        para_path:${para_path}
        Confd Delete Write    ${para_path}
    END
    Confd Commit Write
    Confd Quit Write
    Ssh Close Connection    ${ssh_index}
    Log To Console      Set the parameter successfull!

confd delete objects wo check
    [Documentation]     execute ssh bbu and exec confd command.
    ...                 \n${para_paths}=flexoran-5gnr device-manager slot|flexoran-5gnr device-manager slot
	...                 \n${values} = 2|3
    ...                 \n e.g.
    ...                 | confd delete objects wo check | ${para_path} |
    [Arguments]        ${para_paths}=flexoran-5gnr device-manager slot|flexoran-5gnr device-manager slot
    ...            ${values}=2|3
    ${ssh_index}=        Create Ssh Connection              ${bbu_hostip}    ${bbu_hostuser}     ${bbu_hostpasswd}
    Switch Connection    ${ssh_index}
    sleep                1s
    confd cli write
    confd configure write
    Log To Console      del the objects...
    ${para_lst}=      split data for confd       ${para_paths}
    ${value_lst}=     split data for confd       ${values}
    ${len_path}=      Get Length               ${para_lst}
    ${len_value}=     Get Length               ${value_lst}
    Run Keyword If    ${len_path} != ${len_value}    Run keywords     Log To Console    The number of given xpath and modify value are not equal.
    ...                                                       AND     Fail
    FOR                 ${i}       IN RANGE     0     ${len_path}
        ${path}=            Set Variable    ${para_lst[${i}]} ${value_lst[${i}]}
#        Log To Console      para_path:${path}
        SSHLibrary.Write    delete ${path}
        sleep               5
    END
    Confd Commit Write
    Confd Quit Write
    Ssh Close Connection    ${ssh_index}
    Log To Console      Set the parameter successfull!


#  ===========================  function ===========================
Confd Get Topo Index List
    [Documentation]     Get the current and config topology index, then combine.
    ...                 \noutput:list
    ...                 \n e.g.
    ...                 | Confd Get Topo Index List |
    [Arguments]        ${para_path}=flexoran-5gnr device-manager slot 0 oran-device-topology
    @{result_cur}    Confd Get Cur Topo Index List    para_path=all ${para_path}
    @{result_cfg}    Confd Get Cfg Topo Index List    para_path=${para_path}
    ${output}=       confd.combine_topo_index_lst_py    ${result_cur}    ${result_cfg}
    Log To Console    The topo:${output}
    [Return]     ${output}

Confd Combine Topo Index List
    [Documentation]     Combine the topo index.
    ...                 \noutput:list
    ...                 \n e.g.
    ...                 | Confd Get Topo Index List |
    [Arguments]        ${topo1}    ${topo2}
    @{output}=       confd.combine_topo_index_lst_py    ${topo1}    ${topo2}
    Log To Console    The topo combined result:${output}
    [Return]     ${output}

Confd Get Cur Topo Index List
    [Documentation]     Get the current topology index.
    ...                 \noutput:list
    ...                 \n e.g.
    ...                 | Confd Get Cur Topo Index List |
    [Arguments]        ${para_path}=all flexoran-5gnr device-manager slot 0 oran-device-topology
    @{result}    confd show parameter wo configure   para_path=${para_path}
    ${output}    confd.get_topo_index_lst_py    ${result[1]}
    [Return]     ${output}

Confd Get Cfg Topo Index List
    [Documentation]     Get the config topology index.
    ...                 \noutput:list
    ...                 \n e.g.
    ...                 | Confd Get Cfg Topo Index List |
    [Arguments]        ${para_path}=flexoran-5gnr device-manager slot 0 oran-device-topology
    @{result}    confd show parameter    para_path=${para_path}
    ${output}    confd.get_topo_index_lst_py    ${result[1]}
    [Return]     ${output}

Confd Get Topo IP List
    [Documentation]     Get the current topology index.
    ...                 \noutput:list
    ...                 \n e.g.
    ...                 | Confd Get Topo IP List |
    [Arguments]        ${para_path}=all flexoran-5gnr device-manager slot 0 oran-device-topology
    @{result}    confd show parameter wo configure    para_path=${para_path}
    ${output}    confd.get_topo_index_lst_py    ${result[1]}
    [Return]     ${output}

Confd Get BBU Cur Version
    [Documentation]     Get the current version and save to ver_pre_test.txt
    ...                 \n output:ver
    ...                 \n e.g.
    ...                 | Confd Get Topo IP List |
    [Arguments]        ${para_path}=all flexoran-5gnr software-manager software-slot    ${save_name}=${EMPTY}
    @{result}    confd show parameter wo configure    para_path=${para_path}
    ${output}    confd.get_cur_slot_version_py        ${result[1]}
    IF    "${save_name}" != "${EMPTY}"
        OperatingSystem.Create File    ${TC_OUTPUT_DIR}${/}${save_name}    content=${output[1]}
        OperatingSystem.Create File    ${VER_DIR}${/}${save_name}    content=${output[1]}
    END
    [Return]     ${output[1]}

Confd Get BBU Cur Slot
    [Documentation]     Get the current slot by oam update when start the BS.
    ...                 \n output: current slot
    ...                 \n e.g.
    ...                 | Confd Get Topo IP List |
    [Arguments]        ${para_path}=all flexoran-5gnr software-manager software-slot
    @{result}    confd show parameter wo configure    para_path=${para_path}
    ${output}    confd.get_cur_slot_version_py        ${result[1]}
    [Return]     ${output[0]}

Confd Get BBU Cfg Slot
    [Documentation]     Get the config slot info.
    ...                 \n output: current slot
    ...                 \n e.g.
    ...                 | Confd Get Topo IP List |
    [Arguments]        ${para_path}=flexoran-5gnr software-manager software-slot
    @{result}    confd show parameter    para_path=${para_path}
    ${output}    confd.get_cur_slot_version_py        ${result[1]}
    [Return]     ${output[0]}

Confd Get Cur CellIds
    [Documentation]     Get the current version.
    ...                 \n output: current ids list
    ...                 \n e.g.
    ...                 | Confd Get Cur CellIds |
    [Arguments]        ${para_path}=all DU CELLCFG CELL CellId
    @{result}    confd show parameter wo configure    para_path=${para_path}
    @{output}    confd.get_cur_cellids_py        ${result[1]}
    [Return]     ${output}


