# -*- coding: utf-8 -*-
"""
:copyright: CertusNet
:author: ChuJia
:contact: chuj@certus.com.cn
:maintainer: ChuJia
:contact: chuj@certus.com.cn
"""
from __future__ import absolute_import

from selenium.webdriver.common.by import By


class LocatorFap(object):
    # arrow
    Device_arrow = '//*[@id="paramConfig"]/div[1]/div[2]/div[4]/div/ul/li/span[1]'
    FAP_arrow = '//*[@id="paramConfig"]/div[1]/div[2]/div[4]/div/ul/li/ul[3]/li/span[1]'
    GPS_arrow = '//*[@id="paramConfig"]/div[1]/div[2]/div[4]/div/ul/li/ul[3]/li/ul[1]/li/span[1]'
    MRMgmt_arrow = '//*[@id="paramConfig"]/div[1]/div[2]/div[4]/div/ul/li/ul[3]/li/ul[2]/li/span[1]'
    PerfMgmt_arrow = '//*[@id="paramConfig"]/div[1]/div[2]/div[4]/div/ul/li/ul[3]/li/ul[3]/li/span[1]'
    SCMgmt_arrow = '//*[@id="paramConfig"]/div[1]/div[2]/div[4]/div/ul/li/ul[3]/li/ul[4]/li/span[1]'
    MRMgmt_Config_arrow = '//*[@id="paramConfig"]/div[1]/div[2]/div[4]/div/ul/li/ul[3]/li/ul[2]/li/ul/li/span[1]'
    PerfMgmt_Config_arrow = '//*[@id="paramConfig"]/div[1]/div[2]/div[4]/div/ul/li/ul[3]/li/ul[3]/li/ul/li/span[1]'
    SCMgmt_Config_arrow = '//*[@id="paramConfig"]/div[1]/div[2]/div[4]/div/ul/li/ul[3]/li/ul[4]/li/ul/li/span[1]'
    nodes_locator = [Device_arrow, FAP_arrow, GPS_arrow, MRMgmt_arrow, PerfMgmt_arrow, SCMgmt_arrow,
                     MRMgmt_Config_arrow, PerfMgmt_Config_arrow, SCMgmt_Config_arrow]
    MRMgmt_Config_i_arrow = '//*[@id="paramConfig"]/div[1]/div[2]/div[4]/div/ul/li/ul[3]/li/ul[2]/li/ul/li/ul[@class="ivu-tree-children"]/li/span[contains(@class, "ivu-tree-arrow")]'
    PerfMgmt_Config_i_arrow = '//*[@id="paramConfig"]/div[1]/div[2]/div[4]/div/ul/li/ul[3]/li/ul[3]/li/ul/li/ul[@class="ivu-tree-children"]/li/span[contains(@class, "ivu-tree-arrow")]'
    SCMgmt_Config_i_arrow = '//*[@id="paramConfig"]/div[1]/div[2]/div[4]/div/ul/li/ul[3]/li/ul[4]/li/ul/li/ul[@class="ivu-tree-children"]/li/span[contains(@class, "ivu-tree-arrow")]'
    # nodes_locator_multiple = [SCMgmt_Config_i_arrow, PerfMgmt_Config_i_arrow, MRMgmt_Config_i_arrow]
    nodes_locator_multiple = [MRMgmt_Config_i_arrow, PerfMgmt_Config_i_arrow, SCMgmt_Config_i_arrow]
    MRMgmt_Config_i = '//*[@id="paramConfig"]/div[1]/div[2]/div[4]/div/ul/li/ul[3]/li/ul[2]/li/ul/li/ul[contains(@class, "ivu-tree-children")]/li/span[2]'
    PerfMgmt_Config_i = '//*[@id="paramConfig"]/div[1]/div[2]/div[4]/div/ul/li/ul[3]/li/ul[3]/li/ul/li/ul[contains(@class, "ivu-tree-children")]/li/span[2]'
    SCMgmt_Config_i = '//*[@id="paramConfig"]/div[1]/div[2]/div[4]/div/ul/li/ul[3]/li/ul[4]/li/ul/li/ul[contains(@class, "ivu-tree-children")]/li/span[2]'

    def __init__(self, key, *args, **kwargs):
        """
        args/kwargs contain index for the digit title.
        """
        self.key = key
        self.index = kwargs['index']
        self.gps_base = '//*[@id="paramConfig"]/div[1]/div[2]/div[4]/div/ul/li/ul[3]/li/ul[1]/li/ul[{0}]/li/label/span'
        self._gps = {'LockedLatitude': '1',
                     'LockedLongitude': '2',
                     'NumberOfSatellites': '3'
                     }
        # two parameters for self.mu_base
        self.mrmgmt_config_base = '//*[@id="paramConfig"]/div[1]/div[2]/div[4]/div/ul/li/ul[3]/li/ul[2]/li/ul/li/ul[{0}]/li/ul[{1}]/li/label/span'
        self._mrmgmt_config_i = {'MRNCGIList': '1',
                                 'MeasureItems': '2',
                                 'MeasureType': '3',
                                 'MrEnable': '4',
                                 'MrPassword': '5',
                                 'MrUrl': '6',
                                 'MrUsername': '7',
                                 'OmcName': '8',
                                 'PrbNum': '9',
                                 'SampleBeginTime': '10',
                                 'SampleEndTime': '11',
                                 'SamplePeriod': '12',
                                 'SubFrameNum': '13',
                                 'UploadPeriod': '14',
                                 'UserLabel': '15',
                                 }
        self.perfmgmt_config_base = '//*[@id="paramConfig"]/div[1]/div[2]/div[4]/div/ul/li/ul[3]/li/ul[3]/li/ul/li/ul[{0}]/li/ul[{1}]/li/label/span'
        self._perfmgmt_config_i = {'Alias': '1',
                                   'Enable': '2',
                                   'Password': '3',
                                   'PeriodicUploadInterval': '4',
                                   'PeriodicUploadTime': '5',
                                   'ReplenishEnable': '6',
                                   'ReplenishEndTime': '7',
                                   'ReplenishStartTime': '8',
                                   'URL': '9',
                                   'Username': '10'
                                   }
        self.scmgmt_config_base = '//*[@id="paramConfig"]/div[1]/div[2]/div[4]/div/ul/li/ul[3]/li/ul[4]/li/ul/li/ul[{0}]/li/ul[{1}]/li/label/span'
        self._scmgmt_config_i = {
            'CUPort': '1',
            'DUPort': '2',
            'MaxUEs': '3',
            'P2PNEMode': '4',
            'SCDatePeriod': '5',
            'SCEnable': '6',
            'SCGID': '7',
            'SCIPAddress': '8',
            'SCLoginID': '9',
            'SCMgrIP': '10',
            'SCNCGIList': '11',
            'SCPassword': '12',
            'SCPort': '13',
            'SCSamplingBeginTime': '14',
            'SCSamplingEndTime': '15',
            'SCSamplingTimeType': '16',
            'SCTimePeriod1': '17',
            'SCTimePeriod2': '18',
            'SCTimePeriod3': '19',
            'SCTimePeriod4': '20',
            'SCTimePeriod5': '21',
            'SamplePeriod': '22',
            'UuAllEnable': '23',
            'UuCounterCheckEnable': '24',
            'UuCounterCheckResponseEnable': '25',
            'UuDLInformationTransferEnable': '26',
            'UuEnable': '27',
            'UuExtendAllEnable': '28',
            'UuExtendCQIEnable': '29',
            'UuExtendDtchPrbAssnDlEnable': '30',
            'UuExtendDtchPrbAssnUlEnable': '31',
            'UuExtendDtchPrbTotDlEnable': '32',
            'UuExtendDtchPrbTotUlEnable': '33',
            'UuExtendEnable': '34',
            'UuExtendPHREnable': '35',
            'UuExtendTAEnable': '36',
            'UuExtendULSINREnable': '37',
            'UuExtendgNBReceivedInterfereEnable': '38',
            'UuLocationMeasurementIndicationEnable': '39',
            'UuMeasurementReportEnable': '40',
            'UuMobilityFromNRCommandEnable': '41',
            'UuRRCReconfigurationCompleteEnable': '42',
            'UuRRCReconfigurationEnable': '43',
            'UuRRCReestablishmentCompleteEnable': '44',
            'UuRRCReestablishmentEnable': '45',
            'UuRRCReestablishmentRequestEnable': '46',
            'UuRRCRejectEnable': '47',
            'UuRRCReleaseEnable': '48',
            'UuRRCResumeCompleteEnable': '49',
            'UuRRCResumeEnable': '50',
            'UuRRCResumeRequestEnable': '51',
            'UuRRCSetupCompleteEnable': '52',
            'UuRRCSetupEnable': '53',
            'UuRRCSetupRequestEnable': '54',
            'UuSCGFailureInformationNREnable': '55',
            'UuSecurityModeCommandEnable': '56',
            'UuSecurityModeCompleteEnable': '57',
            'UuSecurityModeFailureEnable': '58',
            'UuUEAssistanceInformationEnable': '59',
            'UuUECapabilityEnquiryEnable': '60',
            'UuUECapabilityInformationEnable': '61',
            'UuULInformationTransferEnable': '62',
            'X2AllEnable': '63',
            'X2E-UTRA-NRCELLRESOURCECOORDINATIONREQUESTEnable': '64',
            'X2E-UTRA-NRCELLRESOURCECOORDINATIONRESPONSEEnable': '65',
            'X2EN-DCCELLACTIVATIONFAILUREEnable': '66',
            'X2EN-DCCELLACTIVATIONREQUESTEnable': '67',
            'X2EN-DCCELLACTIVATIONRESPONSEEnable': '68',
            'X2EN-DCCONFIGURATIONUPDATEACKNOWLEDGEEnable': '69',
            'X2EN-DCCONFIGURATIONUPDATEEnable': '70',
            'X2EN-DCCONFIGURATIONUPDATEFAILUREEnable': '71',
            'X2EN-DCX2SETUPFAILUREEnable': '72',
            'X2EN-DCX2SETUPREQUESTEnable': '73',
            'X2EN-DCX2SETUPRESPONSEEnable': '74',
            'X2Enable': '75',
            'X2PARTIALRESETCONFIRMEnable': '76',
            'X2PARTIALRESETREQUIREDEnable': '77',
            'X2RRCTRANSFEREnable': '78',
            'X2SECONDARYRATDATAUSAGEREPORTEnable': '79',
            'X2SGNBACTIVITYNOTIFICATIONEnable': '80',
            'X2SGNBADDITIONREQUESTACKNOWLEDGEEnable': '81',
            'X2SGNBADDITIONREQUESTEnable': '82',
            'X2SGNBADDITIONREQUESTREJECTEnable': '83',
            'X2SGNBCHANGECONFIRMEnable': '84',
            'X2SGNBCHANGEREFUSEEnable': '85',
            'X2SGNBCHANGEREQUIREDEnable': '86',
            'X2SGNBCOUNTERCHECKREQUESTEnable': '87',
            'X2SGNBMODIFICATIONCONFIRMEnable': '88',
            'X2SGNBMODIFICATIONREFUSEEnable': '89',
            'X2SGNBMODIFICATIONREQUESTACKNOWLEDGEEnable': '90',
            'X2SGNBMODIFICATIONREQUESTEnable': '91',
            'X2SGNBMODIFICATIONREQUESTREJECTEnable': '92',
            'X2SGNBMODIFICATIONREQUIREDEnable': '93',
            'X2SGNBRECONFIGURATIONCOMPLETEEnable': '94',
            'X2SGNBRELEASECONFIRMEnable': '95',
            'X2SGNBRELEASEREQUESTACKNOWLEDGEEnable': '96',
            'X2SGNBRELEASEREQUESTEnable': '97',
            'X2SGNBRELEASEREQUESTREJECTEnable': '98',
            'X2SGNBRELEASEREQUIREDEnable': '99',
            'XnACTIVITYNOTIFICATIONEnable': '100',
            'XnAllEnable': '101',
            'XnCELLACTIVATIONFAILUREEnable': '102',
            'XnCELLACTIVATIONREQUESTEnable': '103',
            'XnCELLACTIVATIONRESPONSEEnable': '104',
            'XnDATAFORWARDINGADDRESSINDICATIONEnable': '105',
            'XnE-UTRA-NRCELLRESOURCECOORDINATIONREQUESTEnable': '106',
            'XnE-UTRA-NRCELLRESOURCECOORDINATIONRESPONSEEnable': '107',
            'XnERRORINDICATIONEnable': '108',
            'XnETRIEVEUECONTEXTREQUESTEnable': '109',
            'XnEnable': '110',
            'XnHANDOVERCANCELEnable': '111',
            'XnHANDOVERPREPARATIONFAILUREEnable': '112',
            'XnHANDOVERREQUESTACKNOWLEDGEEnable': '113',
            'XnHANDOVERREQUESTEnable': '114',
            'XnNG-RANNODECONFIGURATIONUPDATEACKNOWLEDGEEnable': '115',
            'XnNG-RANNODECONFIGURATIONUPDATEEnable': '116',
            'XnNG-RANNODECONFIGURATIONUPDATEFAILUREEnable': '117',
            'XnNOTIFICATIONCONTROLINDICATIONEnable': '118',
            'XnRANPAGINGEnable': '119',
            'XnRESETREQUESTEnable': '120',
            'XnRESETRESPONSEEnable': '121',
            'XnRETRIEVEUECONTEXTFAILUREEnable': '122',
            'XnRETRIEVEUECONTEXTREQUESTEnable': '123',
            'XnRETRIEVEUECONTEXTRESPONSEEnable': '124',
            'XnRRCTRANSFEREnable': '125',
            'XnS-NODEADDITIONREQUESTACKNOWLEDGEEnable': '126',
            'XnS-NODEADDITIONREQUESTEnable': '127',
            'XnS-NODEADDITIONREQUESTREJECTEnable': '128',
            'XnS-NODECHANGECONFIRMEnable': '129',
            'XnS-NODECHANGEREFUSEEnable': '130',
            'XnS-NODECHANGEREQUIREDEnable': '131',
            'XnS-NODECOUNTERCHECKREQUESTEnable': '132',
            'XnS-NODEMODIFICATIONCONFIRMEnable': '133',
            'XnS-NODEMODIFICATIONREFUSEEnable': '134',
            'XnS-NODEMODIFICATIONREQUESTACKNOWLEDGEEnable': '135',
            'XnS-NODEMODIFICATIONREQUESTEnable': '136',
            'XnS-NODEMODIFICATIONREQUESTREJECTEnable': '137',
            'XnS-NODEMODIFICATIONREQUIREDEnable': '138',
            'XnS-NODERELEASECONFIRMEnable': '139',
            'XnS-NODERELEASEREJECTEnable': '140',
            'XnS-NODERELEASEREQUESTACKNOWLEDGEEnable': '141',
            'XnS-NODERELEASEREQUESTEnable': '142',
            'XnS-NODERELEASEREQUIREDEnable': '143',
            'XnSENBRECONFIGURATIONCOMPLETEEnable': '144',
            'XnSNSTATUSTRANSFEREnable': '145',
            'XnUADDRESSINDICATIONEnable': '146',
            'XnUEContextReleaseEnable': '147',
            'XnXNREMOVALFAILUREEnable': '148',
            'XnXNREMOVALREQUESTEnable': '149',
            'XnXNREMOVALRESPONSEEnable': '150',
            'XnXNSETUPFAILUREEnable': '151',
            'XnXNSETUPREQUESTEnable': '152',
            'XnXNSETUPRESPONSEEnable': '153',
                      }


    def get_locator(self):
        key_split = self.key.split(r".")
        if 'GPS' in self.key:
            locator = self.gps_base.format(self._gps[key_split[-1]])
        elif "MRMgmt" in self.key:
            locator = self.mrmgmt_config_base.format(self.index[0], self._mrmgmt_config_i[key_split[-1]])
        elif "PerfMgmt" in self.key:
            locator = self.perfmgmt_config_base.format(self.index[0], self._perfmgmt_config_i[key_split[-1]])
        elif "SCMgmt" in self.key:
            locator = self.scmgmt_config_base.format(self.index[0], self._scmgmt_config_i[key_split[-1]])
        # print("locator:%s" % locator)
        return locator


