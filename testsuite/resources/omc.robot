*** Settings ***
Documentation
...  Case name: query value
...  Author: chuj@certusnet.com.cn
...  *How To execute test case:*
...  - cd d:/robot5g

Resource          ${EXECDIR}/testsuite/resources/common.robot
Library           ${EXECDIR}/testsuite/libraries/selenium/omc/omc.py

*** Keywords ***
OMC Login
    [Documentation]     Loging the OMC with given params.
    [Arguments]         ${headless}=${False}
    Log To Console         try to login omc
    omc.login              ${OMC_URL}    ${OMC_USERNAME}    ${OMC_PASSWD}    ${headless}
    sleep                  2

OMC Is Browser Exist
    [Documentation]    Check the google chrome browser is active or not.
    Log To Console    ${\n}Check the Google Chrome browser is open or not.
    ${result}=    omc.is_browser_exist
    [Return]    ${result}

OMC Close Browser
    [Documentation]    Close the Browser
    Log To Console    Close the Browser ...
    omc.close_browser

OMC Paramserach View Check
    [Documentation]     Got to the page check the search result.
    ${result}=    omc.paramsearch_view_check
    [Return]    ${result}

OMC Paramsearch View Check Result
    [Documentation]     Check the search result.
    ${result}=    omc.paramsearch_view_check_result
    [Return]    ${result}

OMC Paramsearch View Close
    [Documentation]     Close the page of check.
    Log To Console      Close the page of view.
    omc.paramsearch_view_close

OMC Open Parameter Query
    [Documentation]    Open the page for parameter query.
    Log To Console         open parameter query page...
    omc.device_manage_click
    omc.param_search_button_click
    omc.parameter_search_button_click
    omc.paramsearch_reset_click

OMC Select TestLine for Parameter Query
    [Documentation]     Select the testline when parameter query...
    ...                 \n e.g.
    ...                 | OMC Select TestLine for Parameter Query |
    omc.paramsearch_select_equipment_click
    omc.paramsearch_select_equipment_reset_click
    omc.paramsearch_select_equipment_clear_select_click
    omc.paramsearch_select_equipment_serial_number_input           ${tl_name_on_omc}
    omc.paramsearch_select_equipment_search_click
    omc.paramsearch_select_equipment_checkbox_click
    omc.paramsearch_select_equipment_close_click

OMC Query Name nextlevel0
    [Documentation]     query name, nextLevel is False
	...                 \n${name}   (String)-The name need to check.
	...                 \n return:(String)-Command Output
    ...                 \n e.g.
    ...                 | OMC Query Name nextlevel0 | Device.DeviceInfo.3GPPSpecVersion |
    [Arguments]    ${name}=Device.DeviceInfo.3GPPSpecVersion
    omc.paramsearch_parameter_name_input              ${name}
    omc.paramsearch_rpc_method_name
    omc.next_level_false
    omc.paramsearch_search_name_click
    sleep                                             1

OMC Query Name nextlevel1
    [Documentation]     query name, nextLevel is True
	...                 \n${name}   (String)-The name need to check.
	...                 \n return:(String)-Command Output
    ...                 \n e.g.
    ...                 | OMC Query Name nextlevel1 | Device.DeviceInfo.3GPPSpecVersion |
    [Arguments]    ${name}=Device.DeviceInfo.3GPPSpecVersion
    omc.paramsearch_parameter_name_input              ${name}
    omc.paramsearch_rpc_method_name
    omc.next_level_ture
    omc.paramsearch_search_name_click
    sleep                                             1

OMC Query Value
    [Documentation]     execute ssh cmd, need close
	...                 \n${name}   (String)-The name need to check.
	...                 \n return:(String)-Command Output
    ...                 \n e.g.
    ...                 | OMC Query Value | Device.DeviceInfo.3GPPSpecVersion |
    [Arguments]    ${name}=Device.DeviceInfo.3GPPSpecVersion
    omc.paramsearch_parameter_name_input              ${name}
    omc.paramsearch_rpc_method_value
    omc.paramsearch_search_click
    sleep                                             1

OMC Query Attr
    [Documentation]     execute ssh cmd, need close
	...                 \n${name}   (String)-The name need to check.
	...                 \n return:(String)-Command Output
    ...                 \n e.g.
    ...                 | Query Value | Device.DeviceInfo.3GPPSpecVersion |
    [Arguments]    ${name}=Device.DeviceInfo.3GPPSpecVersion
    omc.paramsearch_parameter_name_input              ${name}
    omc.paramsearch_rpc_method_attribute
    omc.paramsearch_search_click
    sleep                                             1

OMC Open Device Info
    Log To Console         open DeviceInfo page...
    omc.device_manage_click
    omc.device_info_click

OMC Click Device Manage
    Log To Console         Click DeviceInfo Manage...
    omc.device_manage_click

OMC Select TestLine and Parameter Setting in DeviceInfo
    Log To Console         select the testline...
    omc.device_info_reset_click
#    omc.device_info_search_open_up
    omc.device_info_clear_select_click
    omc.device_info_search_device_name           ${tl_name_on_omc}
    omc.device_info_search_click
    omc.device_info_select_device
    omc.device_info_parameter_setting_en
#    sleep                                        5
#    omc.paramset_synchronize_click
#    sleep                                        6     check with developer and need to review
#    omc.paramset_refresh_click
#    sleep                                        3     need to review
    omc.paramset_synchronize_and_refresh_click

OMC Set Parameter for Value Modify
    [Documentation]
	...                 \n${name}   (String)-The name need to set. Just remove "Device."
	...                 \n${value}   (String)-The value need to set.
	...                 \n return:(String)-Command Output
    ...                 \n e.g.
    ...                 | OMC Set Parameter for Value Modify | DeviceInfo.MU.1.DnPrefix | CertusNet |
    [Arguments]    ${name}=DeviceInfo.MU.1.DnPrefix    ${value}=CertusNet
    Log To Console                                    Start to setting the parameter...
    omc.paramset_current_selection_cancel_select
    omc.paramset_enter_search_node_input              ${name}
    omc.paramset_first_search_item_text_check         ${name}
    omc.paramset_select_search_item                   ${name}
    omc.paramset_hover_operate_type
    omc.paramset_select_modify_param_value
    omc.paramset_click_param_value_pen
    omc.paramset_input_param_value                    ${value}
    omc.paramset_click_submit_button
    sleep                                    4

OMC Get name by Paramsearch
    [Documentation]    Get the value from the Parameter search.
    ...                设备管理->参数查询 ->查看->明细表格->参数名称
    ${value}=    omc.paramsearch_view_get_name
    [Return]     ${value}

OMC Get value by Paramsearch
    [Documentation]    Get the value from the Parameter search.
    ...                设备管理->参数查询 ->查看->明细表格->参数值
    ${value}=    omc.paramsearch_view_get_value
    [Return]     ${value}

OMC Get attr by Paramsearch
    [Documentation]    Get the value from the Parameter search.
    ...                设备管理->参数查询 ->查看->明细表格->参数属性
    ${value}=    omc.paramsearch_view_get_attr
    [Return]     ${value}

OMC setCmAttribute Modification
    [Documentation]
	...                 \n${name}   (String)-The name need to set. Just remove "Device."
	...                 \n${notification}   (String)-The value need to set.
	...                 \n${accessList}   (String)-The value need to set.
	...                 \n return:(String)-Command Output  #no return
    ...                 \n e.g.
    ...                 | OMC Set Parameter for Value Modify | DeviceInfo.MU.1.DnPrefix | CertusNet |
    [Arguments]    ${name}=Ethernet.interface.1.DuplexMode    ${notification}=0    ${accessList}=omc,admin
    Log To Console                                    Modify the parameter attribute
    omc.paramset_current_selection_cancel_select
    omc.paramset_enter_search_node_input              ${name}
    omc.paramset_first_search_item_text_check         ${name}
    omc.paramset_select_search_item                   ${name}
    omc.paramset_hover_operate_type
    omc.paramset_select_modify_param_attribute
    omc.paramset_hover_param_attribute
    Run Keyword If            ${notification} == 0       omc.paramset_select_notification_off
    Run Keyword If            ${notification} == 1       omc.paramset_select_Passive_notification
    Run Keyword If            ${notification} == 2       omc.paramset_select_active_notification
    Run Keyword If            '${accessList}' != 'omc,admin'      omc.paramset_input_access_list    ${accessList}
    omc.paramset_click_submit_button
    sleep                                    4
    omc.paramset_hover_operate_type
    omc.paramset_select_query_param_attribute
    omc.paramset_click_submit_button
    sleep                                    4

Param attribute recovery
    [Documentation]       Recover "Modify attribut" to default(active_notification) and accessList to default
    ...                   \n${accessList}   (String)-The value need to set.
    ...                   \n${NotificationType}   (String)-The value need to set.
    [Arguments]    ${accessList}=omc,admin    ${NotificationType}=2
    Log To Console        Recover "Modify attribut" to default(active_notification) and accessList to default
    omc.paramset_hover_operate_type
    omc.paramset_select_modify_param_attribute
    omc.paramset_hover_param_attribute
    Run Keyword If            ${NotificationType}==0                omc.paramset_select_notification_off
    Run Keyword If            ${NotificationType}==2                omc.paramset_select_active_notification
    Run Keyword If            '${accessList}' != 'omc,admin'        omc.paramset_input_access_list    omc,admin
    omc.paramset_click_submit_button
    sleep                                    4

OMC Add Config Object
    [Documentation]
	...                 \n${name}   (String)-The name need to set.
	...                 \n return:(String)-Command Output  #no return
    ...                 \n e.g.
    ...                 | OMC Set Parameter for Value Modify | DeviceInfo.MU.1.DnPrefix
    [Arguments]    ${name}=Device.FAP.MRMgmt.Config
    Log To Console                                    Add Object on OMC
    omc.paramset_select_add_node
    sleep                                    0.1
    omc.paramset_input_node_name                          ${name}
    sleep                                    0.1
    omc.paramset_select_add_node_submit_button
    sleep                                    4

OMC Del Config Object
    [Documentation]
	...                 \n${name}   (String)-The name need to set.
	...                 \n return:(String)-Command Output  #no return
    ...                 \n e.g.
    [Arguments]    ${name}=Device.FAP.MRMgmt.Config
    Log To Console                                    Delete Object on OMC
#    omc.paramset_synchronize_click
#    sleep                                        6
#    omc.paramset_refresh_click
#    sleep                                        3
    omc.paramset_current_selection_cancel_select
    omc.paramset_enter_search_node_input              ${name}
    sleep                                    4
    omc.paramset_search_item_text_check               ${name}
    omc.paramset_select_searched_del_item             ${name}
    omc.paramset_select_delete_node
    omc.paramset_select_delete_confirm
    sleep                                    4

#同步刷新选中状态

OMC_Check_Deleted_Object_Not_Exist
    [Documentation]
	...                 \n${name}   (String)-The name need to set.
	...                 \n return:(String)-Command Output  #no return
    ...                 \n e.g.
    [Arguments]    ${name}=FAP.MRMgmt.Config.2.
    Log To Console                                    Check no deleted object found on OMC
#    omc.paramset_synchronize_click
#    sleep                                        5
#    omc.paramset_refresh_click
#    sleep                                        3
#    omc.paramset_current_selection_cancel_select
#    omc.paramset_enter_search_node_input              ${name}
#    sleep                                    4
#    ${result}    omc.paramset_no_data_found           ${name}
#    should be true    ${result}
    #lx
    FOR    ${i}    IN RANGE     1    4
        omc.paramset_current_selection_cancel_select
        omc.paramset_synchronize_and_refresh_click
        omc.paramset_enter_search_node_input              ${name}
        ${result}    omc.paramset_no_data_found           ${name}
    #
        Run Keyword If    '${result}' == "True"    Exit For Loop
    END
    should be true    ${result}

OMC_synchronize_refresh
    [Documentation]
	...                 \n${name}   (String)-The name need to set.
	...                 \n return:(String)-Command Output  #no return
    ...                 \n e.g.
    [Arguments]    ${name}=FAP.MRMgmt.Config.2.
    Log To Console                                    Check no deleted object found on OMC
    omc.paramset_synchronize_and_refresh_click
#    omc.paramset_synchronize_click
#    sleep                                        6
#    omc.paramset_refresh_click
#    sleep                                        3

OMC Paramset Close Param Page
    [Documentation]
	...                 \n close the parameter setting page. This keyword should be use after open the parameters setting.
	...                 \n return:(boolean)-Command Output  #no return
    ...                 \n e.g.
    Log To Console      Close the parameter set page.
    omc.paramset_close_param_page
