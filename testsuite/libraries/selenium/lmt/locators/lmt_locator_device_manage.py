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


class LmtLocatorDeviceManage(object):
    """
    The locators that in the page main -> device manage ->
    """
    # page for DeviceManage & DeviceInfo main page
    Lmt_DeviceManage = '//*[@id="main"]/section/aside/ul/div[2]/li/div/span'
    Lmt_DM_SysInfo = '//*[@id="main"]/section/aside/ul/div[2]/li/ul/li[1]/ul/li'
    Lmt_DM_DeviceTopo = '//*[@id="main"]/section/aside/ul/div[2]/li/ul/li[2]/ul/li/span'
    Lmt_DM_UpgradeManage = '//*[@id="main"]/section/aside/ul/div[2]/li/ul/li[3]/ul/li/span'
    Lmt_DM_FileManage = '//*[@id="main"]/section/aside/ul/div[2]/li/ul/li[3]/ul/li/span'

    Lmt_DM_UpgradeManage_id = "1004"
    Lmt_DM_DeviceVer_label = '//*[@id="upgrade-manage"]/div[2]/div/div[1]/div/div/div/table/tbody/tr/th/span'
    Lmt_DM_DeviceVerRefresh = '//*[@id="upgrade-manage"]/div[2]/div/div[1]/div/div/div/table/tbody/tr/td/div/span[2]/button[1]/i'
    Lmt_DM_DeviceVerUpgrade = '//*[@id="soft"]/span'
    Lmt_DM_FHVerRefresh = '//*[@id="upgrade-manage"]/div[2]/div/div[2]/div/div/div/table/tbody/tr/td/div/span[2]/button[1]/i'
    Lmt_DM_FHVerUpgrade = '//*[@id="FH"]/span'
    Lmt_DM_FECVerRefresh = '//*[@id="upgrade-manage"]/div[2]/div/div[3]/div/div/div/table/tbody/tr/td/div/span[2]/button[1]/i'
    Lmt_DM_FECVerUpgrade = '//*[@id="FEC"]/span'

    Lmt_DM_UM_LocalVer = '//*[@id="upgrade-manage"]/div[@class="el-row"]/div/div[4]/div[1]/div[1]/div[@class="upload"]/div/button'
    Lmt_DM_UM_LocalVer_input = '//*[@id="upgrade-manage"]/div[2]/div/div[4]/div[1]/div[1]/div/div/input[@type="file"]'

    Lmt_DM_UM_WebVer = '//*[@id="upgrade-manage"]/div[2]/div/div[4]/div[2]/div[1]/button'
    Lmt_DM_UM_WebVer_addr_input = '//*[@id="upgrade-manage"]/div[2]/div/div[4]/div[2]/div[2]/div/div[2]/div/textarea'
    Lmt_DM_UM_WebVer_addr_input_cancel = '//*[@id="upgrade-manage"]/div[2]/div/div[4]/div[2]/div[2]/div/div[3]/div/button[1]/span'
    Lmt_DM_UM_WebVer_addr_input_ok = '//*[@id="upgrade-manage"]/div[2]/div/div[4]/div[2]/div[2]/div/div[3]/div/button[2]/span'

    Lmt_DM_UM_LocalVer_info = '//*[@id="upgrade-manage"]/div[2]/div/div[4]/div[1]/div[1]/div/ul/li/a'
    Lmt_DM_UM_LocalVer_info_web = '//*[@id="upgrade-manage"]/div[2]/div/div[4]/div[1]/div[2]/div/ul/li/a'
    Lmt_DM_UM_LocalVer_delete1 = '//*[@id="upgrade-manage"]/div[2]/div/div[4]/div[1]/div[1]/div/ul/li/label'
    Lmt_DM_UM_LocalVer_delete2 = '//*[@id="upgrade-manage"]/div[2]/div/div[4]/div[1]/div[1]/div/ul/li/i[1]'
    Lmt_DM_UM_LocalVer_delete_cancel = '/html/body/div[3]/div/div[3]/button[1]/span'
    Lmt_DM_UM_LocalVer_delete_ok = '/html/body/div[3]/div/div[3]/button[2]/span'

    Lmt_DM_UM_DeviceVer_UpgradeStatus = '//*[@id="upgrade-manage"]/div[2]/div/div[1]/div[2]/div/div/table/tbody/tr/td/span/span/div/div/div/div/div'
    Lmt_DM_UM_DeviceVer_UpgradeResult = '/html/body/div[3]/p'