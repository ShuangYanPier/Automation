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
from testsuite.libraries.selenium.lmt.pages.lmt_login_page import LmtLoginPage
from testsuite.libraries.selenium.lmt.pages.lmt_device_manage import LmtDeviceManage



class LmtFacade(object):
    def __init__(self, driver):
        self._driver = driver
        self._page_part = PagePart(self._driver)
        self._login_page = LmtLoginPage(self._driver)
        self._lmt_device_manage = LmtDeviceManage(self._driver)

    def login(self, url, username, password, timeout=60):
        self._driver.get(url)
        self._login_page.login(username, password, int(timeout))
        time.sleep(3)

    def logout(self, timeout):
        self._login_page.logout(int(timeout))

    @property
    def page_part(self):
        return self._page_part

    @property
    def lmt_device_manage(self):
        return self._lmt_device_manage
