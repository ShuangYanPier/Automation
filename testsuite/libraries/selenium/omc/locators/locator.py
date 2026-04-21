# -*- coding: utf-8 -*-
"""
:copyright: CertusNet
:author: ChuJia
:contact: chuj@certus.com.cn
:maintainer: ChuJia
:contact: chuj@certus.com.cn
"""
from __future__ import absolute_import

from selenium.webdriver.common.by import By


class LocatorOmc(object):

    def __init__(self):
        pass

    # General information

    # Login page locators
    INPUT_USERNAME = '//*[@id="main"]/div/div/div[2]/div/div/form/div[1]/div/div[1]/input'
    INPUT_PASSWORD = '//*[@id="main"]/div/div/div[2]/div/div/form/div[2]/div/div/input'
    LOGIN_BUTTON = '//*[@id="main"]/div/div/div[2]/div/div/form/div[3]/div/button'

    # Logout Page locator
    Main_User_Name = '//*[@id="main"]/div/div[2]/div[1]/div[3]/div[7]/div/div/div[1]'
    Logout = '//*[@id="main"]/div/div[2]/div[1]/div[3]/div[7]/div/div/div[2]/ul/li[4]'

    # Language setting
    Language = '//*[@id="main"]/div/div[2]/div[1]/div[3]/div[3]'
    Chinese = '//*[@id="main"]/div/div[2]/div[1]/div[3]/div[3]/div[2]/ul/li[1]'
    English = '//*[@id="main"]/div/div[2]/div[1]/div[3]/div[3]/div[2]/ul/li[2]'







