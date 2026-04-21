# -*- coding:utf-8 -*-
# /usr/bin/env/python374
# Author : chuj@certusnet.com.cn
# Date : 2023-11
# Description：Operator the LMT through requests model


import os, sys

from common import *
from testline import *
from certus.ncclientLib import NcClient


import logging
logger = logging.getLogger(__name__)
logger.addHandler(logging.NullHandler())


class NetConf(NcClient):
    """
    5G LMT, ncclient lib.
    """
    def __init__(self):
        super().__init__()
        self.tl_info = alias_store.get("tl")
        self.bbu_ip = self.tl_info['bbu_hostip']
        self.login_params = {'username': self.tl_info["lmt_user"], 'password': self.tl_info["lmt_passwd"]}
        self.url = f'http://{self.tl_info["bbu_hostip"]}:8000'
        self._get_session_info()

    def _get_session_info(self, bbu_host="bbu_hostip"):
        self.loging_params = {'username': self.tl_info["lmt_user"], 'password': self.tl_info["lmt_passwd"]}
        self.url = f'http://{self.tl_info[bbu_host]}:8000'

    def nr_create_and_save_session(self, bbu_host="bbu_hostip", alias="nc1"):
        self._get_session_info(bbu_host)
        nc_connect_obj = self.create_cn_connect()
        alias_store.add(nc_connect_obj, alias)