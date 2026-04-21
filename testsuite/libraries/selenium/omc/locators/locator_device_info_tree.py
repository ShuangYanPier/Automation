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


class LocatorDeviceInfoTree(object):
    Device_arrow = '//*[@id="paramConfig"]/div[1]/div[2]/div[4]/div/ul/li/span[1]'
    DeviceInfo_arrow = '//*[@id="paramConfig"]/div[1]/div[2]/div[4]/div/ul/li/ul[1]/li/span[1]'
    MU_arrow = '//*[@id="paramConfig"]/div[1]/div[2]/div[4]/div/ul/li/ul[1]/li/ul[9]/li/span[1]'
    nodes_locator = [Device_arrow, DeviceInfo_arrow, MU_arrow]
    # MU：9， Slot:18, EU:3, RU:7, RFChannel:10
    MU_i_arrow = '//*[@id="paramConfig"]/div[1]/div[2]/div[4]/div/ul/li/ul[1]/li/ul[9]/li/ul[@class="ivu-tree-children"]/li/span[@class="ivu-tree-arrow"]'
    MU_Slot_arrow = '//*[@id="paramConfig"]/div[1]/div[2]/div[4]/div/ul/li/ul[1]/li/ul[9]/li/ul[@class="ivu-tree-children"]/li/ul[18]/li/span[1]'
    MU_Slot_i_arrow = '//*[@id="paramConfig"]/div[1]/div[2]/div[4]/div/ul/li/ul[1]/li/ul[9]/li/ul[@class="ivu-tree-children"]/li/ul[18]/li/ul[@class="ivu-tree-children"]/li/span[@class="ivu-tree-arrow"]'
                      # '//*[@id="paramConfig"]/div[1]/div[2]/div[4]/div/ul/li/ul[1]/li/ul[9]/li/ul/li/ul[18]/li/ul[1]/li/span[1]'
    MU_SwUpgrade_arrow = '//*[@id="paramConfig"]/div[1]/div[2]/div[4]/div/ul/li/ul[1]/li/ul[9]/li/ul[@class="ivu-tree-children"]/li/ul[22]/li/span[1]'
    Slot_EU_arrow = '//*[@id="paramConfig"]/div[1]/div[2]/div[4]/div/ul/li/ul[1]/li/ul[9]/li/ul[@class="ivu-tree-children"]/li/ul[18]/li/ul[@class="ivu-tree-children"]/li/ul[3]/li/span[1]'
    Slot_EU_i_arrow = '//*[@id="paramConfig"]/div[1]/div[2]/div[4]/div/ul/li/ul[1]/li/ul[9]/li/ul[@class="ivu-tree-children"]/li/ul[18]/li/ul[@class="ivu-tree-children"]/li/ul[3]/li/ul[@class="ivu-tree-children"]/li/span[contains(@class, "ivu-tree-arrow")]'
    Slot_SwUpgrade_arrow = '//*[@id="paramConfig"]/div[1]/div[2]/div[4]/div/ul/li/ul[1]/li/ul[9]/li/ul[@class="ivu-tree-children"]/li/ul[18]/li/ul[@class="ivu-tree-children"]/li/ul[16]/li/span[1]'
    EU_RU_arrow = '//*[@id="paramConfig"]/div[1]/div[2]/div[4]/div/ul/li/ul[1]/li/ul[9]/li/ul[@class="ivu-tree-children"]/li/ul[18]/li/ul[@class="ivu-tree-children"]/li/ul[3]/li/ul[@class="ivu-tree-children"]/li/ul[7]/li/span[1]'
    EU_RU_i_arrow = '//*[@id="paramConfig"]/div[1]/div[2]/div[4]/div/ul/li/ul[1]/li/ul[9]/li/ul[@class="ivu-tree-children"]/li/ul[18]/li/ul[@class="ivu-tree-children"]/li/ul[3]/li/ul[@class="ivu-tree-children"]/li/ul[7]/li/ul[@class="ivu-tree-children"]/li/span[starts-with(@class, "ivu-tree-arrow")]'
    EU_i_SwUpgrade_arrow = '//*[@id="paramConfig"]/div[1]/div[2]/div[4]/div/ul/li/ul[1]/li/ul[9]/li/ul[@class="ivu-tree-children"]/li/ul[18]/li/ul[@class="ivu-tree-children"]/li/ul[3]/li/ul[@class="ivu-tree-children"]/li/ul[13]/li/span[1]'
    RU_RFchannel_arrow = '//*[@id="paramConfig"]/div[1]/div[2]/div[4]/div/ul/li/ul[1]/li/ul[9]/li/ul[@class="ivu-tree-children"]/li/ul[18]/li/ul[@class="ivu-tree-children"]/li/ul[3]/li/ul[@class="ivu-tree-children"]/li/ul[7]/li/ul[@class="ivu-tree-children"]/li/ul[10]/li/span[1]'
    RU_RFchannel_i_arrow = '//*[@id="paramConfig"]/div[1]/div[2]/div[4]/div/ul/li/ul[1]/li/ul[9]/li/ul[@class="ivu-tree-children"]/li/ul[18]/li/ul[@class="ivu-tree-children"]/li/ul[3]/li/ul[@class="ivu-tree-children"]/li/ul[7]/li/ul[@class="ivu-tree-children"]/li/ul[10]/li/ul[@class="ivu-tree-children"]/li/span[contains(@class, "ivu-tree-arrow")]'
    RU_i_SwUpgrade_arrow = '//*[@id="paramConfig"]/div[1]/div[2]/div[4]/div/ul/li/ul[1]/li/ul[9]/li/ul[@class="ivu-tree-children"]/li/ul[18]/li/ul[@class="ivu-tree-children"]/li/ul[3]/li/ul[@class="ivu-tree-children"]/li/ul[7]/li/ul[@class="ivu-tree-children"]/li/ul[17]/li/span[1]'
    nodes_locator_multiple = [MU_i_arrow,  MU_Slot_arrow, MU_SwUpgrade_arrow, MU_Slot_i_arrow,
                              Slot_EU_arrow, Slot_EU_i_arrow, Slot_SwUpgrade_arrow,
                              EU_RU_arrow, EU_RU_i_arrow, EU_i_SwUpgrade_arrow,
                              RU_RFchannel_arrow, RU_RFchannel_i_arrow, RU_i_SwUpgrade_arrow]
    # Xpath => get the .i index from title.
    MU_i = '//*[@id="paramConfig"]/div[1]/div[2]/div[4]/div/ul/li/ul[1]/li/ul[9]/li/ul[@class="ivu-tree-children"]/li/span[@class="ivu-tree-title"]'
    Slot_i = '//*[@id="paramConfig"]/div[1]/div[2]/div[4]/div/ul/li/ul[1]/li/ul[9]/li/ul[@class="ivu-tree-children"]/li/ul[18]/li/ul[@class="ivu-tree-children"]/li/span[@class="ivu-tree-title"]'
    EU_i = '//*[@id="paramConfig"]/div[1]/div[2]/div[4]/div/ul/li/ul[1]/li/ul[9]/li/ul[@class="ivu-tree-children"]/li/ul[18]/li/ul[@class="ivu-tree-children"]/li/ul[3]/li/ul[@class="ivu-tree-children"]/li/span[contains(@class, "ivu-tree-title")]'
    RU_i = '//*[@id="paramConfig"]/div[1]/div[2]/div[4]/div/ul/li/ul[1]/li/ul[9]/li/ul[@class="ivu-tree-children"]/li/ul[18]/li/ul[@class="ivu-tree-children"]/li/ul[3]/li/ul[@class="ivu-tree-children"]/li/ul[7]/li/ul[@class="ivu-tree-children"]/li/span[starts-with(@class, "ivu-tree-title")]'
    RFchannel_i = '//*[@id="paramConfig"]/div[1]/div[2]/div[4]/div/ul/li/ul[1]/li/ul[9]/li/ul[@class="ivu-tree-children"]/li/ul[18]/li/ul[@class="ivu-tree-children"]/li/ul[3]/li/ul[@class="ivu-tree-children"]/li/ul[7]/li/ul[@class="ivu-tree-children"]/li/ul[10]/li/ul[@class="ivu-tree-children"]/li/span[contains(@class, "ivu-tree-title")]'

    def __init__(self, key, *args, **kwargs):
        self.key = key
        self.index = kwargs['index']
        self.deviceinfo_base = '//*[@id="paramConfig"]/div[1]/div[2]/div[4]/div/ul/li/ul[1]/li/ul[{0}]]/li/label/span'
        self._deviceinfo = {'3GPPSpecVersion': '1',
                            'AddEndPoint': '2',
                            'AdditionalHardwareVersion': '3',
                            'AdditionalSoftwareVersion': '4',
                            'DelEndPoint': '5',
                            'FirstUseDate': '6',
                            'HardwarePlatform': '7',
                            'HardwareVersion': '8',
                            'Manufacturer': '10',
                            'ManufacturerOUI': '11',
                            'ModelName': '12',
                            'ProductClass': '13',
                            'ProvisioningCode': '14',
                            'SerialNumber': '15',
                            'SoftwareVersion': '16',
                            'UpTime': '17',
                            }
        # two parameters for self.mu_base
        self.mu_base = '//*[@id="paramConfig"]/div[1]/div[2]/div[4]/div/ul/li/ul[1]/li/ul[9]/li/ul[{0}]/li/ul[{1}]/li/label/span'
        self._mu_i = {'AdditionalHardwareVersion': '1',
                      'AdditionalSoftwareVersion': '2',
                      'ClockSource': '3',
                      'DateOfLastService': '4',
                      'DateOfManufacture': '5',
                      'DnPrefix': '6',
                      'FirstUseDate': '7',
                      'HardwarePlatform': '8',
                      'HardwareVersion': '9',
                      'Manufacturer': '10',
                      'ManufacturerData': '11',
                      'ManufacturerOUI': '12',
                      'ModelName': '13',
                      'ProductClass': '14',
                      'ProvisioningCode': '15',
                      'Reboot': '16',
                      'SerialNumber': '17',
                      'Slot': '18',
                      'SlotsInformation': '19',
                      'SoftwareVersion': '20',
                      'Status': '21',
                      'SwUpgrade': '22',
                      'UpTime': '23',
                      'UserLabel': '24',
                      'VendorUnitFamilyType': '25',
                      'VendorUnitTypeNumber': '26',
                      }
        self.slot_base = '//*[@id="paramConfig"]/div[1]/div[2]/div[4]/div/ul/li/ul[1]/li/ul[9]/li/ul[{0}]/li/ul[18]/li/ul[{1}]/li/ul[{2}]/li/label/span'
        self._slot_i = {'3GPPSpecVersion': '1',
                        'DataModelSpecVersion': '2',
                        'EU': '3',
                        'FirstUseDate': '4',
                        'HardwareVersion': '5',
                        'Manufacturer': '6',
                        'ManufacturerOUI': '7',
                        'ModelName': '8',
                        'PackPosition': '9',
                        'ProvisioningCode': '10',
                        'Reboot': '11',
                        'SerialNumber': '12',
                        'SlotsOccupied': '13',
                        'SoftwareVersion': '14',
                        'Status': '15',
                        'SwUpgrade': '16',
                        'UpTime': '17',
                        'VendorUnitFamilyType': '18',
                        }
        self.eu_base = '//*[@id="paramConfig"]/div[1]/div[2]/div[4]/div/ul/li/ul[1]/li/ul[9]/li/ul[{0}]/li/ul[18]/li/ul[{1}]/li/ul[3]/li/ul[{2}]/li/ul[{3}]/li/label/span'
        self._eu_i = {'DLCRCSum': '1',
                      'HardwareVersion': '2',
                      'Manufacturer': '3',
                      'ManufacturerOUI': '4',
                      'ModelName': '5',
                      'ProvisioningCode': '6',
                      'RU': '7',
                      'Reboot': '8',
                      'RouteIndex': '9',
                      'SerialNumber': '10',
                      'SoftwareVersion': '11',
                      'Status': '12',
                      'SwUpgrade': '13',
                      'ULCRCSum': '14',
                      'UserLabel': '15'
                      }
        self.ru_base = '//*[@id="paramConfig"]/div[1]/div[2]/div[4]/div/ul/li/ul[1]/li/ul[9]/li/ul[{0}]/li/ul[18]/li/ul[{2}]/li/ul[3]/li/ul[{2}]/li/ul[7]/li/ul[{3}]/li/ul[{4}]/li/label/span'
        self._ru_i = {'DateOfLastService': '1',
                      'DateOfManufacture': '2',
                      'FrequencyBand': '3',
                      'HardwareVersion': '4',
                      'Manufacturer': '5',
                      'ManufacturerOUI': '6',
                      'MaxTxPower': '7',
                      'ModelName': '8',
                      'ProvisioningCode': '9',
                      'RFChannel': '10',
                      'RFTxStatus': '11',
                      'Reboot': '12',
                      'RouteIndex': '13',
                      'SerialNumber': '14',
                      'SoftwareVersion': '15',
                      'Status': '16',
                      'SwUpgrade': '17',
                      'UserLabel': '18',
                      'VendorUnitFamilyType': '19',
                      'VendorUnitTypeNumb': '20'
                      }
        self.rfchannel_base = '//*[@id="paramConfig"]/div[1]/div[2]/div[4]/div/ul/li/ul[1]/li/ul[9]/li/ul[{0}]/li/ul[18]/li/ul[{1}]/li/ul[3]/li/ul[{2}]/li/ul[7]/li/ul[{3}]/li/ul[10]/li/ul[{4}]/li/ul[{5}]/li/label/span'
        self._rfchannel_i = {'NoisePwdBm': '1',
                            'TxGain': '2'
                            }
        self.mu_swupgrade_base = '//*[@id="paramConfig"]/div[1]/div[2]/div[4]/div/ul/li/ul[1]/li/ul[9]/li/ul[{0}]/li/ul[22]/li/ul[{1}]/li/label/span'
        self.slot_swupgrade_base = '//*[@id="paramConfig"]/div[1]/div[2]/div[4]/div/ul/li/ul[1]/li/ul[9]/li/ul[{0}]/li/ul[18]/li/ul[{1}]/li/ul[16]/li/ul[{2}]/li/label/span'
        self.eu_swupgrade_base = '//*[@id="paramConfig"]/div[1]/div[2]/div[4]/div/ul/li/ul[1]/li/ul[9]/li/ul[{0}]/li/ul[18]/li/ul[{1}]/li/ul[3]/li/ul[{2}]/li/ul[13]/li/ul[{3}]/li/label/span'
        self.ru_swupgrade_base = '//*[@id="paramConfig"]/div[1]/div[2]/div[4]/div/ul/li/ul[1]/li/ul[9]/li/ul[{0}]/li/ul[18]/li/ul[{1}]/li/ul[3]/li/ul[{2}]/li/ul[7]/li/ul[{3}]/li/ul[17]/li/ul[{4}]/li/label/span'
        self._swupgrade_i = {'FailureCause': '1',
                             'Stage': '2',
                             'Status': '3'
                             }

    # parameter setting -> DeviceInfo
    def get_locator(self):
        key_split = self.key.split()
        print("get_locator:%s, %s, key_splite:%s" % (self.index, self.key, key_split))
        if "SwUpgrade" in self.key:
            if "RU" in self.key:
                locator = self.ru_swupgrade_base.format(self.index[0], self.index[1], self.index[2], self.index[3], self._swupgrade_i[key_split[-1]])
            elif "EU" in self.key:
                locator = self.eu_swupgrade_base.format(self.index[0], self.index[1], self.index[2], self._swupgrade_i[key_split[-1]])
            elif "Slot" in self.key:
                print(self.index[0], self.index[1], self._swupgrade_i[key_split[-1]])
                locator = self.slot_swupgrade_base.format(self.index[0], self.index[1], self._swupgrade_i[key_split[-1]])
            elif "MU" in self.key:
                locator = self.mu_swupgrade_base.format(self.index[0], self._swupgrade_i[key_split[-1]])
        if "RFChannel" in self.key:
            locator = self.rfchannel_base.format(self.index[0], self.index[1], self.index[2], self.index[3], self.index[4], self._rfchannel_i[key_split[-1]])
        elif "RU" in self.key:
            locator = self.ru_base.format(self.index[0], self.index[1], self.index[2], self.index[3], self._ru_i[key_split[-1]])
        elif "EU" in self.key:
            locator = self.eu_base.format(self.index[0], self.index[1], self.index[2], self._eu_i[key_split[-1]])
        elif "Slot" in self.key:
            locator = self.slot_base.format(self.index[0], self.index[1], self._slot_i[key_split[-1]])
        elif "MU" in self.key:
            locator = self.mu_base.format(self.index[0], self._mu_i[key_split[-1]])
        elif "DeviceInfo" in self.key:
            locator = self.deviceinfo_base.format(self._deviceinfo[key_split[-1]])
        return locator


if __name__ == "__main__":
    pass

