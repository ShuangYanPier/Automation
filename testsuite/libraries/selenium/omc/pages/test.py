# -*- coding: utf-8 -*-
"""
:copyright: CertusNet
:author: ChuJia
:contact: chuj@certus.com.cn
:maintainer: ChuJia
:contact: chuj@certus.com.cn
"""

from selenium.webdriver.support.ui import WebDriverWait
from selenium.webdriver.support import expected_conditions as EC
from selenium.webdriver.common.by import By
from selenium.webdriver.common.keys import Keys
from selenium.webdriver import Chrome, ChromeOptions, ActionChains
import time

class BaseCustomWebDriverChrome(Chrome):

    def __init__(self, options):
        super(BaseCustomWebDriverChrome, self).__init__(chrome_options=options)

    @staticmethod
    def _set_accepting_of_untrusted_certs(options, is_headless):
        options.add_argument('--ignore-certificate-errors')
        if is_headless:
            options.add_argument('--headless')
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
        print("11111111111111111111111111111111111111")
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


if __name__ == "__main__":
    download_dir = r"d:/tmp"
    driver = CustomWebDriverChrome(download_dir)
    print(type(driver))
    url = r'http://{0}:9999/login'.format("172.21.6.215")
    username = "admin"
    passwd = "adminadmin"
    INPUT_USERNAME = '//*[@id="main"]/div/div/div[2]/div/div/form/div[1]/div/div[1]/input'
    INPUT_PASSWORD = '//*[@id="main"]/div/div/div[2]/div/div/form/div[2]/div/div/input'
    LOGIN_BUTTON = '//*[@id="main"]/div/div/div[2]/div/div/form/div[3]/div/button'
    DeviceManage = '//*[@id="main"]/div/div[1]/div/ul/li[3]/div/span'
    DeviceInfo = '//*[@id="main"]/div/div[1]/div/ul/li[3]/ul/li[2]/span'
    Language = '//*[@id="main"]/div/div[2]/div[1]/div[3]/div[3]'
    English = '//*[@id="main"]/div/div[2]/div[1]/div[3]/div[3]/div[2]/ul/li[2]'
    driver.get(url)
    time.sleep(5)
    print(dir(driver))
    print(driver.title)
    driver.find_element(by=By.XPATH, value=INPUT_USERNAME).send_keys(username)
    driver.find_element(by=By.XPATH, value=INPUT_PASSWORD).send_keys(passwd)
    driver.find_element(by=By.XPATH, value=LOGIN_BUTTON).click()
    time.sleep(5)
    lan = driver.find_element(by=By.XPATH, value=Language)
    print("lan", lan)
    ActionChains(driver).move_to_element(lan).pause(1).perform()
    # time.sleep(1)
    eng = driver.find_element(by=By.XPATH, value=English)
    print("eng:", eng)
    ActionChains(driver).move_to_element(eng).pause(1).click().perform()

    print("11111111111111111111", time.ctime())
    WebDriverWait(driver, 30).until(EC.text_to_be_present_in_element((By.XPATH, DeviceManage), 'DeviceManage'))
    print("222222222222222", time.ctime())
    driver.find_element(by=By.XPATH, value=DeviceManage).click()
    time.sleep(10)
    # driver.quit()
