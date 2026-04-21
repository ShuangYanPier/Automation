# -*- coding:utf-8 -*-
# /usr/bin/env/python374
# Author : ChuJia
# Data : 202311
# Description：test the spark.py

from spark import *


def test_startTestByName_lteul():
    ueid = 13
    taskList = ["auto_LTE_UDP_UL"]
    startTestByName(ueid, taskList)

def test_startTestByName_nrul():
    ueid = 9
    taskList = ["Bandwidth Test"]
    startTestByName(ueid, taskList)

def test_getPDUInfo_ip():
    ueid=10
    apn="cmnet"
    getPDUInfo_ip(ueid, apn)


def test_exportMessageDetail():
    log_saf = "//172.21.6.86/autoLogs/SparkLog_20231205_153137-12.saf"
    rsp, log_xml = exportMessageDetail(log_saf)
    print("rsp:", rsp)
    print("log_xml:", log_xml)
    return rsp, log_xml

def test_getEventsDetails():
    ueid=9
    getEventsDetails(ueid)

def test_copy_ue_l3_xml_py():
    copy_ue_l3_xml_py()

def test_getPDUInfo_ip(ueid, apn):
    res = getPDUInfo_ip(9, "cmnet")
    print("ip:", res)

def test_execNrLockcellbyATCmd(ueid=9):
    execNrLockcellbyATCmd(ueid)


def test_execLteLockcellbyATCmd(ueid=3):
    execLteLockcellbyATCmd(ueid)
def test_execUeRestartbyATCmd(ueid=9):
    execUeRestartbyATCmd(9)

def test_getRRCStatus(ueid):
    reslut = getRRCStatus(ueid)
    print(reslut)

def test_getUEIPbyATCmd(ueid):
    getUEIPbyATCmd(ueid)

def test_getUeCellPCI4lte(ueid):
    getUeCellPCI4lte(ueid)


if __name__ == "__main__":

    # test_startTestByName_lteul()
    # test_startTestByName_nrul()
    # test_getPDUInfo_ip()
    # test_getEventsDetails()
    # test_copy_ue_l3_xml_py()
    # test_getPDUInfo_ip(9, "cmnet")
    # test_execNrLockcellbyATCmd()
    # test_execLteLockcellbyATCmd()
    # test_execUeRestartbyATCmd()
    # test_getRRCStatus(8)
    # test_getUEIPbyATCmd(8)
    test_getUeCellPCI4lte(1)