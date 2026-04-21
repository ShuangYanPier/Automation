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


class LocatorParameterSetting(object):
    add_node = '//*[@id="paramConfig"]/div[1]/div[1]/button[1]/i'
    #add_node2 = '//*[@id="paramConfig"]/div[1]/div[1]/button[1]/span'  #fiona
    delete_node ='//*[@id="paramConfig"]/div[1]/div[1]/button[2]/I '
    export = '//*[@id="paramConfig"]/div[1]/div[1]/button[3]/span'
    #synchronize = '//*[@id="paramConfig"]/div[1]/div[1]/button[4]/span'
    synchronize = '//*[@id="paramConfig"]/div[1]/div[1]/button[4]/i'
    #refresh = '//*[@id="paramConfig"]/div[1]/div[1]/button[5]/span'
    refresh = '//*[@id="paramConfig"]/div[1]/div[1]/button[5]/i'
    cancel_select = '//*[@id="paramConfig"]/div[1]/div[2]/div[1]/span[1]/a'
    search_node_box = '//*[@id="paramConfig"]/div[1]/div[2]/div[3]/div/div[1]/div/input'
    search_first_item = '//*[@id="paramConfig"]/div[1]/div[2]/div[4]/div/ul[1]/li/span[2]'
    search_n_item = '//*[@id="paramConfig"]/div[1]/div[2]/div[4]/div/ul[%s]/li/span[2]'
    search_items = '//*[@id="paramConfig"]/div[1]/div[2]/div[4]/div/ul'
    operate_type = '//*[@id="paramConfig"]/div[2]/div/div[2]/div[2]/div[1]/div/div/div[1]/div[2]/table/tbody/tr/td[2]/div/div/div/div/div/span'
    # modify_param_value = '/html/body/div[32]/ul[2]/li[2]'
    modify_param_value = '/html/body/div[@class="ivu-select-dropdown ivu-select-dropdown-transfer"]/ul[2]/li[2]'
    param_value_pen = '//*[@id="paramConfig"]/div[2]/div/div[2]/div[2]/div[1]/div/div/div[1]/div[2]/table/tbody/tr/td[3]/div/div/div/div[@class="ivu-input-group-append"]/span/i'
    param_value_box = '//*[@id="paramConfig"]/div[2]/div/div[2]/div[2]/div[1]/div/div/div[1]/div[2]/table/tbody/tr/td[3]/div/div[@class="ivu-table-cell-slot"]/div/input'
    param_value_box_enumeration = '//*[@id="paramConfig"]/div[2]/div/div[2]/div[2]/div[1]/div/div/div[1]/div[2]/table/tbody/tr/td[3]/div/div[@class="ivu-table-cell-slot"]/div/div/div/input'
    batch_query_button = '//*[@id="paramConfig"]/div[2]/div/div[3]/div/button[1]/span'
    reset_button = '//*[@id="paramConfig"]/div[2]/div/div[3]/div/button[2]/span'
    submit_button = '//*[@id="paramConfig"]/div[2]/div/div[3]/div/button[3]/span'
    Select_Equipment_Clear_Select = '/html/body/div[1]/div/div[4]/div/div/div[1]/div[2]/div[2]/div[2]/div/span[2]/a[2]'
    # modify attr
    modify_param_attribute = '/html/body/div[@class="ivu-select-dropdown ivu-select-dropdown-transfer"]/ul[2]/li[4]'
    param_attribute = '//*[@id="paramConfig"]/div[2]/div/div[2]/div[2]/div[1]/div/div/div[1]/div[2]/table/tbody/tr/td[4]/div/div/div/div[1]/div/span'
    notification_off = '//*[@id="paramConfig"]/div[2]/div/div[2]/div[2]/div[1]/div/div/div[1]/div[2]/table/tbody/tr/td[4]/div/div/div/div[2]/ul[2]/li[1]'
    Passive_notification = '//*[@id="paramConfig"]/div[2]/div/div[2]/div[2]/div[1]/div/div/div[1]/div[2]/table/tbody/tr/td[4]/div/div/div/div[2]/ul[2]/li[2]'
    active_notification = '//*[@id="paramConfig"]/div[2]/div/div[2]/div[2]/div[1]/div/div/div[1]/div[2]/table/tbody/tr/td[4]/div/div/div/div[2]/ul[2]/li[3]'
    query_param_attribute = '/html/body/div[@class="ivu-select-dropdown ivu-select-dropdown-transfer"]/ul[2]/li[3]'
    # add object
    node_name_box1 = '/html/body/div[30]/div/div/div/div[2]/form/div/div/div[1]/input'
    node_name_box2 = '/html/body/div[31]/div/div/div/div[2]/form/div/div/div[1]/input'
    add_node_submit = '/html/body/div[31]/div/div/div/div[3]/div/button[2]/span'
    access_list = '//*[@id="paramConfig"]/div[2]/div/div[2]/div[2]/div[1]/div/div/div[1]/div[2]/table/tbody/tr/td[5]/div/div/div/input'
    delete_confirm = '/html/body/div[33]/div[2]/div/div/div/div/div[3]/button[2]'
    no_data = '//*[@id="paramConfig"]/div[1]/div[2]/div[4]/div/div[1]'
    # Device 根节点
    device_root = '//*[@id="paramConfig"]/div[1]/div[2]/div[4]/div/ul/li/span[2]'
    # 关闭参数配置页面
    param_page_close = '/html/body/div[@class="v-transfer-dom"]/div[@class="ivu-drawer-wrap"]/div[@class="ivu-drawer ivu-drawer-right"]/div[@class="ivu-drawer-content"]/a[@class="ivu-drawer-close"]/i'
