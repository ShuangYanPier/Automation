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


class LocatorParamSearch(object):
    # arrow
    Parameter_Search = '//*[@id="main-single-page"]/div/div/div[1]/div/div/div/div/div[2]'
    Parameter_Search_History = '//*[@id="main-single-page"]/div/div/div[1]/div/div/div/div/div[3]'
    Parameter_Name = '//*[@id="main-single-page"]/div/div/div[2]/div[1]/div/div/div[1]/form/div/div[1]/div/div/div/input'
    RPC_Method = '//*[@id="main-single-page"]/div/div/div[2]/div[1]/div/div/div[1]/form/div/div[2]/div/div/div/div[1]/div/span'
    RPC_Method_value = '//*[@id="main-single-page"]/div/div/div[2]/div[1]/div/div/div[1]/form/div/div[2]/div/div/div/div[2]/ul[2]/li[1]'
    RPC_Method_name = '//*[@id="main-single-page"]/div/div/div[2]/div[1]/div/div/div[1]/form/div/div[2]/div/div/div/div[2]/ul[2]/li[2]'
    RPC_Method_attribute = '//*[@id="main-single-page"]/div/div/div[2]/div[1]/div/div/div[1]/form/div/div[2]/div/div/div/div[2]/ul[2]/li[3]'
    Search = '//*[@id="main-single-page"]/div/div/div[2]/div[1]/div/div/div[1]/form/div/div[3]/div[1]/button[1]'
    Search_Name = '//*[@id="main-single-page"]/div/div/div[2]/div[1]/div/div/div[1]/form/div/div[4]/div[1]/button[1]/span/span'
    Reset = '//*[@id="main-single-page"]/div/div/div[2]/div[1]/div/div/div[1]/form/div/div[3]/div[1]/button[2]'
    Reset_Name = '//*[@id="main-single-page"]/div/div/div[2]/div[1]/div/div/div[1]/form/div/div[4]/div[1]/button[2]'
    Open_up_Put_away = '//*[@id="main-single-page"]/div/div/div[2]/div[1]/div/div/div[1]/form/div/div[3]/div[1]/a'
    nextLevel = '//*[@id="main-single-page"]/div/div/div[2]/div[1]/div/div/div[1]/form/div/div[3]/div/div/div'
    nextLevel_true = '//*[@id="main-single-page"]/div/div/div[2]/div[1]/div/div/div[1]/form/div/div[3]/div/div/div/div[2]/ul[2]/li[1]'
    nextLevel_false = '//*[@id="main-single-page"]/div/div/div[2]/div[1]/div/div/div[1]/form/div/div[3]/div/div/div/div[2]/ul[2]/li[2]'

    # view page locator
    View = '//*[@id="main-single-page"]/div/div/div[2]/div[1]/div/div/div[2]/div/div[1]/div[4]/div[2]/table/tbody/tr/td[1]/div/div/button'
    # View_Refresh = '/html/body/div[@class="v-transfer-dom"]/div[2]/div/div/div[2]/div[1]/div[@class="ivu-row"]/button[@type="button"]/span[text()="刷新"]'
    View_Refresh = '/html/body/div[@class="v-transfer-dom"]/div[@class="ivu-drawer-wrap"]/div/div/div[@class="ivu-drawer-body"]/div[@class="ivu-row"]/div[@class="ivu-row"]/button[1]/span[text()="刷新"]'
    View_Refresh_en = '/html/body/div[@class="v-transfer-dom"]/div[@class="ivu-drawer-wrap"]/div/div/div[@class="ivu-drawer-body"]/div[@class="ivu-row"]/div[@class="ivu-row"]/button[1]/span[text()="Refresh"]'
    View_Status = '/html/body/div[@class="v-transfer-dom"]/div[2]/div/div/div[2]/div[1]/div[1]/span[2]/span[3]'
    View_table_detail = '/html/body/div[@class="v-transfer-dom"]/div[2]/div/div/div[2]/div[2]/div[1]/div[1]/div[1]/div[2]/table/tbody/tr[1]'
    View_Close = '/html/body/div[@class="v-transfer-dom"]/div[@class="ivu-drawer-wrap"]/div/div/a[@class="ivu-drawer-close"]/i'
    view_get_value = '/html/body/div[@class="v-transfer-dom"]/div[@class="ivu-drawer-wrap"]/div/div/div[@class="ivu-drawer-body"]/div[2]/div[1]/div[1]/div[1]/div[2]/table/tbody/tr/td[3]/div/span'
    view_get_name = '/html/body/div[@class="v-transfer-dom"]/div[@class="ivu-drawer-wrap"]/div/div/div[@class="ivu-drawer-body"]/div[2]/div[1]/div[1]/div[1]/div[2]/table/tbody/tr/td[2]/div/span'
    view_get_attr = '/html/body/div[@class="v-transfer-dom"]/div[@class="ivu-drawer-wrap"]/div/div/div[@class="ivu-drawer-body"]/div[2]/div[1]/div[1]/div[1]/div[2]/table/tbody/tr/td[4]/div/span'
    view_export = '/html/body/div[@class="v-transfer-dom"]/div[@class="ivu-drawer-wrap"]/div/div/div[@class="ivu-drawer-body"]/div[@class="ivu-row"]/div[@class="ivu-row"]/button[2]/span[text()="导出"]'
    view_export_en = '/html/body/div[@class="v-transfer-dom"]/div[@class="ivu-drawer-wrap"]/div/div/div[@class="ivu-drawer-body"]/div[@class="ivu-row"]/div[@class="ivu-row"]/button[2]/span[text()="export"]'
    view_import = '/html/body/div[34]/div[2]/div/div/div[2]/div[1]/div[2]/div/div/div/button/span'
    view_export_cancel = '/html/body/div[20]/div[2]/div/div/div/div/div[3]/button[@class="ivu-btn ivu-btn-text"]/span'
    view_export_ok = '/html/body/div[20]/div[2]/div/div/div/div/div[3]/button[@class="ivu-btn ivu-btn-primary"]/span'


    # select equipment page params
    Select_Equipment = '//*[@id="main-single-page"]/div/div/div[2]/div[1]/div/div/div[1]/form/div/div[3]/div[2]/div/button'
    Select_Equipment_Name = '//*[@id="main-single-page"]/div/div/div[2]/div[1]/div/div/div[1]/form/div/div[4]/div[2]/div/button'
    Select_Equipment_Serial_Number = '/html/body/div[contains(@class, "v-transfer-dom")]/div[@class="ivu-drawer-wrap"]/div/div/div[@class="ivu-drawer-body"]/form/div[@class="ivu-row"]/div[1]/div[@class="form-item ivu-form-item"]/div/div/input'
    Select_Equipment_Department = '/html/body/div[contains(@class, "v-transfer-dom")]/div[2]/div/div/div[2]/form/div/div[2]/div/div/div/div/div[1]/div[2]'
    Select_Equipment_Search = '/html/body/div[contains(@class, "v-transfer-dom")]/div[@class="ivu-drawer-wrap"]/div/div/div[2]/form/div/div[@class="ivu-col ivu-col-span-8"]/div[@class="ivu-row"]/button[1]/span'
    Select_Equipment_Reset = '/html/body/div[contains(@class, "v-transfer-dom")]/div[@class="ivu-drawer-wrap"]/div/div/div[2]/form/div/div[@class="ivu-col ivu-col-span-8"]/div[@class="ivu-row"]/button[2]/span'
    Select_Equipment_Open_up_Put_away = '/html/body/div[contains(@class, "v-transfer-dom")]/div[2]/div/div/div[2]/form/div/div[3]/div/a'
    Select_Equipment_checkbox = '/html/body/div[contains(@class, "v-transfer-dom")]/div[@class="ivu-drawer-wrap"]/div/div/div[@class="ivu-drawer-body"]/div[1]/div[1]/div[4]/div[2]/table/tbody/tr/td[1]/div/label/span/input'
    # Select_Equipment_Clear_Select = '/html/body/div[1]/div/div[4]/div/div/div[1]/div[2]/div[2]/div[2]/div/span[2]/a[2]'
    Select_Equipment_Clear_Select = '/html/body/div[9]/div[2]/div/div/div[2]/div[3]/button[1]/span'
    Select_Equipment_Close = '/html/body/div[contains(@class, "v-transfer-dom")]/div[2]/div/div/div[2]/div[3]/button[2]'



