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
...  robot -t test_BBU_Collect_logs --variable CONFIGURATION:testsuite.config.bj_6_48 -v PKG:aaa -d d:/results testsuite/Beijing/OMC/template/test_bbu.robot

Resource          ${EXECDIR}/testsuite/resources/common.robot
Library           ${EXECDIR}/testsuite/libraries/selenium/omc/omc.py

Suite Setup         Run keywords     Suite Setup
...                 AND              Create BBU Server Ssh Connection
Test Setup          TestCase Setup
Test Teardown       TestCase Teardown
Suite Teardown      Suite Teardown

*** Variables ***
@{cellids}         0
@{pre_topo}    1.1    1.1+1    1.5

@{ues}        @{EMPTY}

*** Keywords ***
test_list
    [Arguments]    ${ues}
    FOR    ${ue}    IN    @{ues}
        Log To Console    ue:${ue}
        IF    ${ue} >= 8
            Log To Console    ue is good!
        END
    END

test_func_sub
    [Arguments]    ${ue}
    IF   @{ue} == @{EMPTY}
        Log To Console    good
    END

*** Test Cases ***
test_BBU_Get_Processes
    Log To Console      start check bbu processes ...
    BBU Get Processes


test_check_cells_stauts

    Log To Console     cellids:000000000:@{cellids}
    Log To Console      start to check the cells status...
    Check cells status

test_bbu_put_config_xml_to_cur_slot
    BBU Put Config Xml to Cur Slot




test_BBU_Check_Processes_Cycle
    BBU Check Processes Cycle    cycle_times=1    has_lte="1"

tesy_BBU_Check_EU_RRU_Topo
    BBU Check EU RRU Topo    pre_topo=["1.1+1", "1.1"]

test_BBU_Check_EU_RRU_Topo_Cycle
    BBU Check EU RRU Topo Cycle    pre_topo=${pre_topo}

test_BBU_Is_Processes_PID_Diff
    BBU Is Processes PID Diff    has_lte=0

test_BBU_Is_Slot_Change_after_Upgrade
    ${pre_slot}    Set Variable     /home/SlaveSlot/
    ${result}=    BBU Is Slot Change after Upgrade
    Log To Console     result:${result}

test_BBU_Check_Upgrade_Stage_and_Status
#    BBU Check Upgrade Stage and Status
    ${test}=    Set Variable    ""
    Log To Console    test: ${test}
    IF    ${test} == ""
        Log To Console    ok
    ELSE
        Log To Console    test is not empty
    END

test_BBU_Upgrade_from_Local
    ${package_path}=    Set Variable     D:\load\flexEzRAN-R4-Build05A-DM-ERU-1116-1529.tgz
    ${md5sum}=          Set Variable     1432ae5e3018aadeebc851994d267208
    BBU Upgrade from Local    package_path=${package_path}    md5sum=${md5sum}


test_BBU_Upgrade_from_Web
    ${package}=    Set Variable    flexEzRAN-R4-Build04A-DM-ERU-1103-1708.tgz
    BBU Upgrade from Web    package=${package}     pkgflag=R4_Daily_CI

test_BBU_Get_Package_from_Robot_Cmd
    ${ts}=    Set Variable    ${EMPTY}
    ${pkg}=    BBU Get Package from Robot Cmd
    Log To Console    pkg:${pkg}
    IF    "${ts}" != "${EMPTY}"
        Log To Console    "ts is not empty!"
    ELSE IF    "${ts}" == "${EMPTY}"
        Log To Console    "ts is empty!"
    END

test_BBU_Get_Processes_Num
    BBU Get Processes Num

test_BBU_Collect_logs
    BBU Collect logs

test_BBU_Check_Core
    ${test}    Set Variable    ${True}
    IF    ${test}
        Log To Console    ok--------------------
    END
#    BBU Check Core

test_BBU_Replane_by_Systemctl
    BBU Replane by Systemctl    has_lte=0    stability=${False}


test_BBU_Modify_Default_Config_Name
    BBU Modify Default Config Name

test_BBU_Nr_Backup_Cur_Config
    BBU Nr Backup Cur Config
    BBU Nr Save Case Config


test_BBU_Nr_Save_Case_Config
    BBU Nr Save Case Config

test_BBU_Clear_Cur_Config_Files
    BBU Clear Cur Config Files

test_BBU_Get_Processes_Test
    BBU Get Processes Test



test_func
    @{ues}=    Create List    @{EMPTY}
    test_func_sub    ${ues}

test_should_be_true
   ${res1}=    Create List    1.1    1.1+1    1.2    1.2+1
   ${res2}=    Create List    1.1    1.1+1    1.2+1    1.3
   ${res11}=   Evaluate   set(${res1})
   ${res22}=   Evaluate   set(${res2})
   Log To Console    res11:${res11}
   Log To Console    res22:${res22}
   IF    ${res22} >= ${res11}
       Log To Console    ok
   END

test_should_contain
   ${package}=    Set Variable    flexEzRAN-R4-Build06B-DM-ERU-0109-2021.tgz
   ${ver}=        Set Variable    flexEzRAN-R4-Build06B-DM-ERU-0109-2022
   Should Contain    ${package}    ${ver}    Check the current version(${ver}) is not expect(${package})!


test_get_length
   @{ues}=    Create List    1    2    3    4
   ${ll}=     Get Length     ${ues}
   ${len}=    Evaluate    int(4)
   Should Be Equal    ${ll}    ${len}    LTE UE:${ues},throughtput result should cantain 4 values.