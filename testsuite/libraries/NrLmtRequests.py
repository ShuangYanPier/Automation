# -*- coding:utf-8 -*-
# /usr/bin/env/python374
# Author : chuj@certusnet.com.cn
# Date : 2023-11
# Description：Operator the LMT through requests model


import os, sys

from common import *
from testline import *
from certus.requestsLib import RequestsLib


import logging
logger = logging.getLogger(__name__)
logger.addHandler(logging.NullHandler())


class NrLmtRequests(RequestsLib):
    """
    5G LMT, requests lib.
    """
    ROBOT_LIBRARY_SCOPE = 'SUITE'
    
    def __init__(self):
        super().__init__()
        # self.tl_info = alias_store.get("tl")
        self._get_tl_info()
        self.login_params = {'username': self.tl_info["lmt_user"], 'password': self.tl_info["lmt_passwd"]}
        self.url = f'http://{self.tl_info["bbu_hostip"]}:8000'
        self._get_session_info()

    def _get_tl_info(self):
        try:
            self.tl_info = alias_store.get("tl")
        except Exception as e:
            get_tl_info_py()
            self.tl_info = alias_store.get("tl")

    def _get_session_info(self, bbu_host="bbu_hostip"):
        self.loging_params = {'username': self.tl_info["lmt_user"], 'password': self.tl_info["lmt_passwd"]}
        self.url = f'http://{self.tl_info[bbu_host]}:8000'

    def nr_create_and_save_session(self, bbu_host="bbu_hostip", alias="lmt1"):
        self._get_session_info(bbu_host)
        session_obj = self.create_session()
        alias_store.add(session_obj, alias)

    def nr_download_network_package(self, package_url, md5sum="c77f8554f843ab53796753daad72d437", alias="lmt1"):
        """
            上传网络版本
            package_url: 网络版本URL
            return: None
        """
        params = {'url': package_url}
        url = self.url + '/device/networkFile/'
        session_obj = alias_store.get(alias)
        rsp = self.session_get(url, params=params, session_obj=session_obj).json()
        if rsp['code'] == '200' and rsp['md5sum'] == md5sum:
            logger.info(f"Downlod successfully: {rsp['data']}, md5: {rsp['md5sum']}")
        else:
            raise AssertionError(f'Downlod failure: {rsp}')
        # print("rsp:", rsp)
        return rsp

    def nr_download_local_package(self, package, md5sum="c77f8554f843ab53796753daad72d437", alias="lmt1"):
        """
        上传本地版本
        package: 版本名
        file：版本路径

        """
        params = self.login_params
        package_name = os.path.basename(package)
        result = False
        files = {"file": open(package, "rb")
                 }
        # print("package name:", package_name, package)
        url = self.url + '/device/upload/'
        session_obj = alias_store.get(alias)
        # print(session_obj)
        # print(params)
        headers = {"Host": f'{self.tl_info["bbu_hostip"]}:8000',
                   "Origin": f'http://{self.tl_info["bbu_hostip"]}:8000',
                   "Referer": f'http://{self.tl_info["bbu_hostip"]}:8000/device/upgrade/'}
        rsp = self.session_post(url, files, headers, session_obj).json()
        if rsp['code'] == '200' and rsp['md5sum'] == md5sum:
            logger.info(f"Downlod successfully: {rsp['data']}, md5: {rsp['md5sum']}")
            result = True
        else:
            raise AssertionError(f'Downlod failure: {rsp}')
        # print("rsp:", rsp)
        return result

    def nr_install_package(self, file_name, file_type='', module_name='', alias="lmt1"):
        """激活整合包
            return: None
        """
        url = self.url + '/device/triggerUpgrade/'
        file_type = file_type or '1 Firmware Upgrade Image'
        file_name = file_name
        params = {'fileName': file_name,
                  'fileType': file_type,
                  'moduleName': module_name}
        session_obj = alias_store.get(alias)
        rsp = self.session_get(url, params=params, session_obj=session_obj).json()
        # print("install package:", rsp)
        if rsp['code'] == '200':
            logger.info(f"upgrade the load {file_name} successfully: {rsp['msg']}")
        else:
            raise AssertionError(f'upgrade the load {file_name} failure: {rsp}')


if __name__ == "__main__":
    obj = NrLmtRequests()
    obj.nr_create_and_save_session()
    package_url = "http://172.21.6.36:5555/R4_packages/flexEzRAN-R4-Build04A-DM-ERU-1103-1708.tgz"
    md5sum = "9bd2dabf8f3ba35185c946e313ec68b7"
    obj.nr_download_network_package(package_url, md5sum)
    # file = r"D:\load\flexEzRAN-R4-Build05A-DM-ERU-1113-1033.tgz"
    # md5sum = "0adfd2c8507fba3a7a0ad19e1bee7453"
    # obj.nr_download_local_package(file, md5sum)
    # filename = "flexEzRAN-R4-Build04A-DM-ERU-1103-1708.tgz"
    # obj.nr_install_package(filename)


