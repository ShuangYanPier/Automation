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
...  robot -t test_confd_show_parameter -L TRACE --variable CONFIGURATION:testsuite.config.bj_10 -d d:/results testsuite/Beijing/OMC/template/test_confd.robot

Resource          ${EXECDIR}/testsuite/resources/common.robot
Library           ${EXECDIR}/testsuite/libraries/selenium/omc/omc.py

#Force Tags          BJ    OMC

Suite Setup         Run keywords     Suite Setup
...                 AND              Create BBU Server Ssh Connection
Test Setup          TestCase Setup
Test Teardown       TestCase Teardown
Suite Teardown      Suite Teardown


*** Test Cases ***
test_split_confd_cmd
    @{result}=     split confd cmd    DU CELLCFG CELL 0 CELLULBWP 0 PRACHCFG PreambleRcvdTgtPwr -76|flexoran-5gnr device-manager DnPrefix CertusNet
#    split confd cmd    DU CELLCFG CELL 0 CELLULBWP 0 PRACHCFG PreambleRcvdTgtPwr -76|flexoran-5gnr device-manager DnPrefix CertusNet
    Log To Console    split result:@{result}

test_confd_multi_show
    Create BBU Server Ssh Connection
    ${result}    confd show multi parameter    para_paths=DU CELLCFG CELL 0 CELLULBWP 0 PRACHCFG PreambleRcvdTgtPwr|flexoran-5gnr device-manager DnPrefix
    Log To Console    result:${result}

test_confd_multi_set
    Create BBU Server Ssh Connection
    Log To Console         start to set.......
    confd set multi parameter    para_paths=DU CELLCFG CELL 0 CELLULBWP 0 PRACHCFG PreambleRcvdTgtPwr|flexoran-5gnr device-manager DnPrefix    values=-76|CertusNet-DnPrefix

test_confd_show_parameter_wo_configure
    Create BBU Server Ssh Connection
    ${result}    confd show parameter wo configure    para_path=all flexoran-5gnr device-manager slot 0 oran-device-topology
#    ${result}    confd show parameter wo configure    para_path=all flexoran-5gnr software-manager software-slot
    Log To Console    result:${result}


test_confd_config_delete_objects
#    ${result}    confd show parameter wo configure    para_path=all flexoran-5gnr device-manager slot 0 oran-device-topology
    ${result}    confd add objects    para_path=flexoran-5gnr device-manager slot|flexoran-5gnr device-manager slot    value=8|9
    Log To Console    add objects result:${result}
    ${result}    confd delete objects    para_path=flexoran-5gnr device-manager slot|flexoran-5gnr device-manager slot    value=8|9
    Log To Console    delete objects result:${result}*** Test Cases ***

test_confd_get_topo_index_list
    ${topo_lst}=      Confd Get Topo Index List
    Log To Console    topo:${topo_lst}

test_confd_get_topo_ip_list
    ${ip_lst}=      Confd Get Topo IP List
    Log To Console    ip lst:${ip_lst}

test_confd_get_bbu_cur_version
    ${ver}=      Confd Get BBU Cur Version
    Log To Console    vrsion:${ver}
    OperatingSystem.Create File    ${TC_OUTPUT_DIR}${/}ver_pre_test.txt    content=${ver}

test_Confd_create_backup_folder
    Confd Create Backup Folder on BBU

test_Confd_Backup_Cur_Config_on_BBU
    Confd Backup Cur Config on BBU    re_backup_flag=${True}

test_Confd_Backup_Cur_db_File_on_BBU
    Confd Backup Cur db File on BBU

test_Confd_restore_Config_on_BBU
    Confd restore Config on BBU

test_confd_set_parameter
    confd set parameter    flexoran-5gnr device-manager interfaces interface 49

test_confd_add_objects
    confd add objects    flexoran-5gnr device-manager interfaces interface    19

test_Confd_Get_Cur_CellIds
    ${cellids}=    Confd Get Cur CellIds
    Log To Console     cellids:${cellids}

test_confd_show_parameter
    ${name}  ${value}=    confd show parameter   flexoran-5gnr device-manager interfaces interface 99 ipv6-list 0 origin
    Log To Console    name:${name}, value:${value}1111
    IF    "${value}"!="${EMPTY}"
        confd set parameter    para_path=${xpath} ${value}
    END

test_Confd_Combine_Topo_Index_List
    @{pre}=    Create List    1.1    1.2    1.2+1
    @{cur}=    Confd Get Cfg Topo Index List
    Log To Console    current:${cur}
    ${result}=    Confd Combine Topo Index List    ${pre}    ${cur}
    FOR    ${index}     IN    @{result}
        Log To Console    The index:${index}
    END