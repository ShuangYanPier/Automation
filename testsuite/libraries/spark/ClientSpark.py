# -*- coding:utf-8 -*-
# /usr/bin/env/python374
# Author : Sun zhaoge
# Data : 2021-09-09
# Description：This is client Spark PC, to run auto test cases.

import socket
import json
import shutil
import sys

# TCP_PORT = 30999
# SPARK_SERVER = '172.21.8.181'   #SPARK_SERVER = '172.21.9.116'12/15日之前；172.21.9.230  172.21.8.181

try:
    from testsuite.libraries.common import *
    from testsuite.libraries.testline import *
except:
    from ..common import *
    from ..testline import *


from robot.libraries.BuiltIn import logger
# import logging
# logger = logging.getLogger(__name__)
# logger.addHandler(logging.NullHandler())




class ClientSpark(object):
    def __init__(self):
        self._get_tl_info()
        self.spark_ip = ""
        self.spark_port = ""
        # self.spark_ip = '172.21.6.230'
        # self.spark_port = 30999
        # get_tl_info_py()
        self.get_spark_ip_and_port()
        # logger.warning("self.spark_ip:%s, self.spark_port:%s" % (self.spark_ip, self.spark_port))
        # print("alias_store all:", alias_store.all)
        if self.spark_ip != "" and self.spark_port != "":
            self.s = socket.socket(socket.AF_INET, socket.SOCK_STREAM)  # TCP,get socket
            self.s.connect((self.spark_ip, self.spark_port))  # s.connect(),initial TCP server connection
        # if "spark" in dict(alias_store.all):
        #     self.s = alias_store.get("spark")
        # elif self.spark_ip != "" and self.spark_port != "":
        #     self.s = socket.socket(socket.AF_INET, socket.SOCK_STREAM)  # TCP,get socket
        #     self.s.connect((self.spark_ip, self.spark_port))   # s.connect(),initial TCP server connection
        #     alias_store.add(self.s, "spark")

    def _get_tl_info(self):
        try:
            self.tl_info = alias_store.get("tl")
        except Exception as e:
            get_tl_info_py()
            self.tl_info = alias_store.get("tl")

    def get_spark_ip_and_port(self):
        self.tl_info = alias_store.get("tl")
        # logger.warning("tl_info:%s" % tl_info)
        self.spark_ip = self.tl_info['spark_ip']
        self.spark_port = int(self.tl_info['spark_port'])
        logger.info("spark server IP:%s, TCP port:%s" % (self.spark_ip, self.spark_port))

    def sendCMD(self, data):
        str_json = json.dumps(data)               # dumps(object)-> json string;
        self.s.send(str_json.encode())            # s.send() send tcp data

    def getCMDResult(self, buffer_size=8096000, timeout=300):
        self.s.settimeout(timeout)
        str_recv = self.s.recv(buffer_size)
        # print("tcp data:%s, length:%s" % (str_recv, len(str_recv)))
        str_recv = str_recv.decode()
        # CMDResultData = json.loads(str_recv)       # loads(string) -> Python object;
        logger.info("str_recv:%s" % str_recv)
        CMDResultData = json.loads(str_recv, strict=False)  # loads(string) -> Python object; 加载json数据的方法改为兼容非标准格式模式；
        if CMDResultData['Param']['State'] == 0:
            logger.info("CMD resp from Spark server OK!", CMDResultData)
        else:
            logger.info("CMD resp State not zero!", CMDResultData)
        return CMDResultData

    def getFileFromServerSpark(self, remoteXML,localXML):
        ##//There is  a contradiction between existing automation transfer protocal
        # self.s.send(("getxml:"+remoteXML).encode("utf-8")) ##
        # file_content = self.s.recv(40960000)
        # if file_content:
        #     try:
        #         with open(localXML,'wb+') as f:
        #             f.write(file_content)
        #         time.sleep(1)
        #         print("Get file from Server Spark done!")
        #     except Exception:
        #         print("Get file from Server Spark failed!!")
        # else:
        #     print("Spark server no this file")
        shutil.copy(remoteXML, localXML)

    def closeTcp(self):
        print(" close tcp ... ")
        if "spark" in dict(alias_store.all):
            self.s = alias_store.get("spark")
            data = {'command': 'close'}
            str_json = json.dumps(data)
            self.s.send(str_json.encode())
            self.s.close()
            alias_store.remove("spark")



if __name__ == "__main__":
    ip = "172.21.6.230"
    port = 30999
    ueid = 10
    apn = 'e500'
    client_obj = ClientSpark()
    task = ['Bandwidth Test']
    PowerOff = {"CMD": "PowerOff", "EQIndex": ueid}
    PowerOn = {"CMD": "PowerOn", "EQIndex": ueid}
    GetParamValue = {"CMD": "GetParamValue", "EQIndex": ueid, "Param": ["NR PCI", "RRC Status"]}
    ip = {"CMD": "GetPDUInfo", "EQIndex": ueid, "Param": {"APN": apn}}
    thr = {"CMD": "GetParamValue", "EQIndex": ueid, "Param": ["NR PHY Thr. DL [Mbps]", "NR PHY Thr. DL [Mbps]"]}
    # GetParamValue = {"CMD": "GetParamValue", "EQIndex": ue_id, "Param": ["RRC Status"]}
    StopTest = {"CMD": "StopTest", "EQIndex": ueid}
    StartTestByName = {"CMD": "StartTestByName", "EQIndex": ueid, "Param": {"TaskName": task}}
    rsrp = {"CMD": "GetParamValue", "EQIndex": ueid, "Param": ["NR SSB RSRP[dBm]"]}
    client_obj.sendCMD(ip)
    client_obj.getCMDResult(100)

