# -*- coding:utf-8 -*-
# /usr/bin/env/python374
# Author : chuj@certusnet.com.cn
# Date : 2023-11
# Description：Operator the LMT through requests model
import copy
import os, sys

from common import *
import json
import re


# import logging
# logger = logging.getLogger(__name__)
# logger.addHandler(logging.NullHandler())
from robot.libraries.BuiltIn import logger


class confd(object):
    """
    Use to parser the confd "show all" output.
    """
    def __init__(self):
        self.res_lst = []
        self.res_dict = []

    def deal_head_tail(self, lines):
        lines.insert(0, "{")
        if "[ok]" in lines[-1]:
            lines[-1] = "}"
        else:
            lines.append('}')

    def deal_data_line(self, line):
        if "#" in line:
            line = line.strip().split("#")
            line = line[0].strip()
            # line = line.replace(";", "")
        else:
            line = line.strip()

        line = re.sub("\s+", " ", line)
        if '"' in line:
            line = line.replace('"', '')
        line_lst = line.split(" ", 1)
        name, value = line_lst[0], line_lst[1].replace(";", '')
        line = '"' + name + '"' + ': ' + '"' + value + '",'
        # print(line)
        return line

    def strtodict_py(self, input_str):
        """
        parser show all result from confd.
        """
        input_str = input_str.replace("\\", "\\\\")
        lines = input_str.splitlines()
        result = ""
        self.deal_head_tail(lines)
        for line in lines:
            if line == "{":
                result = result + line
            elif line == "}":
                if result.endswith(","):
                    result = result[:-1]
                result = result + line
            elif "{" in line:
                if not result.endswith("{") and not result.endswith(","):
                    result = result + ','
                line_lst = line.strip().split(" ")
                name = "_".join(line_lst[:-1])
                if name:
                    result = result + '"' + name + '"' + ": {"
            elif "}" in line:
                line = line.strip()
                if result.endswith(","):
                    result = result[:-1]
                result = result + line
            else:
                line = self.deal_data_line(line)
                result = result + line
        return result

    def dict_traverse(self, dictionary, key_value):
        """
        cycle all the key and value in the dictionary.
        """
        if len(dictionary) > 0:
            for key, value in dictionary.items():
                if isinstance(value, dict):
                    self.dict_traverse(value, key_value)
                else:
                    if key == key_value:
                        self.res_lst.append(value)
        else:
            logger.warn("The input dict (%s) is empty!" % dictionary)

    def get_topo_index_lst_py(self, input_str):
        """
        Get the topy index to a list.
        input_str:get from confd cmd---show all flexoran-5gnr device-manager slot 0 oran-device-topology
        or show flexoran-5gnr device-manager slot 0 oran-device-topology
        """
        dictionary = self.strtodict_py(input_str)
        dictionary = json.loads(dictionary)
        print("dictionary:", dictionary)
        self.res_lst = []
        try:
            self.dict_traverse(dictionary, "RouteIndex")
        except:
            logger.warn("The dictionary traverse failure!")
        logger.info("topo info list:%s" % self.res_lst)
        return self.res_lst

    def combine_topo_index_lst_py(self, topo_cur, topo_cfg):
        result = copy.deepcopy(topo_cur)
        for item in topo_cfg:
            if item not in topo_cur:
                result.append(item)
        result.sort()
        return result

    def get_topo_ip_lst_py(self, input_str):
        """
        Get the topy index to a list.
        input_str:get from confd cmd---show all flexoran-5gnr device-manager slot 0 oran-device-topology
        """
        dictionary = self.strtodict_py(input_str)
        dictionary = json.loads(dictionary)
        self.res_lst = []
        try:
            self.dict_traverse(dictionary, "IpAddress")
        except:
            logger.warn("The dictionary traverse failure!")
        return self.res_lst

    def get_cur_slot_version_py(self, input_str):
        """
        input_str: get from the confd cmd--show all flexoran-5gnr software-manager software-slot
        Get the current slot and version.
        """
        dictionary = self.strtodict_py(input_str)
        dictionary = json.loads(dictionary)
        # print("get_cur_slot_version_py, confd response parser:", dictionary)
        for key, value in dictionary.items():
            if value['status'] == "VALID" and value['running'] == "true" and value['active'] == "true":
                index = key.find("/")
                # print(index)
                slot = key[index:]
                version = value['load-version']
        return slot, version

    def get_cur_cellids_py(self, input_str):
        """
        input_str: get from the confd cmd--show all DU CELLCFG CELL CellId
        Get the current ids list
        """
        dictionary = self.strtodict_py(input_str)
        dictionary = json.loads(dictionary)
        cellids = []
        for key, value in dictionary.items():
            cellids.append(value['CellId'])
        return cellids

    def cut_redundancy_from_output_py(self, input_str, cmd):
        if cmd in input_str:
            index = input_str.find(cmd)
            index = index + len(cmd) + 2
            input_str = input_str[index:]
        if not input_str.endswith("[ok]") and "[ok]" in input_str:
            index = input_str.find("[ok]")
            index = index + 4
            input_str = input_str[:index]
        if len(input_str.splitlines()) == 1 and "[ok]" not in input_str:
            input_str = input_str.strip() + "\r\n[ok]"
        while re.search(r"root@bj-.*?>", input_str):
            index = input_str.find(">") + 1
            input_str = input_str[index:].strip(" ")
        while re.search(r"root@bj-.*?%", input_str):
            index = input_str.find("%") + 1
            input_str = input_str[index:].strip(" ")
        return input_str

    def confd_is_string_contain_py(self, input_str, key):
        if key in input_str:
            return True
        else:
            return False




def test_one_branch():
    input = '{"o-eu-topology_0": {"RouteIndex": "1.1","IpAddress": "172.21.17.11","ModelName": "DEU2610A0006","UserLabel": "FlexEZRAN_EU_UserLabel","ManufacturerOUI": "00461A","Manufacturer": "CertusNet","SerialNumber": "FH2244ACB2E","HardwareVersion": "EUV3_1.4-33102318","SoftwareVersion": "V3-R1.4.19.11(1bc2d081-2023-1023-1449)","ProvisioningCode": "00461A","Status": "1","Reboot": "false","UpgradeStage": "5","UpgradeStatus": "1","UpgradeFailureCause": "software upgrade sucess","o-ru-topology_0": {"RouteIndex": "1.1+1","IpAddress": "172.21.17.152","ModelName": "5GNR-rru2600V1_6G","UserLabel": "ShouXiang-C5P-2661-6RRU-00","ManufacturerOUI": "00461A","Manufacturer": "CertusNet","SerialNumber": "G1RP1MH000433","HardwareVersion": "HW rev:V1.00 ,0.1.0.4","SoftwareVersion": "RRU_RGOS 5GNR12.1(1)B2T1 Release(10170420)","ProvisioningCode": "CertusNet","Status": "1","Reboot": "false","MaxTxPower": "24","RFTxStatus": "true","Distance": "10km","UpgradeStage": "5","UpgradeStatus": "1","SwUpgradeFailureCause": "software upgrade sucess","ru-channel-list_0": {"ru-tx-gain": "0.0"}}}}'
    obj = confd()
    result = obj.strtodict_py(input)
    print(len(result))


def test_milti_branch():
    input = 'o-eu-topology 0 {\r\n    RouteIndex          1.1;\r\n    IpAddress           172.21.17.11;\r\n    ModelName           DEU2610A0006;\r\n    UserLabel           FlexEZRAN_EU_UserLabel;   # FlexEZRAN_EU_UserLabel\r\n    ManufacturerOUI     00461A;   # 00461A\r\n    Manufacturer        CertusNet;   # CertusNet\r\n    SerialNumber        FH2244ACB2E;\r\n    HardwareVersion     EUV3_1.4-33102318;\r\n    SoftwareVersion     V3-R1.4.19.11(1bc2d081-2023-1023-1449);\r\n    ProvisioningCode    00461A;   # 00461A\r\n    Status              1;   # 1\r\n    Reboot    false;\r\n    UpgradeStage        5;   # 5\r\n    UpgradeStatus       1;   # 1\r\n    UpgradeFailureCause "software upgrade sucess";\r\n    o-ru-topology 0 {\r\n        RouteIndex            1.1+1;\r\n        IpAddress             172.21.17.152;\r\n        ModelName             5GNR-rru2600V1_6G;\r\n        UserLabel             ShouXiang-C5P-2661-6RRU-00;   # FlexEZRAN_RRU_UserLabel\r\n        ManufacturerOUI       00461A;   # 00461A\r\n        Manufacturer          CertusNet;   # CertusNet\r\n        SerialNumber          G1RP1MH000433;\r\n        HardwareVersion       "HW rev:V1.00 ,0.1.0.4";\r\n        SoftwareVersion       "RRU_RGOS 5GNR12.1(1)B2T1 Release(10170420)";\r\n        ProvisioningCode      CertusNet;   # CertusNet\r\n        Status                1;   # 1\r\n        Reboot                false;\r\n        MaxTxPower            24;   # 24\r\n        RFTxStatus            true;   # true\r\n        Distance              10km;   # 10km\r\n        UpgradeStage          5;   # 5\r\n        UpgradeStatus         1;   # 1\r\n        SwUpgradeFailureCause "software upgrade sucess";   # 1\r\n        ru-channel-list 0 {\r\n            ru-tx-gain 0.0;   # 0.0\r\n        }\r\n    }\r\n}\r\no-eu-topology 1 {\r\n    RouteIndex          1.1;\r\n    IpAddress           172.21.17.11;\r\n    ModelName           DEU2610A0006;\r\n    UserLabel           FlexEZRAN_EU_UserLabel;   # FlexEZRAN_EU_UserLabel\r\n    ManufacturerOUI     00461A;   # 00461A\r\n    Manufacturer        CertusNet;   # CertusNet\r\n    SerialNumber        FH2244ACB2E;\r\n    HardwareVersion     EUV3_1.4-33102318;\r\n    SoftwareVersion     V3-R1.4.19.11(1bc2d081-2023-1023-1449);\r\n    ProvisioningCode    00461A;   # 00461A\r\n    Status              1;   # 1\r\n    Reboot    false;\r\n    UpgradeStage        5;   # 5\r\n    UpgradeStatus       1;   # 1\r\n    UpgradeFailureCause "software upgrade sucess";\r\n    o-ru-topology 0 {\r\n        RouteIndex            1.1+1;\r\n        IpAddress             172.21.17.152;\r\n        ModelName             5GNR-rru2600V1_6G;\r\n        UserLabel             ShouXiang-C5P-2661-6RRU-00;   # FlexEZRAN_RRU_UserLabel\r\n        ManufacturerOUI       00461A;   # 00461A\r\n        Manufacturer          CertusNet;   # CertusNet\r\n        SerialNumber          G1RP1MH000433;\r\n        HardwareVersion       "HW rev:V1.00 ,0.1.0.4";\r\n        SoftwareVersion       "RRU_RGOS 5GNR12.1(1)B2T1 Release(10170420)";\r\n        ProvisioningCode      CertusNet;   # CertusNet\r\n        Status                1;   # 1\r\n        Reboot                false;\r\n        MaxTxPower            24;   # 24\r\n        RFTxStatus            true;   # true\r\n        Distance              10km;   # 10km\r\n        UpgradeStage          5;   # 5\r\n        UpgradeStatus         1;   # 1\r\n        SwUpgradeFailureCause "software upgrade sucess";   # 1\r\n        ru-channel-list 0 {\r\n            ru-tx-gain 0.0;   # 0.0\r\n        }\r\n    }\r\n}\r\n[ok]'
    obj = confd()
    result = obj.strtodict_py(input)
    print(len(result))


def test_get_cur_cellids_py():
    input = "CELL 0 {\r\nCellId 0;\r\n}\r\nCELL 1 {\r\nCellId 1;\r\n}\r\nCELL 2 {\r\nCellId 2;\r\n}\r\nCELL 3 {\r\nCellId 3;\r\n}\r\n"
    obj = confd()
    result = obj.get_cur_cellids_py(input)
    print(len(result))


def test_special_symbol():
    input = 'AlarmID            1026;\r\nPerceivedSeverity  Minor;   # Indeterminate\r\nEventType          "Processing Error Alarm";\r\nProbableCause      "The local RRU\\EU version of the base station is missing";\r\nProbableSubCause   "1.基站本地的RRU\\EU版本缺失";\r\nProbableSubCauseEn "1. The local RRU\\EU version of the base station is missing";\r\nSpecificProblem    "The required files are missing from the release package";\r\nReportWaitingTime  0;\r\nReportingMechanism Expedited;\r\nRecoveryType       NoAction;\r\nDetailLocation1    NA;\r\nDetailLocation2    NA;\r\nExtensionLocation1 NA;\r\nExtensionLocation2 NA;\r\n[ok]'
    obj = confd()
    result = obj.strtodict_py(input)
    print(len(result))


def test_get_topo_indextolst():
    input = 'o-eu-topology 0 {\r\n    RouteIndex          1.1;\r\n    IpAddress           172.21.17.11;\r\n    ModelName           DEU2610A0006;\r\n    UserLabel           FlexEZRAN_EU_UserLabel;   # FlexEZRAN_EU_UserLabel\r\n    ManufacturerOUI     00461A;   # 00461A\r\n    Manufacturer        CertusNet;   # CertusNet\r\n    SerialNumber        FH2244ACB2E;\r\n    HardwareVersion     EUV3_1.4-33102318;\r\n    SoftwareVersion     V3-R1.4.19.11(1bc2d081-2023-1023-1449);\r\n    ProvisioningCode    00461A;   # 00461A\r\n    Status              1;   # 1\r\n    Reboot    false;\r\n    UpgradeStage        5;   # 5\r\n    UpgradeStatus       1;   # 1\r\n    UpgradeFailureCause "software upgrade sucess";\r\n    o-ru-topology 0 {\r\n        RouteIndex            1.1+1;\r\n        IpAddress             172.21.17.152;\r\n        ModelName             5GNR-rru2600V1_6G;\r\n        UserLabel             ShouXiang-C5P-2661-6RRU-00;   # FlexEZRAN_RRU_UserLabel\r\n        ManufacturerOUI       00461A;   # 00461A\r\n        Manufacturer          CertusNet;   # CertusNet\r\n        SerialNumber          G1RP1MH000433;\r\n        HardwareVersion       "HW rev:V1.00 ,0.1.0.4";\r\n        SoftwareVersion       "RRU_RGOS 5GNR12.1(1)B2T1 Release(10170420)";\r\n        ProvisioningCode      CertusNet;   # CertusNet\r\n        Status                1;   # 1\r\n        Reboot                false;\r\n        MaxTxPower            24;   # 24\r\n        RFTxStatus            true;   # true\r\n        Distance              10km;   # 10km\r\n        UpgradeStage          5;   # 5\r\n        UpgradeStatus         1;   # 1\r\n        SwUpgradeFailureCause "software upgrade sucess";   # 1\r\n        ru-channel-list 0 {\r\n            ru-tx-gain 0.0;   # 0.0\r\n        }\r\n    }\r\n}\r\n[ok]'
    obj = confd()
    res = obj.get_topo_indextolst_py(input)
    print("result:", res)
    assert res == ['1.1', '1.1+1']

def test_get_current_ver():
    input = 'software-slot /home/MasterSlot/ {\r\n    status                 VALID;\r\n    active                 true;\r\n    running                true;\r\n    access                 READ_WRITE;\r\n    load-version           flexEzRAN-R4-Build04A-DM-ERU-1103-1708;\r\n    lte-version            B084SP02_1102_1217_LBP09a_1102_1549;\r\n    cu-version             v1910_b7bc72f_4766a9a_1103_1705;\r\n    du-version             R4_v1910_763d450_1103_1131;\r\n    phy-version            v1910_20231102_0954_118d1b;\r\n    oam-version            873f47351-2023-1103-1129;\r\n    cwmp_trans-version     c22094f-cmcc-23-1101-1429;\r\n    cwmp_trans_lte-version c920809-cmcc-23-1102-0937;\r\n    om_trans-version       v1910_20230904_1432_2283f5;\r\n    flexez_ran_d-version   85c7806-2023_1103_1523;\r\n}\r\nsoftware-slot /home/SlaveSlot/ {\r\n    status                 INVALID;\r\n    active                 true;\r\n    running                false;\r\n    access                 READ_WRITE;\r\n    load-version           flexEzRAN-R4-Build04A-DM-ERU-1024-1841;\r\n    lte-version            B084_1020_1642_LBP09a_1020_1828;\r\n    cu-version             v1910_ba3f804_329ff9a_1020_1608;\r\n    du-version             R4_v1910_c43c827_1023_0922;\r\n    phy-version            v1910_20230919_1721_d4e552;\r\n    oam-version            03d047645-2023-1024-1825;\r\n    cwmp_trans-version     619b3a8-cmcc-23-1020-1405;\r\n    cwmp_trans_lte-version 619b3a8-cmcc-23-1020-1407;\r\n    om_trans-version       v1910_20230904_1432_2283f5;\r\n    flexez_ran_d-version   b0ba717-2023_1020_1410;\r\n}\r\nsoftware-slot /home/FactorySlot/ {\r\n    status    INVALID;\r\n    active                 true;\r\n    running                false;\r\n    access                 READ_WRITE;\r\n    load-version           flexEzRAN-R4-Build04A-DM-ERU-0913-1610;\r\n    lte-version            B083SP01_0831_1516_LBP09a_0831_1534;\r\n    cu-version             v1910_5300cf2_329ff9a_0909_1150;\r\n    du-version             v1910_f84e6ce_0913_1551;\r\n    phy-version            v1910_20230822_1713_92bb6b;\r\n    oam-version            c8235f2e-2023-0909-1159;\r\n    cwmp_trans-version     a163548-cmcc-23-0909-1340;\r\n    cwmp_trans_lte-version 78816fc-cmcc-23-0826-1654;\r\n    om_trans-version       v1910_20230904_1432_2283f5;\r\n    flexez_ran_d-version   7d2392f-2023_0902_1337;\r\n}\r\n[ok]'
    obj = confd()
    res = obj.strtodict_py(input)
    print("result:", res)

def test_get_cur_slot_version():
    input = 'software-slot /home/MasterSlot/ {\r\n    status                 VALID;\r\n    active                 true;\r\n    running                true;\r\n    access                 READ_WRITE;\r\n    load-version           flexEzRAN-R4-Build04A-DM-ERU-1103-1708;\r\n    lte-version            B084SP02_1102_1217_LBP09a_1102_1549;\r\n    cu-version             v1910_b7bc72f_4766a9a_1103_1705;\r\n    du-version             R4_v1910_763d450_1103_1131;\r\n    phy-version            v1910_20231102_0954_118d1b;\r\n    oam-version            873f47351-2023-1103-1129;\r\n    cwmp_trans-version     c22094f-cmcc-23-1101-1429;\r\n    cwmp_trans_lte-version c920809-cmcc-23-1102-0937;\r\n    om_trans-version       v1910_20230904_1432_2283f5;\r\n    flexez_ran_d-version   85c7806-2023_1103_1523;\r\n}\r\nsoftware-slot /home/SlaveSlot/ {\r\n    status                 INVALID;\r\n    active                 true;\r\n    running                false;\r\n    access                 READ_WRITE;\r\n    load-version           flexEzRAN-R4-Build04A-DM-ERU-1024-1841;\r\n    lte-version            B084_1020_1642_LBP09a_1020_1828;\r\n    cu-version             v1910_ba3f804_329ff9a_1020_1608;\r\n    du-version             R4_v1910_c43c827_1023_0922;\r\n    phy-version            v1910_20230919_1721_d4e552;\r\n    oam-version            03d047645-2023-1024-1825;\r\n    cwmp_trans-version     619b3a8-cmcc-23-1020-1405;\r\n    cwmp_trans_lte-version 619b3a8-cmcc-23-1020-1407;\r\n    om_trans-version       v1910_20230904_1432_2283f5;\r\n    flexez_ran_d-version   b0ba717-2023_1020_1410;\r\n}\r\nsoftware-slot /home/FactorySlot/ {\r\n    status    INVALID;\r\n    active                 true;\r\n    running                false;\r\n    access                 READ_WRITE;\r\n    load-version           flexEzRAN-R4-Build04A-DM-ERU-0913-1610;\r\n    lte-version            B083SP01_0831_1516_LBP09a_0831_1534;\r\n    cu-version             v1910_5300cf2_329ff9a_0909_1150;\r\n    du-version             v1910_f84e6ce_0913_1551;\r\n    phy-version            v1910_20230822_1713_92bb6b;\r\n    oam-version            c8235f2e-2023-0909-1159;\r\n    cwmp_trans-version     a163548-cmcc-23-0909-1340;\r\n    cwmp_trans_lte-version 78816fc-cmcc-23-0826-1654;\r\n    om_trans-version       v1910_20230904_1432_2283f5;\r\n    flexez_ran_d-version   7d2392f-2023_0902_1337;\r\n}\r\n[ok]'
    obj = confd()
    res = obj.get_cur_slot_version(input)
    print(res)

def test_cut_redundancy_from_output_py():
    cmd = "CU CELLCFG CELL 0 CellActFlag"
    input = "System message at 2023-12-15 11:48:19...\r\nCommit performed by admin via tcp using gnb_oam.\r\nroot@bj-6-48% show CU CELLCFG CELL 0 CellActFlag\r\nCellActFlag CELL_ACTIVE;   # CELL_ACTIVE\r\n[ok]\r\naafbs"
    # input1 = 'o-eu-topology 0 {\r\n    RouteIndex          1.1;\r\n    IpAddress           172.21.17.11;\r\n    ModelName           DEU2610A0006;\r\n    UserLabel           FlexEZRAN_EU_UserLabel;   # FlexEZRAN_EU_UserLabel\r\n    ManufacturerOUI     00461A;   # 00461A\r\n    Manufacturer        CertusNet;   # CertusNet\r\n    SerialNumber        FH2244ACB2E;\r\n    HardwareVersion     EUV3_1.4-33102318;\r\n    SoftwareVersion     V3-R1.4.19.11(1bc2d081-2023-1023-1449);\r\n    ProvisioningCode    00461A;   # 00461A\r\n    Status              1;   # 1\r\n    Reboot    false;\r\n    UpgradeStage        5;   # 5\r\n    UpgradeStatus       1;   # 1\r\n    UpgradeFailureCause "software upgrade sucess";\r\n    o-ru-topology 0 {\r\n        RouteIndex            1.1+1;\r\n        IpAddress             172.21.17.152;\r\n        ModelName             5GNR-rru2600V1_6G;\r\n        UserLabel             ShouXiang-C5P-2661-6RRU-00;   # FlexEZRAN_RRU_UserLabel\r\n        ManufacturerOUI       00461A;   # 00461A\r\n        Manufacturer          CertusNet;   # CertusNet\r\n        SerialNumber          G1RP1MH000433;\r\n        HardwareVersion       "HW rev:V1.00 ,0.1.0.4";\r\n        SoftwareVersion       "RRU_RGOS 5GNR12.1(1)B2T1 Release(10170420)";\r\n        ProvisioningCode      CertusNet;   # CertusNet\r\n        Status                1;   # 1\r\n        Reboot                false;\r\n        MaxTxPower            24;   # 24\r\n        RFTxStatus            true;   # true\r\n        Distance              10km;   # 10km\r\n        UpgradeStage          5;   # 5\r\n        UpgradeStatus         1;   # 1\r\n        SwUpgradeFailureCause "software upgrade sucess";   # 1\r\n        ru-channel-list 0 {\r\n            ru-tx-gain 0.0;   # 0.0\r\n        }\r\n    }\r\n}\r\no-eu-topology 1 {\r\n    RouteIndex          1.1;\r\n    IpAddress           172.21.17.11;\r\n    ModelName           DEU2610A0006;\r\n    UserLabel           FlexEZRAN_EU_UserLabel;   # FlexEZRAN_EU_UserLabel\r\n    ManufacturerOUI     00461A;   # 00461A\r\n    Manufacturer        CertusNet;   # CertusNet\r\n    SerialNumber        FH2244ACB2E;\r\n    HardwareVersion     EUV3_1.4-33102318;\r\n    SoftwareVersion     V3-R1.4.19.11(1bc2d081-2023-1023-1449);\r\n    ProvisioningCode    00461A;   # 00461A\r\n    Status              1;   # 1\r\n    Reboot    false;\r\n    UpgradeStage        5;   # 5\r\n    UpgradeStatus       1;   # 1\r\n    UpgradeFailureCause "software upgrade sucess";\r\n    o-ru-topology 0 {\r\n        RouteIndex            1.1+1;\r\n        IpAddress             172.21.17.152;\r\n        ModelName             5GNR-rru2600V1_6G;\r\n        UserLabel             ShouXiang-C5P-2661-6RRU-00;   # FlexEZRAN_RRU_UserLabel\r\n        ManufacturerOUI       00461A;   # 00461A\r\n        Manufacturer          CertusNet;   # CertusNet\r\n        SerialNumber          G1RP1MH000433;\r\n        HardwareVersion       "HW rev:V1.00 ,0.1.0.4";\r\n        SoftwareVersion       "RRU_RGOS 5GNR12.1(1)B2T1 Release(10170420)";\r\n        ProvisioningCode      CertusNet;   # CertusNet\r\n        Status                1;   # 1\r\n        Reboot                false;\r\n        MaxTxPower            24;   # 24\r\n        RFTxStatus            true;   # true\r\n        Distance              10km;   # 10km\r\n        UpgradeStage          5;   # 5\r\n        UpgradeStatus         1;   # 1\r\n        SwUpgradeFailureCause "software upgrade sucess";   # 1\r\n        ru-channel-list 0 {\r\n            ru-tx-gain 0.0;   # 0.0\r\n        }\r\n    }\r\n}\r\n[ok]'
    obj = confd()
    res = obj.cut_redundancy_from_output_py(input, cmd)
    print(res)

def test_cut_redundancy_from_output_py_1():
    cmd = "CU CELLCFG CELL 0 CellActFlag"
    # input = "System message at 2023-12-15 11:48:19...\r\nCommit performed by admin via tcp using gnb_oam.\r\nroot@bj-6-48% show CU CELLCFG CELL 0 CellActFlag\r\nCellActFlag CELL_ACTIVE;   # CELL_ACTIVE\r\n[ok]\r\naafbs"
    input1 = 'o-eu-topology 0 {\r\n    RouteIndex          1.1;\r\n    IpAddress           172.21.17.11;\r\n    ModelName           DEU2610A0006;\r\n    UserLabel           FlexEZRAN_EU_UserLabel;   # FlexEZRAN_EU_UserLabel\r\n    ManufacturerOUI     00461A;   # 00461A\r\n    Manufacturer        CertusNet;   # CertusNet\r\n    SerialNumber        FH2244ACB2E;\r\n    HardwareVersion     EUV3_1.4-33102318;\r\n    SoftwareVersion     V3-R1.4.19.11(1bc2d081-2023-1023-1449);\r\n    ProvisioningCode    00461A;   # 00461A\r\n    Status              1;   # 1\r\n    Reboot    false;\r\n    UpgradeStage        5;   # 5\r\n    UpgradeStatus       1;   # 1\r\n    UpgradeFailureCause "software upgrade sucess";\r\n    o-ru-topology 0 {\r\n        RouteIndex            1.1+1;\r\n        IpAddress             172.21.17.152;\r\n        ModelName             5GNR-rru2600V1_6G;\r\n        UserLabel             ShouXiang-C5P-2661-6RRU-00;   # FlexEZRAN_RRU_UserLabel\r\n        ManufacturerOUI       00461A;   # 00461A\r\n        Manufacturer          CertusNet;   # CertusNet\r\n        SerialNumber          G1RP1MH000433;\r\n        HardwareVersion       "HW rev:V1.00 ,0.1.0.4";\r\n        SoftwareVersion       "RRU_RGOS 5GNR12.1(1)B2T1 Release(10170420)";\r\n        ProvisioningCode      CertusNet;   # CertusNet\r\n        Status                1;   # 1\r\n        Reboot                false;\r\n        MaxTxPower            24;   # 24\r\n        RFTxStatus            true;   # true\r\n        Distance              10km;   # 10km\r\n        UpgradeStage          5;   # 5\r\n        UpgradeStatus         1;   # 1\r\n        SwUpgradeFailureCause "software upgrade sucess";   # 1\r\n        ru-channel-list 0 {\r\n            ru-tx-gain 0.0;   # 0.0\r\n        }\r\n    }\r\n}\r\no-eu-topology 1 {\r\n    RouteIndex          1.1;\r\n    IpAddress           172.21.17.11;\r\n    ModelName           DEU2610A0006;\r\n    UserLabel           FlexEZRAN_EU_UserLabel;   # FlexEZRAN_EU_UserLabel\r\n    ManufacturerOUI     00461A;   # 00461A\r\n    Manufacturer        CertusNet;   # CertusNet\r\n    SerialNumber        FH2244ACB2E;\r\n    HardwareVersion     EUV3_1.4-33102318;\r\n    SoftwareVersion     V3-R1.4.19.11(1bc2d081-2023-1023-1449);\r\n    ProvisioningCode    00461A;   # 00461A\r\n    Status              1;   # 1\r\n    Reboot    false;\r\n    UpgradeStage        5;   # 5\r\n    UpgradeStatus       1;   # 1\r\n    UpgradeFailureCause "software upgrade sucess";\r\n    o-ru-topology 0 {\r\n        RouteIndex            1.1+1;\r\n        IpAddress             172.21.17.152;\r\n        ModelName             5GNR-rru2600V1_6G;\r\n        UserLabel             ShouXiang-C5P-2661-6RRU-00;   # FlexEZRAN_RRU_UserLabel\r\n        ManufacturerOUI       00461A;   # 00461A\r\n        Manufacturer          CertusNet;   # CertusNet\r\n        SerialNumber          G1RP1MH000433;\r\n        HardwareVersion       "HW rev:V1.00 ,0.1.0.4";\r\n        SoftwareVersion       "RRU_RGOS 5GNR12.1(1)B2T1 Release(10170420)";\r\n        ProvisioningCode      CertusNet;   # CertusNet\r\n        Status                1;   # 1\r\n        Reboot                false;\r\n        MaxTxPower            24;   # 24\r\n        RFTxStatus            true;   # true\r\n        Distance              10km;   # 10km\r\n        UpgradeStage          5;   # 5\r\n        UpgradeStatus         1;   # 1\r\n        SwUpgradeFailureCause "software upgrade sucess";   # 1\r\n        ru-channel-list 0 {\r\n            ru-tx-gain 0.0;   # 0.0\r\n        }\r\n    }\r\n}\r\n[ok]'
    obj = confd()
    res = obj.cut_redundancy_from_output_py(input1, cmd)
    print(res)


if __name__ == "__main__":
    input = 'o-eu-topology 0 {\r\n    RouteIndex          1.1;\r\n    IpAddress           172.21.17.11;\r\n    ModelName           DEU2610A0006;\r\n    UserLabel           FlexEZRAN_EU_UserLabel;   # FlexEZRAN_EU_UserLabel\r\n    ManufacturerOUI     00461A;   # 00461A\r\n    Manufacturer        CertusNet;   # CertusNet\r\n    SerialNumber        FH2244ACB2E;\r\n    HardwareVersion     EUV3_1.4-33102318;\r\n    SoftwareVersion     V3-R1.4.19.11(1bc2d081-2023-1023-1449);\r\n    ProvisioningCode    00461A;   # 00461A\r\n    Status              1;   # 1\r\n    Reboot    false;\r\n    UpgradeStage        5;   # 5\r\n    UpgradeStatus       1;   # 1\r\n    UpgradeFailureCause "software upgrade sucess";\r\n    o-ru-topology 0 {\r\n        RouteIndex            1.1+1;\r\n        IpAddress             172.21.17.152;\r\n        ModelName             5GNR-rru2600V1_6G;\r\n        UserLabel             ShouXiang-C5P-2661-6RRU-00;   # FlexEZRAN_RRU_UserLabel\r\n        ManufacturerOUI       00461A;   # 00461A\r\n        Manufacturer          CertusNet;   # CertusNet\r\n        SerialNumber          G1RP1MH000433;\r\n        HardwareVersion       "HW rev:V1.00 ,0.1.0.4";\r\n        SoftwareVersion       "RRU_RGOS 5GNR12.1(1)B2T1 Release(10170420)";\r\n        ProvisioningCode      CertusNet;   # CertusNet\r\n        Status                1;   # 1\r\n        Reboot                false;\r\n        MaxTxPower            24;   # 24\r\n        RFTxStatus            true;   # true\r\n        Distance              10km;   # 10km\r\n        UpgradeStage          5;   # 5\r\n        UpgradeStatus         1;   # 1\r\n        SwUpgradeFailureCause "software upgrade sucess";   # 1\r\n        ru-channel-list 0 {\r\n            ru-tx-gain 0.0;   # 0.0\r\n        }\r\n    }\r\n}\r\no-eu-topology 1 {\r\n    RouteIndex          1.1;\r\n    IpAddress           172.21.17.11;\r\n    ModelName           DEU2610A0006;\r\n    UserLabel           FlexEZRAN_EU_UserLabel;   # FlexEZRAN_EU_UserLabel\r\n    ManufacturerOUI     00461A;   # 00461A\r\n    Manufacturer        CertusNet;   # CertusNet\r\n    SerialNumber        FH2244ACB2E;\r\n    HardwareVersion     EUV3_1.4-33102318;\r\n    SoftwareVersion     V3-R1.4.19.11(1bc2d081-2023-1023-1449);\r\n    ProvisioningCode    00461A;   # 00461A\r\n    Status              1;   # 1\r\n    Reboot    false;\r\n    UpgradeStage        5;   # 5\r\n    UpgradeStatus       1;   # 1\r\n    UpgradeFailureCause "software upgrade sucess";\r\n    o-ru-topology 0 {\r\n        RouteIndex            1.1+1;\r\n        IpAddress             172.21.17.152;\r\n        ModelName             5GNR-rru2600V1_6G;\r\n        UserLabel             ShouXiang-C5P-2661-6RRU-00;   # FlexEZRAN_RRU_UserLabel\r\n        ManufacturerOUI       00461A;   # 00461A\r\n        Manufacturer          CertusNet;   # CertusNet\r\n        SerialNumber          G1RP1MH000433;\r\n        HardwareVersion       "HW rev:V1.00 ,0.1.0.4";\r\n        SoftwareVersion       "RRU_RGOS 5GNR12.1(1)B2T1 Release(10170420)";\r\n        ProvisioningCode      CertusNet;   # CertusNet\r\n        Status                1;   # 1\r\n        Reboot                false;\r\n        MaxTxPower            24;   # 24\r\n        RFTxStatus            true;   # true\r\n        Distance              10km;   # 10km\r\n        UpgradeStage          5;   # 5\r\n        UpgradeStatus         1;   # 1\r\n        SwUpgradeFailureCause "software upgrade sucess";   # 1\r\n        ru-channel-list 0 {\r\n            ru-tx-gain 0.0;   # 0.0\r\n        }\r\n    }\r\n}\r\n[ok]'
    # input = 'o-eu-topology 0 {\r\n    RouteIndex          1.1;\r\n    IpAddress           172.21.17.11;\r\n    ModelName           DEU2610A0006;\r\n    UserLabel           FlexEZRAN_EU_UserLabel;   # FlexEZRAN_EU_UserLabel\r\n    ManufacturerOUI     00461A;   # 00461A\r\n    Manufacturer        CertusNet;   # CertusNet\r\n    SerialNumber        FH2244ACB2E;\r\n    HardwareVersion     EUV3_1.4-33102318;\r\n    SoftwareVersion     V3-R1.4.19.11(1bc2d081-2023-1023-1449);\r\n    ProvisioningCode    00461A;   # 00461A\r\n    Status              1;   # 1\r\n    Reboot    false;\r\n    UpgradeStage        5;   # 5\r\n    UpgradeStatus       1;   # 1\r\n    UpgradeFailureCause "software upgrade sucess";\r\n    o-ru-topology 0 {\r\n        RouteIndex            1.1+1;\r\n        IpAddress             172.21.17.152;\r\n        ModelName             5GNR-rru2600V1_6G;\r\n        UserLabel             ShouXiang-C5P-2661-6RRU-00;   # FlexEZRAN_RRU_UserLabel\r\n        ManufacturerOUI       00461A;   # 00461A\r\n        Manufacturer          CertusNet;   # CertusNet\r\n        SerialNumber          G1RP1MH000433;\r\n        HardwareVersion       "HW rev:V1.00 ,0.1.0.4";\r\n        SoftwareVersion       "RRU_RGOS 5GNR12.1(1)B2T1 Release(10170420)";\r\n        ProvisioningCode      CertusNet;   # CertusNet\r\n        Status                1;   # 1\r\n        Reboot                false;\r\n        MaxTxPower            24;   # 24\r\n        RFTxStatus            true;   # true\r\n        Distance              10km;   # 10km\r\n        UpgradeStage          5;   # 5\r\n        UpgradeStatus         1;   # 1\r\n        SwUpgradeFailureCause "software upgrade sucess";   # 1\r\n        ru-channel-list 0 {\r\n            ru-tx-gain 0.0;   # 0.0\r\n        }\r\n    }\r\n}\r\n[ok]'
    # input = 'AlarmID            1026;\r\nPerceivedSeverity  Minor;   # Indeterminate\r\nEventType          "Processing Error Alarm";\r\nProbableCause      "The local RRU\\EU version of the base station is missing";\r\nProbableSubCause   "1.基站本地的RRU\\EU版本缺失";\r\nProbableSubCauseEn "1. The local RRU\\EU version of the base station is missing";\r\nSpecificProblem    "The required files are missing from the release package";\r\nReportWaitingTime  0;\r\nReportingMechanism Expedited;\r\nRecoveryType       NoAction;\r\nDetailLocation1    NA;\r\nDetailLocation2    NA;\r\nExtensionLocation1 NA;\r\nExtensionLocation2 NA;\r\n[ok]'

    # test_get_cur_slot_version()
    # test_get_cur_cellids_py()
    test_cut_redundancy_from_output_py()

