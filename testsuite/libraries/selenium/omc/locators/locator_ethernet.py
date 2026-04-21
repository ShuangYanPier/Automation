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


class LocatorEthernet(object):
    # arrow
    Device_arrow = '//*[@id="paramConfig"]/div[1]/div[2]/div[4]/div/ul/li/span[1]'
    Ethernet_arrow = '//*[@id="paramConfig"]/div[1]/div[2]/div[4]/div/ul/li/ul[2]/li/span[1]'
    Interface_arrow = '//*[@id="paramConfig"]/div[1]/div[2]/div[4]/div/ul/li/ul[2]/li/ul[1]/li/span[1]'
    IpRoute_arrow = '//*[@id="paramConfig"]/div[1]/div[2]/div[4]/div/ul/li/ul[2]/li/ul[2]/li/span[1]'
    nodes_locator = [Device_arrow, Ethernet_arrow, Interface_arrow, IpRoute_arrow]
    interface_i_arrow = '//*[@id="paramConfig"]/div[1]/div[2]/div[4]/div/ul/li/ul[2]/li/ul[1]/li/ul[@class="ivu-tree-children"]/li/span[@class="ivu-tree-arrow"]'
    interface_i_IPV4_arrow = '//*[@id="paramConfig"]/div[1]/div[2]/div[4]/div/ul/li/ul[2]/li/ul[1]/li/ul[@class="ivu-tree-children"]/li/ul[3]/li/span[1]'
    interface_i_IPV4_i_arrow = '//*[@id="paramConfig"]/div[1]/div[2]/div[4]/div/ul/li/ul[2]/li/ul[1]/li/ul[@class="ivu-tree-children"]/li/ul[3]/li/ul[@class="ivu-tree-children"]/li/span[1]'
    interface_i_IPV6_arrow = '//*[@id="paramConfig"]/div[1]/div[2]/div[4]/div/ul/li/ul[2]/li/ul[1]/li/ul[@class="ivu-tree-children"]/li/ul[4]/li/span[1]'
    interface_i_IPV6_i_arrow = '//*[@id="paramConfig"]/div[1]/div[2]/div[4]/div/ul/li/ul[2]/li/ul[1]/li/ul[@class="ivu-tree-children"]/li/ul[4]/li/ul[@class="ivu-tree-children"]/li/span[1]'
    iproute_i_arrow ='//*[@id="paramConfig"]/div[1]/div[2]/div[4]/div/ul/li/ul[2]/li/ul[2]/li/ul[@class="ivu-tree-children"]/li/span[1]'
    nodes_locator_multiple = [interface_i_arrow, interface_i_IPV4_arrow, interface_i_IPV6_arrow, interface_i_IPV4_i_arrow, interface_i_IPV6_i_arrow, iproute_i_arrow]
    interface_i = '//*[@id="paramConfig"]/div[1]/div[2]/div[4]/div/ul/li/ul[2]/li/ul[1]/li/ul[@class="ivu-tree-children"]/li/span[@class="ivu-tree-title"]'
    iproute_i = '//*[@id="paramConfig"]/div[1]/div[2]/div[4]/div/ul/li/ul[2]/li/ul[2]/li/ul[@class="ivu-tree-children"]/li/span[@class="ivu-tree-title"]'

    # //*[@id="paramConfig"]/div[1]/div[2]/div[4]/div/ul/li/ul[2]/li/ul[1]/li/ul[{interface.i}]/li/ul[IPv4Address]/li/ul[{IPv4Address.i}]/li/ul[{value.i}]/li/label/span
    # {0} need the index below tree node Interface.
    IPv4Address_i = '//*[@id="paramConfig"]/div[1]/div[2]/div[4]/div/ul/li/ul[2]/li/ul[1]/li/ul[{0}]/li/ul[3]/li/ul[@class="ivu-tree-children"]/li/span[@class="ivu-tree-title"]'
    IPv6Address_i = '//*[@id="paramConfig"]/div[1]/div[2]/div[4]/div/ul/li/ul[2]/li/ul[1]/li/ul[{0}]/li/ul[4]/li/ul[@class="ivu-tree-children"]/li/span[@class="ivu-tree-title"]'


    def __init__(self, key, *args, **kwargs):
        """
        args contain ul id, which use to
        """
        self.key = key
        self.index = kwargs['index']
        self.interface_i_base = '//*[@id="paramConfig"]/div[1]/div[2]/div[4]/div/ul/li/ul[2]/li/ul[1]/li/ul[{0}]/li/ul[{1}]/li/label/span'
        self._interface_i = {'DuplexMode': '1',
                             'Enable': '2',
                             'IPv4Address': '3',
                             'IPv6Address': '4',
                             'MACAddress': '5',
                             'MaxBitRate': '6',
                             'Name': '7',
                             'PortLocation': '8',
                             'SignTransMedia': '9',
                             'Status': '10',
                             'UserLabel': '11',
                             'VlanInterface': '12',
                             }
        self.ipv4address_i_base = '//*[@id="paramConfig"]/div[1]/div[2]/div[4]/div/ul/li/ul[2]/li/ul[1]/li/ul[{0}]/li/ul[3]/li/ul[{1}]/li/ul[{2}]/li/label/span'
        self._ipv4address_i = {'AddressingType': '1',
                               'DefaultGateway': '2',
                               'IPAddress': '3',
                               'PortType': '4',
                               'SubnetMask': '5',
                               }
        self.ipv6address_i_base = '//*[@id="paramConfig"]/div[1]/div[2]/div[4]/div/ul/li/ul[2]/li/ul[1]/li/ul[{0}]/li/ul[4]/li/ul[{1}]/li/ul[{2}]/li/label/span'
        self._ipv6address_i = {'DefaultGateway': '1',
                               'IPAddress': '2',
                               'Origin': '3',
                               'PortType': '4',
                               'PrefixLength': '5',
                               }
        self.iproute_i_base = '//*[@id="paramConfig"]/div[1]/div[2]/div[4]/div/ul/li/ul[2]/li/ul[2]/li/ul[{0}]/li/ul[{1}]/li/label/span'
        self._iproute_i = {'DstIpNetwork': '1',
                           'GatewayIpAddress': '2',
                           'InterfaceName': '3',
                           'IpVer': '4',
                           'PrefixLength': '5'
                           }

    def get_locator(self):
        key_split = self.key.split(r".")
        if "Interface" in self.key and len(key_split) <= 3:
            locator = self.interface_i_base.format(self.index[0], self._interface_i[key_split[-1]])
        elif "IPv4Address" in self.key:
            locator = self.ipv4address_i_base.format(self.index[0], self.index[1], self._ipv4address_i[key_split[-1]])
        elif "IPv6Address" in self.key:
            locator = self.ipv6address_i_base.format(self.index[0], self.index[1], self._ipv6address_i[key_split[-1]])
        elif "IpRoute" in self.key:
            locator = self.iproute_i_base.format(self.index[0], self._iproute_i[key_split[-1]])
        # print("locator:%s" % locator)
        return locator


