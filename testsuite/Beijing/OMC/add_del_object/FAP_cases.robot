*** Settings ***
Documentation
...  Case name: Add Object -> FAP
...  Author: chuj@certusnet.com.cn
...  *How To execute test case:*
...  - cd d:/5g_bj
...  debug the logical OK or Not
...  robot -t test_tl_info --dryrun --variable CONFIGURATION:testsuite.config.bj_10 -b log -d d:/results testsuite/Beijing/OMC
...  Run the case command:
...  robot -t test_tl_info --variable CONFIGURATION:testsuite.config.bj_10 -b log -L TRACE -d d:/results testsuite/Beijing/OMC
...  robot -t test_tl_info -L TRACE --variable CONFIGURATION:testsuite.config.bj_10 -d d:/results testsuite/Beijing/OMC
...  robot -t Add_Object_FAP_MRMgmt_Config -L TRACE --variable CONFIGURATION:testsuite.config.bj_162 -d d:/results testsuite/Beijing/OMC/add_object

Resource          ./case_keyword.robot

Force Tags          BJ    OMC    FAP

Suite Setup         Run keywords     Suite Setup
...                 AND              OMC Login    ${True}
...                 AND              OMC Open Device Info
...                 AND              OMC Select TestLine and Parameter Setting in DeviceInfo
...                 AND              Create BBU Server Ssh Connection
Test Setup          Run Keywords     TestCase Setup
Test Teardown       Run keywords     TestCase Teardown
Suite Teardown      Run keywords     Suite Teardown
...                 AND              OMC Close Browser

#Test Template        OMC_Add_Object
Test Template         OMC_Add_and_Del_Object

*** Variables ***
${wireshark_name}       wireshark_omc
${wireshark_name1}       wireshark_omc1
${wireshark_name2}       wireshark_omc2
${wireshark_filter}     "http and xml"

*** Test Cases ***

## FAP
#Mo fuction of attribute mofitication   Ethernet.Interface.1.MACAddress,Name,PortLocation,SignTransMedia,Status,VlanInterface
## Notice:Please adjust parts of IPv4Address and IPv6Address according to actual xml or configuration

##########Interface1 start
Add_Del_Object_FAP_MRMgmt_Config                        FAP.MRMgmt.Config.       MRNCGIList        confdValue          string
Add_Del_Object_FAP_PerfMgmt_Config                      FAP.PerfMgmt.Config.     Alias             confdValue          string

# empty xpath, also check by manually: Fail to add object    Device.Services.FAPService.1.CellConfig.1.NR.CN.PLMNList
Add_Del_Object_Services_FAPService_1_CellConfig_1_NR_CN_TA                                         Services.FAPService.1.CellConfig.1.NR.CN.TA.                                     CellReservedForOperatorUse       1            boolean
#Device.Services.FAPService.1.CellConfig.1.NR.CN.TA.1.PLMNList.    # to do
#Device.Services.FAPService.1.CellConfig.1.NR.CN.TA.1.PLMNList.46001.SliceList    # to do
Add_Del_Object_Services_FAPService_1_CellConfig_1_NR_RAN_Drx                                       Services.FAPService.1.CellConfig.1.NR.RAN.Drx.                                   QCI                                  1                           unsignedInt
Add_Del_Object_Services_FAPService_1_CellConfig_1_NR_RAN_Drx_1_PLMNList                            Services.FAPService.1.CellConfig.1.NR.RAN.Drx.1.PLMNList.                        PLMNID                               46000                       string
Add_Del_Object_Services_FAPService_1_CellConfig_1_NR_RAN_Mobility_IdleMode_EUTRA_Carrier           Services.FAPService.1.CellConfig.1.NR.RAN.Mobility.IdleMode.EUTRA.Carrier.       ThreshXLowQ                          31                          unsignedInt
Add_Del_Object_Services_FAPService_1_CellConfig_1_NR_RAN_PDCP                                      Services.FAPService.1.CellConfig.1.NR.RAN.PDCP.                                  PdcpSnSizeDL                         PDCP_SN_SIZE_12BITS         unsignedInt
Add_Del_Object_Services_FAPService_1_CellConfig_1_NR_RAN_PHY_FrequencyInfoULSIB_ScsSpecificCarrierList    Services.FAPService.1.CellConfig.1.NR.RAN.PHY.FrequencyInfoULSIB.ScsSpecificCarrierList.     SCSSpecificCarrier.CarrierBandwidth         256       unsignedInt
Add_Del_Object_Services_FAPService_1_CellConfig_1_NR_RAN_RLC                                       Services.FAPService.1.CellConfig.1.NR.RAN.RLC.                                   QCI                          9                   unsignedInt
# empty xpath, also check by manually: Fail to add object    Device.Services.FAPService.1.CellConfig.1.NR.RAN.RadioBearParam
Add_Del_Object_Services_FAPService_1_CellConfig_1_NR_RAN_SysInfoCtrlParam_IdleModeRATMobile        Services.FAPService.1.CellConfig.1.NR.RAN.SysInfoCtrlParam.IdleModeRATMobile.    MultiBandInfoListSIB5                10                          unsignedInt
# empty xpath, also check by manually: Fail to add object    Device.Services.FAPService.1.FAPControl.LocalBreakout.TrafficStatistics.Dns.1.DomainIpList
