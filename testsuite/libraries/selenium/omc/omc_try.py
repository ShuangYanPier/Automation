# -*- coding: utf-8 -*-
"""
:copyright: CertusNet
:author: ChuJia
:contact: chuj@certus.com.cn
:maintainer: ChuJia
:contact: chuj@certus.com.cn

This library provides the omc WebEM functionalities, which can be used by the tester to write robot keywords.

Browsers supported versions:
ChromeDriver version of 100+

"""

from omc import omc
import time





# device info.............
# omc_obj.device_info_click()
# time.sleep(2)
# omc_obj.device_info_search_open_up()
# # omc_obj.device_info_search_online_status(status='online')
# omc_obj.device_info_search_device_name("N1023ESE04-NR")
# omc_obj.device_info_search_ip_address("172.21.6.10")
# omc_obj.device_info_search_click()
# omc_obj.device_info_select_device()
# omc_obj.device_info_parameter_setting_en()
# time.sleep(5)

# test DeviceInfo
# omc_obj.deviceinfo_expand_all()
# print("Expand all end.")
# omc_obj.deviceinfo_value_check('DeviceInfo.MU.1.Slot.10.SwUpgrade.FailureCause')
# test Ethernet
# omc_obj.ethernet_expand_all()
# omc_obj.ethernet_value_check("Interface.1.IPv4Address.1.IPAddress")
# test FAP
# omc_obj.fap_expand_all()
# omc_obj.fap_value_check("FAP.MRMgmt.Config.1.PrbNum")
# time.sleep(2)
# omc_obj.ethernet_value_check("IpRoute.1.IpVer")

def query_params_common():
    # ParamSearch.....................
    # 公共部分->参数查询
    omc_obj.param_search_button_click()
    omc_obj.parameter_search_button_click()
    omc_obj.paramsearch_reset_click()

    omc_obj.paramsearch_select_equipment_click()
    omc_obj.paramsearch_select_equipment_reset_click()
    omc_obj.paramsearch_select_equipment_clear_select_click()
    omc_obj.paramsearch_select_equipment_serial_number_input('N1023ESE04-NR')
    omc_obj.paramsearch_select_equipment_search_click()
    omc_obj.paramsearch_select_equipment_checkbox_click()
    omc_obj.paramsearch_select_equipment_close_click()
#
def query_params_value():
    # 参数值查询
    omc_obj.paramsearch_parameter_name_input("Device.DeviceInfo.MU.1.Slot.1.EU.1.RU.1.MaxTxPower")
    omc_obj.paramsearch_rpc_method_value()
    omc_obj.paramsearch_search_click()
    # check the status in Parameter Details
    omc_obj.paramsearch_view_check()
    result = omc_obj.paramsearch_view_check_result()
    print("query result:", result)
    value = omc_obj.paramsearch_view_get_value()
    print("query_params_value, value:", value)

    omc_obj.paramsearch_view_close()

# 参数名查询
# omc_obj.paramsearch_parameter_name_input("Device.DeviceInfo.MU.1.SwUpgrade.")
# omc_obj.paramsearch_rpc_method_name()
# omc_obj.next_level_ture()
# omc_obj.paramsearch_search_name_click()
# # check the status in Parameter Details
# omc_obj.paramsearch_view_click()
# result = omc_obj.paramsearch_view_check_result()
# print(result)
# omc_obj.paramsearch_view_close_click()

# 参数属性查询
# omc_obj.paramsearch_parameter_name_input("Device.DeviceInfo.MU.1.SwUpgrade.")
# omc_obj.paramsearch_rpc_method_attribute()
# omc_obj.paramsearch_search_click()
# omc_obj.paramsearch_view_click()
# result = omc_obj.paramsearch_view_check_result()
# print(result)
# omc_obj.paramsearch_view_close_click()

def modify_param_common():
    # 公共部分 参数修改
    # device info.............
    omc_obj.device_info_click()
    time.sleep(2)
    omc_obj.device_info_reset_click()
    omc_obj.device_info_search_open_up()
    # # omc_obj.device_info_search_online_status(status='online')
    omc_obj.device_info_search_device_name("N1023ESE04-NR")
    # omc_obj.device_info_search_ip_address("172.21.6.10")
    omc_obj.device_info_search_click()
    omc_obj.device_info_select_device()
    omc_obj.device_info_parameter_setting_en()
    time.sleep(1)


def modify_param_one():
    omc_obj.paramset_current_selection_cancel_select()
    omc_obj.paramset_enter_search_node_input(r'Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.IdleMode.EUTRA.Carrier.1.ThreshXHigh')
    name_check = omc_obj.paramset_first_search_item_text_check(r'Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.IdleMode.EUTRA.Carrier.1.ThreshXHigh')
    print("name:", name_check)
    result = omc_obj.paramset_select_search_item(r'Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.IdleMode.EUTRA.Carrier.1.ThreshXHigh')
    print("result:", result)
    omc_obj.paramset_hover_operate_type()
    omc_obj.paramset_select_modify_param_value()
    omc_obj.paramset_click_param_value_pen()
    omc_obj.paramset_input_param_value("6")   # CertusNet-DnPrefix
    omc_obj.paramset_click_submit_button()






# omc_obj.logout()
# time.sleep(3)
# omc_obj.close_browser()
# omc_obj.logout(5)
# omc().login(url)


if __name__ == "__main__":
    url = r'http://172.21.6.215:9999/login'
    omc_obj = omc()
    login_omc = omc_obj.login(url)
    omc_obj.device_manage_click()
    time.sleep(2)

    query_params_common()
    query_params_value()

    # modify_param_common()
    # modify_param_one()