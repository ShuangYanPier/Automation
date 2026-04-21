# -*- coding: utf-8 -*-
"""
2023/11/ first version by @author: chuj@certusnet.com.cn
: deal bbu info.
:
"""

import os
import re


from robot.libraries.BuiltIn import logger
from robot.libraries.BuiltIn import BuiltIn


class bbu(object):
    def __init__(self):
        pass

    def get_case_config_xml_path_py(self, nr_xml_name, path, cur_version):
        """
        path: The cases file dir
        """
        # logger.info("the case path:%s, current version:%s" % (path, cur_version),  also_console=True)
        folder_name = re.search("flexEzRAN-(\w+\d+-Build\d+\w+)-DM", cur_version).group(1)
        path = os.path.dirname(path)
        # logger.info("the case path:%s, current version:%s" % (path, cur_version),  also_console=True)
        config_file = os.path.join(path, "config", folder_name, nr_xml_name)
        logger.info("The case config file:%s" % (config_file,), also_console=True)
        config_file = config_file if os.path.exists(config_file) else ''
        return config_file

    def check_processes_py(self, input_str, has_lte):
        """
        check the fellow process:
            "plant", "confd", "flexez_ran_d", "gnb_oam", "gnb_cu", "gnb_du", "om_trans", "gnb_cu_ngtran", "l1app"
        """
        check_lst = ["plant", "confd", "flexez_ran_d", "gnb_oam", "gnb_cu", "gnb_du", "om_trans", "gnb_cu_ngtran",
                     "l1app"]
        if has_lte in [1, "1"]:
            check_lst.extend(["lte_daemon", "lte_cssp", "lte_oam", "lte_rrc", "lte_rrm", "lte_son", "lte_ncp",
                              "lte_trps", "lte_trpu", "certuscwmp-lte"])
        result = True
        for item in check_lst:
            if item not in input_str:
                result = False
        return result

    def get_processes_pid_py(self, input_str=''):
        lines = input_str.splitlines()
        res_dict = {}
        re_regex = re.compile(r"root\s+(\d+)")
        for line in lines:
            if len(line) == 0 or not re_regex.search(line):
                continue
            elif "plant_daemon" in line:
                res_dict['plant_daemon'] = re_regex.search(line).group(1)
            elif "confd/lib/confd" in line:
                res_dict['confd'] = re_regex.search(line).group(1)
            elif line.endswith("om_trans"):
                res_dict['om_trans'] = re_regex.search(line).group(1)
            elif line.endswith("gnb_cu_ngtran"):
                res_dict['gnb_cu_ngtran'] = re_regex.search(line).group(1)
            elif line.endswith("flexez_ran_d"):
                res_dict['flexez_ran_d'] = re_regex.search(line).group(1)
            elif line.endswith("gnb_oam"):
                res_dict['gnb_oam'] = re_regex.search(line).group(1)
            elif line.endswith("certuscwmp"):
                res_dict['certuscwmp'] = re_regex.search(line).group(1)
            elif line.endswith("gnb_cu"):
                res_dict['gnb_cu'] = re_regex.search(line).group(1)
            elif "l1app" in line:
                res_dict['l1app'] = re_regex.search(line).group(1)
            elif line.endswith("log_daemon"):
                res_dict['log_daemon'] = re_regex.search(line).group(1)
            #  lte
            elif "lte_daemon" in line:
                res_dict['lte_daemon'] = re_regex.search(line).group(1)
            elif "enodeb" in line:
                res_dict['enodeb'] = re_regex.search(line).group(1)
            elif "lte_cssp" in line:
                res_dict['lte_cssp'] = re_regex.search(line).group(1)
            elif "lte_oam" in line:
                res_dict['lte_oam'] = re_regex.search(line).group(1)
            elif "lte_rrc" in line:
                res_dict['lte_rrc'] = re_regex.search(line).group(1)
            elif "lte_rrm" in line:
                res_dict['lte_rrm'] = re_regex.search(line).group(1)
            elif "lte_son" in line:
                res_dict['lte_son'] = re_regex.search(line).group(1)
            elif "lte_ncp" in line:
                res_dict['lte_ncp'] = re_regex.search(line).group(1)
            elif "lte_trps" in line:
                res_dict['lte_trps'] = re_regex.search(line).group(1)
            elif "lte_trpu" in line:
                res_dict['lte_trpu'] = re_regex.search(line).group(1)
            elif "lte_ser_omc" in line:
                res_dict['lte_ser_omc'] = re_regex.search(line).group(1)
            elif "certuscwmp-lte" in line:
                res_dict['certuscwmp-lte'] = re_regex.search(line).group(1)
        return res_dict

    def get_processes_pid_num_py(self, input_str):
        results = self.get_processes_pid_py(input_str)
        return len(results)


    def is_processes_id_diff_py(self, pre_str, cur_str, has_lte):
        """
        compare the diff of process pid.
        if there are half diff values return True else return False
        """
        pre_dict = self.get_processes_pid_py(pre_str)
        cur_dict = self.get_processes_pid_py(cur_str)
        equal_flag = []
        num = 10 if has_lte in [0, "0"] else 20
        if len(pre_dict) == 0 and len(cur_dict) >= num:
            return True
        for key, value in cur_dict.items():
            try:
                if pre_dict[key] != value:
                    equal_flag.append(True)
                else:
                    equal_flag.append(False)
            except KeyError:
                pass
        if len(equal_flag) > 6:
            if equal_flag.count(True) >= len(equal_flag)/2:
                return True
            elif equal_flag.count(False) >= len(equal_flag)/2:
                return False
        return False

    def get_package_name_from_path_py(self, path):
        return os.path.basename(path)

    def get_package_name_from_cmd_py(self):
        pkg = ''
        try:
            pkg = BuiltIn().get_variable_value("${PKG}")
        except Exception:
            pkg = ''
        pkg = '' if pkg is None else pkg
        if not re.search("flexEzRAN-R\d+-Build\d+\w+", pkg):
            pkg = ''
        return pkg

    def get_package_flag_from_cmd_py(self):
        pkg_flag = ''
        pkg_flag_lst = ["R4_Daily_CI", "R4_2T2R", "R5_Daily_CI", "R5_2T2R"]
        try:
            pkg_flag = BuiltIn().get_variable_value("${PKGFLAG}")
        except Exception:
            pkg_flag = ''
        pkg_flag = '' if pkg_flag is None else pkg_flag
        if pkg_flag not in pkg_flag_lst:
            pkg_flag = ''
        return pkg_flag

    def is_string_contain_py(self, input_str, key):
        if key in input_str:
            return True
        else:
            return False

    def compare_the_list_is_contain(self, list1, list2):
        """
        check the list1 contain list2 or not.
        contain: True
        not contain: False
        """
        if len(list1) == 0:
            return False
        for item in list2:
            if item not in list1:
                return False
        return True

    def is_config_xml_exist(self, input):
        """
        Check the CFG files are exist, such as: xxxxx.xml
        except:supAlarms_loader.xml, phy.xml, oam.xml,lte.xml,du.xml,cu.xml,aaa_init.xml
        input:aaa_init.xml  A.cdb  C.cdb  confd_candidate.db  cu.xml  du.xml  log  lte.xml  oam.xml  O.cdb  phy.xml  supAlarms_loader.xml
        """
        except_xml = ["supAlarms_loader.xml", "phy.xml", "oam.xml", "lte.xml", "du.xml", "cu.xml", "aaa_init.xml"]
        input_lst = input.replace("  ", " ").replace("  ", " ").split(" ")
        xml_flag = False
        for item in input_lst:
            if item.endswith(".xml") and item not in except_xml:
                xml_flag = True
        if xml_flag:
            return True
        else:
            return False

    def is_config_db_exist(self, input):
        """
        Check the CFG files are exist, such as: A.cdb, C.cdb, O.cbd, confd_candidate.db
        expect:A.cdb, C.cdb, O.cbd, confd_candidate.db
        input:aaa_init.xml  A.cdb  C.cdb  confd_candidate.db  cu.xml  du.xml  log  lte.xml  oam.xml  O.cdb  phy.xml  supAlarms_loader.xml
        """
        expect_db = ["A.cdb", "C.cdb", "O.cdb", "confd_candidate.db"]
        input_lst = input.replace("  ", " ").replace("  ", " ").split(" ")
        print(input_lst)
        db_flag = True
        for db in expect_db:
            if db not in input_lst:
                db_flag = False
        if db_flag:
            return True
        else:
            return False


def test_get_case_config_xml_path_py():
    path = r"D:\155\5g_bj\testsuite\Beijing\spark_module\template"
    cur_version = "flexEzRAN-R4-Build05A-DM-ERU-1103-SP14Pre7"
    nr_xml_name = "all-bj-6-48-nr1cell_lte1cell_baseband_combine.xml"
    cfg_file = obj.get_case_config_xml_path_py(nr_xml_name, path, cur_version)
    print(cfg_file)

def test_compare_processes_id_py():
    aa = "root      91085   9054  0 Nov14 pts/2    00:00:00 tail -f /home/MasterSlot/cwmp_trans/log/certuscwmp.log\r\nroot      91145   8860  0 Nov14 pts/1    00:00:00 tail -f /home/MasterSlot/log/bin/gnb_oam_default.log\r\nroot     101692      1  0 Nov13 pts/0    00:03:33 ./plant_daemon\r\nroot     101790      1  0 Nov13 ?        00:01:36 /usr/local/confd/lib/confd/erts/bin/confd -K false -B -MHe true -- -root /usr/local/confd/lib/confd -progname confd -- -home /root -- -smp disable -boot confd -delayed-detach -noshell -noinput -ignore_initial_validation -stacktrace_depth 24 -addloadpath /usr/local/confd/etc/confd /usr/local/confd/etc/confd/snmp -shutdown_time 30000 -conffile ../confd.conf -max_fds 1024 -detached-fd 7\r\nroot     102166      1 23 Nov13 pts/0    11:10:50 /home/MasterSlot/om_trans/om_trans\r\nroot     102167      1  0 Nov13 pts/0    00:00:00 tee -a /home/MasterSlot/om_trans/omtrans_20231113_1805.log\r\nroot     102444      1 25 Nov13 pts/0    12:11:13 /home/MasterSlot/cu/bin/gnb_cu_ngtran\r\nroot     102674      1  0 Nov13 pts/0    00:03:28 /home/MasterSlot/flexez_ran_d/flexez_ran_d\r\nroot     102707      1  0 Nov13 pts/0    00:03:35 /home/MasterSlot/oam/bin/gnb_oam\r\nroot     102983 102674  0 Nov13 pts/0    00:00:45 certuscwmp\r\nroot     102985      1 22 Nov13 pts/0    10:55:31 /home/MasterSlot/cu/bin/gnb_cu\r\nroot     103089      1  0 Nov13 pts/0    00:00:00 tee -a /home/MasterSlot/phy/l1console_20231113_1806.log\r\nroot     103159      1 99 Nov13 pts/0    22-01:28:08 ./l1app table 0 1 --cfgfile=phycfg_radio_sub6.xml\r\nroot     103227      1 12 Nov13 pts/0    06:12:01 /home/MasterSlot/du/bin/gnb_du -f ../config/ssi_mem\r\nroot     103278      1  0 Nov13 pts/0    00:02:44 /home/MasterSlot/log/bin/log_daemon\r\n[root@bj-10 ~]#"
    bb = "root      91085   9054  0 Nov14 pts/2    00:00:00 tail -f /home/MasterSlot/cwmp_trans/log/certuscwmp.log\r\nroot      91145   8860  0 Nov14 pts/1    00:00:00 tail -f /home/MasterSlot/log/bin/gnb_oam_default.log\r\nroot     101692      1  0 Nov13 pts/0    00:03:33 ./plant_daemon\r\nroot     101790      1  0 Nov13 ?        00:01:36 /usr/local/confd/lib/confd/erts/bin/confd -K false -B -MHe true -- -root /usr/local/confd/lib/confd -progname confd -- -home /root -- -smp disable -boot confd -delayed-detach -noshell -noinput -ignore_initial_validation -stacktrace_depth 24 -addloadpath /usr/local/confd/etc/confd /usr/local/confd/etc/confd/snmp -shutdown_time 30000 -conffile ../confd.conf -max_fds 1024 -detached-fd 7\r\nroot     102166      1 23 Nov13 pts/0    11:10:50 /home/MasterSlot/om_trans/om_trans\r\nroot     102167      1  0 Nov13 pts/0    00:00:00 tee -a /home/MasterSlot/om_trans/omtrans_20231113_1805.log\r\nroot     102444      1 25 Nov13 pts/0    12:11:13 /home/MasterSlot/cu/bin/gnb_cu_ngtran\r\nroot     102674      1  0 Nov13 pts/0    00:03:28 /home/MasterSlot/flexez_ran_d/flexez_ran_d\r\nroot     102707      1  0 Nov13 pts/0    00:03:35 /home/MasterSlot/oam/bin/gnb_oam\r\nroot     102983 102674  0 Nov13 pts/0    00:00:45 certuscwmp\r\nroot     102985      1 22 Nov13 pts/0    10:55:31 /home/MasterSlot/cu/bin/gnb_cu\r\nroot     103089      1  0 Nov13 pts/0    00:00:00 tee -a /home/MasterSlot/phy/l1console_20231113_1806.log\r\nroot     103159      1 99 Nov13 pts/0    22-01:28:08 ./l1app table 0 1 --cfgfile=phycfg_radio_sub6.xml\r\nroot     103227      1 12 Nov13 pts/0    06:12:01 /home/MasterSlot/du/bin/gnb_du -f ../config/ssi_mem\r\nroot     103278      1  0 Nov13 pts/0    00:02:44 /home/MasterSlot/log/bin/log_daemon\r\n[root@bj-10 ~]#"
    res = obj.is_processes_id_diff_py(aa, bb)
    print(res)

def test_compare_processes_id_py1():
    aa = "root      91085   9054  0 Nov14 pts/2    00:00:00 tail -f /home/MasterSlot/cwmp_trans/log/certuscwmp.log\r\nroot      91145   8860  0 Nov14 pts/1    00:00:00 tail -f /home/MasterSlot/log/bin/gnb_oam_default.log\r\nroot     101692      1  0 Nov13 pts/0    00:03:33 ./plant_daemon\r\nroot     101790      1  0 Nov13 ?        00:01:36 /usr/local/confd/lib/confd/erts/bin/confd -K false -B -MHe true -- -root /usr/local/confd/lib/confd -progname confd -- -home /root -- -smp disable -boot confd -delayed-detach -noshell -noinput -ignore_initial_validation -stacktrace_depth 24 -addloadpath /usr/local/confd/etc/confd /usr/local/confd/etc/confd/snmp -shutdown_time 30000 -conffile ../confd.conf -max_fds 1024 -detached-fd 7\r\nroot     102166      1 23 Nov13 pts/0    11:10:50 /home/MasterSlot/om_trans/om_trans\r\nroot     102167      1  0 Nov13 pts/0    00:00:00 tee -a /home/MasterSlot/om_trans/omtrans_20231113_1805.log\r\nroot     102444      1 25 Nov13 pts/0    12:11:13 /home/MasterSlot/cu/bin/gnb_cu_ngtran\r\nroot     102674      1  0 Nov13 pts/0    00:03:28 /home/MasterSlot/flexez_ran_d/flexez_ran_d\r\nroot     102707      1  0 Nov13 pts/0    00:03:35 /home/MasterSlot/oam/bin/gnb_oam\r\nroot     102983 102674  0 Nov13 pts/0    00:00:45 certuscwmp\r\nroot     102985      1 22 Nov13 pts/0    10:55:31 /home/MasterSlot/cu/bin/gnb_cu\r\nroot     103089      1  0 Nov13 pts/0    00:00:00 tee -a /home/MasterSlot/phy/l1console_20231113_1806.log\r\nroot     103159      1 99 Nov13 pts/0    22-01:28:08 ./l1app table 0 1 --cfgfile=phycfg_radio_sub6.xml\r\nroot     103227      1 12 Nov13 pts/0    06:12:01 /home/MasterSlot/du/bin/gnb_du -f ../config/ssi_mem\r\nroot     103278      1  0 Nov13 pts/0    00:02:44 /home/MasterSlot/log/bin/log_daemon\r\n[root@bj-10 ~]#"
    bb = "root      91085   9054  0 Nov14 pts/2    00:00:00 tail -f /home/MasterSlot/cwmp_trans/log/certuscwmp.log\r\nroot      91145   8860  0 Nov14 pts/1    00:00:00 tail -f /home/MasterSlot/log/bin/gnb_oam_default.log\r\nroot     101692      1  0 Nov13 pts/0    00:03:33 ./plant_daemon\r\nroot     101790      1  0 Nov13 ?        00:01:36 /usr/local/confd/lib/confd/erts/bin/confd -K false -B -MHe true -- -root /usr/local/confd/lib/confd -progname confd -- -home /root -- -smp disable -boot confd -delayed-detach -noshell -noinput -ignore_initial_validation -stacktrace_depth 24 -addloadpath /usr/local/confd/etc/confd /usr/local/confd/etc/confd/snmp -shutdown_time 30000 -conffile ../confd.conf -max_fds 1024 -detached-fd 7\r\nroot     102166      1 23 Nov13 pts/0    11:10:50 /home/MasterSlot/om_trans/om_trans\r\nroot     102167      1  0 Nov13 pts/0    00:00:00 tee -a /home/MasterSlot/om_trans/omtrans_20231113_1805.log\r\nroot     102444      1 25 Nov13 pts/0    12:11:13 /home/MasterSlot/cu/bin/gnb_cu_ngtran\r\nroot     102674      1  0 Nov13 pts/0    00:03:28 /home/MasterSlot/flexez_ran_d/flexez_ran_d\r\nroot     102707      1  0 Nov13 pts/0    00:03:35 /home/MasterSlot/oam/bin/gnb_oam\r\nroot     102983 102674  0 Nov13 pts/0    00:00:45 certuscwmp\r\nroot     102985      1 22 Nov13 pts/0    10:55:31 /home/MasterSlot/cu/bin/gnb_cu\r\nroot     103089      1  0 Nov13 pts/0    00:00:00 tee -a /home/MasterSlot/phy/l1console_20231113_1806.log\r\nroot     103159      1 99 Nov13 pts/0    22-01:28:08 ./l1app table 0 1 --cfgfile=phycfg_radio_sub6.xml\r\nroot     103227      1 12 Nov13 pts/0    06:12:01 /home/MasterSlot/du/bin/gnb_du -f ../config/ssi_mem\r\nroot     103278      1  0 Nov13 pts/0    00:02:44 /home/MasterSlot/log/bin/log_daemon\r\n[root@bj-10 ~]#"
    res = obj.is_processes_id_diff_py('', bb)
    print(res)

def test_is_config_xml_exist():
    input = "aaa_init.xml  A.cdb  C.cdb  confd_candidate.db  cu.xml  du.xml  log  lte.xml  oam.xml  O.cdb  phy.xml  supAlarms_loader.xml"
    result = obj.is_config_xml_exist(input)
    print("result", result)

def test_is_config_db_exist():
    input = "aaa_init.xml  A.cdb  C.cdb  confd_candidate.db  cu.xml  du.xml  log  lte.xml  oam.xml  O.cdb  phy.xml  supAlarms_loader.xml"
    result = obj.is_config_db_exist(input)
    print("result", result)

if __name__ == "__main__":
    obj = bbu()
    # test_get_case_config_xml_path_py()
    # test_compare_processes_id_py()
    # test_compare_processes_id_py1()
    # test_is_config_xml_exist()
    test_is_config_db_exist()