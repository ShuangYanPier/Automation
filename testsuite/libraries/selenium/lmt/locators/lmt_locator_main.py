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


class LmtLocator(object):

    def __init__(self):
        pass

    # General information

    # Login page locators
    LMT_USERNAME = '//*[@id="login-form"]/div[1]/div[@class="el-input el-input--prefix"]/input[@name="username"]'
    LMT_PASSWORD = '//*[@id="login-form"]/div[2]/div/input'
    LOGIN_BUTTON = '//*[@id="login-form"]/div[3]/button'

    # Logout Page locator
    Main_User_Name = '//*[@id="main"]/section/section/header/div/div[2]/div/button/span'
    # Logout = '/html/body/ul/li[@class="el-dropdown-menu__item el-dropdown-menu__item--divided"]/i[text()="注销"]'
    Logout = '/html/body/ul/li[7]'
    Logout_ok_button = '/html/body/div[2]/div/div[3]/button[2]'

    # home page
    Lmt_HomePage = '//*[@id="main"]/section/aside/ul/div[1]/li'










