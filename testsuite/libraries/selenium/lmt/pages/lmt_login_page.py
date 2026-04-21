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
from testsuite.libraries.selenium.lmt.locators import LmtLocator

# logger = logging.getLogger(__name__)
# logger.addHandler(logging.NullHandler())

class LmtLoginPage(PagePart):
    """
    A class manages log in page, login and logout function included.
    """

    def __init__(self, driver):
        super(LmtLoginPage, self).__init__(driver)
        self._driver = driver
        self.locator = LmtLocator

    def login(self, username, password, timeout=60):
        """
        Login into omc WebEM as Web Element Manager.

        :param username: str, username
        :param password: str, password
        :param timeout: int, timeout for the element be available to click
        """
        self.elements_is_visible(self.locator.LMT_USERNAME)
        try:
            self.insert_text_to_enabled_element(self.locator.LMT_USERNAME, username, timeout)
            self.insert_text_to_enabled_element(self.locator.LMT_PASSWORD, password, timeout)
            self.click_enabled_element(self.locator.LOGIN_BUTTON, timeout)
        except Exception:
            self.close_browser()
            raise FailedLoginException("Login unsuccessful hence exiting")

    def logout(self, timeout=60):
        """
        Logout from omc web.

        :param int timeout: timeout for the element be available to click
        """
        try:
            self.perform_element_hover(self.locator.Main_User_Name)
            time.sleep(0.1)
            self.click_element_hover(self.locator.Logout)
            time.sleep(0.1)
            self.click_enabled_element(self.locator.Logout_ok_button)
        except Exception:
            raise ElementIsDisable("Logout might have failed!")
            self.close_browser()
        # finally:
        #     logging.warning("Logout have failed and the browser was closed.")
        #

    def lmt_home_page(self, timeout=2):
        """
        Click the 首页 on the left side of the page.
        """
        try:
            self.click_enabled_element(self.locator.Lmt_HomePage, timeout)
        except:
            logging.warning("Choose home page failure!")
            # self.close_browser()


