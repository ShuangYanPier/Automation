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


class LocatorDeviceManage(object):
    """
    The locator that in the page main -> device manage ->
    """
    # page for DeviceManage & DeviceInfo main page
    DeviceManage = '//*[@id="main"]/div/div[1]/div/ul/li[3]/div/span'
    DeviceInfo = '//*[@id="main"]/div/div[1]/div/ul/li[3]/ul/li[2]/span'