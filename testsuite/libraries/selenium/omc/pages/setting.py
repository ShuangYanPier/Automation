# -*- coding: utf-8 -*-
"""
:copyright: CertusNet
:author: ChuJia
:contact: chuj@certus.com.cn
:maintainer: ChuJia
:contact: chuj@certus.com.cn
"""
from __future__ import absolute_import

from testsuite.libraries.selenium.core.common import PagePart
from testsuite.libraries.selenium.core.exceptions import FailedLoginException, ElementIsDisable
from testsuite.libraries.selenium.omc.locators import LocatorOmc

class Setting(PagePart):
    """
    A class manages login page, login function included.
    """

    def __init__(self, driver):
        super(Setting, self).__init__(driver)
        self._driver = driver
        self.locator = LocatorOmc

    def language_to_eng(self, timeout=60):
        """
        Change the language to English.
        """
        try:
            self.perform_element_hover(self.locator.Language)
            self.click_enabled_element(self.locator.English)
        except Exception:
            raise ElementIsDisable("The language was change to English might have failed!")
        finally:
            self.close_browser()

    def language_to_ch(self, timeout=60):
        """
        Change the language to Chinese.
        """
        try:
            self.perform_element_hover(self.locator.Language)
            self.click_enabled_element(self.locator.Chinese)
        except Exception:
            raise ElementIsDisable("The language was change to Chinese might have failed!")
        finally:
            self.close_browser()
