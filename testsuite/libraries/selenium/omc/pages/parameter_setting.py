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
from testsuite.libraries.selenium.omc.locators import LocatorOmc, LocatorDeviceInfo, LocatorParameterSetting
# from testsuite.libraries.selenium.omc.locators import LocatorDeviceInfo
# from testsuite.libraries.selenium.omc.locators import LocatorEthernet
from selenium.common.exceptions import *


class ParameterSetException(Exception):
    pass


class ParameterSetting(PagePart):
    """
    A class manages parameter setting page.
    """

    def __init__(self, driver):
        super(ParameterSetting, self).__init__(driver)
        self._driver = driver
        self.locator = LocatorOmc
        self.locator_device_info = LocatorDeviceInfo
        self.locator_parameter_setting = LocatorParameterSetting

    # parameter setting
    def paramset_synchronize_click_obj(self):
        """
        Device info -> Parameter Setting -> synchronize,
        Synchronize with the equipment.
        """
        # self.wait_for_clickable(self.locator_parameter_setting.synchronize)
        # time.sleep(1)
        flag, error = False, ""
        for i in range(15):
            try:
                self.click_enabled_element(self.locator_parameter_setting.synchronize)
                flag = True
                break
            except Exception as err:
                time.sleep(1)
                flag, error = False, err
                # self.close_browser()
        if flag is False:
            logging.warning("Synchronize failure! Cause: %s" % error)

    def paramset_refresh_click_obj(self):
        """
        Device info -> Parameter Setting -> refresh,
        Refresh the items.
        """
        try:
            self.click_enabled_element(self.locator_parameter_setting.refresh)
            self.wait_for_clickable(self.locator_parameter_setting.device_root)
            time.sleep(1)
        except Exception as err:
            logging.warning("Refresh failure! Cause: %s" % err)
            # self.close_browser()

    def paramset_synchronize_and_refresh_click_obj(self):
        """
        Device info -> Parameter Setting -> synchronize/refresh,
        Synchronize with the equipment.
        """
        flag, error = False, ""
        self.paramset_synchronize_click_obj()
        time.sleep(0.5)
        for i in range(20):
            try:
                self.click_enabled_element(self.locator_parameter_setting.refresh)
                self.wait_for_clickable(self.locator_parameter_setting.device_root)
                time.sleep(1)
                flag = True
                break
            except Exception as err:
                flag, error = False, err
                time.sleep(0.5)
        # logging.warning("End click synchronize button!time:%s" % time.ctime())
        if flag is False:
            logging.warning("Synchronize and refresh failure! Cause: %s" % error)

    def paramset_current_selection_cancel_select_obj(self):
        """
        Device info -> Parameter Setting -> Current Selection,
        if have been selected, this function use to cancel the selection.
        """
        flag, error, cnt = False, "", 0
        for i in range(0, 5):
            if cnt >= 2:
                break
            if self.element_exists(self.locator_parameter_setting.cancel_select, timeout=0.2):
                try:
                    self.click_enabled_element(self.locator_parameter_setting.cancel_select)
                    flag = True
                    break
                except Exception as err:
                    flag, error = False, err
                    time.sleep(0.5)
            else:
                cnt += 1
                error = "No cancel button."
        if flag is False:
            logging.warning("Cancel the selected failure! Cause: %s" % error)

    def paramset_enter_search_node_input_obj(self, text):
        """
        Device info -> Parameter Setting -> enter search node:box
        Input the search content.
        """
        try:
            self.insert_text_to_enabled_element(self.locator_parameter_setting.search_node_box, text)
            time.sleep(0.1)
        except Exception as err:
            logging.warning("Set the search node box failure! Cause: %s" % err)
            # self.close_browser()

    def paramset_first_search_item_text_check_obj(self, text):
        """
        Device info -> Parameter Setting -> enter search node-> the first search result.
        Check the first item is expected or not.
        """
        name = ''
        try:
            self.wait_for_visibility(self.locator_parameter_setting.search_first_item)
            for i in range(20):
                if self.element_exists(self.locator_parameter_setting.no_data):
                    name = self.get_text_by_xpath(self.locator_parameter_setting.no_data)
                    if name in ["No Data", "暂无数据"]:
                        self.paramset_refresh_click_obj()
                        raise ParameterSetException("The expect path (%s) not exist!" % text)
                elif self.element_exists(self.locator_parameter_setting.search_first_item):
                    name = self.get_text_by_xpath(self.locator_parameter_setting.search_first_item)
                    # print("First search item text name:%s" % name)
                    if len(name) > 6 and "Device." + text in name:
                        return True
                    else:
                        time.sleep(1)
        except Exception as e:
            self.paramset_refresh_click_obj()
            raise ParameterSetException(e)
        return False

    def paramset_select_search_item_obj(self, text):
        """
        Device info -> Parameter Setting -> enter search node-> the first search result.
        Select the first the result by the search content.
        """
        res = ''
        for i in range(8):
            item_lst = self.get_matching_element(self.locator_parameter_setting.search_items)
            name = self.get_text_by_xpath(self.locator_parameter_setting.search_first_item) \
                if len(item_lst) >= 1 else ''
            if len(item_lst) < 1 or name == "Device":
                # logging.warning("wait the item length:%s" % (len(item_lst)))
                time.sleep(1)
            elif len(item_lst) >= 1:
                for i in range(len(item_lst)):
                    name = self.get_text_by_xpath(self.locator_parameter_setting.search_n_item % (i+1))
                    if name == "Device." + text:
                        try:
                            self.click_element_hover(self.locator_parameter_setting.search_n_item % (i+1))
                            res = True
                        except Exception as err:
                            logging.warning("Select the item after input search box failure! Cause: %s" % err)
                            res = False
                        break
            else:
                logging.warning("Not find the match items: %s" % text)
            if res is True or res is False:
                break
        return res


    def paramset_hover_operate_type_obj(self):
        """
        Click the operator type show the drop-down box
        """
        try:
            self.click_element_hover(self.locator_parameter_setting.operate_type)
            return True
        except Exception as err:
            logging.warning("Mouse hover to operate type box failure! Cause: %s" % err)
            return False
            # self.close_browser()

    def paramset_select_modify_param_value_obj(self):
        """
        Select the modify parameter value.
        """
        try:
            self.click_element_hover(self.locator_parameter_setting.modify_param_value)
            return True
        except Exception as err:
            logging.warning("Select the modify param value failure! Cause: %s" % err)
            return False

    def paramset_click_param_value_pen_obj(self):
        """
        Device info -> Parameter Setting -> enter search node-> the first search result -> current setting
        -> param value.
        click the pen icon, active modify input box.
        """
        for i in range(0, 3):
            if self.element_exists(self.locator_parameter_setting.param_value_pen, timeout=0.1):
                try:
                    self.click_element_hover(self.locator_parameter_setting.param_value_pen)
                    # return True
                except Exception as err:
                    logging.warning("Select the param value pen failure! Cause: %s" % err)
                result = self.get_attribute(self.locator_parameter_setting.param_value_box, 'disabled', timeout=0.1)
                if result is None or not result:
                    return True
                else:
                    logging.warning("Try click pen %s time fail, max:3 times! disabled: %s" % (i, result))
                    continue
            time.sleep(0.1)
        return False

    def paramset_input_param_value_obj(self, text):
        """
        Device info -> Parameter Setting -> enter search node-> the first search result -> current setting
        -> param value.
        set modify input box.
        """
        for i in range(0, 3):
            if self.element_exists(self.locator_parameter_setting.param_value_box, timeout=0.1):
                try:
                    self.click_element_hover(self.locator_parameter_setting.param_value_box)
                    self.insert_text_to_enabled_element(self.locator_parameter_setting.param_value_box, text)
                    return True
                except Exception as err:
                    logging.warning("Input the text in string box failure! Cause: %s" % err)
                    return False
            elif self.element_exists(self.locator_parameter_setting.param_value_box_enumeration, timeout=0.1):
                try:
                    self.click_element_hover(self.locator_parameter_setting.param_value_box_enumeration)
                    self.insert_text_to_enabled_element(self.locator_parameter_setting.param_value_box_enumeration, text)
                    return True
                except Exception as err:
                    logging.warning("Input the text in enumerate box failure! Cause: %s" % err)
                    return False
            time.sleep(0.1)

    def paramset_click_batch_query_button_obj(self, text):
        """
        Device info -> Parameter Setting -> enter search node-> the first search result -> current setting
        -> param value.
        set modify input box.
        """
        try:
            self.click_element_hover(self.locator_parameter_setting.batch_query_button)
            return True
        except Exception as err:
            logging.warning("Click the batch query button failure! Cause: %s" % err)
            return False

    def paramset_click_reset_button_obj(self):
        """
        Device info -> Parameter Setting -> bulk search.
        set modify input box.
        """
        try:
            self.click_element_hover(self.locator_parameter_setting.reset_button)
            return True
        except Exception as err:
            logging.warning("Click the reset button failure! Cause: %s" % err)
            return False

    def paramset_click_submit_button_obj(self):
        """
        Device info -> Parameter Setting -> reset.
        set modify input box.
        """
        try:
            self.click_element_hover(self.locator_parameter_setting.submit_button)
            return True
        except Exception as err:
            logging.warning("Click the submit button failure! Cause: %s" % err)
            return False

    def paramset_select_modify_param_attribute_obj(self):
        """
        Device info -> Parameter Setting -> Modify Parameter Attribute
        Select the modify parameter attribute.
        """
        try:
            self.click_element_hover(self.locator_parameter_setting.modify_param_attribute)
            return True
        except Exception as err:
            logging.warning("Select the modify param attribute failure! Cause: %s" % err)
            return False

    def paramset_hover_param_attribute_obj(self):
        """
        Device info -> Parameter Setting -> Modify Parameter Attribute
        Click the param attribute to show the drop-down box.
        """
        try:
            self.click_element_hover(self.locator_parameter_setting.param_attribute)
            return True
        except Exception as err:
            logging.warning("Mouse hover to param attribute box failure! Cause: %s" % err)
            return False

    def paramset_select_notification_off_obj(self):
        """
        Device info -> Parameter Setting -> Modify Parameter Attribute -> Parameter attribute -> Notification Off
        Select the notification_off.
        """
        try:
            self.click_element_hover(self.locator_parameter_setting.notification_off)
            return True
        except Exception as err:
            logging.warning("Select the notification off failure! Cause: %s" % err)
            return False

    def paramset_select_Passive_notification_obj(self):
        """
        Device info -> Parameter Setting -> Modify Parameter Attribute -> Parameter attribute -> Passive notification
        Select the Passive notification.
        """
        try:
            self.click_element_hover(self.locator_parameter_setting.Passive_notification)
            return True
        except Exception as err:
            logging.warning("Select the notification off failure! Cause: %s" % err)
            return False

    def paramset_select_active_notification_obj(self):
        """
        Device info -> Parameter Setting -> Modify Parameter Attribute -> Parameter attribute -> active notification
        Select the active notification.
        """
        try:
            self.click_element_hover(self.locator_parameter_setting.active_notification)
            return True
        except Exception as err:
            logging.warning("Select the notification off failure! Cause: %s" % err)
            return False

    def paramset_input_access_list_obj(self, text):
        """
        Device info -> Parameter Setting -> Modify Parameter Attribute -> Access List
        Input user name.
        """
        for i in range(0, 3):
            if self.element_exists(self.locator_parameter_setting.access_list, timeout=0.1):
                try:
                    self.click_element_hover(self.locator_parameter_setting.access_list)
                    self.insert_text_to_enabled_element(self.locator_parameter_setting.access_list, text)
                    return True
                except Exception as err:
                    logging.warning("Input the access list failure! Cause: %s" % err)
                    return False
            time.sleep(0.1)

    def paramset_select_query_param_attribute_obj(self):
        """
        Device info -> Parameter Setting -> Query Parameter Attribute
        Select the query parameter attribute.
        """
        try:
            self.click_element_hover(self.locator_parameter_setting.query_param_attribute)
            return True
        except Exception as err:
            logging.warning("Select the query param attribute failure! Cause: %s" % err)
            return False

    def paramset_select_add_node_obj(self):
        """
        Device info -> Parameter Setting -> Add Node
        Select the Add node
        """
        for i in range(0, 3):
            if self.element_exists(self.locator_parameter_setting.add_node, timeout=0.2):
                try:
                    self.click_enabled_element(self.locator_parameter_setting.add_node)
                except Exception as err:
                    logging.warning("Select the add node button  failure! Cause: %s" % err)
            time.sleep(0.2)

    def paramset_input_node_name_obj(self, text):
        """
        Device info -> Parameter Setting -> Add Node -> Node Name Box -> Input node name
        -> param value.
        set modify input box.
        """
        for i in range(0, 3):
            if self.element_exists(self.locator_parameter_setting.node_name_box2, timeout=0.1):
                try:
                    self.click_element_hover(self.locator_parameter_setting.node_name_box2)
                    self.insert_text_to_enabled_element(self.locator_parameter_setting.node_name_box2, text)
                    return True
                except Exception as err:
                    logging.warning("Input the node name failure! Cause: %s" % err)
                    return False
            elif self.element_exists(self.locator_parameter_setting.node_name_box1, timeout=0.1):
                try:
                    self.click_element_hover(self.locator_parameter_setting.node_name_box1)
                    self.insert_text_to_enabled_element(self.locator_parameter_setting.node_name_box1, text)
                    return True
                except Exception as err:
                    logging.warning("Input the node name failure! Cause: %s" % err)
                    return False
            time.sleep(0.1)

    def paramset_select_add_node_submit_button_obj(self):
        """
        Device info -> Parameter Setting -> Add Node -> Node Name Box -> Input node name -> Submit
        Select Submit button
        """
        try:
            self.click_element_hover(self.locator_parameter_setting.add_node_submit)
            return True
        except Exception as err:
            logging.warning("Select the submit button failure! Cause: %s" % err)
            return False

    def paramset_search_item_text_check_obj(self, text):
        """
        Device info -> Parameter Setting -> enter search node-> the first search result.
        Check the first item is expected or not.
        """
        self.wait_for_visibility(self.locator_parameter_setting.search_first_item)
        for i in range(20):
            name = self.get_text_by_xpath(self.locator_parameter_setting.search_first_item)
            if len(name) > 6 and text in name:
                return True
            else:
                time.sleep(0.2)
        logging.warning("The first element for search result is not expected! checked: %s, expeced:%s" % (name, text))
        return False

    def paramset_select_searched_del_item_obj(self, text):
        """
        Device info -> Parameter Setting -> enter search node-> the first search result.
        Select the first the result by the search content.
        """
        item_lst = self.get_matching_element(self.locator_parameter_setting.search_items)
        if len(item_lst) == 1:
            try:
                self.click_element_hover(self.locator_parameter_setting.search_first_item)
                return True
            except Exception as err:
                logging.warning("Select the item after input search box failure! Cause: %s" % err)
                return False
                # self.close_browser()
        elif len(item_lst) > 1:
            for i in range(len(item_lst)):
                name = self.get_text_by_xpath(self.locator_parameter_setting.search_n_item % (i+1))
                if name == text + ".":
                    try:
                        self.click_element_hover(self.locator_parameter_setting.search_n_item % (i+1))
                        return True
                    except Exception as err:
                        logging.warning("Select the item after input search box failure! Cause: %s" % err)
                        return False
        else:
            logging.warning("Not find the match items: %s" % text)

    def paramset_select_delete_node_obj(self):
        """
        Device info -> Parameter Setting -> Delete Node
        Select the Delete node
        """
        for i in range(0, 2):
            if self.element_exists(self.locator_parameter_setting.delete_node, timeout=0.2):
                try:
                    self.click_enabled_element(self.locator_parameter_setting.delete_node)
                except Exception as err:
                    logging.warning("Select the delete node button  failure! Cause: %s" % err)
            time.sleep(0.2)

    def paramset_select_del_confirm_obj(self):
        """
        Device info -> Parameter Setting -> Delete Node -> Confirm
        Select the Confirm button
        """
        for i in range(0, 2):
            if self.element_exists(self.locator_parameter_setting.delete_confirm, timeout=0.2):
                try:
                    self.click_enabled_element(self.locator_parameter_setting.delete_confirm)
                except Exception as err:
                    logging.warning("Select the confirm button of delete node failure! Cause: %s" % err)
            time.sleep(0.2)

    def paramset_no_data_found_obj(self, text):
        """
        Device info -> Parameter Setting -> enter search node-> no data found
        Check
        """
        flag = False
        for i in range(0, 30):
            if self.check_if_element_has_text(self.locator_parameter_setting.no_data, "暂无数据", timeout=0.1) or self.check_if_element_has_text(self.locator_parameter_setting.no_data, "No Data", timeout=0.1):
                flag = True
                break
            else:
                time.sleep(0.2)
                # self.click_enabled_element(self.locator_parameter_setting.synchronize)
                # time.sleep(6)
                # self.click_enabled_element(self.locator_parameter_setting.refresh)
                # time.sleep(3)
                # self.insert_text_to_enabled_element(self.locator_parameter_setting.search_node_box, text)
        return flag

    def paramset_close_param_page_obj(self):
        """
        Device info -> Parameter Setting - X（close）
        """
        flag = False
        if self.element_exists(self.locator_parameter_setting.param_page_close):
            for i in range(0, 3):
                try:
                    self.click_enabled_element(self.locator_parameter_setting.param_page_close)
                    flag = True
                    break
                except Exception as e:
                    time.sleep(0.2)
            return flag
