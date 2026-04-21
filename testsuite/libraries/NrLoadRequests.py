# -*- coding:utf-8 -*-
# /usr/bin/env/python374
# Author : chuj@certusnet.com.cn
# Date : 2023-11
# Description：Operator the LMT through requests model


import requests
import os
import re
import json
import time

from robot.libraries.BuiltIn import logger

# from logger import Logging
R4_Daily_CI_URL_BJ = "http://172.21.6.36:5555/R4_daily_CI/"
R4_Daily_CI_URL_SH = "http://192.168.10.62:5555/R4_daily_CI/"
R4_Packages_BJ = "http://172.21.6.36:5555/R4_packages/"
R4_Packages_SH = "http://192.168.10.62:5555/R4_packages/"


class NrLoadRequests(object):
    def __init__(self):
        # __logger_name = os.path.basename(__file__)
        # self.log = Logging(logger=__logger_name).log()
        self.headers = {"Connection": "keep-alive",
                         'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/115.0.0.0 Safari/537.36'}
        self.pkg_type_regex = re.compile("flexEzRAN-(R\d+-.*?)-\w+-\w+")

    def split_get_text(self, input_text):
        sp1 = input_text.split("\r\n")
        sp2 = input_text.split("\r")
        sp3 = input_text.split("\n")
        res = sp1 if len(sp1) > 2 else sp2 if len(sp2) > 2 else sp3 if len(sp3) > 2 else []
        if len(res) < 3:
            logger.warning("Split Failure!")
        logger.info("Split log len:%s" % len(res))
        return res

    def write_r4_daily_ci_info_to_file(self, path=''):
        result = self.get_r4_daily_ci_loads()
        if len(result) > 2:
            file = os.path.join(path, f'r4_daily_ci_loads_{time.strftime("%Y%m%d_%H%M%S")}.py')
            with open(file, 'w') as f:
                json.dump(result, f, indent=4)

    def get_update(self, old, new):
        old_dict = json.load(open(old))
        new_dict = json.load(open(new))
        result = {}
        old_latest = old_dict['1']
        for i in range(1, len(new_dict) + 1):
            index = str(i)
            if new_dict[index]['package'] != old_latest['package']:
                result[index] = new_dict[index]
            elif new_dict[index]['package'] == old_latest['package']:
                break
            else:
                logger.warn("Get the load update info failure! please check!")
        logger.info("Load update:%s" % result)
        # print("result:", result)
        return result

# ============================= R4 Daily CI release package ===================================
    def get_r4_daily_ci_loads(self):
        regex_load_index = re.compile("<td>\s+<center>\s+(\d+)\s+</center>\s+</td>")
        regex_load_url = re.compile("<td>\s+<center>\s+<a href=(.*?)\s+>\s+(flex.*?tgz)\s+</a>")
        regex_load_component = re.compile("<td>\s+<center>\s+<a href=(.*?html) >\s+(.*?)\s+</a>")
        regex_load_md5sum = re.compile("<td>\s+<center>\s+<a href=.*?md5sum.txt >\s+(.*?)\s+</a>")
        regex_load_time = re.compile("<td>\s+<center>\s+(\d+-\d+-\d+\s+\d+:\d+:\d+)\s+")
        try:
            rsp = requests.get(R4_Daily_CI_URL_BJ, headers=self.headers)
        except:
            rsp = requests.get(R4_Daily_CI_URL_SH, headers=self.headers)
        result = {}
        tmp = {}
        logger.info("Get Daily CI info result:%s" % rsp.reason)
        # print(rsp.reason)
        # if rsp.reason != "OK":
        #     rsp = requests.get(R4_Daily_CI_URL_SH, headers=self.headers)
        #     logger.info("Get Daily CI info result SH:%s" % rsp.reason)
        if rsp.reason != "OK":
            logger.warn("The url can not access!")
            return result
        # print(rsp.text)
        lines = self.split_get_text(rsp.text)
        for line in lines:
            # print("line:", line)
            if "<tr>" in line:
                id = ''
                tmp = {}
            if regex_load_index.search(line):
                id = regex_load_index.search(line).group(1)
            elif regex_load_url.search(line) and id:
                tmp["packageurl"] = regex_load_url.search(line).group(1)
                tmp['package'] = regex_load_url.search(line).group(2)
            elif regex_load_component.search(line):
                tmp["componenturl"] = regex_load_component.search(line).group(1)
            elif regex_load_md5sum.search(line):
                tmp["md5sum"] = regex_load_md5sum.search(line).group(1)
            elif regex_load_time.search(line):
                tmp["time"] = regex_load_time.search(line).group(1)
            if "</tr>" in line and tmp:
                result[id] = tmp
                tmp, id = {}, ''
        logger.info(result)
        # print(result)
        return result

    def get_r4_daily_ci_latest_info_by_package_name_py(self, package_name, target_pkg_type):
        """
        According load name get the latest version
        """
        if target_pkg_type != '' or target_pkg_type is not None:
            package_type = self.pkg_type_regex.search(target_pkg_type).group(1)
        else:
            package_type = self.pkg_type_regex.search(package_name).group(1)
        if package_type is None or package_type == '':
            logger.info("The package name error, package_name:%s" % package_name)
            return '', '', ''
        result = self.get_r4_daily_ci_loads()
        package_name = package_name if package_name.endswith(".tgz") else package_name + ".tgz"
        for i in range(1, len(result) + 1):
            index = str(i)
            load_name = result[index]['package']
            new_package_type = self.pkg_type_regex.search(load_name).group(1)
            if package_type == new_package_type and package_name != load_name:
                return result[index]['package'], result[index]['packageurl'], result[index]['md5sum']
            if package_type in load_name and package_name == load_name:
                break
        return '', '', ''

    def get_r4_daily_ci_info_by_package_name_py(self, package_name):
        """
        According load name get the load info from the web.
        return: load name, load url, load md5sum.
        """
        package_type = self.pkg_type_regex.search(package_name).group(1)
        # print("Input load type: %s" % package_type)
        if package_type is None or package_type == '':
            logger.info("The package name error, package_name:%s" % package_name)
            return '', '', ''
        result = self.get_r4_daily_ci_loads()
        package_name = package_name if package_name.endswith(".tgz") else package_name + ".tgz"
        for i in range(1, len(result) + 1):
            index = str(i)
            load_name = result[index]['package']
            if package_type in load_name and package_name == load_name:
                return result[index]['package'], result[index]['packageurl'], result[index]['md5sum']
        return '', '', ''

    def get_r4_daily_ci_package_info_py(self, package, pre_version, target_pkg_type):
        # logger.info("package:%s, target_pkg_type:%s" % (package, target_pkg_type), also_console=True)
        result = ("", "", "")
        if package != "" or package is None:
            result = self.get_r4_daily_ci_info_by_package_name_py(package)
        if package == "" or result[0] == "":
            result = self.get_r4_daily_ci_latest_info_by_package_name_py(pre_version, target_pkg_type)
        # logger.info("package info:%s" % (result,), also_console=True)
        return result


# ============================= R4 2T2R release package ===================================

    def get_r4_2t2r_release_loads_py(self):
        regex_load_index = re.compile("<td>\s+<center>\s+(\d+)\s+</center>")
        regex_load_package = re.compile(r"<td>\s+<center>\s+(flexEzRAN.*?)\s+</center>\s+</td>")
        regex_load_component = re.compile("<td>\s+<center>\s+<a href=(.*?html) >\s+(.*?)\s+</a>")
        regex_load_md5sum = re.compile("<td><center>\s+(.*?)\s+</center></td>")
        regex_load_url = re.compile("<td>\s+<center>\s+<a href=(.*?)\s+>\s+.*?<a href=(.*?)\s+>\s+.*?\s+</a>")
        try:
            rsp = requests.get(R4_Packages_BJ, headers=self.headers)
        except:
            rsp = requests.get(R4_Packages_SH, headers=self.headers)
        result = {}
        tmp = {}
        logger.info("Get R4 2T2R info result BJ:%s" % rsp.reason)
        # print(rsp.reason)
        # if rsp.reason != "OK":
        #     rsp = requests.get(R4_Packages_SH, headers=self.headers)
        #     logger.info("Get Daily CI info result SH:%s" % rsp.reason)
        if rsp.reason != "OK":
            logger.warn("The url can not access!")
            return result
        # print(rsp.text)
        lines = self.split_get_text(rsp.text)
        for line in lines:
            # print("line:", line)
            if "<tr>" in line:
                id, tmp = '', {}
            if regex_load_index.search(line):
                id = regex_load_index.search(line).group(1)
            elif regex_load_package.search(line) and id:
                package = regex_load_package.search(line).group(1)
                if not package.endswith(".tgz"):
                    package += ".tgz"
                tmp['package'] = package
            elif regex_load_url.search(line) and id:
                tmp["packageurl"] = regex_load_url.search(line).group(1)
            elif regex_load_component.search(line):
                tmp["componenturl"] = regex_load_component.search(line).group(1)
            elif regex_load_md5sum.search(line):
                tmp["md5sum"] = regex_load_md5sum.search(line).group(1)
            if "</tr>" in line and tmp:
                result[id] = tmp
                tmp, id = {}, ''
        logger.info(result)
        # print(result)
        return result

    def get_r4_2t2r_latest_info_by_package_name_py(self, package_name, target_pkg_type):
        """
        According load name get the latest version
        """
        if target_pkg_type != '':
            package_type = self.pkg_type_regex.search(target_pkg_type).group(1)
        else:
            package_type = self.pkg_type_regex.search(package_name).group(1)
        if package_type is None or package_type == '':
            logger.info("The package name error, package_name:%s" % package_name)
            return '', '', ''
        result = self.get_r4_2t2r_release_loads_py()
        package_name = package_name if package_name.endswith(".tgz") else package_name + ".tgz"
        for i in range(1, len(result) + 1):
            index = str(i)
            load_name = result[index]['package']
            new_package_type = self.pkg_type_regex.search(load_name).group(1)
            if package_type == new_package_type and package_name != load_name:
                return load_name, result[index]['packageurl'], result[index]['md5sum']
            if package_type in load_name and package_name in load_name:
                break
        return '', '', ''

    def get_r4_2t2r_info_by_package_name_py(self, package_name):
        """
        According load name get the load info from the web.
        return: load name, load url, load md5sum.
        """
        package_type = self.pkg_type_regex.search(package_name).group(1)
        if package_type is None or package_type == '':
            logger.info("The package name error, package_name:%s" % package_name)
            return '', '', ''
        result = self.get_r4_2t2r_release_loads_py()
        package_name = package_name if package_name.endswith(".tgz") else package_name + ".tgz"
        for i in range(1, len(result) + 1):
            index = str(i)
            load_name = result[index]['package']
            if package_type in load_name and package_name == load_name:
                return package_name, result[index]['packageurl'], result[index]['md5sum']
        return '', '', ''

    def get_r4_2t2r_package_info_py(self, package, pre_version, target_pkg_type):
        # logger.info("package:%s, target_pkg_type:%s" % (package, target_pkg_type), also_console=True)
        result = ("", "", "")
        if package != "":
            result = self.get_r4_2t2r_info_by_package_name_py(package)
        if package == "" or result[0] == "":
            result = self.get_r4_2t2r_latest_info_by_package_name_py(pre_version, target_pkg_type)
        # logger.info("package info:%s" % (result,), also_console=True)
        return result




def test_get_ci_loads():
    result = obj.get_r4_daily_ci_loads()
    print(result)


def test_get_r4_2t2r_release_loads_py():
    result = obj.get_r4_2t2r_release_loads_py()
    print(result)

def test_get_r4_2t2r_latest_info_by_package_name_py():
    ver = "flexEzRAN-R4-Build05A-DM-ERU-1103-SP14"
    result = obj.get_r4_2t2r_latest_info_by_package_name_py(ver)
    print(result)

def test_get_r4_2t2r_info_by_package_name_py():
    ver ='flexEzRAN-R4-Build05A-DM-ERU-1103-SP14'
    res = obj.get_r4_2t2r_info_by_package_name_py(ver)
    print(res)


def test_get_r4_2t2r_package_info_py():
    ver = 'flexEzRAN-R4-Build05A-DM-ERU-1103-SP14'
    ver_pre = "flexEzRAN-R4-Build05A-DM-ERU-1103-SP14Pre6"
    res = obj.get_r4_2t2r_package_info_py(package="", target_pkg_type="flexEzRAN-R4-Build05B-DM-ERU-1110-1802")
    print(res)

def test_get_r4_2t2r_package_info_py():
    res = obj.get_r4_2t2r_package_info_py(package="", pre_version="flexEzRAN-R4-Build05A-DM-ERU-1103-SP14", target_pkg_type="flexEzRAN-R4-Build06AT-DM-ERU")
    print(res)

def test_get_r4_daily_ci_package_info_py():

    res = obj.get_r4_daily_ci_package_info_py(package="", pre_version="flexEzRAN-R4-Build06B-DM-ERU-0119-1851.tgz", target_pkg_type="flexEzRAN-R4-Build06BT-DM-ERU")
    print(res)

if __name__ == "__main__":
    obj = NrLoadRequests()
    # obj.split_get_text("hello\n")
    # obj.get_ci_loads()
    # obj.write_r4_daily_ci_info_to_file("D:\load")

    # path_old = r'D:\load\r4_daily_ci_loads_old.py'
    # path_new = r'D:\load\r4_daily_ci_loads_new.py'
    # obj.get_update(path_old, path_new)

    # load_name = "flexEzRAN-R4-Build05B-DM-ERU-1106-1715.tgz"
    # n,u,m = obj.get_r4_daily_ci_latest_with_current_load(load_name)
    # print(n,u,m)
    # test_get_ci_loads()
    # test_get_r4_2t2r_release_loads_py()
    # test_get_r4_2t2r_latest_info_by_package_name_py()
    # test_get_r4_2t2r_info_by_package_name_py()
    # test_get_r4_2t2r_package_info_py()
    test_get_r4_daily_ci_package_info_py()


