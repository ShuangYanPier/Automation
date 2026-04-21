# -*- coding: utf-8 -*-
"""
:copyright: CertusNet
:author: ChuJia
:contact: chuj@certus.com.cn
:maintainer: ChuJia
:contact: chuj@certus.com.cn
"""
import time

from testsuite.libraries.selenium.core.common import PagePart
from testsuite.libraries.selenium.omc.pages.login_page import LoginPage
from testsuite.libraries.selenium.omc.pages.device_manage import DeviceManage
from testsuite.libraries.selenium.omc.pages.device_info import DeviceInfo
from testsuite.libraries.selenium.omc.pages.setting import Setting
from testsuite.libraries.selenium.omc.pages.param_search import ParamSearch
from testsuite.libraries.selenium.omc.pages.parameter_setting import ParameterSetting


class Facade(object):
    def __init__(self, driver):
        self._driver = driver
        self._page_part = PagePart(self._driver)
        self._login_page = LoginPage(self._driver)
        # self._logout_page = LogoutPage(self._driver)
        self._device_manage = DeviceManage(self._driver)
        self._device_info = DeviceInfo(self._driver)
        self._setting = Setting(self._driver)
        self._param_search = ParamSearch(self._driver)
        self._param_set = ParameterSetting(self._driver)

    def login(self, url, username, password, timeout=60):
        self._driver.get(url)
        self._login_page.login(username, password, int(timeout))
        time.sleep(5)

    def logout(self, timeout):
        self._login_page.logout(int(timeout))

    @property
    def page_part(self):
        return self._page_part

    @property
    def device_manage(self):
        return self._device_manage

    @property
    def device_info(self):
        return self._device_info

    @property
    def setting(self):
        return self._setting

    @property
    def param_search(self):
        return self._param_search

    @property
    def param_set(self):
        return self._param_set
