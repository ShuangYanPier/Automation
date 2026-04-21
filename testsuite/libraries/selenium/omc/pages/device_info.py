# -*- coding: utf-8 -*-
"""
:copyright: CertusNet
:author: ChuJia
:contact: chuj@certus.com.cn
:maintainer: ChuJia
:contact: chuj@certus.com.cn
"""
from __future__ import absolute_import

import logging
import time

from testsuite.libraries.selenium.core.common import PagePart
from testsuite.libraries.selenium.core.exceptions import FailedLoginException, ElementIsDisable
from testsuite.libraries.selenium.omc.locators import LocatorOmc, LocatorDeviceManage, LocatorDeviceInfo, \
    LocatorDeviceInfoTree, LocatorEthernet, LocatorFap, LocatorParameterSetting
# from testsuite.libraries.selenium.omc.locators import LocatorDeviceInfo
# from testsuite.libraries.selenium.omc.locators import LocatorEthernet
from selenium.common.exceptions import *


class DeviceInfo(PagePart):
    """
    A class manages DeviceInfo page, login function included.
    """

    def __init__(self, driver):
        super(DeviceInfo, self).__init__(driver)
        self._driver = driver
        self.locator = LocatorOmc
        self.locator_device_manage = LocatorDeviceManage
        self.locator_device_info = LocatorDeviceInfo
        self.locator_device_info_tree = LocatorDeviceInfoTree
        self.locator_ethernet = LocatorEthernet
        self.locator_fap = LocatorFap
        self.locator_parameter_setting = LocatorParameterSetting

    def device_info_click_obj(self, timeout=30):
        """
        Click DeviceManage-> DeviceInfo.
        """
        try:
            self.click_enabled_element(self.locator_device_manage.DeviceInfo, timeout)
            time.sleep(0.1)
        except:
            logging.warning("Choose device info failure!")
            # self.close_browser()

    def device_info_reset_click_obj(self, timeout=30):
        """
        Click DeviceManage-> DeviceInfo-> reset button.
        """
        try:
            self.click_enabled_element(self.locator_device_info.deviceinfo_reset, timeout)
            time.sleep(1)
        except NoSuchElementException:
            self.click_enabled_element(self.locator_device_info.deviceinfo_reset1, timeout)
            time.sleep(1)
        except Exception as err:
            logging.warning("Choose device info -> reset button failure! \n error: %s" % err)
            # self.close_browser()

    def device_info_clear_select_click_obj(self, timeout=30):
        """
        Click the parameterSearch -> Select Equipment -> Clear Select button.
        """
        try:
            self.click_enabled_element(self.locator_device_info.clear_select, timeout)
            time.sleep(0.2)
        except:
            logging.warning("Choose DeviceInfo -> Clear Select failure!")
            # self.close_browser()

    def device_info_search_open_up_obj(self, timeout=30):
        """
        Input the name in Device Name input box, DeviceInfo->Device Name.
        """
        try:
            self.click_enabled_element(self.locator_device_info.SearchOpenUp, timeout)
            time.sleep(0.1)
        except Exception as err:
            logging.warning("Search Open Up failure! Cause: %s" % err)
            # self.close_browser()

    def device_info_search_device_name_obj(self, device_name, timeout=30):
        """
        Input the name in Device Name input box, DeviceInfo->Device Name.
        """
        try:
            self.insert_text_to_enabled_element(self.locator_device_info.SearchDeviceName, device_name, timeout)
            time.sleep(0.1)
        except Exception as err:
            logging.warning("Input the device name failure! Cause: %s" % err)
            # self.close_browser()

    def device_info_search_online_status_obj(self, status="online", timeout=30):
        """
        Input the name in Device Name input box, DeviceInfo->Device Name.
        """
        try:
            self.open_dropdown_list(self.locator_device_info.SearchOnlineStatus)
            if status == "online":
                self.click_enabled_element(self.locator_device_info.Online)
                time.sleep(3)
            elif status == "offline":
                self.click_enabled_element(self.locator_device_info.Offline)
                time.sleep(3)
            else:
                logging.warning("May be the input status is not 'online' or 'offline'.")
        except Exception as err:
            logging.warning("change online status failure! Cause: %s" % err)
            # self.close_browser()

    def device_info_search_ip_address_obj(self, ip_address, timeout=30):
        """
        Input the name in Device Name input box, DeviceInfo->Device Name.
        """
        try:
            self.insert_text_to_enabled_element(self.locator_device_info.SearchIPAddress, ip_address, timeout)
            time.sleep(0.1)
        except Exception as err:
            logging.warning("Input the device name failure! Cause: %s" % err)
            # self.close_browser()

    def device_info_search_click_obj(self):
        """
        Click the search button on DeviceInfo page.
        """
        flag, error = True, ''
        for i in range(10):
            try:
                if self.element_exists(self.locator_device_info.DeviceInfo_Search3):
                    self.click_enabled_element(self.locator_device_info.DeviceInfo_Search3)
                    flag = True
                    break
            except NoSuchElementException as err:
                if self.element_exists(self.locator_device_info.DeviceInfo_Search13):
                    self.click_enabled_element(self.locator_device_info.DeviceInfo_Search13)
                    flag = True
                    break
            except Exception as err:
                flag, error = False, err
                time.sleep(0.5)
        if flag is False:
            logging.warning("click DeviceInfo-> search button fail! Cause:%s" % (error))
            # self.close_browser()

    def device_info_select_device_obj(self):
        """
        DeviceManage->DeviceInvo->search
        """
        self.wait_for_visibility(self.locator_device_info.DeviceSerial)
        time.sleep(0.5)
        try:
            self.select_checkbox_by_specified_status(True, self.locator_device_info.DeviceCheckBox,
                                                     self.locator_device_info.DeviceCheckBox)
        except Exception as err:
            logging.warning("Select testline failure! Cause: %s" % err)
            # self.close_browser()

    def device_info_parameter_setting_en_obj(self):
        try:
            self.perform_element_hover(self.locator_device_info.ParameterSetting_Main)
            time.sleep(0.5)
            self.click_element_hover(self.locator_device_info.ParameterSetting_en)
        except Exception as err:
            logging.warning("Parameter setting choose failure! Cause: %s" % err)
            # self.close_browser()

    def deviceinfo_expand_all_obj(self):
        self.click_enabled_element(self.locator_device_info.DeviceInfo_refresh)
        self.wait_for_clickable(self.locator_device_info_tree.Device_arrow, 90)
        time.sleep(2)
        for locator in self.locator_device_info_tree.nodes_locator:
            # print(locator)
            self.click_enabled_element(locator)
            time.sleep(0.5)
        for xpath in self.locator_device_info_tree.nodes_locator_multiple:
            for ele in self.get_all_matching_elements(xpath):
                try:
                    self.click_element_by_js(ele)
                    time.sleep(0.5)
                except ElementNotInteractableException as err:
                    logging.warning("deviceinfo_expand_all_obj->The element maybe empty!")

    def get_title_index(self, locator, title):
        index = None
        eles = self.get_all_matching_elements(locator)
        for index, ele in enumerate(eles):
            if ele.text == str(title):
                return index + 1
        if not index:
            logging.warning("get_title_index, not find the match index!")
            return 1

    def deviceinfo_key_to_index(self, key):
        """
        according the title(such as:1, 2, 3) to get the index in the web.
        """
        index = [1, 1, 1, 1, 1]
        key_split = key.split(r".")
        if "MU" in key:
            title = key_split[key_split.index("MU") + 1]
            index[0] = self.get_title_index(self.locator_device_info_tree.MU_i, title)
        if "Slot" in key:
            title = key_split[key_split.index("Slot") + 1]
            index[1] = self.get_title_index(self.locator_device_info_tree.Slot_i, title)
        if "EU" in key:
            title = key_split[key_split.index("EU") + 1]
            index[2] = self.get_title_index(self.locator_device_info_tree.EU_i, title)
        if "RU" in key:
            title = key_split[key_split.index("RU") + 1]
            index[3] = self.get_title_index(self.locator_device_info_tree.RU_i, title)
        if "RFChannel" in key:
            title = key_split[key_split.index("RFChannel") + 1]
            index[4] = self.get_title_index(self.locator_device_info_tree.RFchannel_i, title)
        logging.info("deviceinfo_key_to_index:%s" % index)
        index = [str(x) for x in index]
        return index

    def deviceinfo_value_check_obj(self, key):
        """
        key: which need to test item, node shold be same as the OMC tree.
        example：DeviceInfo.MU.1.Slot.1.3GPPSpecVersion
        """
        index = self.deviceinfo_key_to_index(key)
        locator = self.locator_device_info_tree(key, index=index).get_locator()
        # print("locator:", locator)
        self.click_enabled_element(locator)   # select the item.
        self.click_enabled_element(self.locator_parameter_setting.batch_query_button)
        time.sleep(1)
        self.click_enabled_element(locator)   # unselect the item.

    # Ethernet
    def ethernet_expand_all_obj(self):
        self.click_enabled_element(self.locator_parameter_setting.refresh)
        time.sleep(5)
        for locator in self.locator_ethernet.nodes_locator:
            # print(locator)
            self.click_enabled_element(locator)
            time.sleep(0.5)
        for xpath in self.locator_ethernet.nodes_locator_multiple:
            for ele in self.get_all_matching_elements(xpath):
                try:
                    self.click_element_by_js(ele)
                    time.sleep(0.5)
                except ElementNotInteractableException as err:
                    logging.warning("ethernet_expand_all_obj->The element maybe empty!")

    def ethernet_key_to_index_interface(self, name_index):
        """
        This function convert the index in the name to the index in XPATH.
        name_index example: Interface.1 convert 1 to the XPATH index
        name_index: XPATH index
        """
        index = None
        eles = self.get_all_matching_elements(self.locator_ethernet.interface_i)
        for index, ele in enumerate(eles):
            if ele.text == name_index:
                return index + 1
        if not index:
            logging.warning("ethernet_key_to_index_interface, not find the match index!")
            return 1

    def ethernet_key_to_index_interface_ip(self, index_1, name_index):
        """
        This function convert the index in the name to the index in XPATH.
        name_index example: Interface.1 convert 1 to the XPATH index
        name_index: XPATH index
        """
        index = None
        eles = self.get_all_matching_elements(self.locator_ethernet.IPv4Address_i.format(index_1))
        for index, ele in enumerate(eles):
            if ele.text == name_index:
                return index + 1
        if not index:
            logging.warning("ethernet_key_to_index_interface, not find the match index!")
            return 1

    def ethernet_key_to_index_iproute(self, name_index):
        """
        This function convert the index in the name to the index in XPATH.
        value: need to checker index
        """
        index = None
        eles = self.get_all_matching_elements(self.locator_ethernet.iproute_i)
        for index, ele in enumerate(eles):
            if ele.text == name_index:
                return index + 1
        if not index:
            logging.warning("ethernet_key_to_index_iproute, not find the match index!")
            return 1

    def ethernet_key_to_index(self, key):
        """
        according the title(such as:1, 2, 3) to get the index in the web.
        """
        key_split = key.split(r".")
        if "Interface" in key and 2 <= len(key_split) < 4:
            # example: Interface.1
            index = self.ethernet_key_to_index_interface(key_split[1])
            return (index, )
        elif "Interface" in key and 4 <= len(key_split) < 6:
            # example: Interface.1.IPv4Address.1
            index_1 = self.ethernet_key_to_index_interface(key_split[1])
            index_2 = self.ethernet_key_to_index_interface_ip(index_1, key_split[3])
            return index_1, index_2
        elif "IpRoute" in key and len(key_split) >= 2:
            index = self.ethernet_key_to_index_iproute(key_split[1])
            return (index, )

    def ethernet_value_check_obj(self, key):
        """
        key: which need to test item, node shold be same as the OMC tree.
        example：Interface.1.IPv4Address.1.IPAddress
        """
        index = self.ethernet_key_to_index(key)
        logging.info("index:%s, key:%s" % (index, key))
        locator = self.locator_ethernet(key, index=index).get_locator()
        # print("locator:", locator)
        self.click_enabled_element(locator)   # select the element.
        self.click_enabled_element(self.locator_parameter_setting.batch_query_button)
        time.sleep(1)
        self.click_enabled_element(locator)   # cancel the select.

    # FAP
    def fap_expand_all_obj(self):
        self.click_enabled_element(self.locator_parameter_setting.refresh)
        time.sleep(5)
        for locator in self.locator_fap.nodes_locator:
            self.click_enabled_element(locator)
            time.sleep(0.5)
        for xpath in self.locator_fap.nodes_locator_multiple:
            for ele in self.get_all_matching_elements(xpath):
                try:
                    self.click_element_by_js(ele)
                    time.sleep(0.5)
                except ElementNotInteractableException as err:
                    logging.warning("fap_expand_all_obj->The element maybe empty!")

    def fap_key_to_index(self, key):
        """
        according the title(such as:1, 2, 3) to get the index in the web.
        """
        index = [1]
        key_split = key.split(r".")
        if "MRMgmt.Config" in key:
            title = key_split[key_split.index("Config") + 1]
            index[0] = self.get_title_index(self.locator_fap.MRMgmt_Config_i, title)
        if "PerfMgmt.Config" in key:
            title = key_split[key_split.index("Config") + 1]
            index[0] = self.get_title_index(self.locator_fap.PerfMgmt_Config_i, title)
        if "SCMgmt.Config" in key:
            title = key_split[key_split.index("Config") + 1]
            index[0] = self.get_title_index(self.locator_fap.SCMgmt_Config_i, title)
        logging.info("fap_key_to_index:%s" % index)
        index = [str(x) for x in index]
        return index

    def fap_value_check_obj(self, key):
        """
        key: which need to test item, node shold be same as the OMC tree.
        example：FAP.MRMgmt.Config.1.PrbNum
        """
        index = self.fap_key_to_index(key)
        logging.info("index:%s, key:%s" % (index, key))
        locator = self.locator_fap(key, index=index).get_locator()
        # print("locator:", locator)
        self.click_enabled_element(locator)   # select the element.
        self.click_enabled_element(self.locator_parameter_setting.batch_query_button)
        time.sleep(1)
        self.click_enabled_element(locator)   # cancel the select.