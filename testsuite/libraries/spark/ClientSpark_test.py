# -*- coding:utf-8 -*-
# /usr/bin/env/python374
# Author : Li Xiang
# Data : 2023-12
# Description：This is client Spark PC, to run auto test cases.

import socket
import json
import shutil
import sys
import time

from spark import *


def test_exportMessageDetail():
    log_saf = "//172.21.6.86/autoLogs/SparkLog_20231205_153137-12.saf"
    rsp, log_xml = exportMessageDetail(log_saf)
    print("rsp:", rsp)
    print("log_xml:", log_xml)
    return rsp, log_xml

if __name__ == "__main__":
    test_exportMessageDetail()

