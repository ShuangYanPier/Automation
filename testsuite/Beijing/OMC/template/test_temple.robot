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
...  robot -t test_tl_info -L TRACE --variable CONFIGURATION:testsuite.config.bj_10 -d d:/results testsuite/Beijing/OMC/template/

Resource          ${EXECDIR}/testsuite/resources/common.robot
Library           ${EXECDIR}/testsuite/libraries/selenium/omc/omc.py

#Force Tags          BJ    OMC

Suite Setup         Suite Setup
Test Setup          TestCase Setup
Test Teardown       TestCase Teardown
Suite Teardown      Suite Teardown



*** Variables ***
${wireshark_name}       wireshark_omc
${wireshark_filter}     "http and xml"

*** Keywords ***
Login OMC
    Log To Console         try t login omc
    omc.login              ${OMC_URL}    ${OMC_USERNAME}    ${OMC_PASSWD}
    sleep                  2

Open Parameter Query
    Log To Console         open parameter query page
    omc.device_manage_click
    omc.param_search_button_click
    omc.parameter_search_button_click
    omc.paramsearch_reset_click

Select TestLine
    omc.paramsearch_select_equipment_click
    omc.paramsearch_select_equipment_reset_click
    omc.paramsearch_select_equipment_clear_select_click
    omc.paramsearch_select_equipment_serial_number_input           ${tl_name_on_omc}
    omc.paramsearch_select_equipment_search_click
    omc.paramsearch_select_equipment_checkbox_click
    omc.paramsearch_select_equipment_close_click

Query value
    omc.paramsearch_parameter_name_input                Device.DeviceInfo.3GPPSpecVersion
    omc.paramsearch_rpc_method_value
    omc.paramsearch_search_click

test split confd cmd
    @{result}=     split confd cmd    DU CELLCFG CELL 0 CELLULBWP 0 PRACHCFG PreambleRcvdTgtPwr -76|flexoran-5gnr device-manager DnPrefix CertusNet
#    split confd cmd    DU CELLCFG CELL 0 CELLULBWP 0 PRACHCFG PreambleRcvdTgtPwr -76|flexoran-5gnr device-manager DnPrefix CertusNet
    [Return]    ${result}

*** Test Cases ***
test_tl_info
    ${result}    Get Timestamp String
    Log To Console      result${result}
    Log To Console      current suit folder:${TS_OUTPUT_DIR}
    Log To Console      Current testcase folder:${TC_OUTPUT_DIR}

test_wireshark
    Create BBU Server Ssh Connection
    Log To Console    Create bbu ssh connection complate
    Start Catch Wireshark log    ${wireshark_name}
    Log To Console    Start to catch wireshark log
    sleep             15
    Log To Console    Stop to catch wireshark log
    Stop Catch Wireshark log
    Log To Console    Download wireshark log to test pc
    Download Wireshark Log      ${wireshark_name}
    Log To Console    Convert wireshark log from pcap to txt
    Convert Wireshark log to Txt    ${wireshark_name}    ${wireshark_filter}

test_omc_device_info
    Log To Console         try t login omc
    omc.login              ${OMC_URL}    ${OMC_USERNAME}    ${OMC_PASSWD}
#    omc.change_to_eng
    # prepare the omc web, got parameter setting.
    omc.device_manage_click
    omc.device_info_click
    omc.device_info_search_open_up
    omc.device_info_search_device_name      ${tl_name_on_omc}
    omc.device_info_search_click
    omc.device_info_select_device
    omc.device_info_parameter_setting_en

    # start wireshark
    Create BBU Server Ssh Connection
    Log To Console    Create bbu ssh connection complate
    Start Catch Wireshark log    ${wireshark_name}
    sleep                        25
    Log To Console    Start to catch wireshark log

    # query omc value
    omc.fap_expand_all
    omc.fap_value_check              FAP.MRMgmt.Config.1.PrbNum
#    omc.close_browser
    sleep              1

    # stop wireshark
    Log To Console    Stop to catch wireshark log
    Stop Catch Wireshark log
    Log To Console    Download wireshark log to test pc
    Download Wireshark Log      ${wireshark_name}
    Log To Console    Convert wireshark log from pcap to txt
    Convert Wireshark log to Txt    ${wireshark_name}    ${wireshark_filter}

test_omc_query
    Login OMC
    Open Parameter Query
    Select TestLine
    # start wireshark
    Create BBU Server Ssh Connection
    Log To Console    Create bbu ssh connection complate
    Start Catch Wireshark log    ${wireshark_name}
    sleep             2
    Log To Console    Start to catch wireshark log

    # query omc value
    Query Value
#    omc.close_browser
    sleep              2
    # stop wireshark
    Log To Console    Stop to catch wireshark log
    Stop Catch Wireshark log
    Log To Console    Download wireshark log to test pc
    Download Wireshark Log      ${wireshark_name}
    Log To Console    Convert wireshark log from pcap to txt
    Convert Wireshark log to Txt    ${wireshark_name}    ${wireshark_filter}


test_confd_show
#    Create BBU Server Ssh Connection
    ${result}    confd show parameter    para_path=flexoran-5gnr device-manager DnPrefix
    Log To Console    result:${result}
    ${result1}    confd show parameter    para_path=flexoran-5gnr device-manager slot 0 oran-device-topology o-eu-topology 0 o-ru-topology 0 UserLabel
    Log To Console    result:${result1}

test_confd_set
    Create BBU Server Ssh Connection
    confd set parameter    DU CELLCFG CELL 0 CELLULBWP 0 PRACHCFG PreambleRcvdTgtPwr -76

confd_set_and_show
#    Create BBU Server Ssh Connection
    ${result}    confd show parameter    para_path=flexoran-5gnr device-manager DnPrefix
    Log To Console    result:${result}
    sleep             2
    Log To Console         start to set.......
    confd set parameter    para_path=flexoran-5gnr device-manager DnPrefix CertusNet-Prefix


Stop Bbu
    Create BBU Server Ssh Connection
    Stop BBU by Plane


check eu status
    Create BBU Server Ssh Connection
    Check EU online status        eus=EU-1\\.1.*ONLINE|EU-1\\.1.*ONLINE    log=/var/log/messages

check rru status
    Create BBU Server Ssh Connection
    Check RRU online status       rrus=Rru-1\\.1\\+1.*ONLINE|Rru-1\\.1\\+1.*ONLINE    log=/var/log/messages

check phy status
    Create BBU Server Ssh Connection
    Check PHY online status

start bbu
    Create BBU Server Ssh Connection
#    Start BBU by Plane with log
    Start BBU by systemctl
    Check PHY online status
    Check cells status

restart bbu
    Create BBU Server Ssh Connection
    Stop BBU by Plane
    Start BBU by Plane with log
    sleep    300

restart bbu by systemctl
    Create BBU Server Ssh Connection
    Clear current messages
    Stop BBU by systemctl
    Start BBU by systemctl
    Check EU online status      eus=EU-1\\.1.*ONLINE          log=/var/log/messages
    Check RRU online status     rrus=Rru-1\\.1\\+1.*ONLINE    log=/var/log/messages
    Check PHY online status
    Check cells status

show cellid
    Log To Console      cellids:${cellids}
    @{status_knife}=    Create List     active  active  active  active
    Log To Console      status_knife:@{status_knife}
    @{status_lst}=      Create List
    FOR   ${cellid}   ${status}    IN ZIP    @{cellids}    @{status_knife}
    ${length}=    Evaluate              len(${cellids})
    Log To Console     length:${length}
    ${cellid}=            Convert To String        ${cellid}
    Log To Console    id:${cellid}
#    ${cmd}=             Set Variable    show CU CELLCFG CELL ${cellid} CellActFlag
#    Log To Console      cmd:${cmd}
    Append To List      ${status_lst}           ${status}
    Log To Console      status_lst:${status_lst}
    END

stop bbu by systemctl
    Create BBU Server Ssh Connection
    Stop BBU by systemctl


cells status
    Create BBU Server Ssh Connection
    Check cells status

test_should_be_equal
    ${a}=   Set Variable    4
    Should Be Equal    ${a}    3    Not right!


