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


from __future__ import absolute_import

import os, sys
import tempfile
import time

# sys.path.append(r"D:\robot5g")
lib_root = os.path.dirname(os.path.abspath(os.path.dirname(__file__)))
lib_root = os.path.dirname(lib_root)
lib_root = os.path.dirname(lib_root)
lib_root = os.path.dirname(lib_root)
lib_root in sys.path and sys.path.remove(lib_root)
lib_root in sys.path or sys.path.insert(0, lib_root)

from testsuite.libraries.selenium.core.debug import catch_interface_exception
from testsuite.libraries.selenium.core.webdrivers import CustomWebDriverChrome
from testsuite.libraries.selenium.omc.facade import Facade
# from testsuite.libraries.selenium.core.common import PagePart

global omc_cls
omc_cls = None


class omc(object):
    ROBOT_LIBRARY_SCOPE = 'TEST SUITE'
    # ROBOT_LISTENER_API_VERSION = 2

    def __init__(self):
        self.page = None
        self.__driver = None
        self._download_dir = None
        self._display = None
        self.browser = "Chrome"
        self.is_headless = False
        self.driver = None
        # self.downloader = Downloader()

    def _create_driver(self, headless=False):
        self.is_headless = headless
        if self.browser == "Chrome":
            driver = CustomWebDriverChrome(self.download_dir, self.is_headless)
            print("_creat_driver", type(driver), driver)
            self.driver = driver
        else:
            print("Err, Only suport Chrome！")
        return driver

    @property
    def download_dir(self):
        """ Get download directory path.
        If path was not provided, function returns path to temporary directory,
        which will be removed during logout. """
        return self.get_download_dir()

    def get_download_dir(self):
        """ Function for compatibility with robot framework.  See download_dir property. """
        if self._download_dir is None:
            self._download_dir = tempfile.mkdtemp(suffix="selenium_omc")
        return self._download_dir

    @catch_interface_exception
    def login(self, url, username='admin', password='adminadmin', headless=False, browser="Chrome", timeout=60):
        self.browser = browser
        driver = self._create_driver(headless=headless)
        time.sleep(2)
        global omc_cls
        omc_cls = Facade(driver)
        # print(type(omc_cls), omc_cls)
        omc_cls.login(url, username, password, int(timeout))
        time.sleep(2)

    @catch_interface_exception
    def logout(self, timeout=60):
        omc_cls.logout(int(timeout))

    @catch_interface_exception
    def close_browser(self):
        """
        Closes browser in any case.

        """
        # global omc_cls
        omc_cls.page_part.close_browser()

    def is_browser_exist(self):
        return omc_cls.page_part.is_browser_exist_com()

    def change_to_eng(self):
        """
        Change the OMC web language to English.
        """
        omc_cls.setting.language_to_eng()

    def change_to_ch(self):
        """
        Change the OMC web language to Chinese.
        """
        omc_cls.setting.language_to_ch()

    @catch_interface_exception
    def device_manage_click(self):
        """
        Open DeviceManage page.
        Click menu on left navigation bark DeviceManage.
        """
        omc_cls.device_manage.device_manage_click_obj()

    @catch_interface_exception
    def device_info_reset_click(self):
        """
        click the reset button on the DeviceInfo page.
        """
        omc_cls.device_info.device_info_reset_click_obj()

    @catch_interface_exception
    def device_info_click(self):
        """
        Open the device page.
        Click menu on left navigation bar DeviceManage-> DeviceInfo.
        """
        omc_cls.device_info.device_info_click_obj()

    @catch_interface_exception
    def device_info_clear_select_click(self):
        """
        click the clear select button on the DeviceInfo page.
        """
        omc_cls.device_info.device_info_clear_select_click_obj()

    @catch_interface_exception
    def device_info_search_open_up(self):
        """
        Open up the search conditions, show conditions such as Serial Number, Register Status, Department, IP Address...
        """
        omc_cls.device_info.device_info_search_open_up_obj()

    @catch_interface_exception
    def device_info_search_device_name(self, device_name):
        """
        Input the search condition of Device Name.
        """
        omc_cls.device_info.device_info_search_device_name_obj(device_name)

    @catch_interface_exception
    def device_info_search_online_status(self, status="online"):
        """
        select the online.
        Two choices:
            online: select online
            offline: select offline
        """
        omc_cls.device_info.device_info_search_online_status_obj(status)
        time.sleep(5)

    @catch_interface_exception
    def device_info_search_ip_address(self, bbu_ip):
        """
        Input the search condition of IP address.
        """
        omc_cls.device_info.device_info_search_ip_address_obj(bbu_ip)

    @catch_interface_exception
    def device_info_search_click(self):
        """
        search according the condition get the testline which want to check.
        """
        omc_cls.device_info.device_info_search_click_obj()
        time.sleep(0.5)

    @catch_interface_exception
    def device_info_select_device(self):
        """
        Select the testline by search result in DeviceInfo page.
        """
        omc_cls.device_info.device_info_select_device_obj()

    @catch_interface_exception
    def device_info_parameter_setting_en(self):
        """
        Jump to parameter setting page.
        """
        omc_cls.device_info.device_info_parameter_setting_en_obj()
        time.sleep(0.5)

    # device info vale check.
    @catch_interface_exception
    def deviceinfo_expand_all(self):
        """
        Expand all the folder by tree arrow
        """
        omc_cls.device_info.deviceinfo_expand_all_obj()

    @catch_interface_exception
    def deviceinfo_value_check(self, key):
        """
        key:
        example：DeviceInfo.MU.1.Slot.1.3GPPSpecVersion
        """
        omc_cls.device_info.deviceinfo_value_check_obj(key)

    @catch_interface_exception
    def ethernet_expand_all(self):
        omc_cls.device_info.ethernet_expand_all_obj()

    @catch_interface_exception
    def ethernet_value_check(self, key):
        """
        key:
        example：Interface.1.IPv4Address.1.IPAddress
        """
        omc_cls.device_info.ethernet_value_check_obj(key)

    @catch_interface_exception
    def fap_expand_all(self):
        omc_cls.device_info.fap_expand_all_obj()

    @catch_interface_exception
    def fap_value_check(self, key):
        """
        key:
        example：FAP.MRMgmt.Config.1.PrbNum
        """
        omc_cls.device_info.fap_value_check_obj(key)

    # ParamSearch page
    @catch_interface_exception
    def param_search_button_click(self):
        omc_cls.param_search.param_search_button_click_obj()

    @catch_interface_exception
    def parameter_search_button_click(self):
        omc_cls.param_search.parameter_search_button_click_obj()

    @catch_interface_exception
    def parameter_search_history_click(self):
        omc_cls.param_search.parameter_search_history_click_obj()

    @catch_interface_exception
    def paramsearch_parameter_name_input(self, check_item):
        omc_cls.param_search.paramsearch_parameter_name_input_obj(check_item)

    @catch_interface_exception
    def paramsearch_rpc_method_value(self):
        omc_cls.param_search.paramsearch_rpc_method_value_obj()

    @catch_interface_exception
    def paramsearch_rpc_method_name(self):
        omc_cls.param_search.paramsearch_rpc_method_name_obj()

    @catch_interface_exception
    def paramsearch_rpc_method_attribute(self):
        omc_cls.param_search.paramsearch_rpc_method_attribute_obj()

    @catch_interface_exception
    def paramsearch_search_click(self):
        omc_cls.param_search.paramsearch_search_click_obj()

    @catch_interface_exception
    def paramsearch_search_name_click(self):
        omc_cls.param_search.paramsearch_search_name_click_obj()

    @catch_interface_exception
    def paramsearch_reset_click(self):
        omc_cls.param_search.paramsearch_reset_click_obj()

    @catch_interface_exception
    def paramsearch_select_equipment_click(self):
        omc_cls.param_search.paramsearch_select_equipment_click_obj()

    @catch_interface_exception
    def paramsearch_select_equipment_serial_number_input(self, serial_number):
        omc_cls.param_search.paramsearch_select_equipment_serial_number_input_obj(serial_number)

    @catch_interface_exception
    def paramsearch_select_equipment_reset_click(self):
        omc_cls.param_search.paramsearch_select_equipment_reset_click_obj()

    @catch_interface_exception
    def paramsearch_select_equipment_search_click(self):
        omc_cls.param_search.paramsearch_select_equipment_search_click_obj()

    @catch_interface_exception
    def paramsearch_select_equipment_open_up_put_away_click(self):
        omc_cls.param_search.paramsearch_select_equipment_open_up_put_away_click_obj()

    @catch_interface_exception
    def next_level_ture(self):
        omc_cls.param_search.next_level_ture_obj()

    @catch_interface_exception
    def next_level_false(self):
        omc_cls.param_search.next_level_false_obj()

    @catch_interface_exception
    def paramsearch_select_equipment_checkbox_click(self):
        omc_cls.param_search.paramsearch_select_equipment_checkbox_click_obj()

    @catch_interface_exception
    def paramsearch_select_equipment_clear_select_click(self):
        omc_cls.param_search.paramsearch_select_equipment_clear_select_click_obj()

    @catch_interface_exception
    def paramsearch_select_equipment_close_click(self):
        omc_cls.param_search.paramsearch_select_equipment_close_click_obj()

    @catch_interface_exception
    def paramsearch_view_check(self):
        try:
            time.sleep(0.2)
            result = omc_cls.param_search.paramsearch_view_check_obj()
        except:
            time.sleep(1)
            result = omc_cls.param_search.paramsearch_view_check_obj()
        return result

    @catch_interface_exception
    def paramsearch_view_refresh_click(self):
        omc_cls.param_search.paramsearch_view_refresh_click_obj()

    @catch_interface_exception
    def paramsearch_view_status(self):
        return omc_cls.param_search.paramsearch_view_status_obj()

    @catch_interface_exception
    def paramsearch_view_table_detail_exist(self):
        return omc_cls.param_search.paramsearch_view_table_detail_exist_obj()

    @catch_interface_exception
    def paramsearch_view_check_result(self):
        return omc_cls.param_search.paramsearch_view_check_result_obj()

    @catch_interface_exception
    def paramsearch_view_check_result_only_status(self):
        return omc_cls.param_search.paramsearch_view_check_result_only_status_obj()

    @catch_interface_exception
    def paramsearch_view_close(self):
        omc_cls.param_search.paramsearch_view_close_click_obj()

    @catch_interface_exception
    def paramsearch_view_get_name(self):
        return omc_cls.param_search.paramsearch_view_get_name_obj()

    @catch_interface_exception
    def paramsearch_view_get_value(self):
        return omc_cls.param_search.paramsearch_view_get_value_obj()

    @catch_interface_exception
    def paramsearch_view_get_attr(self):
        return omc_cls.param_search.paramsearch_view_get_attr_obj()

    # parameter setting ===============================================================
    @catch_interface_exception
    def paramset_synchronize_click(self):
        omc_cls.param_set.paramset_synchronize_click_obj()

    @catch_interface_exception
    def paramset_refresh_click(self):
        omc_cls.param_set.paramset_refresh_click_obj()

    @catch_interface_exception
    def paramset_synchronize_and_refresh_click(self):
        omc_cls.param_set.paramset_synchronize_and_refresh_click_obj()

    @catch_interface_exception
    def paramset_current_selection_cancel_select(self):
        omc_cls.param_set.paramset_current_selection_cancel_select_obj()

    @catch_interface_exception
    def paramset_enter_search_node_input(self, text):
        omc_cls.param_set.paramset_enter_search_node_input_obj(text)

    @catch_interface_exception
    def paramset_select_search_item(self, text):
        result = omc_cls.param_set.paramset_select_search_item_obj(text)
        return result

    @catch_interface_exception
    def paramset_first_search_item_text_check(self, text):
        result = omc_cls.param_set.paramset_first_search_item_text_check_obj(text)
        return result

    @catch_interface_exception
    def paramset_hover_operate_type(self):
        result = omc_cls.param_set.paramset_hover_operate_type_obj()
        return result

    @catch_interface_exception
    def paramset_select_modify_param_value(self):
        result = omc_cls.param_set.paramset_select_modify_param_value_obj()
        return result

    @catch_interface_exception
    def paramset_click_param_value_pen(self):
        result = omc_cls.param_set.paramset_click_param_value_pen_obj()
        return result

    @catch_interface_exception
    def paramset_input_param_value(self, text):
        result = omc_cls.param_set.paramset_input_param_value_obj(text)
        return result

    @catch_interface_exception
    def paramset_click_reset_button(self):
        result = omc_cls.param_set.paramset_click_reset_button_obj()
        return result

    @catch_interface_exception
    def paramset_click_reset_button(self):
        result = omc_cls.param_set.paramset_click_reset_button_obj()
        return result

    @catch_interface_exception
    def paramset_click_submit_button(self):
        result = omc_cls.param_set.paramset_click_submit_button_obj()
        return result

    @catch_interface_exception
    def paramset_select_modify_param_attribute(self):
        result = omc_cls.param_set.paramset_select_modify_param_attribute_obj()
        return result

    @catch_interface_exception
    def paramset_hover_param_attribute(self):
        result = omc_cls.param_set.paramset_hover_param_attribute_obj()
        return result

    @catch_interface_exception
    def paramset_select_active_notification(self):
        result = omc_cls.param_set.paramset_select_active_notification_obj()
        return result

    @catch_interface_exception
    def paramset_select_Passive_notification(self):
        result = omc_cls.param_set.paramset_select_Passive_notification_obj()
        return result

    @catch_interface_exception
    def paramset_select_notification_off(self):
        result = omc_cls.param_set.paramset_select_notification_off_obj()
        return result

    @catch_interface_exception
    def paramset_input_access_list(self, text):
        result = omc_cls.param_set.paramset_input_access_list_obj(text)
        return result

    @catch_interface_exception
    def paramset_select_query_param_attribute(self):
        result = omc_cls.param_set.paramset_select_query_param_attribute_obj()
        return result

    @catch_interface_exception
    def paramset_select_add_node(self):
        result = omc_cls.param_set.paramset_select_add_node_obj()
        return result

    @catch_interface_exception
    def paramset_input_node_name(self, text):
        result = omc_cls.param_set.paramset_input_node_name_obj(text)
        return result

    @catch_interface_exception
    def paramset_select_add_node_submit_button(self):
        result = omc_cls.param_set.paramset_select_add_node_submit_button_obj()
        return result

    @catch_interface_exception
    def paramset_search_item_text_check(self, text):
        result = omc_cls.param_set.paramset_search_item_text_check_obj(text)
        return result

    @catch_interface_exception
    def paramset_select_searched_del_item(self, text):
        result = omc_cls.param_set.paramset_select_searched_del_item_obj(text)
        return result

    @catch_interface_exception
    def paramset_select_delete_node(self):
        result = omc_cls.param_set.paramset_select_delete_node_obj()
        return result

    @catch_interface_exception
    def paramset_select_delete_confirm(self):
        result = omc_cls.param_set.paramset_select_del_confirm_obj()
        return result

    @catch_interface_exception
    def paramset_no_data_found(self, text):
        result = omc_cls.param_set.paramset_no_data_found_obj(text)
        return result

    @catch_interface_exception
    def paramset_close_param_page(self):
        result = omc_cls.param_set.paramset_close_param_page_obj()
        return result

if __name__ == "__main__":
    lib_root = os.path.dirname(os.path.abspath(os.path.dirname(__file__)))
    lib_root = os.path.dirname(lib_root)
    lib_root = os.path.dirname(lib_root)
    lib_root = os.path.dirname(lib_root)
    lib_root in sys.path and sys.path.remove(lib_root)
    lib_root in sys.path or sys.path.insert(0, lib_root)

    # url = r'http://172.21.6.215:9999/login'
    # omc_obj = omc()
    # login_omc = omc_obj.login(url)
    # omc_obj.device_manage_click()
    # time.sleep(2)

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

    # ParamSearch.....................
    # 公共部分->参数查询
    # omc_obj.param_search_button_click()
    # omc_obj.parameter_search_button_click()
    # omc_obj.paramsearch_reset_click()
    #
    # omc_obj.paramsearch_select_equipment_click()
    # omc_obj.paramsearch_select_equipment_reset_click()
    # omc_obj.paramsearch_select_equipment_clear_select_click()
    # omc_obj.paramsearch_select_equipment_serial_number_input('N1023ESE04-NR')
    # omc_obj.paramsearch_select_equipment_search_click()
    # omc_obj.paramsearch_select_equipment_checkbox_click()
    # omc_obj.paramsearch_select_equipment_close_click()
    #
    # 参数值查询
    # omc_obj.paramsearch_parameter_name_input("Device.DeviceInfo.MU.1.SwUpgrade.")
    # omc_obj.paramsearch_rpc_method_value()
    # omc_obj.paramsearch_search_click()
    # # check the status in Parameter Details
    # omc_obj.paramsearch_view_click()
    # result = omc_obj.paramsearch_view_check_result()
    # print(result)
    # omc_obj.paramsearch_view_close_click()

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

    # 公共部分 参数修改
    # device info.............
    # omc_obj.device_info_click()
    # time.sleep(2)
    # omc_obj.device_info_search_open_up()
    # # # omc_obj.device_info_search_online_status(status='online')
    # omc_obj.device_info_search_device_name("N1023ESE04-NR")
    # # omc_obj.device_info_search_ip_address("172.21.6.10")
    # omc_obj.device_info_search_click()
    # omc_obj.device_info_select_device()
    # # omc_obj.device_info_parameter_setting_en()
    # # time.sleep(5)
    #
    # time.sleep(10)

    # omc_obj.logout()
    # time.sleep(3)
    # omc_obj.close_browser()
    # omc_obj.logout(5)
    # omc().login(url)



