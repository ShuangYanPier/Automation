# -*- coding: utf-8 -*-
"""
2023/04/ first version by @author: chuj@certusnet_com_cn
: query the wireshark log
:
"""

Nc2tr = {"ipv4": "1", "ipv6": "2", "false": "0", "true": "1", "dhcp": "DHCP", "dhcp6": "DHCP6",
         "static": "Static", "E1": "E1", "F1": "F1", "NG": "Ng", "NG/XN": "Ng/Xn", "OAM": "OAM",
         "OTHER": "other", "XN": "Xn", "BothReport": "2", "Triggered": "1", "Triggering": "0",
         "BothReport": "2", "Triggered": "1", "Triggering": "0", "1024ms": "1024", "10s": "10",
         "1min": "1", "2048ms": "2048", "5120ms": "5120", "6min": "6", "BothSupport": "2",
         "Continuous": "0", "Periodic": "1", "1024ms": "1024", "10s": "10", "1min": "1", "2048ms": "2048",
         "5120ms": "5120", "6min": "6", "ASSERT": "ASSERT_LOG", "DEBUG": "DEBUG", "ERROR": "ERROR",
         "INFO": "INFO", "VERBOSE": "VERBOSE", "WARN": "WARN", "CELL_NOT_RESERVED_FOR_OP": "0",
         "CELL_RESERVED_FOR_OP": "1", "TMR_S1": "1", "TMR_S2": "2", "TMR_S3": "3", "TMR_S5": "5",
         "TMR_S7": "7", "TMR_S10": "10", "TMR_S15": "15", "TMR_S20": "20", "TMR_S40": "40",
         "TMR_S50": "50", "TMR_S60": "60", "TMR_S80": "80", "TMR_S100": "100", "TMR_S120": "120",
         "TMR_S150": "150", "TMR_S180": "180", "TMR_INFINITY": "7200", "CELL_BARRED": "1",
         "CELL_NOT_BARRED": "0",
         "DRX_TIMER_PRD_0MS": "ms0",
         "DRX_TIMER_PRD_100MS": "ms100",
         "DRX_TIMER_PRD_10MS": "ms10",
         "DRX_TIMER_PRD_1280MS": "ms1280",
         "DRX_TIMER_PRD_1920MS": "ms1920",
         "DRX_TIMER_PRD_1MS": "ms1",
         "DRX_TIMER_PRD_200MS": "ms200",
         "DRX_TIMER_PRD_20MS": "ms20",
         "DRX_TIMER_PRD_2560MS": "ms2560",
         "DRX_TIMER_PRD_2MS": "ms2",
         "DRX_TIMER_PRD_300MS": "ms300",
         "DRX_TIMER_PRD_30MS": "ms30",
         "DRX_TIMER_PRD_3MS": "ms3",
         "DRX_TIMER_PRD_40MS": "ms40",
         "DRX_TIMER_PRD_4MS": "ms4",
         "DRX_TIMER_PRD_500MS": "ms500",
         "DRX_TIMER_PRD_50MS": "ms50",
         "DRX_TIMER_PRD_5MS": "ms5",
         "DRX_TIMER_PRD_60MS": "ms60",
         "DRX_TIMER_PRD_6MS": "ms6",
         "DRX_TIMER_PRD_750MS": "ms750",
         "DRX_TIMER_PRD_80MS": "ms80",
         "DRX_TIMER_PRD_8MS": "ms8",
         "DRX_TIMER_PRD_SPARE1": "spare1",
         "DRX_TIMER_PRD_SPARE2": "spare2",
         "DRX_TIMER_PRD_SPARE3": "spare3",
         "DRX_TIMER_PRD_SPARE4": "spare4",
         "DRX_TIMER_PRD_SPARE5": "spare5",
         "DRX_TIMER_PRD_SPARE6": "spare6",
         "DRX_TIMER_PRD_SPARE7": "spare7",
         "DRX_TIMER_PRD_SPARE8": "spare8",
         "DRX_TIMER_PRD_SPARE9": "spare9",
         "DRX_LONG_CYCLE_MS10": "ms10",
         "DRX_LONG_CYCLE_MS1024": "ms1024",
         "DRX_LONG_CYCLE_MS10240": "ms10240",
         "DRX_LONG_CYCLE_MS128": "ms128",
         "DRX_LONG_CYCLE_MS1280": "ms1280",
         "DRX_LONG_CYCLE_MS160": "ms160",
         "DRX_LONG_CYCLE_MS20": "ms20",
         "DRX_LONG_CYCLE_MS2048": "ms2048",
         "DRX_LONG_CYCLE_MS256": "ms256",
         "DRX_LONG_CYCLE_MS2560": "ms2560",
         "DRX_LONG_CYCLE_MS32": "ms32",
         "DRX_LONG_CYCLE_MS320": "ms320",
         "DRX_LONG_CYCLE_MS40": "ms40",
         "DRX_LONG_CYCLE_MS512": "ms512",
         "DRX_LONG_CYCLE_MS5120": "ms5120",
         "DRX_LONG_CYCLE_MS60": "ms60",
         "DRX_LONG_CYCLE_MS64": "ms64",
         "DRX_LONG_CYCLE_MS640": "ms640",
         "DRX_LONG_CYCLE_MS70": "ms70",
         "DRX_LONG_CYCLE_MS80": "ms80",
         "DRX_LONG_CYCLE_SPARE1": "spare1",
         "DRX_LONG_CYCLE_SPARE10": "spare10",
         "DRX_LONG_CYCLE_SPARE11": "spare11",
         "DRX_LONG_CYCLE_SPARE12": "spare12",
         "DRX_LONG_CYCLE_SPARE2": "spare2",
         "DRX_LONG_CYCLE_SPARE3": "spare3",
         "DRX_LONG_CYCLE_SPARE4": "spare4",
         "DRX_LONG_CYCLE_SPARE5": "spare5",
         "DRX_LONG_CYCLE_SPARE6": "spare6",
         "DRX_LONG_CYCLE_SPARE7": "spare7",
         "DRX_LONG_CYCLE_SPARE8": "spare8",
         "DRX_LONG_CYCLE_SPARE9": "spare9",
         "DRX_ON_DURATION_TIMER_PRD_1000MS": "ms1000",
         "DRX_ON_DURATION_TIMER_PRD_100MS": "ms100",
         "DRX_ON_DURATION_TIMER_PRD_10MS": "ms10",
         "DRX_ON_DURATION_TIMER_PRD_10_32MS": "ms10_32",
         "DRX_ON_DURATION_TIMER_PRD_11_32MS": "ms11_32",
         "DRX_ON_DURATION_TIMER_PRD_1200MS": "ms1200",
         "DRX_ON_DURATION_TIMER_PRD_12_32MS": "ms12_32",
         "DRX_ON_DURATION_TIMER_PRD_13_32MS": "ms13_32",
         "DRX_ON_DURATION_TIMER_PRD_14_32MS": "ms14_32",
         "DRX_ON_DURATION_TIMER_PRD_15_32MS": "ms15_32",
         "DRX_ON_DURATION_TIMER_PRD_1600MS": "ms1600",
         "DRX_ON_DURATION_TIMER_PRD_16_32MS": "ms16_32",
         "DRX_ON_DURATION_TIMER_PRD_17_32MS": "ms17_32",
         "DRX_ON_DURATION_TIMER_PRD_18_32MS": "ms18_32",
         "DRX_ON_DURATION_TIMER_PRD_19_32MS": "ms19_32",
         "DRX_ON_DURATION_TIMER_PRD_1MS": "ms1",
         "DRX_ON_DURATION_TIMER_PRD_1_32MS": "ms1_32",
         "DRX_ON_DURATION_TIMER_PRD_200MS": "ms200",
         "DRX_ON_DURATION_TIMER_PRD_20MS": "ms20",
         "DRX_ON_DURATION_TIMER_PRD_20_32MS": "ms20_32",
         "DRX_ON_DURATION_TIMER_PRD_21_32MS": "ms21_32",
         "DRX_ON_DURATION_TIMER_PRD_22_32MS": "ms22_32",
         "DRX_ON_DURATION_TIMER_PRD_23_32MS": "ms23_32",
         "DRX_ON_DURATION_TIMER_PRD_24_32MS": "ms24_32",
         "DRX_ON_DURATION_TIMER_PRD_25_32MS": "ms25_32",
         "DRX_ON_DURATION_TIMER_PRD_26_32MS": "ms26_32",
         "DRX_ON_DURATION_TIMER_PRD_27_32MS": "ms27_32",
         "DRX_ON_DURATION_TIMER_PRD_28_32MS": "ms28_32",
         "DRX_ON_DURATION_TIMER_PRD_29_32MS": "ms29_32",
         "DRX_ON_DURATION_TIMER_PRD_2MS": "ms2",
         "DRX_ON_DURATION_TIMER_PRD_2_32MS": "ms2_32",
         "DRX_ON_DURATION_TIMER_PRD_300MS": "ms300",
         "DRX_ON_DURATION_TIMER_PRD_30MS": "ms30",
         "DRX_ON_DURATION_TIMER_PRD_30_32MS": "ms30_32",
         "DRX_ON_DURATION_TIMER_PRD_31_32MS": "ms31_32",
         "DRX_ON_DURATION_TIMER_PRD_3MS": "ms3",
         "DRX_ON_DURATION_TIMER_PRD_3_32MS": "ms3_32",
         "DRX_ON_DURATION_TIMER_PRD_400MS": "ms400",
         "DRX_ON_DURATION_TIMER_PRD_40MS": "ms40",
         "DRX_ON_DURATION_TIMER_PRD_4MS": "ms4",
         "DRX_ON_DURATION_TIMER_PRD_4_32MS": "ms4_32",
         "DRX_ON_DURATION_TIMER_PRD_500MS": "ms500",
         "DRX_ON_DURATION_TIMER_PRD_50MS": "ms50",
         "DRX_ON_DURATION_TIMER_PRD_5MS": "ms5",
         "DRX_ON_DURATION_TIMER_PRD_5_32MS": "ms5_32",
         "DRX_ON_DURATION_TIMER_PRD_600MS": "ms600",
         "DRX_ON_DURATION_TIMER_PRD_60MS": "ms60",
         "DRX_ON_DURATION_TIMER_PRD_6MS": "ms6",
         "DRX_ON_DURATION_TIMER_PRD_6_32MS": "ms6_32",
         "DRX_ON_DURATION_TIMER_PRD_7_32MS": "ms7_32",
         "DRX_ON_DURATION_TIMER_PRD_800MS": "ms800",
         "DRX_ON_DURATION_TIMER_PRD_80MS": "ms80",
         "DRX_ON_DURATION_TIMER_PRD_8MS": "ms8",
         "DRX_ON_DURATION_TIMER_PRD_8_32MS": "ms8_32",
         "DRX_ON_DURATION_TIMER_PRD_9_32MS": "ms9_32",
         "DRX_ON_DURATION_TIMER_PRD_SPAER1": "spare1",
         "DRX_ON_DURATION_TIMER_PRD_SPAER2": "spare2",
         "DRX_ON_DURATION_TIMER_PRD_SPAER3": "spare3",
         "DRX_ON_DURATION_TIMER_PRD_SPAER4": "spare4",
         "DRX_ON_DURATION_TIMER_PRD_SPAER5": "spare5",
         "DRX_ON_DURATION_TIMER_PRD_SPAER6": "spare6",
         "DRX_ON_DURATION_TIMER_PRD_SPAER7": "spare7",
         "DRX_ON_DURATION_TIMER_PRD_SPAER8": "spare8",
         "DEEP_SLEEP_JUDEGE_DURATION_10MIN": "10",
         "DEEP_SLEEP_JUDEGE_DURATION_15MIN": "15",
         "DEEP_SLEEP_JUDEGE_DURATION_1MIN": "1",
         "DEEP_SLEEP_JUDEGE_DURATION_3MIN": "3",
         "DEEP_SLEEP_JUDEGE_DURATION_5MIN": "5",
         "RPRT_AMT_INFINITY": "0",
         "RPRT_AMT_R1": "1",
         "RPRT_AMT_R16": "16",
         "RPRT_AMT_R2": "2",
         "RPRT_AMT_R32": "32",
         "RPRT_AMT_R4": "4",
         "RPRT_AMT_R64": "64",
         "RPRT_AMT_R8": "8",
         "RPRT_INTV_MIN1": "60000",
         "RPRT_INTV_MIN12": "720000",
         "RPRT_INTV_MIN30": "1800000",
         "RPRT_INTV_MIN6": "360000",
         "RPRT_INTV_MS1024": "1024",
         "RPRT_INTV_MS10240": "10240",
         "RPRT_INTV_MS120": "120",
         "RPRT_INTV_MS2048": "2048",
         "RPRT_INTV_MS20480": "20480",
         "RPRT_INTV_MS240": "240",
         "RPRT_INTV_MS40960": "40960",
         "RPRT_INTV_MS480": "480",
         "RPRT_INTV_MS5120": "5120",
         "RPRT_INTV_MS640": "640",
         "TIME_T_TRG_MS0": "0",
         "TIME_T_TRG_MS100": "100",
         "TIME_T_TRG_MS1024": "1024",
         "TIME_T_TRG_MS128": "128",
         "TIME_T_TRG_MS1280": "1280",
         "TIME_T_TRG_MS160": "160",
         "TIME_T_TRG_MS256": "256",
         "TIME_T_TRG_MS2560": "2560",
         "TIME_T_TRG_MS320": "320",
         "TIME_T_TRG_MS40": "40",
         "TIME_T_TRG_MS480": "480",
         "TIME_T_TRG_MS512": "512",
         "TIME_T_TRG_MS5120": "5120",
         "TIME_T_TRG_MS64": "64",
         "TIME_T_TRG_MS640": "640",
         "TIME_T_TRG_MS80": "80",
         "RPRT_AMT_INFINITY": "0",
         "RPRT_AMT_R1": "1",
         "RPRT_AMT_R16": "16",
         "RPRT_AMT_R2": "2",
         "RPRT_AMT_R32": "32",
         "RPRT_AMT_R4": "4",
         "RPRT_AMT_R64": "64",
         "RPRT_AMT_R8": "8",
         "RS_CSI_RS": "csi-rs",
         "RS_SSB": "ssb",
         "CELL_INTRA_FREQ_RES_ALLOWED": "0",
         "CELL_INTRA_FREQ_RES_NOT_ALLOWED": "1",
         "HYSTERESIS_VALUE_DB0": "0",
         "HYSTERESIS_VALUE_DB1": "1",
         "HYSTERESIS_VALUE_DB10": "8",
         "HYSTERESIS_VALUE_DB12": "9",
         "HYSTERESIS_VALUE_DB14": "10",
         "HYSTERESIS_VALUE_DB16": "11",
         "HYSTERESIS_VALUE_DB18": "12",
         "HYSTERESIS_VALUE_DB2": "2",
         "HYSTERESIS_VALUE_DB20": "13",
         "HYSTERESIS_VALUE_DB22": "14",
         "HYSTERESIS_VALUE_DB24": "15",
         "HYSTERESIS_VALUE_DB3": "3",
         "HYSTERESIS_VALUE_DB4": "4",
         "HYSTERESIS_VALUE_DB5": "5",
         "HYSTERESIS_VALUE_DB6": "6",
         "HYSTERESIS_VALUE_DB8": "7",
         "TIME_DURATION_S120": "2",
         "TIME_DURATION_S180": "3",
         "TIME_DURATION_S240": "4",
         "TIME_DURATION_S30": "0",
         "TIME_DURATION_S60": "1",
         "TIME_DURATION_SPARE1": "7",
         "TIME_DURATION_SPARE2": "6",
         "TIME_DURATION_SPARE3": "5",
         "EUTRA_MEAS_BAND_WIDTH100": "mbw100",
         "EUTRA_MEAS_BAND_WIDTH15": "mbw15",
         "EUTRA_MEAS_BAND_WIDTH25": "mbw25",
         "EUTRA_MEAS_BAND_WIDTH50": "mbw50",
         "EUTRA_MEAS_BAND_WIDTH6": "mbw6",
         "EUTRA_MEAS_BAND_WIDTH75": "mbw75",
         "RANGE_N12": "2",
         "RANGE_N128": "10",
         "RANGE_N16": "3",
         "RANGE_N168": "11",
         "RANGE_N24": "4",
         "RANGE_N252": "12",
         "RANGE_N32": "5",
         "RANGE_N4": "0",
         "RANGE_N48": "6",
         "RANGE_N504": "13",
         "RANGE_N64": "7",
         "RANGE_N8": "1",
         "RANGE_N84": "8",
         "RANGE_N96": "9",
         "RANGE_SPARE1": "15",
         "RANGE_SPARE2": "14",
         "HOME_ENB_ID": "1",
         "MACRO_ENB_ID": "0",
         "SPACING_120K": "3",
         "SPACING_15K": "0",
         "SPACING_240K": "4",
         "SPACING_30K": "1",
         "SPACING_60K": "2"

         }



Nc2tr_ReportQuantity = {"001": "sinr", "010": "rsrq", "100": "rsrp"}
Nc2tr_MaxNrofRSIndexToReport = {"33": "0x0000FFFF"}
Nc2tr_RptQuantityRsIndex = {"1": "sinr", "2": "rsrq", "4": "rsrp", "8": "NULL"}
Nc2tr_NrofSSBlocksToAverage = {"17": "0x00000FFF"}
Nc2tr_ffff = {"128": "0x00000FFF"}
Nc2tr_Mobility_IdleMode_IntraFreq_CellReselectionSubPriority = {
    "ODOT2": "0",
    "ODOT4": "1",
    "ODOT6": "2",
    "ODOT8": "3",
    "OPTION_PARA_NOT_SEND": "0x0FFFFFFF"
}
Nc2tr_Mobility_IdleMode_IntraFreq_Pmax = {"34": "0x0FFFFFFF"}
Nc2tr_Mobility_IdleMode_IntraFreq_QQualMinSIB1 = {
                "-11": "0x0FFFFFFF",
                "-35": "-26",
                "-36": "-27",
                "-37": "-28",
                "-38": "-29",
                "-39": "-30",
                "-40": "-31",
                "-41": "-32",
                "-42": "-33",
                "-43": "-34"}
Nc2tr_Mobility_IdleMode_IntraFreq_QQualMinSIB2 = {
                "-11": "0x0FFFFFFF",
                "-35": "-26",
                "-36": "-27",
                "-37": "-28",
                "-38": "-29",
                "-39": "-30",
                "-40": "-31",
                "-41": "-32",
                "-42": "-33",
                "-43": "-34"}
Nc2tr_Mobility_IdleMode_IntraFreq_QQualMinSIB = {"-11": "0x0FFFFFFF",
                                                 "-12": "-3",
                                                 "-13": "-4",
                                                 "-14": "-5",
                                                 "-15": "-6",
                                                 "-16": "-7",
                                                 "-17": "-8",
                                                 "-18": "-9",
                                                 "-19": "-10",
                                                 "-20": "-11",
                                                 "-21": "-12",
                                                 "-22": "-13",
                                                 "-23": "-14",
                                                 "-24": "-15",
                                                 "-25": "-16",
                                                 "-26": "-17",
                                                 "-27": "-18",
                                                 "-28": "-19",
                                                 "-29": "-20",
                                                 "-30": "-21",
                                                 "-31": "-22",
                                                 "-32": "-23",
                                                 "-33": "-24",
                                                 "-34": "-25",
                                                 "-35": "-26",
                                                 "-36": "-27",
                                                 "-37": "-28",
                                                 "-38": "-29",
                                                 "-39": "-30",
                                                 "-40": "-31",
                                                 "-41": "-32",
                                                 "-42": "-33",
                                                 "-43": "-34",
                                                 }
Nc2tr_Mobility_IdleMode_IntraFreq_SIntraSearchQ = {"32": "0x0FFFFFFF"}
Nc2tr_Mobility_IdleMode_IntraFreq_SNonIntraSearchP = {"32": "0x0FFFFFFF"}
Nc2tr_Mobility_IdleMode_IntraFreq_SNonIntraSearchQ = {"32": "0x0FFFFFFF"}
Nc2tr_Mobility_IdleMode_IntraFreq_ThreshServingLowP = {"32": "0x0FFFFFFF"}
Nc2tr_LTECell_CIO = {"EUTRA_Q_OFFSET_DB0": "0",
                     "EUTRA_Q_OFFSET_DB1": "1",
                     "EUTRA_Q_OFFSET_DB10": "10",
                     "EUTRA_Q_OFFSET_DB12": "12",
                     "EUTRA_Q_OFFSET_DB14": "14",
                     "EUTRA_Q_OFFSET_DB16": "16",
                     "EUTRA_Q_OFFSET_DB18": "18",
                     "EUTRA_Q_OFFSET_DB2": "2",
                     "EUTRA_Q_OFFSET_DB20": "20",
                     "EUTRA_Q_OFFSET_DB22": "22",
                     "EUTRA_Q_OFFSET_DB24": "24",
                     "EUTRA_Q_OFFSET_DB3": "3",
                     "EUTRA_Q_OFFSET_DB4": "4",
                     "EUTRA_Q_OFFSET_DB5": "5",
                     "EUTRA_Q_OFFSET_DB6": "6",
                     "EUTRA_Q_OFFSET_DB8": "8",
                     "EUTRA_Q_OFFSET_DB_1": "-1",
                     "EUTRA_Q_OFFSET_DB_10": "-10",
                     "EUTRA_Q_OFFSET_DB_12": "-12",
                     "EUTRA_Q_OFFSET_DB_14": "-14",
                     "EUTRA_Q_OFFSET_DB_16": "-16",
                     "EUTRA_Q_OFFSET_DB_18": "-18",
                     "EUTRA_Q_OFFSET_DB_2": "-2",
                     "EUTRA_Q_OFFSET_DB_20": "-20",
                     "EUTRA_Q_OFFSET_DB_22": "-22",
                     "EUTRA_Q_OFFSET_DB_24": "-24",
                     "EUTRA_Q_OFFSET_DB_3": "-3",
                     "EUTRA_Q_OFFSET_DB_4": "-4",
                     "EUTRA_Q_OFFSET_DB_5": "-5",
                     "EUTRA_Q_OFFSET_DB_6": "-6",
                     "EUTRA_Q_OFFSET_DB_8": "-8"
                     }
Nc2tr_QQualMinOffsetCell = {"9": "15"}
Nc2tr_QRxLevMinOffsetCell = {"9": "15"}
Nc2tr_NRCell_CIO = {"QOFFSET_DB0": "0",
                    "QOFFSET_DB1": "1",
                    "QOFFSET_DB10": "10",
                    "QOFFSET_DB12": "12",
                    "QOFFSET_DB14": "14",
                    "QOFFSET_DB16": "16",
                    "QOFFSET_DB18": "18",
                    "QOFFSET_DB2": "2",
                    "QOFFSET_DB20": "20",
                    "QOFFSET_DB22": "22",
                    "QOFFSET_DB24": "24",
                    "QOFFSET_DB3": "3",
                    "QOFFSET_DB4": "4",
                    "QOFFSET_DB5": "5",
                    "QOFFSET_DB6": "6",
                    "QOFFSET_DB8": "8",
                    "QOFFSET_DB_1": "-1",
                    "QOFFSET_DB_10": "-10",
                    "QOFFSET_DB_12": "-12",
                    "QOFFSET_DB_14": "-14",
                    "QOFFSET_DB_16": "-16",
                    "QOFFSET_DB_18": "-18",
                    "QOFFSET_DB_2": "-2",
                    "QOFFSET_DB_20": "-20",
                    "QOFFSET_DB_22": "-22",
                    "QOFFSET_DB_24": "-24",
                    "QOFFSET_DB_3": "-3",
                    "QOFFSET_DB_4": "-4",
                    "QOFFSET_DB_5": "-5",
                    "QOFFSET_DB_6": "-6",
                    "QOFFSET_DB_8": "-8"
                    }
NR_RAN_NeighborList_LTECell_i_Qoffset = {
    "EUTRA_Q_OFFSET_DB0": "0",
    "EUTRA_Q_OFFSET_DB1": "1",
    "EUTRA_Q_OFFSET_DB10": "10",
    "EUTRA_Q_OFFSET_DB12": "12",
    "EUTRA_Q_OFFSET_DB14": "14",
    "EUTRA_Q_OFFSET_DB16": "16",
    "EUTRA_Q_OFFSET_DB18": "18",
    "EUTRA_Q_OFFSET_DB2": "2",
    "EUTRA_Q_OFFSET_DB20": "20",
    "EUTRA_Q_OFFSET_DB22": "22",
    "EUTRA_Q_OFFSET_DB24": "24",
    "EUTRA_Q_OFFSET_DB3": "3",
    "EUTRA_Q_OFFSET_DB4": "4",
    "EUTRA_Q_OFFSET_DB5": "5",
    "EUTRA_Q_OFFSET_DB6": "6",
    "EUTRA_Q_OFFSET_DB8": "8",
    "EUTRA_Q_OFFSET_DB_1": "-1",
    "EUTRA_Q_OFFSET_DB_10": "-10",
    "EUTRA_Q_OFFSET_DB_12": "-12",
    "EUTRA_Q_OFFSET_DB_14": "-14",
    "EUTRA_Q_OFFSET_DB_16": "-16",
    "EUTRA_Q_OFFSET_DB_18": "-18",
    "EUTRA_Q_OFFSET_DB_2": "-2",
    "EUTRA_Q_OFFSET_DB_20": "-20",
    "EUTRA_Q_OFFSET_DB_22": "-22",
    "EUTRA_Q_OFFSET_DB_24": "-24",
    "EUTRA_Q_OFFSET_DB_3": "-3",
    "EUTRA_Q_OFFSET_DB_4": "-4",
    "EUTRA_Q_OFFSET_DB_5": "-5",
    "EUTRA_Q_OFFSET_DB_6": "-6",
    "EUTRA_Q_OFFSET_DB_8": "-8"
}

NR_RAN_NeighborList_NRCell_i_Qoffset = {
    "QOFFSET_DB0": "0",
    "QOFFSET_DB1": "1",
    "QOFFSET_DB10": "10",
    "QOFFSET_DB12": "12",
    "QOFFSET_DB14": "14",
    "QOFFSET_DB16": "16",
    "QOFFSET_DB18": "18",
    "QOFFSET_DB2": "2",
    "QOFFSET_DB20": "20",
    "QOFFSET_DB22": "22",
    "QOFFSET_DB24": "24",
    "QOFFSET_DB3": "3",
    "QOFFSET_DB4": "4",
    "QOFFSET_DB5": "5",
    "QOFFSET_DB6": "6",
    "QOFFSET_DB8": "8",
    "QOFFSET_DB_1": "-1",
    "QOFFSET_DB_10": "-10",
    "QOFFSET_DB_12": "-12",
    "QOFFSET_DB_14": "-14",
    "QOFFSET_DB_16": "-16",
    "QOFFSET_DB_18": "-18",
    "QOFFSET_DB_2": "-2",
    "QOFFSET_DB_20": "-20",
    "QOFFSET_DB_22": "-22",
    "QOFFSET_DB_24": "-24",
    "QOFFSET_DB_3": "-3",
    "QOFFSET_DB_4": "-4",
    "QOFFSET_DB_5": "-5",
    "QOFFSET_DB_6": "-6",
    "QOFFSET_DB_8": "-8"
    }
RAN_NeighborList_NRCell_i_ssbSubcarrierSpacing = {
    "SPACING_120K": "3",
    "SPACING_15K": "0",
    "SPACING_240K": "4",
    "SPACING_30K": "1",
    "SPACING_60K": "2"
}
NR_RAN_OpState = {
    "CELL_CFG": "0",
    "CELL_INACTIVATED": "0",
    "CELL_OUT_OF_SERVICE": "0",
    "CELL_IN_SERVICE": "1"
}
Nc2tr_PCCHConfig_DefaultPagingCycle = {
    "DEFAULT_PAGING_CYCLE_RF128": "rf128",
    "DEFAULT_PAGING_CYCLE_RF256": "rf256",
    "DEFAULT_PAGING_CYCLE_RF32": "rf32",
    "DEFAULT_PAGING_CYCLE_RF64": "rf64"
}
NR_RAN_PCCHConfig_DefaultPagingCycle = {
    "DEFAULT_PAGING_CYCLE_RF128": "rf128",
    "DEFAULT_PAGING_CYCLE_RF256": "rf256",
    "DEFAULT_PAGING_CYCLE_RF32": "rf32",
    "DEFAULT_PAGING_CYCLE_RF64": "rf64"
}
NR_RAN_PCCHConfig_N = {
    "PAGING_DURATION_ONE_T": "1",
    "PAGING_DURATION_HALF_T": "2",
    "PAGING_DURATION_QUARTER_T": "4",
    "PAGING_DURATION_ONE_EIGHTH_T": "8",
    "PAGING_DURATION_ONE_SIXTEENTH_T": "16"
}
NR_RAN_PCCHConfig_Ns = {
    "NS_ONE": "one",
    "NS_TWO": "two",
    "NS_FOUR": "four"
}
NR_RAN_PDCP_i_DiscardTimer = {
    "DISC_TMR_MS10": "10",
    "DISC_TMR_MS20": "20",
    "DISC_TMR_MS30": "30",
    "DISC_TMR_MS40": "40",
    "DISC_TMR_MS50": "50",
    "DISC_TMR_MS60": "60",
    "DISC_TMR_MS75": "75",
    "DISC_TMR_MS100": "100",
    "DISC_TMR_MS150": "150",
    "DISC_TMR_MS200": "200",
    "DISC_TMR_MS250": "250",
    "DISC_TMR_MS300": "300",
    "DISC_TMR_MS500": "500",
    "DISC_TMR_MS750": "750",
    "DISC_TMR_MS1500": "1500",
    "DISC_TMR_INFINITY": "0x0000FFFF"
}
Nc2tr_PDCP_PdcpSnSize = {
    "PDCP_SN_SIZE_12BITS": "12",
    "PDCP_SN_SIZE_18BITS": "18"
}
Nc2tr_PHY_Antenna_NumOfRxAntenna = {
    "ANT_PORTS_4": "4",
    "ANT_PORTS_3": "3",
    "ANT_PORTS_2": "2",
    "ANT_PORTS_1": "1"
}
Nc2tr_PHY_BWP_BWPDL_i_Bandwidth = {
    "11": "5",
    "24": "10",
    "38": "15",
    "51": "20",
    "65": "25",
    "78": "30",
    "106": "40",
    "133": "50",
    "162": "60",
    "189": "70",
    "217": "80",
    "245": "90",
    "273": "100"
}
Nc2tr_PHY_BWP_BWPDL_i_CyclicPrefix = {
    "NORMAL_CP": "normal",
    "EXTENDED_CP": "extended"
}
Nc2tr_PHY_BWP_BWPDL_i_DlBWPId = {
    "5": "0x00000FFF",
    "4": "4",
    "3": "3",
    "2": "2",
    "1": "1",
    "0": "0"
}
Nc2tr_PHY_BWP_BWPDL_i_SubcarrierSpacing = {
    "SCS_15KHZ": "0",
    "SCS_30KHZ": "1",
    "SCS_60KHZ": "2",
    "SCS_120KHZ": "3",
    "SCS_240KHZ": "4"
}
Nc2tr_PDCCH_CommonControlResourceSet_PdcchDMRSScramblingID = {
    "65536": "0x0FFFFFFF"
}
Nc2tr_PDCCH_CommonControlResourceSet_PrecoderGranularity = {
    "ALLCONTIGUOUSRBS": "1",
    "SAMEASREGBUNDLE": "0"
}
Nc2tr_PDCCH_CommonControlResourceSet_CceRegMappingType_InterleaverSize = {
    "N2": "0",
    "N3": "1",
    "N6": "2"
}
Nc2tr_PDCCH_CommonControlResourceSet_CceRegMappingType_RegBundleSize = {
    "N2": "0",
    "N3": "1",
    "N6": "2"
}
Nc2tr_PDCCH_CommonControlResourceSet_CceRegMappingType_RegType = {
    "INTRLVD": "0",
    "NONINTRLVD": "1"
}
Nc2tr_PDCCH_CommonControlResourceSet_CceRegMappingType_ShiftIndex = {
    "275": "0x00000FFF"
}
Nc2tr_BWPDL_i_PDSCH_DlDmrsMaxLength = {
    "DMRS_MAX_LEN1": "1",
    "DMRS_MAX_LEN2": "2"
}
Nc2tr_PDSCH_PDSCHTimeDomainResourceAllocationList_i_K0 = {
    "33": "0x00000FFF"
}
Nc2tr_PHY_BWP_BWPUL_i_Bandwidth = {
    "11": "5",
    "24": "10",
    "38": "15",
    "51": "20",
    "65": "25",
    "78": "30",
    "106": "40",
    "133": "50",
    "162": "60",
    "189": "70",
    "217": "80",
    "245": "90",
    "273": "100"
}
Nc2tr_PHY_BWP_BWPUL_i_SrsAlpha = {
    "alpha0": "1",
    "alpha04": "2",
    "alpha05": "3",
    "alpha06": "4",
    "alpha07": "5",
    "alpha08": "6",
    "alpha09": "7",
    "alpha1": "8"
}
Nc2tr_PHY_BWP_BWPUL_i_PUCCHConfigCommon_HoppingId = {
    "1024": "0x00000FFF"
}
PUCCHConfigCommon_PucchGroupHopping = {
    "PUCCH_GROUP_HOPPING_NEITHER": "0",
    "PUCCH_GROUP_HOPPING_ENABLE": "1",
    "PUCCH_GROUP_HOPPING_DISABLE": "2"
}
RAN_PHY_BWP_BWPUL_i_PUSCH_UlDmrsMaxLength = {
    "DMRS_MAX_LEN1": "1",
    "DMRS_MAX_LEN2": "2"
}
PUSCHConfigCommon_GroupHoppingEnabledTransformPrecoding = {
    "disabled": "0",
    "enabled": "1"
}
NR_RAN_PHY_BWP_BWPUL_i_PUSCHPowerControl_DeltaMCS = {
    "enabled": "1",
    "disabled": "2"
}
NR_RAN_PHY_BWP_BWPUL_i_RACHConfigCommon_CBPreamblesPerSSB = {
    "4": "0",
    "8": "1",
    "12": "2",
    "16": "3",
    "20": "4",
    "24": "5",
    "28": "6",
    "32": "7",
    "36": "8",
    "40": "9",
    "44": "10",
    "48": "11",
    "52": "12",
    "56": "13",
    "60": "14",
    "64": "15"
}
NR_RAN_PHY_BWP_BWPUL_i_RACHConfigCommon_Msg1SubcarrierSpacing = {
    "SCS_INVALID": "15",
    "SCS_15KHZ": "0",
    "SCS_30KHZ": "1",
    "SCS_60KHZ": "2",
    "SCS_120KHZ": "3",
    "SCS_240KHZ": "4"
}
NR_RAN_PHY_BWP_BWPUL_i_RACHConfigCommon_RaContentionResolutionTimer = {
    "CONT_RES_TIMER_SF8": "0",
    "CONT_RES_TIMER_SF16": "1",
    "CONT_RES_TIMER_SF24": "2",
    "CONT_RES_TIMER_SF32": "3",
    "CONT_RES_TIMER_SF40": "4",
    "CONT_RES_TIMER_SF48": "5",
    "CONT_RES_TIMER_SF56": "6",
    "CONT_RES_TIMER_SF64": "7"
}
NR_RAN_PHY_BWP_BWPUL_i_RACHConfigCommon_RaMsg3SizeGroupA = {
    "MSG3_SIZE_GROUPA_B56": "0",
    "MSG3_SIZE_GROUPA_B144": "1",
    "MSG3_SIZE_GROUPA_B208": "2",
    "MSG3_SIZE_GROUPA_B256": "3",
    "MSG3_SIZE_GROUPA_B282": "4",
    "MSG3_SIZE_GROUPA_B480": "5",
    "MSG3_SIZE_GROUPA_B640": "6",
    "MSG3_SIZE_GROUPA_B800": "7",
    "MSG3_SIZE_GROUPA_B1000": "8",
    "MSG3_SIZE_GROUPA_B72": "9"
}
NR_RAN_PHY_BWP_BWPUL_i_RACHConfigCommon_RestrictedSetConfig = {
    "RACH_UNREST": "0",
    "RACH_REST_TYPE_A": "1",
    "RACH_REST_TYPE_B": "2"
}
NR_RAN_PHY_BWP_BWPUL_i_RACHConfigCommon_SSBPerRACHOccasionChoice = {
    "SSB_INVALID": "15",
    "SSB_ONE_EIGHT": "0",
    "SSB_ONE_FOURTH": "1",
    "SSB_ONE_HALF": "2",
    "SSB_ONE": "3",
    "SSB_TWO": "4",
    "SSB_FOUR": "5",
    "SSB_EIGHT": "6",
    "SSB_SIXTEEN": "7"
}
NR_RAN_PHY_BWP_BWPUL_i_RACHConfigGeneric_Msg1FDM = {
    "MSG1_FDM_ONE": "0",
    "MSG1_FDM_TWO": "1",
    "MSG1_FDM_FOUR": "2",
    "MSG1_FDM_EIGHT": "3"
}
NR_RAN_PHY_BWP_BWPUL_i_RACHConfigGeneric_PowerRampingStep = {
    "RAMPING_STEP_DB0": "0",
    "RAMPING_STEP_DB2": "1",
    "RAMPING_STEP_DB4": "2",
    "RAMPING_STEP_DB6": "3"
}
NR_RAN_PHY_BWP_BWPUL_i_RACHConfigGeneric_PreambleTransMax = {
    "PREAMBLE_TRANS_MAX_N3": "0",
    "PREAMBLE_TRANS_MAX_N4": "1",
    "PREAMBLE_TRANS_MAX_N5": "2",
    "PREAMBLE_TRANS_MAX_N6": "3",
    "PREAMBLE_TRANS_MAX_N7": "4",
    "PREAMBLE_TRANS_MAX_N8": "5",
    "PREAMBLE_TRANS_MAX_N10": "6",
    "PREAMBLE_TRANS_MAX_N20": "7",
    "PREAMBLE_TRANS_MAX_N50": "8",
    "PREAMBLE_TRANS_MAX_N100": "9",
    "PREAMBLE_TRANS_MAX_N200": "10"
}
NR_RAN_PHY_BWP_BWPUL_i_RACHConfigGeneric_RaResponseWindow = {
    "RA_RSP_WIN_SL1": "0",
    "RA_RSP_WIN_SL2": "1",
    "RA_RSP_WIN_SL4": "2",
    "RA_RSP_WIN_SL8": "3",
    "RA_RSP_WIN_SL10": "4",
    "RA_RSP_WIN_SL20": "5",
    "RA_RSP_WIN_SL40": "6",
    "RA_RSP_WIN_SL80": "7"
}
NR_RAN_PHY_BWP_BWPUL_i_SrsAlpha = {
    "alpha0": "1",
    "alpha04": "2",
    "alpha05": "3",
    "alpha06": "4",
    "alpha07": "5",
    "alpha08": "6",
    "alpha09": "7",
    "alpha1": "8"
}
NR_RAN_PHY_BWP_BWPUL_i_SrsPowerControlAdjustmentStates = {
    "sameAsFci1": "sameAsFci1",
    "sameAsFci2": "sameAsFci2",
    "separateClosedLoop": "separateClosedLoop"
}
NR_RAN_PHY_BWP_BWPUL_i_SubcarrierSpacing = {
    "SCS_15KHZ": "0",
    "SCS_30KHZ": "1",
    "SCS_60KHZ": "2",
    "SCS_120KHZ": "3",
    "SCS_240KHZ": "4"
}
NR_RAN_PHY_DmrsTypeAPosition = {
    "DMRS_TYPEA_POS2": "0",
    "DMRS_TYPEA_POS3": "1"
}
NR_RAN_PHY_FrequencyInfoDLSIB_MultiFrequencyBandListNRSIB_i_FreqBandIndicatorNR = {
    "NR_N41": "41",
    "NR_N78": "78"
}
NR_RAN_PHY_SSB_SsbPeriodicityServingCell = {
    "SSB_SERV_CELL_PRD_MS5": "0",
    "SSB_SERV_CELL_PRD_MS10": "1",
    "SSB_SERV_CELL_PRD_MS20": "2",
    "SSB_SERV_CELL_PRD_MS40": "3",
    "SSB_SERV_CELL_PRD_MS80": "4",
    "SSB_SERV_CELL_PRD_MS160": "5"
}
NR_RAN_PHY_SubCarrierSpacingCommon = {
    "SCS_15KHZ": "scs15or60",
    "SCS_30KHZ": "scs30or120"
}
NR_RAN_PHY_TddULDLConfigurationCommon_ReferenceSubcarrierSpacing = {
    "SCS_15KHZ": "0",
    "SCS_30KHZ": "1",
    "SCS_60KHZ": "2",
    "SCS_120KHZ": "3",
    "SCS_240KHZ": "4"
}
NR_RAN_PHY_TddULDLConfigurationCommon_pattern1_DlULTransmissionPeriodicity = {
    "CELL_MS0P5": "0",
    "CELL_MS0P625": "1",
    "CELL_MS1": "2",
    "CELL_MS1P25": "3",
    "CELL_MS2": "4",
    "CELL_MS2P5": "5",
    "CELL_MS3": "6",
    "CELL_MS4": "7",
    "CELL_MS5": "8",
    "CELL_MS10": "9"
}
NR_RAN_RF_DLBandwidth = {
    "BW_5MHZ": "5",
    "BW_10MHZ": "10",
    "BW_15MHZ": "15",
    "BW_20MHZ": "20",
    "BW_25MHZ": "25",
    "BW_30MHZ": "30",
    "BW_40MHZ": "40",
    "BW_50MHZ": "50",
    "BW_60MHZ": "60",
    "BW_80MHZ": "80",
    "BW_90MHZ": "90",
    "BW_100MHZ": "100"
}
NR_RAN_RF_FreqBandIndicator = {
    "NR_N41": "41",
    "NR_N78": "78"
}
NR_RAN_RF_PSCHPowerOffset = {
    "DB0": "db0",
    "DB3": "db3"
}
NR_RAN_RLC_i_DlRlcSnSize = {
    "len6bits": "6",
    "len12bits": "12",
    "len18bits": "18"
}
NR_RAN_RLC_i_GNBRlcReassemblyTimer = {
    "ms0": "0",
    "ms5": "5",
    "ms10": "10",
    "ms15": "15",
    "ms20": "20",
    "ms25": "25",
    "ms30": "30",
    "ms35": "35",
    "ms40": "40",
    "ms45": "45",
    "ms50": "50",
    "ms55": "55",
    "ms60": "60",
    "ms65": "65",
    "ms70": "70",
    "ms75": "75",
    "ms80": "80",
    "ms85": "85",
    "ms90": "90",
    "ms95": "95",
    "ms100": "100",
    "ms110": "110",
    "ms120": "120",
    "ms130": "130",
    "ms140": "140",
    "ms150": "150",
    "ms160": "160",
    "ms170": "170",
    "ms180": "180",
    "ms190": "190",
    "ms200": "200",
}
NR_RAN_RLC_i_RlcMode = {
    "RLCMODE_AM": "1",
    "RLCMODE_TM": "3",
    "RLCMODE_UM": "2"
}
NR_RAN_RRCTimers_N310 = {
    "N310_N1": "0",
    "N310_N2": "1",
    "N310_N3": "2",
    "N310_N4": "3",
    "N310_N6": "4",
    "N310_N8": "5",
    "N310_N10": "6",
    "N310_N20": "7"
}
NR_RAN_RRCTimers_N311 = {
    "N311_N1": "0",
    "N311_N2": "1",
    "N311_N3": "2",
    "N311_N4": "3",
    "N311_N5": "4",
    "N311_N6": "5",
    "N311_N8": "6",
    "N311_N10": "7"
}
NR_RAN_RRCTimers_T300 = {
    "T300_MS100": "0",
    "T300_MS200": "1",
    "T300_MS300": "2",
    "T300_MS400": "3",
    "T300_MS600": "4",
    "T300_MS1000": "5",
    "T300_MS1500": "6",
    "T300_MS2000": "7"
}
NR_RAN_RRCTimers_T301 = {
    "T301_MS100": "0",
    "T301_MS200": "1",
    "T301_MS300": "2",
    "T301_MS400": "3",
    "T301_MS600": "4",
    "T301_MS1000": "5",
    "T301_MS1500": "6",
    "T301_MS2000": "7"
}
NR_RAN_RRCTimers_T304 = {
    "T304_MS50": "0",
    "T304_MS100": "1",
    "T304_MS150": "2",
    "T304_MS200": "3",
    "T304_MS500": "4",
    "T304_MS1000": "5",
    "T304_MS2000": "6",
    "T304_MS10000": "7"
}
NR_RAN_RRCTimers_T310 = {
    "T310_MS0": "0",
    "T310_MS50": "1",
    "T310_MS100": "2",
    "T310_MS200": "3",
    "T310_MS500": "4",
    "T310_MS1000": "5",
    "T310_MS2000": "6"
}
NR_RAN_RRCTimers_T311 = {
    "T311_MS1000": "0",
    "T311_MS3000": "1",
    "T311_MS5000": "2",
    "T311_MS10000": "3",
    "T311_MS15000": "4",
    "T311_MS20000": "5",
    "T311_MS30000": "6"
}
NR_RAN_RRCTimers_T319 = {
    "T319_MS100": "0",
    "T319_MS200": "1",
    "T319_MS300": "2",
    "T319_MS400": "3",
    "T319_MS600": "4",
    "T319_MS1000": "5",
    "T319_MS1500": "6",
    "T319_MS2000": "7"
}
NR_RAN_RRCTimers_T320 = {
    "MIN10": "1",
    "MIN120": "5",
    "MIN180": "6",
    "MIN20": "2",
    "MIN30": "3",
    "MIN5": "0",
    "MIN60": "4",
}
NR_RAN_RRCTimers_T380 = {
    "MIN10": "1",
    "MIN120": "5",
    "MIN20": "2",
    "MIN30": "3",
    "MIN360": "6",
    "MIN5": "0",
    "MIN60": "4",
    "MIN720": "7"
}
NR_SelfConfig_SONConfigParam_SyncMode = {
    "Freedom": "Freedom",
    "GNSS": "GNSS",
    "IEEE1588V2": "IEEE1588V2",
    "Sniffer": "Sniffer"
}
FAPControl_SelfConfig_Startup_Status = {
    "STATRTUP_FAILED": "2",
    "STATRTUP_SUCESS": "1"
}





