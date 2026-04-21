# -*- coding:utf-8 -*-

"""
# /usr/bin/env/python374
# Author : Chujia/ChuJia
# Data : 202311

"""

# Description： This is the Spark auto test library for RIDE test case to invoke.

import os,shutil
import re
import time, datetime
import numpy as np
# import logging
# logger = logging.getLogger(__name__)
from robot.libraries.BuiltIn import logger
# try:
#     from testsuite.libraries.testline import *
# except:
#     from ..testline import *

from ClientSpark import ClientSpark
client = ClientSpark()

# from GNBSSH import GNBSSH
# gnb128 = GNBSSH()
# gnb19 = GNBSSH('172.21.6.162', 'root', 'certusnet@162')    #'192.168.10.19', 'root', 'certusnet@19'
# # gnb19.saveGNBLogs()

# def _get_tl_info():
#     try:
#         tl_info = alias_store.get("tl")
#     except Exception as e:
#         get_tl_info_py()
#         tl_info = alias_store.get("tl")
#     return tl_info
#
# tl=_get_tl_info()
LOG_PATH = "C:\\autoTest\\autoLogs"

# ======================================   common==============================================



def now():
    return datetime.datetime.now().strftime('%Y%m%d_%H%M%S')


def log_name():
    return "SparkLog_" + now()


def print_client_info():
    print("spark client:%s" % client)


def is_in_lst(value, lst):
    print("value:", type(value), value)
    print("lst:", type(lst), lst)
    if value in lst:
        return True
    else:
        return False

# free style
def get_with_param(cmd, param):
    request = {"CMD": cmd, "Param": param}
    client.sendCMD(request)
    rsp = client.getCMDResult()
    return rsp


def get_with_ueid(cmd, ueid):
    request = {"CMD": cmd, "EQIndex": ueid}
    client.sendCMD(request)
    rsp = client.getCMDResult()
    return rsp


def get_with_ueid_param(cmd, ueid, param):
    request = {"CMD": cmd, "EQIndex": ueid, "Param": param}
    client.sendCMD(request)
    rsp = client.getCMDResult()
    return rsp


# 1 控制类
def autoCheck():
    """
    自动配置设备。
    """
    AutoCheck = {"CMD": "AutoCheck"}
    client.sendCMD(AutoCheck)
    rsp = client.getCMDResult()
    # print("After autocheck currrent UE numbers =", rsp["Param"]["Count"])
    return rsp["Param"]["Count"]


def connectEQ():
    """
    连接所有终端。
    """
    ConnectEQ = {"CMD": "ConnectEQ"}
    client.sendCMD(ConnectEQ)
    rsp = client.getCMDResult()
    print("All UEs connected")
    return rsp['Param']['State']


def connectOneEQ(ueid):
    """
    连接指定EU ID的终端。
    """
    rsp = get_with_ueid("ConnectOneEQ", ueid)
    print(f"The UE{ueid} connected")


def disConnectEQ():
    """
    断开所有终端。
    """
    DisConnectEQ = {"CMD": "DisConnectEQ"}
    client.sendCMD(DisConnectEQ)
    rsp = client.getCMDResult()
    logger.info("All UEs disconnected")
    return rsp['Param']['State']


def disConnectOneEQ(ueid):
    """
    断开指定终端。
    """
    DisConnectOneEQ = {"CMD": "DisConnectOneEQ", "EQIndex": ueid}
    client.sendCMD(DisConnectOneEQ)
    rsp = client.getCMDResult()
    logger.info(f"The UE{ueid} disconnected")
    return rsp['Param']['State']


def startLog():    # return value will be the input para in func exportMessageDetail
    StartLog = {"CMD": "StartLog", "Param": {"LogPath": LOG_PATH, "LogName": log_name()}} #fiona D
    client.sendCMD(StartLog)
    client.getCMDResult()
    LogFile = os.path.join(StartLog["Param"]["LogPath"], StartLog["Param"]["LogName"])
    logger.info("The Auto test logs save at: %s" % LogFile)
    return(LogFile)


def stopLog():
    StopLog = {"CMD": "StopLog"}
    client.sendCMD(StopLog)
    client.getCMDResult()


def startOneLog(ueid, log_path=LOG_PATH):    # return value will be the input para in func exportMessageDetail
    StartOneLog = {"CMD": "StartOneLog", "EQIndex": ueid,
                   "Param": {"LogPath": log_path, "LogName": log_name()}}
    client.sendCMD(StartOneLog)
    client.getCMDResult()
    logFile = os.path.join(StartOneLog["Param"]["LogPath"], StartOneLog["Param"]["LogName"])
    logFileSaf = logFile + "-" + str(ueid) + ".saf"
    logger.info(f"The Auto test logs save at:{logFileSaf}")
    logNameSaf = StartOneLog["Param"]["LogName"] + "-" + str(ueid) + ".saf"
    return logFileSaf, logNameSaf


def stopOneLog(ueid):
    StopOneLog = {"CMD": "StopOneLog", "EQIndex": ueid}
    client.sendCMD(StopOneLog)
    client.getCMDResult()


def autoDivideSet():
    """
    请求：在 StartLog 前设置。
    """
    AutoDivideSet = {"CMD": "AutoDivideSet",
                     "Param":
                         {"Enabled": 1,  # 0: 不生效， 1：生效
                          "Type": 1,  # 0: 按时间， 1：按大小
                          "Time": 60,  # 单位：分钟
                          "Size": 100  # 单位：兆
                          }}
    client.sendCMD(AutoDivideSet)
    rsp = client.getCMDResult()
    return rsp['Param']['State']


# 2 配置类
def lockBand(ueid, bandStr=" ", netType=8):
    LockBand = {"CMD": "LockBand", "EQIndex": ueid, "Param": {"BandStr": bandStr,"NetType": netType}} # 8 means 5G SA
    # //高通不支持该字段，海思： 0:"5G NSA", 8:"5G SA",3:"4G", 2:"3G", 1:"2G", 11:"5G SA + LTE"
    client.sendCMD(LockBand)
    client.getCMDResult()


def unlockBand(ueid):
    UnlockBand = {"CMD": "UnlockBand", "EQIndex": ueid}
    client.sendCMD(UnlockBand)
    client.getCMDResult()

def lockCell(ueid, EARFCN, PCI): #开机之后执行
    LockCell = {"CMD": "LockCell", "EQIndex": ueid, "Param": {"EARFCN": EARFCN, "PCI": PCI}}
    client.sendCMD(LockCell)
    client.getCMDResult()

def unlockCell(ueid, EARFCN, PCI):
    LockCell = {"CMD": "UnlockCell", "EQIndex": ueid, "Param": {"EARFCN": EARFCN, "PCI": PCI}}
    client.sendCMD(LockCell)
    client.getCMDResult()

def configureAPN(ueid, apn, mcc="460", mnc='00'):
    ConfigureAPN = {"CMD": "ConfigureAPN", "EQIndex": ueid,
                    "Param": {
                        "APN": apn,
                        "MCC": mcc,
                        "MNC": mnc
                    }
                    }
    client.sendCMD(ConfigureAPN)
    rsp = client.getCMDResult()
    return rsp['Param']['State']


def setupPDU(ueid, id=1, type="IPV4V6", apn="cmnet", ssc_mode=0, s_nssai="1.123456;2F.654321"):
    SetupPDU = {"CMD": "SetupPDU", "EQIndex": ueid,
                "Param": {
                    "ID": id,
                    "Type": type,
                    "APN": apn,
                    "SSC_mode": ssc_mode,  # 0：SSC mode1，1：SSC mode2
                    "S_NSSAI": s_nssai
                }
                }
    client.sendCMD(SetupPDU)
    rsp = client.getCMDResult()
    return rsp['Param']['State']


def releasePDU(ueid, id):
    ReleasePDU = {"CMD": "ReleasePDU", "EQIndex": ueid, "Param": {"ID": id}}
    client.sendCMD(ReleasePDU)
    rsp = client.getCMDResult()
    return rsp['Param']['State']


def setupS_NSSAI(ueid, id=1, type="IPV4V6", apn="cmnet", ssc_mode=0, s_nssai="1.123456;2F.654321"):
    SetupS_NSSAI = {"CMD": "SetupS_NSSAI", "EQIndex": ueid,
                    "Param": {
                        "ID": id,
                        "Type": type,
                        "APN": apn,
                        "SSC_mode": ssc_mode,  # 0：SSC mode1，1：SSC mode2
                        "S_NSSAI": s_nssai
                    }
                    }
    client.sendCMD(SetupS_NSSAI)
    rsp = client.getCMDResult()
    return rsp['Param']['State']


def Config5GDeployment(ueid, net_type=8):
    """
    设置终端 5G 网络制式，仅海思芯片终端生效！可设置为："自由模式", "NSA 模式", " SA+NSA 模式"
    0:"自由模式", 8:"NSA 模式", 20:" SA+NSA 模式"
    """
    Config5GDeployment = {"CMD": "Config5GDeployment", "EQIndex": ueid, "Param": {"NetType": net_type}}
    client.sendCMD(Config5GDeployment)
    rsp = client.getCMDResult()
    return rsp['Param']['State']


# 3 业务类

def startTest(ueid):
    StartTest = {"CMD": "StartTest", "EQIndex": ueid}
    client.sendCMD(StartTest)
    rsp = client.getCMDResult()
    return rsp['Param']['State']


def stopTest(ueid):
    StopTest = {"CMD": "StopTest", "EQIndex": ueid}
    client.sendCMD(StopTest)
    rsp = client.getCMDResult()
    return rsp['Param']['State']


def startTestByName(ueid, taskList):      # taskList list data type；
    # logger.info("taskList:%s,%s" % (type(taskList), taskList), also_console=True)
    cmd = {"CMD": "StartTestByName", "EQIndex": ueid, "Param": {"TaskName": taskList}}
    client.sendCMD(cmd)
    client.getCMDResult()


def StartULtraffic(ueid, Protocol="UDP", Address="", Port="", TestTime="", Thread=1,  Bandwidth="", BufferSize="",
                   PacketSize=''):
    """
    ul udp traffic
    """
    Port, TestTime, Thread, Bandwidth, BufferSize, PacketSize = \
        int(Port), int(TestTime), int(Thread), int(Bandwidth), int(BufferSize), int(PacketSize)
    StartULtraffic = {"CMD": "StartULtraffic", "EQIndex": ueid,
                      "Param": {
                          "Protocol": Protocol,  # 灌包类型
                          "Address": Address,  # 灌包服务器地址
                          "Port": 5001,  # 灌包服务器端口号
                          "TestTime": 120,  # 测试时长
                          "Thread": 1,  # 线程数
                          "Bandwidth": 1000,  # Kbps.
                          "BufferSize": 1024,  # KB
                          "PacketSize": 1400  # Byte
                          }
                      }
    client.sendCMD(StartULtraffic)
    rsp = client.getCMDResult()
    return rsp['Param']['State']


def stopULtraffic(ueid):
    """
    -1: all ues, 1~n:the ue n.
    """
    StopULtraffic = {"CMD": "StopULtraffic", "EQIndex": ueid}
    client.sendCMD(StartULtraffic)
    rsp = client.getCMDResult()
    return rsp['Param']['State']


# 4 强制类指令
def powerOn(ueid):
    PowerOn = {"CMD": "PowerOn", "EQIndex": ueid}
    client.sendCMD(PowerOn)
    rsp = client.getCMDResult()
    return rsp['Param']['State']


def powerOff(ueid):
    ueid = int(ueid)
    PowerOff = {"CMD": "PowerOff", "EQIndex": ueid}
    client.sendCMD(PowerOff)
    rsp = client.getCMDResult()
    print("rsp:%s" % rsp)
    return rsp['Param']['State']

def powerOffwithSleep(ueid, sleep_dur=2):
    ueid = int(ueid)
    PowerOff = {"CMD": "PowerOff", "EQIndex": ueid}
    client.sendCMD(PowerOff)
    time.sleep(sleep_dur)

def attach(ueid, UEMode="5G_SA", Timeout=30000):
    Attach = {"CMD": "Attach", "EQIndex": ueid,
              "Param": {"UEMode": "5G_SA",  # "4G" or "5G_SA" or "5G_NSA"
                        "Timeout": 30000
                        }
              }
    client.sendCMD(Attach)
    rsp = client.getCMDResult()
    return rsp['Param']['State']


def detach(ueid):
    Detach = {"CMD": "Detach", "EQIndex": ueid}  # 1为第1个终端，不支持所有终端
    client.sendCMD(Detach)
    rsp = client.getCMDResult()
    return rsp['Param']['State']


def turnOffMobileData(ueid):
    TurnOffMobileData = {"CMD": "TurnOffMobileData", "EQIndex": ueid}  # 1为第1个终端，不支持所有终端
    client.sendCMD(TurnOffMobileData)
    rsp = client.getCMDResult()
    return rsp['Param']['State']


def turnOnMobileData(ueid):
    TurnOnMobileData = {"CMD": "TurnOnMobileData", "EQIndex": ueid}  # 1为第1个终端，不支持所有终端
    client.sendCMD(TurnOnMobileData)
    rsp = client.getCMDResult()
    return rsp['Param']['State']


def sendAT(ueid, Command="at+cfun=0", timeout=50000, flag="OK"):
    sendAT = {"CMD": "sendAT", "EQIndex": ueid,
              "Param": {"Command": Command,
                        "Timeout": timeout,
                        "SuccStr": flag
                        }
              }
    client.sendCMD(sendAT)
    rsp = client.getCMDResult()
    return rsp

def openFlyModePowerOff(ueid):
    OpenFlyModePowerOff = {"CMD": "SendAT", "EQIndex": ueid, "param":{"Command": "at+cfun=0","Timeout": 50000}}
    client.sendCMD(OpenFlyModePowerOff)
    client.getCMDResult()


def closeFlyModePowerOn(ueid):
    CloseFlyModePowerOn = {"CMD": "SendAT", "EQIndex": ueid, "param":{"Command": "at+cfun=1","Timeout": 50000}}
    client.sendCMD(CloseFlyModePowerOn)
    client.getCMDResult()


def reboot_ue(ueid):
    Reboot = {"CMD": "Reboot", "EQIndex": ueid}
    client.sendCMD(Reboot)
    rsp = client.getCMDResult()
    return rsp['Param']['State']


# 5 查询类
def getParamMAC(ueid):
    GetParamMAC = {"CMD": "GetParamMAC", "EQIndex": ueid}
    client.sendCMD(GetParamMAC)
    rsp = client.getCMDResult()
    return rsp['Param']


def getParamMAC_ul(ueid):
    GetParamMAC = {"CMD": "GetParamMAC", "EQIndex": ueid}
    client.sendCMD(GetParamMAC)
    rsp = client.getCMDResult()
    return rsp['Param']["MACUL"]


def getParamMAC_dl(ueid):
    GetParamMAC = {"CMD": "GetParamMAC", "EQIndex": ueid}
    client.sendCMD(GetParamMAC)
    rsp = client.getCMDResult()
    return rsp['Param']["MACDL"]


def getParamIMSI(ueid):
    GetParamIMSI = {"CMD": "GetParamIMSI", "EQIndex": ueid}
    client.sendCMD(GetParamIMSI)
    rsp = client.getCMDResult()
    return rsp['Param']


def getParamIMSI_imsi(ueid):
    rsp = getParamIMSI()
    return rsp['IMSI']


def getPDUInfo(ueid, apn):
    GetPDUInfo = {"CMD": "GetPDUInfo", "EQIndex": ueid, "Param": {"APN": apn}}
    client.sendCMD(GetPDUInfo)
    rsp = client.getCMDResult()
    # print(rsp['Param']['APN'], rsp['Param']['IP'])
    return rsp


def getPDUInfo_ip(ueid, apn):
    rsp = getPDUInfo(ueid, apn)
    return rsp['Param']['IP']


def GetEPSInfo(ueid, apn):
    """
    该接口根据不同的APN，返回该APN对应LTE EPS的IP地址。
    """
    GetEPSInfo = {"CMD": "GetEPSInfo", "EQIndex": ueid, "Param": {"APN": apn}}
    client.sendCMD(GetEPSInfo)
    rsp = client.getCMDResult()
    return rsp["Param"]


def getEvents(ueid, LastEventIndex=0):
    GetEvents = {"CMD": "GetEvents", "EQIndex": ueid, "Param": {"LastEventIndex": LastEventIndex}}
    client.sendCMD(GetEvents)
    rsp = client.getCMDResult()
    return rsp['Param']['EventList']


def getEvents_names(ueid, LastEventIndex=0):
    eventList = getEvents(ueid, LastEventIndex)
    eventNameList = []
    for event in eventList:
        eventNameList.append(event['Name'])
    return(eventNameList)


def getParamValue(ueid, Param=["NR PCI"]):
    GetParamValue = {"CMD": "GetParamValue", "EQIndex": ueid, "Param": Param}
    client.sendCMD(GetParamValue)
    rsp = client.getCMDResult()
    return rsp

def getRRCStatus(ueid, Param=["RRC Status"]):
    """
    0 Inactive
    1 Idle Not Camped
    2 Idle Camped
    3 Connecting (RRC Request)
    4 Connected (RRC Complete)
    5 Suspended
    6 IRAT To LTE Started
    7 Closing
    255 Unknow
    """
    rsp = getParamValue(ueid, Param)
    print(rsp)
    flag = 255
    if "Inactive" in rsp['Param']['Values'][0]:
        flag = 0
    elif "Idle Not Camped" in rsp['Param']['Values'][0]:
        flag = 1
    elif "Idle Camped" in rsp['Param']['Values'][0]:
        flag = 2
    elif "Connecting" in rsp['Param']['Values'][0]:
        flag = 3
    elif "Connected" in rsp['Param']['Values'][0]:
        flag = 4
    elif "Suspended" in rsp['Param']['Values'][0]:
        flag = 5
    elif "IRAT" in rsp['Param']['Values'][0]:
        flag = 6
    elif "Closing" in rsp['Param']['Values'][0]:
        flag = 7
    return flag


def checkUeRRCStatus(ueid):
    rspList = getParamValuePCIRRCStatus(ueid)
    pci = rspList[0]
    RRCStatus = rspList[1]
    # print(f"Checked current UE{ueid} connected Cell PCI={pci} and current RRC status={RRCStatus}")
    return RRCStatus


def checkUeRRCStatusInactive(ueid):
    for i in range(20):                                       # default = 20
        ueRRCstatus = checkUeRRCStatus(ueid)
        if ueRRCstatus != "Inactive":
            time.sleep(8)
        else:
            break
    return ueRRCstatus == "Inactive"


def checkUeRRCStatusConnected(ueid):
    for i in range(40):
        ueRRCstatus = checkUeRRCStatus(ueid)
        if ueRRCstatus != "Connected":
            time.sleep(3)
        else:
            break
    return ueRRCstatus == "Connected (RRC Complete)"


def checkUeRRCStatusIdleCamped(ueid):
    for i in range(40):
        ueRRCstatus = checkUeRRCStatus(ueid)
        if ueRRCstatus != "Idle Camped":
            time.sleep(3)
        else:
            break
    return ueRRCstatus == "Idle Camped"


def getParamValuePCIRRCStatus(ueid):
    param = ["NR PCI", "RRC Status"]
    rsp = getParamValue(ueid, param)
    return rsp


def getUeCellPCI(ueid):
    rsp = getParamValuePCIRRCStatus(ueid)
    pci = rsp['Param']['Values']
    cellPCI = pci[0]
    print(f"Checked current UE{ueid} connected Cell PCI={cellPCI}")
    return cellPCI

def getParamValuePCICellIDgNodeBID(ueid):  # TODO： SecortID目前不支持
    param = ["NR PCI", "NR Cell ID", "NR gNodeB ID"]
    rsp = getParamValue(ueid, param)
    return rsp


def getParamValuegNodeBID(ueid):  # TODO： SecortID目前不支持
    param = ["NR gNodeB ID"]
    rsp = getParamValue(ueid, param)
    return rsp[0]


def getParamValueCellID(ueid):  # TODO： SecortID目前不支持
    param = ["NR Cell ID"]
    rsp = getParamValue(ueid, param)
    return rsp[0]


def getRankValue(ueid):
    param = ["NR Rank Avg. DL", "NR Rank Avg. UL"]
    rsp = getParamValueList(ueid, param)
    # print(f"NR Rank Avg. DL:",rsp[0])
    # print(f"NR Rank Avg. UL:",rsp[1])
    return rsp


def getNRSinr(ueid):
    param = ["NR SSB SINR[dB]"]
    rsp = getParamValueList(ueid, param)
    print(f"NR SSB SINR[dB]", rsp[0])
    return rsp[0]


def getParamValueList(ueid, param):
    GetParamValue = {"CMD": "GetParamValue", "EQIndex": ueid, "Param": param}
    client.sendCMD(GetParamValue)
    rsp = client.getCMDResult()
    return rsp['Param']['Values']


def getFTPDownResult(ueid):
    paramList = ["NR PDCP Thr. DL [Mbps]", "NR PDSCH BLER[%]"]
    rsp = getParamValueList(ueid, paramList)
    # ThrDLList, PDSCHBlerList = [], []
    ThrDLList.append(rsp[0])
    PDSCHBlerList.append(rsp[1])
    time.sleep(1)
    return ThrDLList, PDSCHBlerList


def getFTPUpDownResult(ueid):
    ThrDLList, PDSCHBlerList = getFTPDownResult(ueid)
    ThrULList, PUSCHBlerList = getFTPUpResult(ueid)
    time.sleep(1)
    return ThrDLList, PDSCHBlerList, ThrULList, PUSCHBlerList


def getUEPower(ueid):
    GetUEPower = {"CMD": "GetUEPower", "EQIndex": ueid}
    client.sendCMD(GetUEPower)
    rsp = client.getCMDResult()
    return rsp['Param']


def getEQInfo():
    EQInfo = {"CMD": "EQInfo"}
    client.sendCMD(EQInfo)
    rsp = client.getCMDResult()
    return rsp['Param']


def getPortStatus(ueid, type=0):
    """
    "Type": 0 //0:AT口检测，1:ADB通道检测
    """
    GetPortStatus = {"CMD": "EQInfo", "EQIndex": ueid, "Param": {"Type": type}}
    client.sendCMD(GetPortStatus)
    rsp = client.getCMDResult()
    return rsp['Param']


def inputNetwork(network):
    if network.lower() in ['nr', "11"]:
        network = 11
    elif network.lower() in ['lte', '1']:
        network = 1
    else:
        logger.warning("The network input error! input: %s, expect: 'nr'or '11', 'lte' or '1'. set default value: 11")
        network = 11
    return network


def inputDirection(direction):
    if direction.lower() in ['ul', "0"]:
        direction = 0
    elif direction.lower() in ['dl', '1']:
        direction = 1
    else:
        logger.warning("The direction input error! input: %s, expect: 'ul'or '0', 'dl' or '1'. set default value: 1")
        direction = 1
    return direction


def getRBDetail(ueid, network="nr", direction="ul"):
    network = inputNetwork(network)
    direction = inputDirection(direction)
    GetRBDetail = {"CMD": "GetRBDetail", "EQIndex": ueid, "Param": {"network": network, "Direction": direction}}
    client.sendCMD(GetRBDetail)
    rsp = client.getCMDResult()
    return rsp['Param']


def getMsgs(ueid, index=0, detail=0):
    GetMsgs = {"CMD": "GetMsgs", "EQIndex": ueid, "Param": {"LastMsgIndex": index, "GetMsgDetail": detail}}
    client.sendCMD(GetMsgs)
    rsp = client.getCMDResult()
    return rsp['Param']


# 6 导出类
def exportMessageDetail(log_saf=""):
    """
    该接口导出指定数据的全部层三信令和对应的信令详情
    log_saf: name of the saf file. e.g.:SparkLog_20231219_022558-9.saf
    """
    log_xml_name = log_saf.replace('.saf', '.xml')
    log_saf = os.path.join(LOG_PATH, log_saf)
    log_xml = log_saf.replace('.saf', '.xml')
    param = {"ExportFileName": log_xml, "Logfile": log_saf}
    rsp = get_with_param("ExportMessageDetail", param)
    return rsp, log_xml_name


def exportLogfile(template_name, file_csv, log_saf):
    """
    需要提前创建导出模板：
    如何创建csv格式模板：软件->高级->数据格式转换，选saf->csv，点击+按钮创建
    """
    param = {"TemplateName": template_name, "ExportFileName": file_csv, "Logfile": log_saf}
    rsp = get_with_param("ExportLogfile", param)
    return rsp


def exportReport(report_name, report_path, report_result, log_saf):
    param = {"ReportName": report_name,
             "ReportGenerationPath": report_path,
             "OpenReportResult": report_result,
             "Logfiles": log_saf}
    rsp = get_with_param("ExportReport", param)
    return rsp


def divideLogfileByTime(source_file, dest_file, start_time, end_time):
    param = {"SourceFile": source_file,
             "DestFile": dest_file,
             "StartTime": start_time,
             "EndTime": end_time}
    rsp = get_with_param("DivideLogfileByTime", param)
    return rsp


def exportRBDetail(network, direction, logfile):
    network = inputNetwork(network)
    direction = inputDirection(direction)
    param = {"Network": network,
             "Direction": direction,
             "Logfile": logfile}
    rsp = get_with_param("ExportRBDetail", param)
    return rsp





# ============================================Other function=========================================

def timestampToNormalTime(timestamp):  # 16位事件列表时间戳（电脑时间）,截取前13位后，变成整型减28800000再转换就可以了;
    timestamp = int(str(timestamp)[0:-3])
    stamp = timestamp - 28800000
    normalTime = time.strftime("%Y-%m-%d %H:%M:%S", time.localtime(float(str(stamp)[0:10])))
    normalTime = normalTime + '.' + str(stamp)[10:13]
    return normalTime


def timestampToNormalTimeSig13Bits(timestamp):
    # 13位导出信令文件xml时间戳(信令时间）13位,变成整型减28800000再转换就可以了; # 后续spark开发会添加电脑时间戳
    timestamp = int(str(timestamp))
    stamp = timestamp - 28800000
    normalTime = time.strftime("%Y-%m-%d %H:%M:%S", time.localtime(float(str(stamp)[0:10])))
    # 秒级别的精确，秒后3位和事件列表里面的16位时间戳（电脑时间）转换后的秒后3位不是很对齐；
    normalTime = normalTime + '.' + str(stamp)[10:13]
    return normalTime




# ============================================Traffic=========================================
ThrDLList = []
ThrULList = []
PDSCHBlerList = []
PUSCHBlerList = []
ThrDLList_FTPDown = []
ThrULList_FTPUp = []
ThrDLList_LTEDown = []
ThrULList_LTE = []

def getFTPUpDownResult(ueid,paramList = ["NR PDCP Thr. DL [Mbps]", "NR PHY Thr. UL [Mbps]", "NR PDSCH BLER[%]", "NR PUSCH BLER[%]"]):
    rsp = getParamValueList(ueid, paramList)
    ThrDLList.append(rsp[0])
    ThrULList.append(rsp[1])
    PDSCHBlerList.append(rsp[2])
    PUSCHBlerList.append(rsp[3])
    time.sleep(2)                  # added

def getLTEUpDownResult(ueid,paramList = ["LTE PHY Thr. DL [Mbps]", "LTE PHY Thr. UL [Mbps]", "LTE PDSCH BLER[%]", "LTE PUSCH BLER[%]"]):
    rsp = getParamValueList(ueid, paramList)
    ThrDLList.append(rsp[0])
    ThrULList.append(rsp[1])
    PDSCHBlerList.append(rsp[2])
    PUSCHBlerList.append(rsp[3])
    time.sleep(2)                  # added

def getFTPDownResult(ueid,paramList = ["NR PDCP Thr. DL [Mbps]", "NR PDSCH BLER[%]"]):    #fiona modify
    rsp = getParamValueList(ueid, paramList)
    ThrDLList_FTPDown.append(rsp[0])
    PDSCHBlerList.append(rsp[1])    #fiona modify
    time.sleep(1)  # added

def getFTPUpResult(ueid,paramList = ["NR PHY Thr. UL [Mbps]", "NR PUSCH BLER[%]"]):    #fiona add
    rsp = getParamValueList(ueid, paramList)
    ThrULList_FTPUp.append(rsp[0])
    PUSCHBlerList.append(rsp[1])
    time.sleep(1)                  # fiona added

def getLTEDownResult(ueid,paramList = ["LTE PHY Thr. DL [Mbps]", "LTE PDSCH BLER[%]"]):    #fiona modify
    rsp = getParamValueList(ueid, paramList)
    ThrDLList_LTEDown.append(rsp[0])
    PDSCHBlerList.append(rsp[1])    #fiona modify
    time.sleep(1)  # added


def getLTEUpResult(ueid,paramList = ["LTE PHY Thr. UL [Mbps]", "LTE PUSCH BLER[%]"]):    #fiona modify
    rsp = getParamValueList(ueid, paramList)
    ThrULList_LTE.append(rsp[0])
    PUSCHBlerList.append(rsp[1])    #fiona modify
    time.sleep(1)  # added

def outPutFTPResult(ueid):
    ThrDLList.clear()
    ThrULList.clear()
    PDSCHBlerList.clear()
    PUSCHBlerList.clear()
    for i in range(10):
        getFTPUpDownResult(ueid)
    try:
        thrDLList = list(map(float, ThrDLList))    # map each item via function
        thrULList = list(map(float, ThrULList))
        pDSCHBlerList = list(map(float, PDSCHBlerList))
        pUSCHBlerList = list(map(float, PUSCHBlerList))
        print(f"NR PDCP Thr. DL [Mbps]：length={len(thrDLList)},max={max(thrDLList)},min={min(thrDLList)},average=%.3f" % np.mean(thrDLList))
        print(f"NR PHY Thr. UL [Mbps]：length={len(thrULList)},max={max(thrULList)},min={min(thrULList)},average=%.3f" % np.mean(thrULList))
        print(f"NR PDSCH BLER[%%]：length={len(pDSCHBlerList)},max={max(pDSCHBlerList)},min={min(pDSCHBlerList)},average=%.2f" % np.mean(pDSCHBlerList)) # %是转义字符，要写2个%%才能在print里输出一个%
        print(f"NR PUSCH BLER[%%]：length={len(pUSCHBlerList)},max={max(pUSCHBlerList)},min={min(pUSCHBlerList)},average=%.2f" % np.mean(pUSCHBlerList))
        return([round(np.mean(thrDLList), 3), round(np.mean(thrULList), 3), round(np.mean(pDSCHBlerList), 2), round(np.mean(pUSCHBlerList),2)])
    except:
        print("outPutFTPResult: please check manual FTP result ok or not? most possibility is received null character!")

def outPutLTEResult(ueid):
    ThrDLList.clear()
    ThrULList.clear()
    PDSCHBlerList.clear()
    PUSCHBlerList.clear()
    for i in range(10):
        getLTEUpDownResult(ueid)
    try:
        thrDLList = list(map(float, ThrDLList))    # map each item via function
        thrULList = list(map(float, ThrULList))
        pDSCHBlerList = list(map(float, PDSCHBlerList))
        pUSCHBlerList = list(map(float, PUSCHBlerList))
        print(f"LTE PHY Thr. DL [Mbps]：length={len(thrDLList)},max={max(thrDLList)},min={min(thrDLList)},average=%.3f"%np.mean(thrDLList))
        print(f"LTE PHY Thr. UL [Mbps]：length={len(thrULList)},max={max(thrULList)},min={min(thrULList)},average=%.3f"%np.mean(thrULList))
        print(f"LTE PDSCH BLER[%%]：length={len(pDSCHBlerList)},max={max(pDSCHBlerList)},min={min(pDSCHBlerList)},average=%.2f"%np.mean(pDSCHBlerList)) # %是转义字符，要写2个%%才能在print里输出一个%
        print(f"LTE PUSCH BLER[%%]：length={len(pUSCHBlerList)},max={max(pUSCHBlerList)},min={min(pUSCHBlerList)},average=%.2f"%np.mean(pUSCHBlerList))
        return([round(np.mean(thrDLList), 3), round(np.mean(thrULList), 3), round(np.mean(pDSCHBlerList), 2), round(np.mean(pUSCHBlerList), 2)])
    except:
        print("outPutLTEResult: please check manual  result ok or not? most possibility is received null character!")

def getDlUdpResult(ueid):   #fiona
    ThrDLList.clear()
    ThrULList.clear()
    PDSCHBlerList.clear()
    PUSCHBlerList.clear()
    for i in range(10):
        getFTPUpDownResult(ueid)
    try:
        thrDLList = list(map(float, ThrDLList))    # map each item via function
        thrULList = list(map(float, ThrULList))
        pDSCHBlerList = list(map(float, PDSCHBlerList))
        pUSCHBlerList = list(map(float, PUSCHBlerList))
        print(f"NR PDCP Thr. DL [Mbps]：length={len(thrDLList)},max={max(thrDLList)},min={min(thrDLList)},average=%.3f"%np.mean(thrDLList))
        print(f"NR PHY Thr. UL [Mbps]：length={len(thrULList)},max={max(thrULList)},min={min(thrULList)},average=%.3f"%np.mean(thrULList))
        print(f"NR PDSCH BLER[%%]：length={len(pDSCHBlerList)},max={max(pDSCHBlerList)},min={min(pDSCHBlerList)},average=%.2f"%np.mean(pDSCHBlerList)) # %是转义字符，要写2个%%才能在print里输出一个%
        print(f"NR PUSCH BLER[%%]：length={len(pUSCHBlerList)},max={max(pUSCHBlerList)},min={min(pUSCHBlerList)},average=%.2f"%np.mean(pUSCHBlerList))
        return([round(np.mean(thrDLList),3),round(np.mean(thrULList),3),round(np.mean(pDSCHBlerList),2),round(np.mean(pUSCHBlerList),2)])
    except:
        print("outPutFTPResult: please check manual FTP result ok or not? most possibility is received null character!")


def outPutFTPDownloadResult(ueid):   #fiona modify
    ThrDLList_FTPDown.clear()
    PDSCHBlerList.clear()
    for i in range(10):
        getFTPDownResult(ueid)
    try:
        thrDLList_FTPDown = list(map(float, ThrDLList_FTPDown))    # map each item via function
        pDSCHBlerList = list(map(float, PDSCHBlerList))
        print(f"NR PDCP Thr. DL [Mbps]：max={max(thrDLList_FTPDown)},min={min(thrDLList_FTPDown)},average=%.3f"%np.mean(thrDLList_FTPDown))
        print(f"NR PDSCH BLER[%%]：max={max(pDSCHBlerList)},min={min(pDSCHBlerList)},average=%.2f" % np.mean(pDSCHBlerList))
        return([round(np.mean(thrDLList_FTPDown),3),round(np.mean(pDSCHBlerList),2)])
    except:
        print("outPutFTPDownloadResult: please check manual FTP result ok or not? most possibility is received null character!")

def outPutFTPUploadResult(ueid):   #fiona added
    ThrULList_FTPUp.clear()
    PUSCHBlerList.clear()
    for i in range(10):
        getFTPUpResult(ueid)
    try:
        thrULList_FTPUp = list(map(float, ThrULList_FTPUp))    # map each item via function
        pUSCHBlerList = list(map(float, PUSCHBlerList))
        print(f"NR PHY Thr. UL [Mbps]：max={max(thrULList_FTPUp)},min={min(thrULList_FTPUp)},average=%.3f"%np.mean(thrULList_FTPUp))
        print(f"NR PUSCH BLER[%%]：max={max(pUSCHBlerList)},min={min(pUSCHBlerList)},average=%.2f" % np.mean(pUSCHBlerList))
        return([round(np.mean(thrULList_FTPUp),3),round(np.mean(pUSCHBlerList),2)])
    except:
        print("outPutFTPUploadResult: please check manual FTP result ok or not? most possibility is received null character!")

def outPutLTEDownResult(ueid):   #fiona add
    ThrDLList_LTEDown.clear()
    PDSCHBlerList.clear()
    for i in range(10):
        getLTEDownResult(ueid)
    try:
        thrDLList_LTEDown = list(map(float, ThrDLList_LTEDown))    # map each item via function
        pDSCHBlerList = list(map(float, PDSCHBlerList))
        print(f"LTE PHY Thr. DL [Mbps]：max={max(thrDLList_LTEDown)},min={min(thrDLList_LTEDown)},average=%.3f"%np.mean(thrDLList_LTEDown))
        print(f"LTE PDSCH BLER[%%]：max={max(pDSCHBlerList)},min={min(pDSCHBlerList)},average=%.2f" % np.mean(pDSCHBlerList))
        return([round(np.mean(thrDLList_LTEDown),3),round(np.mean(pDSCHBlerList),2)])
    except:
        print("outPutLTEDownloadResult: please check manual LTE result ok or not? most possibility is received null character!")

def outPutLTEUpResult(ueid):   #fiona add
    ThrULList_LTE.clear()
    PUSCHBlerList.clear()
    for i in range(10):
        getLTEUpResult(ueid)
    try:
        thrULList_LTE = list(map(float, ThrULList_LTE))    # map each item via function
        pDSCHBlerList = list(map(float, PDSCHBlerList))
        print(f"LTE PHY Thr. UL [Mbps]：max={max(thrULList_LTE)},min={min(thrULList_LTE)},average=%.3f"%np.mean(thrULList_LTE))
        print(f"LTE PUSCH BLER[%%]：max={max(pUSCHBlerList)},min={min(pUSCHBlerList)},average=%.2f" % np.mean(pUSCHBlerList))
        return([round(np.mean(thrULList_LTE),3),round(np.mean(pUSCHBlerList),2)])
    except:
        print("outPutLTEuploadResult: please check manual LTE result ok or not? most possibility is received null character!")


def outPutFTPDownloadResultMin(ueid):
    ThrDLList_FTPDown.clear()
    for i in range(10):
        getFTPDownResult(ueid)
    try:
        thrDLList_FTPDown = list(map(float, ThrDLList_FTPDown))    # map each item via function
        print(f"NR PDCP Thr. DL [Mbps]：max={max(thrDLList_FTPDown)},min={min(thrDLList_FTPDown)},average=%.3f"%np.mean(thrDLList_FTPDown))
        return min(thrDLList_FTPDown) > 0
    except:
        print("outPutFTPDownloadResultMin: please check manual FTP result ok or not? most possibility is received null character!")




# ========================================AT CMD========================================================
def getUEIPbyATCmd(ueid, cmd="At+gtrndis?"):
    for i in range(3):
        try:
            rsp = sendAT(ueid, cmd, timeout=5000)
            rsp_back = rsp['Param']["Back"]
            ip = rsp_back.split(",")[2].replace("\"", '').replace("\'", '')
        except IndexError as e:
            time.sleep(1)
            ip = ''
            continue
        if ip and re.search("\d+\.\d+\.\d+\.\d+", ip):
            break
    return ip

def execPoweroffbyATCmd(ueid, cmd="AT+CFUN=0"):
    """
    detach.
    rsp_back:OK
    """
    rsp = sendAT(ueid, cmd, timeout=20000)
    time.sleep(1)
    rsp_back = rsp['Param']["Back"].strip()
    return rsp_back

def execPoweronbyATCmd(ueid, cmd="AT+CFUN=1"):
    """
    rps:
    attach.
    rsp_back:OK
    """
    rsp = sendAT(ueid, cmd, timeout=20000)
    time.sleep(1)
    rsp_back = rsp['Param']["Back"].splitlines()[1].strip()
    return rsp_back

def execUeRestartbyATCmd(ueid, cmd="AT+CFUN=15"):
    """
    Restart the ue.
    rsp_back:OK
    """
    rsp = sendAT(ueid, cmd, timeout=30000)
    time.sleep(3)
    print(rsp)
    try:
        rsp_back = rsp['Param']["Back"].strip()
    except:
        rsp_back = ''
    return rsp_back

def execNrLockcellbyATCmd(ueid, fre=504990, pci=48, scs=1, band=41):
    """
    <是否执行0/1><模式NR-1，LTE-0><0><频点><PCI><0 SCS15KHZ 1 SCS30KHZ><50+Band号>
    rsp_back:OK
    """
    cmd = f"at+gtcelllock=1,1,0,{fre},{pci},{scs},50{band}"
    rsp = sendAT(ueid, cmd, timeout=10000)
    time.sleep(1)
    print("rsp:", rsp)
    try:
        rsp_back = rsp['Param']["Back"].strip()
    except:
        rsp_back = ''
    return rsp_back

def execLteLockcellbyATCmd(ueid, fre=1300, pci=52):
    """
    <是否执行0/1><模式NR-1，LTE-0><0><频点><PCI>
    rsp_back:OK
    """
    cmd = f"at+gtcelllock=1,0,0,{fre},{pci}"
    print("cmd:", cmd)
    rsp = sendAT(ueid, cmd, timeout=10000)
    time.sleep(1)
    print("rsp", rsp)
    try:
        rsp_back = rsp['Param']["Back"].strip()
    except:
        rsp_back = ''
    return rsp_back

def execLockbandSAbyATCmd(ueid, band=5041):
    """
    AT+GTACT=14,,,5028;锁band n28   NR-RAN，即SA模式
    rps:
    rsp_back:OK
    """
    cmd = f"AT+GTACT=14,,,{band}"
    print("cmd:", cmd)
    rsp = sendAT(ueid, cmd, timeout=10000)
    time.sleep(1)
    print("rsp", rsp)
    try:
        rsp_back = rsp['Param']["Back"].strip()
    except:
        rsp_back = ''
    return rsp_back

def execLockbandNSAbyATCmd(ueid, band="103,5041"):
    """
    AT+GTACT=17,,,103,5028;锁LTE b3和NR n28
    rps:
    rsp_back:OK
    """
    cmd = f"AT+GTACT=17,,,{band}"
    print("cmd:", cmd)
    rsp = sendAT(ueid, cmd, timeout=10000)
    time.sleep(1)
    print("rsp", rsp)
    try:
        rsp_back = rsp['Param']["Back"].strip()
    except:
        rsp_back = ''
    return rsp_back


def getEventsDetails(ueid):
    # GetEvents = {"CMD": "GetEvents", "EQIndex": ueid, "Param": {"LastEventIndex": 0}}
    rsp = get_with_ueid_param("GetEvents", ueid, {"LastEventIndex": 0})
    eventList = rsp['Param']['EventList']    # get current UE all events name list
    eventFailueList = []
    for event in eventList:
        if "Failure" in event['Name'] or "Error" in event['Name'] or "Timeout" in event['Name']:
            eventFailueList.append(event)
    if len(eventFailueList):
        print(f"\nPlease be careful, {len(eventFailueList)} Failure or Error or Timeout events happened on UE{ueid} as following!")
        for failureEvent in eventFailueList:
            print(failureEvent)
    else:
        print(f"\nGood, No Failure or Error or Timeout events happened on UE{ueid} during above auto test.")
    return eventList, eventFailueList  # return one tuple with 3 lists



# =====================================================LTE==================================================
def getUeCellPCI4lte(ueid):
    param = ["LTE PCI"]
    rsp = getParamValue(ueid, param)
    pci = rsp['Param']['Values']
    cellPCI = pci[0]
    print(f"Checked current UE{ueid} connected Cell PCI={cellPCI}")
    return cellPCI
