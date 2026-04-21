# -*- coding: utf-8 -*-
"""
2023/04/ first version by @author: chuj@certusnet.com.cn
: query the wireshark log
:
"""

import re
import os
import platform
import tempfile

# from testsuite.libraries.testline import *
# get_tl_info_py()

from robot.libraries.BuiltIn import logger

# try:
#     from testsuite.libraries.testline import get_tl_info_py
# except:
#     from .stores import AliasStore






def convert_time_to_ms_py(time_str):
    """
    Convert a time string to number of ms
    Time string such as:Mar 21, 2023 14:36:55.320168000
    """
    match = re.search(r'(\d\d):(\d\d):(\d\d)[:\.](\d{3})', time_str)
    if match:
        # h, m, s, ms = map(int, match.groups()[0:4])
        h, m, s, ms = list(map(int, match.groups()[0:4]))
        return (((h * 60) + m) * 60 + s) * 1000 + ms
    return -1

def ping_ip_py(ip):
    tmp_dir = tempfile.gettempdir()
    tmp_file = os.path.join(tmp_dir, "null.tmp")
    platform_name = platform.system().lower()
    if platform_name == 'windows':
        ping_cmd = "ping -n 3 -w 1 {0} > {1}".format(ip, tmp_file)
    elif platform_name == 'linux':
        ping_cmd = "ping -c 3 -W 1 {0} > {1}".format(ip, tmp_file)
    result = os.system(ping_cmd)
    if result in [256, '256']:
        result = 1
    logger.info("The ip:%s, ping result:%s (0:pass, 1:fail)" % (ip, result))
    print("result:", result)
    if result == 0:
        return True
    else:
        return False



if __name__ == "__main__":
    ping_ip_py("172.21.6.10")