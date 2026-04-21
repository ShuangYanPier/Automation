# -*- coding: utf-8 -*-
"""
:copyright: certusnet
:author: ChuJia
:contact: chuj@certusnet.com.cn
:maintainer: ChuJia
:contact: chuj@certusnet.com.cn
"""
from selenium.webdriver import Chrome, ChromeOptions


class BaseCustomWebDriverChrome(Chrome):

    def __init__(self, options):
        super(BaseCustomWebDriverChrome, self).__init__(chrome_options=options)

    @staticmethod
    def _set_accepting_of_untrusted_certs(options, is_headless):
        # 无痕模式
        options.add_argument("--incognito")
        options.add_argument('--ignore-certificate-errors')
        options.add_argument('--ignore-ssl-errors')
        options.add_argument("--disable-background-networking")
        options.add_argument('--log-level=1')  #   INFO=0 WARNING=1 LOG_ERROR=2 LOG_FATAL=3 default is 0
        if is_headless:
            options.add_argument('--headless')
            options.add_argument('--silent')
        return options

    @staticmethod
    def _set_window_options(options):
        options.add_argument("--start-maximized")
        options.add_argument("--window-size=1920,1080")
        options.add_argument("--window-position=0,0")
        return options

    @staticmethod
    def _set_prefs(options, download_dir):
        prefs = {"profile.default_content_settings.popups": 0,
                 "download.default_directory": download_dir,
                 "directory_upgrade": True}
        options.add_experimental_option("prefs", prefs)
        return options

    def __enter__(self):
        return self

    def __exit__(self, exc_type, exc_val, exc_tb):
        self.quit()


class CustomWebDriverChrome(BaseCustomWebDriverChrome):

    def __init__(self, download_dir, is_headless=False):
        options = ChromeOptions()
        options = self._set_accepting_of_untrusted_certs(options, is_headless)
        options = self._set_window_options(options)
        options = self._set_prefs(options, download_dir)
        options.add_experimental_option('detach', True)
        super(CustomWebDriverChrome, self).__init__(options=options)


