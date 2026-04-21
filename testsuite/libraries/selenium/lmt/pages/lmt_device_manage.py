# -*- coding: utf-8 -*-
"""
:copyright: CertusNet
:author: ChuJia
:contact: chuj@certus.com.cn
:maintainer: ChuJia
:contact: chuj@certus.com.cn
"""
from __future__ import absolute_import
import os
import logging
import time

from testsuite.libraries.selenium.core.common import PagePart
from testsuite.libraries.selenium.core.exceptions import FailedLoginException, ElementIsDisable
from testsuite.libraries.selenium.lmt.locators import LmtLocator, LmtLocatorDeviceManage
# from testsuite.libraries.selenium.omc.locators import LocatorDeviceInfo
# from testsuite.libraries.selenium.omc.locators import LocatorEthernet
from selenium.common.exceptions import *


class LmtDeviceManage(PagePart):
    """
    A class manages DeviceManage page.
    """

    def __init__(self, driver):
        super(LmtDeviceManage, self).__init__(driver)
        self._driver = driver
        self.locator = LmtLocator
        self.locator_device_manage = LmtLocatorDeviceManage

    def lmt_device_manage_click_obj(self, timeout=30):
        """
        Click the DeviceManage on the left side of the page.
        """
        try:
            self.click_enabled_element(self.locator_device_manage.Lmt_DeviceManage, timeout)
        except:
            logging.warning("Choose Device Manage failure!")
            # self.close_browser()

    # ===================== 系统信息 =====================
    def lmt_device_manage_sysinfo_click_obj(self, timeout=5):
        """
        Click the 设备管理 -> 系统信息 on the left side of the page.
        """
        try:
            self.click_enabled_element(self.locator_device_manage.Lmt_DM_SysInfo, timeout)
        except:
            logging.warning("Choose system info failure!")
            # self.close_browser()

    # ===================== 设备拓扑 =====================
    def lmt_device_manage_device_topo_click_obj(self, timeout=5):
        """
        Click the 设备管理 -> 设备拓扑 on the left side of the page.
        """
        try:
            self.click_enabled_element(self.locator_device_manage.Lmt_DM_DeviceTopo, timeout)
        except:
            logging.warning("Choose system info failure!")
            # self.close_browser()

    # ===================== 升级管理 =====================
    def lmt_device_manage_upgrade_manager_click_obj(self, timeout=5):
        """
        Click the 设备管理 -> 升级管理 on the page.
        """
        try:
            self.click_enabled_element(self.locator_device_manage.Lmt_DM_UpgradeManage, timeout)
            time.sleep(0.1)
        except:
            logging.warning("Choose Upgrade Manage failure!")

    def lmt_device_manage_upgrade_manager_switch_to_sub_iframe_obj(self, timeout=5):
        """
        设备管理 -> 升级管理 -> 切换到升级管理 ifaame 1004
        """
        try:
            self._driver.switch_to.frame(self.locator_device_manage.Lmt_DM_UpgradeManage_id)
            time.sleep(0.1)
        except:
            logging.warning("Switch to iframe 1004 failure!")

    def lmt_device_manage_upgrade_manager_switch_to_default_obj(self, timeout=5):
        """
        设备管理 -> 升级管理 -> 切换到升级管理 default 页面
        """
        try:
            self._driver.switch_to.default_content()
        except:
            logging.warning("Switch to iframe default failure!")

    def lmt_device_manage_upgrade_manage_dev_ver_refresh_click_obj(self, timeout=5):
        """
        Click the 设备管理 -> 升级管理 -> 设备版本刷新 on the page.
        """
        try:
            self.click_enabled_element(self.locator_device_manage.Lmt_DM_DeviceVerRefresh, timeout)
        except:
            logging.warning("Choose device version refresh failure!")

    def lmt_device_manage_upgrade_manage_dev_ver_upgrade_click_obj(self, timeout=5):
        """
        Click the 设备管理 -> 升级管理 -> 设备版本升级 on the page.
        """
        try:
            self.click_enabled_element(self.locator_device_manage.Lmt_DM_DeviceVerUpgrade, timeout)
        except:
            logging.warning("Choose device version upgrade failure!")

    def lmt_device_manage_upgrade_manage_fh_ver_refresh_click_obj(self, timeout=5):
        """
        Click the 设备管理 -> 升级管理 -> FH版本刷新 on the page.
        """
        try:
            self.click_enabled_element(self.locator_device_manage.Lmt_DM_FHVerRefresh, timeout)
        except:
            logging.warning("Choose FH version refresh failure!")

    def lmt_device_manage_upgrade_manage_fh_ver_upgrade_click_obj(self, timeout=5):
        """
        Click the 设备管理 -> 升级管理 -> FH版本升级 on the page.
        """
        try:
            self.click_enabled_element(self.locator_device_manage.Lmt_DM_FHVerUpgrade, timeout)
        except:
            logging.warning("Choose FH version upgrade failure!")

    def lmt_device_manage_upgrade_manage_fec_ver_refresh_click_obj(self, timeout=5):
        """
        Click the 设备管理 -> 升级管理 -> FEC版本刷新 on the page.
        """
        try:
            self.click_enabled_element(self.locator_device_manage.Lmt_DM_FECVerRefresh, timeout)
        except:
            logging.warning("Choose FEC version refresh failure!")

    def lmt_device_manage_upgrade_manage_fec_ver_upgrade_click_obj(self, timeout=5):
        """
        Click the 设备管理 -> 升级管理 -> FEC版本升级 on the page.
        """
        try:
            self.click_enabled_element(self.locator_device_manage.Lmt_DM_FECVerUpgrade, timeout)
        except:
            logging.warning("Choose FEC version upgrade failure!")

    def lmt_device_manage_upgrade_manage_local_version_click_obj(self, timeout=5):
        """
        Click the 设备管理 -> 升级管理 -> 本地软件版本 on the page.
        """
        try:
            self.click_enabled_element(self.locator_device_manage.Lmt_DM_UM_LocalVer, timeout)
        except:
            logging.warning("Choose local software version failure!")

    def lmt_device_manage_upgrade_manage_local_version_upload_obj(self, load=r"D:\load\flexEzRAN-R4-Build04A-DM-ERU-1024-1841.tgz"):
        """
        设备管理 -> 升级管理 -> 本地软件版本 ->上传
        """
        if os.path.exists(load):
            try:
                self._driver.find_element('xpath', self.locator_device_manage.Lmt_DM_UM_LocalVer_input).send_keys(load)
            except:
                logging.warning("Choose local software version failure!")
        else:
            logging.warning("Choose local software version path not exist, failure!")

    def lmt_device_manage_upgrade_manage_web_version_click_obj(self, timeout=5):
        """
        Click the 设备管理 -> 升级管理 -> 网络软件版本 on the left side of the page.
        """
        try:
            self.click_enabled_element(self.locator_device_manage.Lmt_DM_UM_WebVer, timeout)
        except:
            logging.warning("Choose web software version failure!")

    def lmt_device_manage_upgrade_manage_web_version_addr_input_obj(self, load, timeout=5):
        """
        设备管理 -> 升级管理 -> 网络软件版本 -> 输入网络版本地址.
        """
        try:
            self.insert_text_to_enabled_element(self.locator_device_manage.Lmt_DM_UM_WebVer_addr_input, load, timeout)
        except:
            logging.warning("Input web software version failure!")

    def lmt_device_manage_upgrade_manage_web_version_addr_input_ok_obj(self, timeout=5):
        """
        设备管理 -> 升级管理 -> 网络软件版本 -> 输入网络版本地址 -> ok.
        """
        try:
            self.click_enabled_element(self.locator_device_manage.Lmt_DM_UM_WebVer_addr_input_ok, timeout)
        except:
            logging.warning("choose web software version confirm button failure!")

    def lmt_device_manage_upgrade_manage_web_version_addr_input_cancel_obj(self, timeout=5):
        """
        设备管理 -> 升级管理 -> 网络软件版本 -> 输入网络版本地址 -> cancel.
        """
        try:
            self.click_enabled_element(self.locator_device_manage.Lmt_DM_UM_WebVer_addr_input_cancel, timeout)
        except:
            logging.warning("choose web software version cancel button failure!")

    def lmt_device_manage_upgrade_manage_load_upload_result_obj(self):
        """
        设备管理 -> 升级管理 -> 本地软件版本 上传文件后的检查
        在10分钟内进行检查。
        """
        result = ''
        for i in range(1, 90):

            try:
                result = self._driver.find_element('xpath', self.locator_device_manage.Lmt_DM_UM_LocalVer_info).text
                print("waite for upload result00:", result)
            except NoSuchElementException:
                result = self._driver.find_element('xpath', self.locator_device_manage.Lmt_DM_UM_LocalVer_info_web).text
                print("waite for upload result11:", result)
            except Exception as e:
                print("eeeee:", e)
                logging.warning("Try times: %s. Choose local software version upload result failure!" % (i,))
            if "MD5SUM" not in result:
                time.sleep(10)
            else:
                break
        return result

    def lmt_device_manage_upgrade_manage_load_upload_delete_obj(self, timeout=5):
        """
        设备管理 -> 升级管理 -> 网络软件版本 -> 删除上传load.
        """
        try:
            self.perform_element_hover(self.locator_device_manage.Lmt_DM_UM_LocalVer_info, 2)
            time.sleep(0.2)
        except Exception as e:
            logging.warning("Move the mouse to the delete load failure!")
        try:
            self.click_element_hover(self.locator_device_manage.Lmt_DM_UM_LocalVer_delete2, 2)
            time.sleep(0.1)
        except Exception as e:
            logging.warning("Click delete the uploaded load failure!")

    def lmt_device_manage_upgrade_manage_load_upload_delete_ok_obj(self, timeout=5):
        """
        设备管理 -> 升级管理 -> 网络软件版本 -> 删除上传版本 -> ok.
        """
        try:
            self.click_enabled_element(self.locator_device_manage.Lmt_DM_UM_LocalVer_delete_ok, timeout)
            time.sleep(0.5)
        except:
            logging.warning("Click delete upload version ok button failure!")

    def lmt_device_manage_upgrade_manage_load_upload_delete_cancel_obj(self, timeout=5):
        """
        设备管理 -> 升级管理 -> 网络软件版本 -> 删除上传版本 -> cancel.
        """
        try:
            self.click_enabled_element(self.locator_device_manage.Lmt_DM_UM_LocalVer_delete_cancel, timeout)
            time.sleep(0.1)
        except:
            logging.warning("Click delete upload version cancel button failure!")

    def lmt_device_manage_upgrade_manage_device_ver_upgrade_stauts(self, timeout=5):
        """
        设备管理 -> 升级管理 -> 设备版本升级状态.
        """
        try:
            self.get_text(self.locator_device_manage.Lmt_DM_UM_DeviceVer_UpgradeStatus, timeout)
            time.sleep(0.1)
        except:
            logging.warning("Get upgrade status failure!")

    def lmt_device_manage_upgrade_manage_device_ver_upgrade_result(self, timeout=5):
        """
        设备管理 -> 升级管理 -> 设备版本升级结果.
        例子：安装完成,稍后重启请刷新
        在子页面外
        """
        try:
            self.get_text(self.locator_device_manage.Lmt_DM_UM_DeviceVer_UpgradeResult, timeout)
            time.sleep(0.1)
        except:
            logging.warning("Get upgrade result failure!")

    # ===================== 文件管理 =====================
    def lmt_device_manage_file_manager_click_obj(self, timeout=5):
        """
        Click the 设备管理 -> 文件管理 on the left side of the page.
        """
        try:
            self.click_enabled_element(self.locator_device_manage.Lmt_DM_FileManager, timeout)
        except:
            logging.warning("Choose File Manager failure!")
            # self.close_browser()
