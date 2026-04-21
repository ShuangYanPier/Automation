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
lib_root = os.path.dirname(os.path.abspath(os.path.dirname(__file__)))
lib_root = os.path.dirname(lib_root)
lib_root = os.path.dirname(lib_root)
lib_root = os.path.dirname(lib_root)
lib_root in sys.path and sys.path.remove(lib_root)
lib_root in sys.path or sys.path.insert(0, lib_root)

from testsuite.libraries.selenium.core.debug import catch_interface_exception
from testsuite.libraries.selenium.core.webdrivers import CustomWebDriverChrome
from testsuite.libraries.selenium.lmt.lmt_facade import LmtFacade
# from testsuite.libraries.selenium.core.common import PagePart

global lmt_cls
lmt_cls = None


class lmt(object):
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

    def _create_driver(self):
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
            self._download_dir = tempfile.mkdtemp(suffix="selenium_lmt")
        return self._download_dir

    @catch_interface_exception
    def login(self, url, username='admin', password='admin', browser="Chrome", timeout=60):
        self.browser = browser
        driver = self._create_driver()
        time.sleep(2)
        global lmt_cls
        lmt_cls = LmtFacade(driver)
        print(type(lmt_cls), lmt_cls)
        lmt_cls.login(url, username, password, int(timeout))
        time.sleep(2)

    @catch_interface_exception
    def logout(self, timeout=60):
        lmt_cls.logout(int(timeout))

    @catch_interface_exception
    def close_browser(self):
        """
        Closes browser in any case.

        """
        # global omc_cls
        lmt_cls.page_part.close_browser()

    def is_browser_exist(self):
        return lmt_cls.page_part.is_browser_exist_com()

    @catch_interface_exception
    def lmt_device_manage_click(self):
        """
        Open DeviceManage page.
        Click menu on left navigation bark DeviceManage.
        """
        lmt_cls.lmt_device_manage.lmt_device_manage_click_obj()




    # ===================== 升级管理 =====================
    @catch_interface_exception
    def lmt_device_manage_upgrade_manager_click(self):
        """
        Click the 设备管理 -> 升级管理 on the page.
        """
        lmt_cls.lmt_device_manage.lmt_device_manage_upgrade_manager_click_obj()

    @catch_interface_exception
    def lmt_device_manage_upgrade_manager_switch_to_sub_iframe(self):
        """
        设备管理 -> 升级管理 -> 切换到升级管理 ifaame 1004
        """
        lmt_cls.lmt_device_manage.lmt_device_manage_upgrade_manager_switch_to_sub_iframe_obj()

    @catch_interface_exception
    def lmt_device_manage_upgrade_manager_switch_to_default(self):
        """
        设备管理 -> 升级管理 -> 切换到升级管理 default 页面
        """
        lmt_cls.lmt_device_manage.lmt_device_manage_upgrade_manager_switch_to_default_obj()

    @catch_interface_exception
    def lmt_device_manage_upgrade_manage_dev_ver_refresh_click(self):
        """
        Click the 设备管理 -> 升级管理 -> 设备版本刷新 on the page.
        """
        lmt_cls.lmt_device_manage.lmt_device_manage_upgrade_manage_dev_ver_refresh_click_obj()

    @catch_interface_exception
    def lmt_device_manage_upgrade_manage_dev_ver_upgrade_click(self):
        """
        Click the 设备管理 -> 升级管理 -> 设备版本升级 on the page.
        """
        lmt_cls.lmt_device_manage.lmt_device_manage_upgrade_manage_dev_ver_upgrade_click_obj()

    @catch_interface_exception
    def lmt_device_manage_upgrade_manage_fh_ver_refresh_click(self):
        """
        Click the 设备管理 -> 升级管理 -> FH版本刷新 on the page.
        """
        lmt_cls.lmt_device_manage.lmt_device_manage_upgrade_manage_fh_ver_refresh_click_obj()
    @catch_interface_exception
    def lmt_device_manage_upgrade_manage_fh_ver_upgrade_click(self):
        """
        Click the 设备管理 -> 升级管理 -> FH版本刷新 on the page.
        """
        lmt_cls.lmt_device_manage.lmt_device_manage_upgrade_manage_fh_ver_upgrade_click_obj()

    @catch_interface_exception
    def lmt_device_manage_upgrade_manage_fec_ver_refresh_click(self):
        """
        Click the 设备管理 -> 升级管理 -> FH版本刷新 on the page.
        """
        lmt_cls.lmt_device_manage.lmt_device_manage_upgrade_manage_fec_ver_refresh_click_obj()

    @catch_interface_exception
    def lmt_device_manage_upgrade_manage_fec_ver_upgrade_click(self):
        """
        Click the 设备管理 -> 升级管理 -> FEC版本升级 on the page.
        """
        lmt_cls.lmt_device_manage.lmt_device_manage_upgrade_manage_fec_ver_upgrade_click_obj()

    @catch_interface_exception
    def lmt_device_manage_upgrade_manage_local_version_click(self):
        """
        Click the 设备管理 -> 升级管理 -> 本地软件版本 on the page.
        """
        lmt_cls.lmt_device_manage.lmt_device_manage_upgrade_manage_local_version_click_obj()

    @catch_interface_exception
    def lmt_device_manage_upgrade_manage_local_version_upload(self, load):
        """
        设备管理 -> 升级管理 -> 本地软件版本 -> 上传
        """
        lmt_cls.lmt_device_manage.lmt_device_manage_upgrade_manage_local_version_upload_obj(load)

    @catch_interface_exception
    def lmt_device_manage_upgrade_manage_web_version_click(self):
        """
        设备管理 -> 升级管理 -> 选择网络软件版本上传
        """
        lmt_cls.lmt_device_manage.lmt_device_manage_upgrade_manage_web_version_click_obj()

    @catch_interface_exception
    def lmt_device_manage_upgrade_manage_web_version_addr_input(self, load):
        """
        设备管理 -> 升级管理 -> 网络软件版本 -> 上传地址输入
        """
        lmt_cls.lmt_device_manage.lmt_device_manage_upgrade_manage_web_version_addr_input_obj(load)

    @catch_interface_exception
    def lmt_device_manage_upgrade_manage_web_version_addr_input_ok(self):
        """
        设备管理 -> 升级管理 -> 网络软件版本 -> 上传 -> ok
        """
        lmt_cls.lmt_device_manage.lmt_device_manage_upgrade_manage_web_version_addr_input_ok_obj()

    @catch_interface_exception
    def lmt_device_manage_upgrade_manage_web_version_addr_input_cancel(self):
        """
        设备管理 -> 升级管理 -> 网络软件版本 -> 上传 -> ok
        """
        lmt_cls.lmt_device_manage.lmt_device_manage_upgrade_manage_web_version_addr_input_cancel_obj()

    @catch_interface_exception
    def lmt_device_manage_upgrade_manage_load_upload_result(self):
        """
        设备管理 -> 升级管理 -> 本地软件版本 -> 上传结果
        """
        lmt_cls.lmt_device_manage.lmt_device_manage_upgrade_manage_load_upload_result_obj()

    @catch_interface_exception
    def lmt_device_manage_upgrade_manage_load_upload_delete(self):
        """
        设备管理 -> 升级管理 -> 本地软件版本 -> 上传结果删除
        """
        lmt_cls.lmt_device_manage.lmt_device_manage_upgrade_manage_load_upload_delete_obj()

    @catch_interface_exception
    def lmt_device_manage_upgrade_manage_load_upload_delete_ok(self):
        """
        设备管理 -> 升级管理 -> 本地软件版本 -> 上传结果删除 -> ok
        """
        lmt_cls.lmt_device_manage.lmt_device_manage_upgrade_manage_load_upload_delete_ok_obj()

    @catch_interface_exception
    def lmt_device_manage_upgrade_manage_load_upload_delete_cancel(self):
        """
        设备管理 -> 升级管理 -> 本地软件版本 -> 上传结果删除 -> cancel
        """
        lmt_cls.lmt_device_manage.lmt_device_manage_upgrade_manage_load_upload_delete_cancel_obj()
