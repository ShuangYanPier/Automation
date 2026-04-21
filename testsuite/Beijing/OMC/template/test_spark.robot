*** Settings ***
Documentation
...  Case name: test_tl_info
...  Author: chuj@certusnet.com.cn
...  *How To execute test case:*
...  - cd d:/robot5g
...  debug the logical OK or Not
...  robot -t test_tl_info --dryrun --variable CONFIGURATION:testsuite.config.bj_10 -b log -d d:/results testsuite/Beijing/OMC
...  Run the case command:
...  robot -t test_tl_info --variable CONFIGURATION:testsuite.config.bj_10 -b log -L TRACE -d d:/results testsuite/Beijing/OMC
...  robot -t test_spark_startOneLog --variable CONFIGURATION:testsuite.config.bj_6_48 -d d:/results testsuite/Beijing/OMC/template/

Resource          ${EXECDIR}/testsuite/resources/common.robot
Library           ${EXECDIR}/testsuite/libraries/selenium/omc/omc.py

#Force Tags          BJ    OMC

Suite Setup         Run keywords     Suite Setup
...                 AND              Suite_Setup_Add
Test Setup          TestCase Setup
Test Teardown       TestCase Teardown
Suite Teardown      Suite Teardown

*** Variables ***
@{nr_pci}     48    49    50    51


*** Keywords ***
Suite_Setup_Add
    Create BBU Server Ssh Connection
#    Create UDP Server Ssh Connection
#    Create UDP Server1 Ssh Connection

*** Test Cases ***
test_spark_get_events_details
    ${event_lst}    ${event_fail}    spark_get_events_details    9
    Log To Console    event list:${event_lst}
    Log To Console    event_fail:${event_fail}


test_spark_rrc_status
    ${res}=    spark_rrc_status   1
    Log To Console    res:${res}
    IF    ${res} != 4
        Log To Console    not4
    ELSE
        Log To Console    is4
    END

test_spark_is_in_lst
    ${pci}=    Set Variable    48
#    ${pci}=    Evaluate    int(${pci})
    Log To Console    pci1:${pci}
    ${res}=    spark_is_in_lst    ${pci}    ${nr_pci}
    Log To Console    result:${res}
    IF    ${res} == ${False}
        Log To Console    pic not in!
    END

test_spark_startOneLog
    @{res}=    spark_startOneLog    2
    Log To Console    res:${res}
    @{ue_log_names}=   Create List    @{EMPTY}

test_base_for
    @{ues}    Create List     1    2
    FOR    ${i}     IN RANGE   2
        FOR    ${ue}     IN     @{ues}
            IF    ${i} == 0 and ${ue} == 1
                Log To Console    gooooood
            END
        END
    END


test_spark_get_ue_ip_by_at_cmd
    ${ue_ip}=    spark_get_ue_ip_by_at_cmd    16
    Log To Console    ue_ip:${ue_ip}
    IF    "${ue_ip}" == "${EMPTY}"
        Log To Console    okkkk
    END
