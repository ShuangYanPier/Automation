*** Settings ***
Resource          connection.robot
Library           ${EXECDIR}${/}testsuite/libraries/testline.py
Library           Collections

*** Variables ***


*** Keywords ***
#Get Tl Name
#    SshConnectionAndLogin    ${host}    ${username}    ${passwd}    ${alias}
#    ${output}    ${rc}    SshExecuteCmd    hostname | sed 's/-/_/g'
#    log to console    tl info: ${output}
#    SshConnectionClose
#    set suite variable    ${tl_name}    ${output}

Get Tl Info
#    [Arguments]    ${tl_name}
    [Documentation]    get the testline info from the run command variable "CONFIGURATION".
    &{output}      get_tl_info_py
#    log            tl info:${output}
    ${testType}    Evaluate    type(&{output})
#    log            output type:${testType}
    &{tl_tmp}      Convert Python Dictionary     ${output}
    Set Suite Variable     &{tl}    &{tl_tmp}
#    Set Global Variable    &{tl}    &{tl_tmp}

Convert Python Dictionary
    [Arguments]    ${python_dict}
    [Documentation]    Converts Python dictionary to Robot dictionary.
    @{keys}=    Get Dictionary Keys    ${python_dict}
    ${robot_dict}=    Create Dictionary
    FOR    ${key}    IN    @{keys}
        Set To Dictionary    ${robot_dict}    ${key}=${python_dict['${key}']}
    END
    [Return]    ${robot_dict}

