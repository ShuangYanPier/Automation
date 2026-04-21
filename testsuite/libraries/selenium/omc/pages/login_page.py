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
from testsuite.libraries.selenium.omc.locators import LocatorOmc

# logger = logging.getLogger(__name__)
# logger.addHandler(logging.NullHandler())


# class LoginPage(PagePart):
#     def __init__(self, driver, version=None):
#         super(LoginPage, self).__init__(driver)
#         self.locator = LocatorOmc
#
#     def enter_username(self, locator, username, timeout=60):
#         self.insert_text_to_enabled_element(locator, username, timeout)
#
#     def enter_password(self, locator, password, timeout=60):
#         self.insert_text_to_enabled_element(locator, password, timeout)
#
#     def click_login(self, locator, timeout=60):
#         self.click_enabled_element(locator, timeout)


class LoginPage(PagePart):
    """
    A class manages log in page, login and logout function included.
    """

    def __init__(self, driver):
        super(LoginPage, self).__init__(driver)
        self._driver = driver
        self.locator = LocatorOmc

    def login(self, username, password, timeout=60):
        """
        Login into omc WebEM as Web Element Manager.

        :param username: str, username
        :param password: str, password
        :param timeout: int, timeout for the element be available to click
        """
        self.elements_is_visible(self.locator.INPUT_USERNAME)
        try:
            self.insert_text_to_enabled_element(self.locator.INPUT_USERNAME, username, timeout)
            self.insert_text_to_enabled_element(self.locator.INPUT_PASSWORD, password, timeout)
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
            self.click_element_hover(self.locator.Logout)
        except Exception:
            raise ElementIsDisable("Logout might have failed!")
        finally:
            logging.warning("Logout have failed and the browser was closed.")
            self.close_browser()
