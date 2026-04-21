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


class LocatorDeviceInfo(object):
    deviceinfo_reset = '//*[@id="main-single-page"]/div/div[1]/div[2]/div[1]/form/div[3]/div/button[2]/span'
    deviceinfo_reset1 = '//*[@id="main-single-page"]/div/div[1]/div[2]/div[1]/form/div[13]/div/button[2]/span'
    SearchOpenUp = '//*[@id="main-single-page"]/div/div[1]/div[2]/div[1]/form/div[3]/div/a'
    SearchDeviceName = '//*[@id="main-single-page"]/div/div[1]/div[2]/div[1]/form/div[1]/div/div/div/input'
    SearchIPAddress = '//*[@id="main-single-page"]/div/div[1]/div[2]/div[1]/form/div[6]/div/div/div/input'
    SearchOnlineStatus = '//*[@id="main-single-page"]/div/div[1]/div[2]/div[1]/form/div[2]/div/div/div/div[1]'
    clear_select = '/html/body/div[1]/div/div[4]/div/div/div[1]/div[2]/div[2]/div[2]/div/span[2]/a[2]'
    Online = '//*[@id="main-single-page"]/div/div[1]/div[2]/div[1]/form/div[2]/div/div/div/div[2]/ul[2]/li[1]'
    Offline = '//*[@id="main-single-page"]/div/div[1]/div[2]/div[1]/form/div[2]/div/div/div/div[2]/ul[2]/li[2]'
    # DeviceInfo_Search = '//*[@id="main-single-page"]/div/div[1]/div[contains(@class, "search-content")]/div[contains(@class, "begin-search")]/form/div[contains(@class, "ivu-col-span-md-24")]/div[@class="ivu-row"]/button[contains(@class, "search-btn")]'
    DeviceInfo_Search = '//*[@id="main-single-page"]/div/div[1]/div[2]/div[contains(@class,"begin-search")]/form/div[contains(@class,"ivu-col")]/div[@class="ivu-row"]/button[contains(@class,"search-btn")]/span/span'
    DeviceInfo_Search3 = '//*[@id="main-single-page"]/div/div[1]/div[2]/div[1]/form/div[3]/div/button[1]/span/span'
    DeviceInfo_Search13 = '//*[@id="main-single-page"]/div/div[1]/div[2]/div[1]/form/div[13]/div/button[1]/span/span'

    # select testline device and select parameter setting and jump to parameter setting page
    DeviceCheckBox = '//*[@id="main-single-page"]/div/div[1]/div[2]/div[2]/div[3]/div/div[1]/div[4]/div[2]/table/' \
                     'tbody/tr[@class="ivu-table-row"]/td[1]/div/label/span/input'
    # the first device 设备序列号
    DeviceSerial = '//*[@id="main-single-page"]/div/div[1]/div[2]/div[2]/div[3]/div/div[1]/div[2]/table/tbody/tr/td[3]'
    ParameterSetting_Main = '//*[@id="main-single-page"]/div/div[1]/div[2]/div[2]/div[1]/div[1]/div[1]/div[1]'
    ParameterSetting_en = '//*[@id="main-single-page"]/div/div[1]/div[2]/div[2]/div[1]/div[1]/div[1]/div[2]/ul/li[1]'

    # parameter setting



    # ParamSearch
    ParamSearch = '//*[@id="main"]/div/div[1]/div/ul/li[3]/ul/li[3]/span'


if __name__ == "__main__":
    pass

