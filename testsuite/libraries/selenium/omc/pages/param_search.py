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
from testsuite.libraries.selenium.omc.locators import LocatorOmc, LocatorDeviceInfo, LocatorParamSearch
# from testsuite.libraries.selenium.omc.locators import LocatorDeviceInfo
# from testsuite.libraries.selenium.omc.locators import LocatorEthernet
from selenium.common.exceptions import *


class ParamSearch(PagePart):
    """
    A class manages parameter search page.
    """

    def __init__(self, driver):
        super(ParamSearch, self).__init__(driver)
        self._driver = driver
        self.locator = LocatorOmc
        self.locator_device_info = LocatorDeviceInfo
        self.locator_param_search = LocatorParamSearch

    def wait_for_element_exist(self, xpath):
        for i in range(0, 30):
            if self.element_exists(xpath):
                break
            else:
                time.sleep(0.2)

    def param_search_button_click_obj(self, timeout=30):
        """
        Click the ParamSearch on the left side of the page.
        """
        try:
            self.click_enabled_element(self.locator_device_info.ParamSearch, timeout)
            time.sleep(0.5)
        except:
            logging.warning("Choose ParamSearch failure!")
            # self.close_browser()

    def parameter_search_button_click_obj(self, timeout=30):
        """
        Click ParamSearch-> Parameter Search.
        """
        try:
            self.click_enabled_element(self.locator_param_search.Parameter_Search, timeout)
            time.sleep(0.5)
        except:
            logging.warning("Choose Parameter Search failure!")
            # self.close_browser()

    def parameter_search_history_button_click_obj(self, timeout=30):
        """
        Click ParamSearch-> Parameter Search Histroy.
        """
        try:
            self.click_enabled_element(self.locator_param_search.Parameter_Search_History, timeout)
            time.sleep(0.5)
        except:
            logging.warning("Choose Parameter Search History failure!")
            # self.close_browser()

    def paramsearch_parameter_name_input_obj(self, check_item):
        if self.element_exists(self.locator_param_search.View_Close):
            self.paramsearch_view_close_click_obj()
        try:
            self.insert_text_to_enabled_element(self.locator_param_search.Parameter_Name, check_item)
            time.sleep(0.2)
            # self.click_enabled_element(self.locator.LOGIN_BUTTON, timeout)
        except Exception:
            # self.close_browser()

            raise FailedLoginException("Parameter Name input failure!")

    def paramsearch_rpc_method_value_obj(self, timeout=30):
        """
        Select the RPC Method.
        """
        try:
            self.click_enabled_element(self.locator_param_search.RPC_Method, timeout)
            time.sleep(0.1)
            self.click_element_hover(self.locator_param_search.RPC_Method_value)
        except Exception as err:
            logging.warning("RPC Method selected failure! Cause: %s" % err)
            # self.close_browser()

    def paramsearch_rpc_method_name_obj(self, timeout=30):
        """
        Select the RPC Method.
        """
        try:
            self.click_enabled_element(self.locator_param_search.RPC_Method, timeout)
            time.sleep(0.1)
            self.click_element_hover(self.locator_param_search.RPC_Method_name)
        except Exception as err:
            logging.warning("RPC Method selected failure! Cause: %s" % err)
            # self.close_browser()

    def paramsearch_rpc_method_attribute_obj(self, timeout=30):
        """
        Select the RPC Method.
        """
        try:
            self.click_enabled_element(self.locator_param_search.RPC_Method, timeout)
            time.sleep(0.1)
            self.click_element_hover(self.locator_param_search.RPC_Method_attribute)
        except Exception as err:
            logging.warning("RPC Method selected failure! Cause: %s" % err)
            # self.close_browser()

    def paramsearch_search_click_obj(self, timeout=30):
        """
        Click the Search button on the ParamSearch page.
        """
        try:
            self.click_enabled_element(self.locator_param_search.Search, timeout)
            time.sleep(0.5)
        except:
            logging.warning("Choose Search button failure!")
            # self.close_browser()

    def paramsearch_search_name_click_obj(self, timeout=30):
        """
        Click the Search button on the ParamSearch page.
        """
        try:
            self.click_enabled_element(self.locator_param_search.Search_Name, timeout)
            time.sleep(0.5)
        except:
            logging.warning("query name: Choose Search button failure!")
            # self.close_browser()

    def paramsearch_reset_click_obj(self, timeout=30):
        """
        Click the reset button on the ParamSearch page.
        """
        try:
            self.click_enabled_element(self.locator_param_search.Reset, timeout)
            time.sleep(0.5)
        except:
            logging.warning("Choose Reset button failure!")
            # self.close_browser()

    def paramsearch_select_equipment_click_obj(self, timeout=30):
        """
        Click the Select Equipment button on the ParamSearch page.
        """
        try:
            self.click_enabled_element(self.locator_param_search.Select_Equipment, timeout)
            time.sleep(0.5)
        except:
            logging.warning("Choose Select Equipment failure!")
            # self.close_browser()

    def paramsearch_select_equipment_serial_number_input_obj(self, serial_number):
        """
        Input the Select Equipment->Serial Number on the ParamSearch page.
        """
        try:
            self.insert_text_to_enabled_element(self.locator_param_search.Select_Equipment_Serial_Number, serial_number)
            time.sleep(0.1)
        except Exception as err:
            logging.warning("Input serial number failure! Cause:%s" % err)
            # self.close_browser()

    def paramsearch_select_equipment_reset_click_obj(self, timeout=30):
        """
        Click the ParamSearch -> Select Equipment -> Reset button.
        """
        self.wait_for_element_exist(self.locator_param_search.Select_Equipment_Reset)
        try:
            self.click_enabled_element(self.locator_param_search.Select_Equipment_Reset, timeout)
            time.sleep(0.5)
        except:
            logging.warning("Choose Select Equipment -> Reset failure!")
            # self.close_browser()

    def paramsearch_select_equipment_search_click_obj(self, timeout=30):
        """
        Click the ParamSearch -> Select Equipment -> Search button.
    """
        self.wait_for_element_exist(self.locator_param_search.Select_Equipment_Search)
        try:
            self.click_enabled_element(self.locator_param_search.Select_Equipment_Search, timeout)
            time.sleep(1)
        except:
            logging.warning("Choose Select Equipment -> Search failure!")
            # self.close_browser()

    def paramsearch_select_equipment_open_up_put_away_click_obj(self, timeout=30):
        """
        Click the ParamSearch -> Select Equipment -> Open up/Put away button.
        """
        try:
            self.click_enabled_element(self.locator_param_search.Select_Equipment_Open_up_Put_away, timeout)
            time.sleep(0.5)
        except:
            logging.warning("Choose Select Equipment -> Open up/Put away failure!")
            # self.close_browser()

    def next_level_ture_obj(self, timeout=30):
        """
        Select Query parameter name -> nextLevel -> True.
        """
        try:
            self.click_enabled_element(self.locator_param_search.nextLevel, timeout)
            time.sleep(0.2)
            self.click_element_hover(self.locator_param_search.nextLevel_true)
        except Exception as err:
            logging.warning("Select nextLevel -> True False! Cause: %s" % err)
            # self.close_browser()

    def next_level_false_obj(self, timeout=30):
        """
        Select the Query parameter name -> nextLevel -> False.
        """
        try:
            self.click_enabled_element(self.locator_param_search.nextLevel, timeout)
            time.sleep(0.2)
            self.click_element_hover(self.locator_param_search.nextLevel_false)
        except Exception as err:
            logging.warning("Select nextLevel -> False False! Cause: %s" % err)
            # self.close_browser()

    def paramsearch_select_equipment_checkbox_click_obj(self, timeout=30):
        """
        Click the Select Equipment button on the ParamSearch page.
        """
        self.wait_for_element_exist(self.locator_param_search.Select_Equipment_checkbox)
        time.sleep(0.5)
        try:
            self.select_checkbox_by_xpath(self.locator_param_search.Select_Equipment_checkbox)
            time.sleep(0.2)
        except:
            logging.warning("Choose Select Equipment -> Checkbox failure!")
            # self.close_browser()

    def paramsearch_select_equipment_clear_select_click_obj(self, timeout=30):
        """
        Click the parameterSearch -> Select Equipment -> Clear Select button.
        """
        try:
            self.click_enabled_element(self.locator_param_search.Select_Equipment_Clear_Select, timeout)
            time.sleep(0.2)
        except:
            logging.warning("Choose Select Equipment -> Clear Select failure!")
            # self.close_browser()

    def paramsearch_select_equipment_close_click_obj(self, timeout=30):
        """
        Click the parameterSearch -> Select Equipment -> close button.
        """
        try:
            self.click_enabled_element(self.locator_param_search.Select_Equipment_Close, timeout)
            time.sleep(0.2)
        except:
            logging.warning("Choose Select Equipment -> Close failure!")
            # self.close_browser()

    def paramsearch_view_check_obj(self, timeout=30):
        """
        Click the view button on the ParamSearch page.
        """
        self.wait_for_element_exist(self.locator_param_search.View)
        try:
            self.click_enabled_element(self.locator_param_search.View, timeout)
            time.sleep(0.2)
            return True
        except:
            logging.warning("Click paramsearch view button failure!")
            # self.close_browser()
        return False

    def paramsearch_view_refresh_click_obj(self, timeout=5):
        """
        Click the view -> refresh button on the ParamSearch page.
        """
        # time.sleep(0.2)
        for i in range(0, 10):
            if self.element_exists(self.locator_param_search.View_Refresh) or \
                    self.element_exists(self.locator_param_search.View_Refresh_en):
                break
            else:
                time.sleep(0.2)
        try:
            if self.element_exists(self.locator_param_search.View_Refresh, 1):
                self.click_enabled_element(self.locator_param_search.View_Refresh, 1)
                time.sleep(0.2)
            elif self.element_exists(self.locator_param_search.View_Refresh_en, 1):
                self.click_enabled_element(self.locator_param_search.View_Refresh_en, 1)
                time.sleep(0.2)
        except:
            self.click_enabled_element(self.locator_param_search.view_export_cancel, timeout)
            logging.warning("Choose view -> refresh button failure!")
            # self.close_browser()

    def paramsearch_view_status_obj(self, timeout=30):
        """
        Click the view -> refresh button on the ParamSearch page.
        """
        result = ''
        self.wait_for_element_exist(self.locator_param_search.View_Status)
        try:
            result = self.get_text(self.locator_param_search.View_Status, timeout)
            time.sleep(0.2)
        except:
            logging.warning("Get the view -> Parameter Details status failure!")
            # self.close_browser()
        return result

    def paramsearch_view_table_detail_exist_obj(self, timeout=1):
        """
        Click the view -> parameter detail -> table not NULL.
        """
        result = ''
        try:
            result = self.elements_is_visible(self.locator_param_search.View_table_detail, timeout)
            time.sleep(0.2)
        except:
            logging.warning("Check the parameter detail failure!")
            # self.close_browser()
        return result

    def paramsearch_view_close_click_obj(self, timeout=2):
        """
        Click the view -> refresh button on the ParamSearch page.
        """
        for i in range(0, 3):
            if self.element_exists(self.locator_param_search.View_Close) or \
                    self.element_exists(self.locator_param_search.view_export_cancel):
                try:
                    if self.element_exists(self.locator_param_search.View_Close):
                        self.click_enabled_element(self.locator_param_search.View_Close, timeout)
                        time.sleep(0.2)
                    elif self.element_exists(self.locator_param_search.view_export_cancel):
                        self.click_enabled_element(self.locator_param_search.view_export_cancel, timeout)
                        self.click_enabled_element(self.locator_param_search.View_Close, timeout)
                        time.sleep(0.2)
                except:
                    logging.warning("Try: %s, Choose view -> clsose: 'X' for close failure!" % i)
                    # self.close_browser()
                break
            else:
                logging.warning("Choose view -> clsose: 'X' again!")
                continue

    def paramsearch_view_check_result_obj(self):
        """
        This function should be to ParamSearch -> Search then enter View page.
        """
        for i in range(0, 36):
            result_status = self.paramsearch_view_status_obj()
            result_table_detail = self.paramsearch_view_table_detail_exist_obj()
            # logging.warning("i:%s" % i)
            # logging.warning("view status: %s" % result_status)
            # logging.warning("view table:%s" % result_table_detail)
            if "Invalid parameter name" in result_status or "failed" in result_status:
                logging.warning("The parameter name is Invalid!")
                return False
            if "complete" in result_status and result_table_detail is True:
                return True
            if i >= 35:
                logging.warning("View check reach max times!")
                return False
            # Wait for refresh time progressive increase. max:355s
            t = 0.5 if i < 10 else 1
            t = i - 5 if 10 <= i < 20 else t
            t = i - 10 if 20 <= i < 35 else t
            time.sleep(t)
            self.paramsearch_view_refresh_click_obj()
        logging.warning("cyclic check the view table end but no result!")
        return False


    def paramsearch_view_check_result_only_status_obj(self):
        """
        This function should be go to ParamSearch -> Search then enter View page.
        """
        for i in range(0, 30):
            self.paramsearch_view_refresh_click_obj()
            result_status = self.paramsearch_view_status_obj()
            # print("view status:", result_status)
            # print("view table:", result_table_detail)
            if "Invalid parameter name" in result_status:
                logging.warning("The parameter name is Invalid!")
                return False
            if "complete" in result_status:
                return True
            if i >= 27:
                logging.warning("View check reach max times!")
                return False
            t = 1 if i < 10 else i - 5
            time.sleep(t)
        logging.warning("cyclic check the view table end but no result!")
        return False

    def paramsearch_view_get_name_obj(self, timeout=30):
        """
        Get the value from param-search -> view -> item name.
        """
        value = None
        try:
            value = self.get_text_by_xpath(self.locator_param_search.view_get_name, timeout)
            time.sleep(0.2)
        except:
            logging.warning("Choose view -> Not get the value from searh result item!")
            # self.close_browser()
        return value

    def paramsearch_view_get_value_obj(self, timeout=30):
        """
        Get the value from param-search -> view -> item value.
        """
        value = None
        try:
            value = self.get_text_by_xpath(self.locator_param_search.view_get_value, timeout)
            time.sleep(0.2)
        except:
            logging.warning("Choose view -> Not get the value from searh result item!")
            # self.close_browser()
        return value

    def paramsearch_view_get_attr_obj(self, timeout=30):
        """
        Get the value from param-search -> view -> item attribute.
        """
        value = None
        try:
            value = self.get_text_by_xpath(self.locator_param_search.view_get_attr, timeout)
            time.sleep(0.2)
        except:
            logging.warning("Choose view -> Not get the value from searh result item!")
            # self.close_browser()
        return value
