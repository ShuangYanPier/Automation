Chuj# -*- coding: utf-8 -*-
"""
:copyright: CertusNet
:author: ChuJia
:contact: Chuj@certus.com.cn
:maintainer: ChuJia
:contact: Chuj@certus.com.cn
"""
from __future__ import absolute_import

import logging
import time

from testsuite.libraries.selenium.core.common import PagePart
from testsuite.libraries.selenium.core.exceptions import FailedLoginException, ElementIsDisable
from testsuite.libraries.selenium.omc.locators import LocatorOmc, LocatorDeviceManage
# from testsuite.libraries.selenium.omc.locators import LocatorDeviceInfo
# from testsuite.libraries.selenium.omc.locators import LocatorEthernet
from selenium.common.exceptions import *


class DeviceManage(PagePart):
    """
    A class manages DeviceManage page.
    """

    def __init__(self, driver):
        super(DeviceManage, self).__init__(driver)
        self._driver = driver
        self.locator = LocatorOmc
        self.locator_device_manage = LocatorDeviceManage

    def device_manage_click_obj(self, timeout=30):
        """
        Click the DeviceManage on the left side of the page.
        """
        try:
            self.click_enabled_element(self.locator_device_manage.DeviceManage, timeout)
        except:
            logging.warning("Choose Device Manage failure!")
            # self.close_browser()
