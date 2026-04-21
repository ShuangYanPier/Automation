# -*- coding: utf-8 -*-
"""
2023/09/ first version by @author: chuj@certusnet.com.cn
: cmcc parameters parser
:
"""
import time
import json


def generaget_cmcc_parameters2dict():
    start_time = time.time()
    result_dict = {}
    with open("cmcc_params.txt", 'r', encoding="utf-8") as f:
        lines = f.readlines()
        for line in lines:
            # if "Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PHY.BWP.BWPDL.{i}.PDSCH.PDSCHTimeDomainResourceAllocationList.{i}." in line:
            #     res = line.strip().split("\t")
            res = line.strip().split("\t")
            result_dict[res[0].strip()] = res[1:]

    with open("cmcc_params.py", 'w') as f:
        f.write("cmcc_parameters = \\\n")
        json.dump(result_dict, f, indent=4)
    end_time = time.time()
    print("result:", result_dict)
    print(end_time - start_time)


if __name__ == "__main__":
    generaget_cmcc_parameters2dict()
    from cmcc_params import cmcc_parameters
    print(cmcc_parameters['Device.Services.FAPService.{i}.CellConfig.{i}.NR.RAN.PHY.BWP.BWPDL.{i}.PDCCH.CommonSearchSpaceList.{i}.'])
