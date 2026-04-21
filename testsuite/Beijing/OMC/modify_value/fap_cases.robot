*** Settings ***
Documentation
...  Case name: case for FAP
...  Author: chuj@certusnet.com.cn
...  *How To execute test case:*
...  - cd d:/robot5g
...  debug the logical OK or Not
...  robot -t test_tl_info --dryrun --variable CONFIGURATION:testsuite.config.bj_10 -b log -d d:/results testsuite/Beijing/OMC
...  Run the case command:
...  robot -t test_tl_info --variable CONFIGURATION:testsuite.config.bj_10 -b log -L TRACE -d d:/results testsuite/Beijing/OMC
...  robot -t test_tl_info -L TRACE --variable CONFIGURATION:testsuite.config.bj_10 -d d:/results testsuite/Beijing/OMC
...  robot -i OMC -L TRACE --variable CONFIGURATION:testsuite.config.bj_10 -d d:/results testsuite/Beijing/OMC/Query_Attr

Resource          ./case_keyword.robot
Resource          ./case_variables.robot

Force Tags          BJ    OMC    DeviceInfo

Suite Setup         Run keywords     Suite Setup
...                 AND              suite_setup_add
Test Setup          Run Keywords     TestCase Setup
Test Teardown       Run keywords     TestCase Teardown
Suite Teardown      Run keywords     Suite Teardown
...                 AND              OMC Close Browser

Test Template        OMC Param Set


*** Variables ***
${wireshark_name}       wireshark_omc
${wireshark_filter}     "http and xml"


*** Test Cases ***
# case name  ->  omc path  ->  confd path  ->  modify value  -> confd value  ->  value type  ->  replane(0:false, 1:true)
# confdValue -> use the value query from confd
# # FAP -> MRMgmt
#Set_Value_Ethernet_Interface_1_DuplexMode1                             Ethernet.Interface.1.DuplexMode    flexoran-5gnr device-manager interfaces interface 0 duplex    Auto    Auto   Unknown    string    0  # current not supported
Set_Value_FAP_MRMgmt_Config_1_MRNCGIList1                   FAP.MRMgmt.Config.1.MRNCGIList    flexoran-5gnr mr-manager mr-mgmt mr-mgmt-instance 0 MRNCGIList    all    all    string    0
Set_Value_FAP_MRMgmt_Config_1_MRNCGIList2                   FAP.MRMgmt.Config.1.MRNCGIList    flexoran-5gnr mr-manager mr-mgmt mr-mgmt-instance 0 MRNCGIList    46000-163841    46000-163841    string    0
Set_Value_FAP_MRMgmt_Config_1_MRNCGIList3                   FAP.MRMgmt.Config.1.MRNCGIList    flexoran-5gnr mr-manager mr-mgmt mr-mgmt-instance 0 MRNCGIList    46000-163841,46000-163842    46000-163841,46000-163842    string    0
Set_Value_FAP_MRMgmt_Config_1_MeasureItems1                 FAP.MRMgmt.Config.1.MeasureItems    flexoran-5gnr mr-manager mr-mgmt mr-mgmt-instance 0 MeasureItems    confdValue    confdValue    string    0
Set_Value_FAP_MRMgmt_Config_1_MeasureItems2                 FAP.MRMgmt.Config.1.MeasureItems    flexoran-5gnr mr-manager mr-mgmt mr-mgmt-instance 0 MeasureItems    MR.NRScArfcn,MR.NRScPci    MR.NRScArfcn,MR.NRScPci    string    0
Set_Value_FAP_MRMgmt_Config_1_MeasureItems3                 FAP.MRMgmt.Config.1.MeasureItems    flexoran-5gnr mr-manager mr-mgmt mr-mgmt-instance 0 MeasureItems    all    all    string    0
# lead to  site replane
#Set_Value_FAP_MRMgmt_Config_1_MeasureItems1                 FAP.MRMgmt.Config.1.MeasureItems    flexoran-5gnr mr-manager mr-mgmt mr-mgmt-instance 0 MeasureItems    ${measure_items1}    ${measure_items1}    string    0
#Set_Value_FAP_MRMgmt_Config_1_MeasureItems2                 FAP.MRMgmt.Config.1.MeasureItems    flexoran-5gnr mr-manager mr-mgmt mr-mgmt-instance 0 MeasureItems    ${measure_items2}    ${measure_items2}    string    0
Set_Value_FAP_MRMgmt_Config_1_MeasureType1                  FAP.MRMgmt.Config.1.MeasureType    flexoran-5gnr mr-manager mr-mgmt mr-mgmt-instance 0 MeasureType    confdValue    confdValue    string    0
Set_Value_FAP_MRMgmt_Config_1_MeasureType2                  FAP.MRMgmt.Config.1.MeasureType    flexoran-5gnr mr-manager mr-mgmt mr-mgmt-instance 0 MeasureType    MRO,MRE    MRO,MRE    string    0
Set_Value_FAP_MRMgmt_Config_1_MeasureType3                  FAP.MRMgmt.Config.1.MeasureType    flexoran-5gnr mr-manager mr-mgmt mr-mgmt-instance 0 MeasureType    MRO,MRE,MRS    MRO,MRE,MRS    string    0
Set_Value_FAP_MRMgmt_Config_1_MrEnable1                     FAP.MRMgmt.Config.1.MrEnable    flexoran-5gnr mr-manager mr-mgmt mr-mgmt-instance 0 MrEnable    true    true    string    0
Set_Value_FAP_MRMgmt_Config_1_MrEnable2                     FAP.MRMgmt.Config.1.MrEnable    flexoran-5gnr mr-manager mr-mgmt mr-mgmt-instance 0 MrEnable    confdValue    confdValue    string    0
Set_Value_FAP_MRMgmt_Config_1_MrPassword                   FAP.MRMgmt.Config.1.MrPassword    flexoran-5gnr mr-manager mr-mgmt mr-mgmt-instance 0 MrPassword    confdValue    confdValue    string    0
Set_Value_FAP_MRMgmt_Config_1_MrUrl                        FAP.MRMgmt.Config.1.MrUrl    flexoran-5gnr mr-manager mr-mgmt mr-mgmt-instance 0 MrUrl    confdValue    confdValue    string(256)    0
#Set_Value_FAP_MRMgmt_Config_1_MrUrl                        FAP.MRMgmt.Config.1.MrUrl    flexoran-5gnr mr-manager mr-mgmt mr-mgmt-instance 0 MrUrl    ${string_256}    ${string_256}    string(256)    0
Set_Value_FAP_MRMgmt_Config_1_MrUsername1                   FAP.MRMgmt.Config.1.MrUsername    flexoran-5gnr mr-manager mr-mgmt mr-mgmt-instance 0 MrUsername    omc    omc    string(256)    0
#Set_Value_FAP_MRMgmt_Config_1_MrUsername2                   FAP.MRMgmt.Config.1.MrUsername    flexoran-5gnr mr-manager mr-mgmt mr-mgmt-instance 0 MrUsername    ${string_256}    ${string_256}    string(256)    0
Set_Value_FAP_MRMgmt_Config_1_OmcName                      FAP.MRMgmt.Config.1.OmcName    flexoran-5gnr mr-manager mr-mgmt mr-mgmt-instance 0 OmcName    confdValue    confdValue    string    0
Set_Value_FAP_MRMgmt_Config_1_PrbNum1                       FAP.MRMgmt.Config.1.PrbNum     flexoran-5gnr mr-manager mr-mgmt mr-mgmt-instance 0 PrbNum    confdValue    confdValue    string    0
Set_Value_FAP_MRMgmt_Config_1_PrbNum2                       FAP.MRMgmt.Config.1.PrbNum     flexoran-5gnr mr-manager mr-mgmt mr-mgmt-instance 0 PrbNum    0,1,2,...273    0,1,2,...273    string    0
Set_Value_FAP_MRMgmt_Config_1_SampleBeginTime1              FAP.MRMgmt.Config.1.SampleBeginTime    flexoran-5gnr mr-manager mr-mgmt mr-mgmt-instance 0 SampleBeginTime    confdValue    confdValue    dateTime    0
Set_Value_FAP_MRMgmt_Config_1_SampleBeginTime2              FAP.MRMgmt.Config.1.SampleBeginTime    flexoran-5gnr mr-manager mr-mgmt mr-mgmt-instance 0 SampleBeginTime    0001-01-01T00:00:00Z    0001-01-01T00:00:00+00:00    dateTime    0
Set_Value_FAP_MRMgmt_Config_1_SampleEndTime1                FAP.MRMgmt.Config.1.SampleEndTime    flexoran-5gnr mr-manager mr-mgmt mr-mgmt-instance 0 SampleEndTime    confdValue    confdValue    dateTime    0
Set_Value_FAP_MRMgmt_Config_1_SampleEndTime2                FAP.MRMgmt.Config.1.SampleEndTime    flexoran-5gnr mr-manager mr-mgmt mr-mgmt-instance 0 SampleEndTime    0001-01-01T00:00:00Z    0001-01-01T00:00:00+00:00    dateTime    0
Set_Value_FAP_MRMgmt_Config_1_SamplePeriod1                 FAP.MRMgmt.Config.1.SamplePeriod    flexoran-5gnr mr-manager mr-mgmt mr-mgmt-instance 0 SamplePeriod    confdValue    confdValue    dateTime    0
Set_Value_FAP_MRMgmt_Config_1_SamplePeriod2                 FAP.MRMgmt.Config.1.SamplePeriod    flexoran-5gnr mr-manager mr-mgmt mr-mgmt-instance 0 SamplePeriod    0    0    dateTime    0
Set_Value_FAP_MRMgmt_Config_1_SamplePeriod3                 FAP.MRMgmt.Config.1.SamplePeriod    flexoran-5gnr mr-manager mr-mgmt mr-mgmt-instance 0 SamplePeriod    4294967295    4294967295    dateTime    0
Set_Value_FAP_MRMgmt_Config_1_SubFrameNum1                  FAP.MRMgmt.Config.1.SubFrameNum    flexoran-5gnr mr-manager mr-mgmt mr-mgmt-instance 0 SubFrameNum    confdValue    confdValue    string    0
Set_Value_FAP_MRMgmt_Config_1_SubFrameNum2                  FAP.MRMgmt.Config.1.SubFrameNum    flexoran-5gnr mr-manager mr-mgmt mr-mgmt-instance 0 SubFrameNum    0,1,2,3    0,1,2,3    string    0
Set_Value_FAP_MRMgmt_Config_1_SubFrameNum3                  FAP.MRMgmt.Config.1.SubFrameNum    flexoran-5gnr mr-manager mr-mgmt mr-mgmt-instance 0 SubFrameNum    9    9    string    0
Set_Value_FAP_MRMgmt_Config_1_UploadPeriod1                 FAP.MRMgmt.Config.1.UploadPeriod    flexoran-5gnr mr-manager mr-mgmt mr-mgmt-instance 0 UploadPeriod    confdValue    confdValue    string    0
Set_Value_FAP_MRMgmt_Config_1_UploadPeriod2                 FAP.MRMgmt.Config.1.UploadPeriod    flexoran-5gnr mr-manager mr-mgmt mr-mgmt-instance 0 UploadPeriod    1    1    string    0
Set_Value_FAP_MRMgmt_Config_1_UploadPeriod3                 FAP.MRMgmt.Config.1.UploadPeriod    flexoran-5gnr mr-manager mr-mgmt mr-mgmt-instance 0 UploadPeriod    4294967295    4294967295    dateTime    0
Set_Value_FAP_MRMgmt_Config_1_UserLabel                     FAP.MRMgmt.Config.1.UserLabel    flexoran-5gnr mr-manager mr-mgmt mr-mgmt-instance 0 UserLabel    CertusNet-userLabe    CertusNet-userLabe    string    0

# FAP -> PerfMgmt
Set_Value_FAP_PerfMgmt_Config_1_Alias1                      FAP.PerfMgmt.Config.1.Alias    flexoran-5gnr pm-manager pm-mgmt pm-mgmt-instance 0 Alias    CertusNet-perfMgmt    CertusNet-perfMgmt    string(64)    0
Set_Value_FAP_PerfMgmt_Config_1_Alias2                      FAP.PerfMgmt.Config.1.Alias    flexoran-5gnr pm-manager pm-mgmt pm-mgmt-instance 0 Alias    ${string_64}    ${string_64}    string(64)    0
Set_Value_FAP_PerfMgmt_Config_1_Enable1                     FAP.PerfMgmt.Config.1.Enable   flexoran-5gnr pm-manager pm-mgmt pm-mgmt-instance 0 PeriodicUploadEnable    true    true    boolean    0
Set_Value_FAP_PerfMgmt_Config_1_Enable2                     FAP.PerfMgmt.Config.1.Enable   flexoran-5gnr pm-manager pm-mgmt pm-mgmt-instance 0 PeriodicUploadEnable    false    false    boolean    0
Set_Value_FAP_PerfMgmt_Config_1_Password1                   FAP.PerfMgmt.Config.1.Password    flexoran-5gnr pm-manager pm-mgmt pm-mgmt-instance 0 Password    a     a    string(256)    0
#Set_Value_FAP_PerfMgmt_Config_1_Password2                   FAP.PerfMgmt.Config.1.Password    flexoran-5gnr pm-manager pm-mgmt pm-mgmt-instance 0 Password    ${string_256}    ${string_256}    string(256)    0
Set_Value_FAP_PerfMgmt_Config_1_PeriodicUploadInterval1     FAP.PerfMgmt.Config.1.PeriodicUploadInterval    flexoran-5gnr pm-manager pm-mgmt pm-mgmt-instance 0 PeriodicUploadInterval    1    1    unsignedInt    0
Set_Value_FAP_PerfMgmt_Config_1_PeriodicUploadInterval2     FAP.PerfMgmt.Config.1.PeriodicUploadInterval    flexoran-5gnr pm-manager pm-mgmt pm-mgmt-instance 0 PeriodicUploadInterval    65535    65535    unsignedInt    0
Set_Value_FAP_PerfMgmt_Config_1_PeriodicUploadTime1         FAP.PerfMgmt.Config.1.PeriodicUploadTime    flexoran-5gnr pm-manager pm-mgmt pm-mgmt-instance 0 PeriodicUploadTime    2001-01-01T00:00:00    2001-01-01T00:00:00-00:00    dateTime   0
Set_Value_FAP_PerfMgmt_Config_1_PeriodicUploadTime2         FAP.PerfMgmt.Config.1.PeriodicUploadTime    flexoran-5gnr pm-manager pm-mgmt pm-mgmt-instance 0 PeriodicUploadTime    2025-12-01T12:12:59    2025-12-01T12:12:59-00:00    dateTime   0
Set_Value_FAP_PerfMgmt_Config_1_PeriodicUploadTime3         FAP.PerfMgmt.Config.1.PeriodicUploadTime    flexoran-5gnr pm-manager pm-mgmt pm-mgmt-instance 0 PeriodicUploadTime    2025-12-01T12:12:59Z    2025-12-01T12:12:59+00:00    dateTime   0
Set_Value_FAP_PerfMgmt_Config_1_ReplenishEnable1            FAP.PerfMgmt.Config.1.ReplenishEnable    flexoran-5gnr pm-manager pm-mgmt pm-mgmt-instance 0 ReplenishEnable    0    false    boolean    0
# not confirmed
#Set_Value_FAP_PerfMgmt_Config_1_ReplenishEnable2            FAP.PerfMgmt.Config.1.ReplenishEnable    flexoran-5gnr pm-manager pm-mgmt pm-mgmt-instance 0 ReplenishEnable    1    true    boolean    0
Set_Value_FAP_PerfMgmt_Config_1_ReplenishEndTime1           FAP.PerfMgmt.Config.1.ReplenishEndTime    flexoran-5gnr pm-manager pm-mgmt pm-mgmt-instance 0 ReplenishEndTime    2001-01-01T00:00:00    2001-01-01T00:00:00-00:00    dateTime   0
Set_Value_FAP_PerfMgmt_Config_1_ReplenishEndTime2           FAP.PerfMgmt.Config.1.ReplenishEndTime    flexoran-5gnr pm-manager pm-mgmt pm-mgmt-instance 0 ReplenishEndTime    2025-12-01T12:12:59    2025-12-01T12:12:59-00:00    dateTime   0
Set_Value_FAP_PerfMgmt_Config_1_ReplenishEndTime3           FAP.PerfMgmt.Config.1.ReplenishEndTime    flexoran-5gnr pm-manager pm-mgmt pm-mgmt-instance 0 ReplenishEndTime    2025-12-01T12:12:59Z    2025-12-01T12:12:59+00:00    dateTime   0
Set_Value_FAP_PerfMgmt_Config_1_ReplenishStartTime1         FAP.PerfMgmt.Config.1.ReplenishStartTime    flexoran-5gnr pm-manager pm-mgmt pm-mgmt-instance 0 ReplenishBeginTime    2001-01-01T00:00:00    2001-01-01T00:00:00-00:00    dateTime   0
Set_Value_FAP_PerfMgmt_Config_1_ReplenishStartTime2         FAP.PerfMgmt.Config.1.ReplenishStartTime    flexoran-5gnr pm-manager pm-mgmt pm-mgmt-instance 0 ReplenishBeginTime    2025-12-01T12:12:59    2025-12-01T12:12:59-00:00    dateTime   0
Set_Value_FAP_PerfMgmt_Config_1_ReplenishStartTime3         FAP.PerfMgmt.Config.1.ReplenishStartTime    flexoran-5gnr pm-manager pm-mgmt pm-mgmt-instance 0 ReplenishBeginTime    2025-12-01T12:12:59Z    2025-12-01T12:12:59+00:00    dateTime   0
Set_Value_FAP_PerfMgmt_Config_1_URL1                        FAP.PerfMgmt.Config.1.URL    flexoran-5gnr pm-manager pm-mgmt pm-mgmt-instance 0 URL    confdValue    confdValue    string(256)    0
Set_Value_FAP_PerfMgmt_Config_1_URL2                        FAP.PerfMgmt.Config.1.URL    flexoran-5gnr pm-manager pm-mgmt pm-mgmt-instance 0 URL    a    a    string(256)    0
#Set_Value_FAP_PerfMgmt_Config_1_URL3                        FAP.PerfMgmt.Config.1.URL    flexoran-5gnr pm-manager pm-mgmt pm-mgmt-instance 0 URL    ${string_256}    ${string_256}    string(256)    0
Set_Value_FAP_PerfMgmt_Config_1_Username1                   FAP.PerfMgmt.Config.1.Username    flexoran-5gnr pm-manager pm-mgmt pm-mgmt-instance 0 Username    confdValue    confdValue    string(256)    0
Set_Value_FAP_PerfMgmt_Config_1_Username2                   FAP.PerfMgmt.Config.1.Username    flexoran-5gnr pm-manager pm-mgmt pm-mgmt-instance 0 Username    a    a    string(256)    0
#Set_Value_FAP_PerfMgmt_Config_1_Username3                   FAP.PerfMgmt.Config.1.Username    flexoran-5gnr pm-manager pm-mgmt pm-mgmt-instance 0 Username    ${string_256}    ${string_256}    string(256)    0

# FAP -> SCMgmt
Set_Value_FAP_SCMgmt_Config_1_CUPort                        FAP.SCMgmt.Config.1.CUPort    flexoran-5gnr sc-manager BaseParams CUPort    confdValue    confdValue    uint16    0
Set_Value_FAP_SCMgmt_Config_1_DUPort                        FAP.SCMgmt.Config.1.DUPort    flexoran-5gnr sc-manager BaseParams DUPort    confdValue    confdValue    uint16    0
Set_Value_FAP_SCMgmt_Config_1_MaxUEs1                       FAP.SCMgmt.Config.1.MaxUEs    flexoran-5gnr sc-manager BaseParams MaxUEs    confdValue    confdValue    unsignedInt    0
Set_Value_FAP_SCMgmt_Config_1_MaxUEs2                       FAP.SCMgmt.Config.1.MaxUEs    flexoran-5gnr sc-manager BaseParams MaxUEs    0    0    unsignedInt    0
# not confirmed
#Set_Value_FAP_SCMgmt_Config_1_MaxUEs3                       FAP.SCMgmt.Config.1.MaxUEs    flexoran-5gnr sc-manager BaseParams MaxUEs    4294967295    4294967295    unsignedInt    0
Set_Value_FAP_SCMgmt_Config_1_P2PNEMode1                    FAP.SCMgmt.Config.1.P2PNEMode    flexoran-5gnr sc-manager BaseParams P2PNEMode    0    Triggering    unsignedInt    0
Set_Value_FAP_SCMgmt_Config_1_P2PNEMode2                    FAP.SCMgmt.Config.1.P2PNEMode    flexoran-5gnr sc-manager BaseParams P2PNEMode    1    Triggered    unsignedInt    0
Set_Value_FAP_SCMgmt_Config_1_P2PNEMode3                    FAP.SCMgmt.Config.1.P2PNEMode    flexoran-5gnr sc-manager BaseParams P2PNEMode    2    BothReport    unsignedInt    0
Set_Value_FAP_SCMgmt_Config_1_SCDatePeriod1                 FAP.SCMgmt.Config.1.SCDatePeriod    flexoran-5gnr sc-manager BaseParams SCDatePeriod    confdValue    confdValue    string    0
Set_Value_FAP_SCMgmt_Config_1_SCDatePeriod2                 FAP.SCMgmt.Config.1.SCDatePeriod    flexoran-5gnr sc-manager BaseParams SCDatePeriod    2020/1/1-2023/12/31    2020/1/1-2023/12/31    string    0
Set_Value_FAP_SCMgmt_Config_1_SCEnable1                     FAP.SCMgmt.Config.1.SCEnable    flexoran-5gnr sc-manager BaseParams SCEnable    0    false    boolean    0
Set_Value_FAP_SCMgmt_Config_1_SCEnable2                     FAP.SCMgmt.Config.1.SCEnable    flexoran-5gnr sc-manager BaseParams SCEnable    1    true    boolean    0
Set_Value_FAP_SCMgmt_Config_1_SCIPAddress                   FAP.SCMgmt.Config.1.SCIPAddress    flexoran-5gnr sc-manager BaseParams SCIPAddress    confdValue    confdValue    string(64)    0
Set_Value_FAP_SCMgmt_Config_1_SCLoginID                     FAP.SCMgmt.Config.1.SCLoginID    flexoran-5gnr sc-manager BaseParams SCGID     confdValue    confdValue    string(256)    0
Set_Value_FAP_SCMgmt_Config_1_SCMgrIP                       FAP.SCMgmt.Config.1.SCMgrIP    flexoran-5gnr sc-manager BaseParams SCMgrIP     confdValue    confdValue    string(64)    0
Set_Value_FAP_SCMgmt_Config_1_SCNCGIList1    FAP.SCMgmt.Config.1.SCNCGIList    flexoran-5gnr sc-manager BaseParams SCNCGIList     46000-107909121,46000-107909122    46000-107909121,46000-107909122    string    0
Set_Value_FAP_SCMgmt_Config_1_SCNCGIList2    FAP.SCMgmt.Config.1.SCNCGIList    flexoran-5gnr sc-manager BaseParams SCNCGIList     46000-107909121    46000-107909121    string    0

Set_Value_FAP_SCMgmt_Config_1_SCPassword1    FAP.SCMgmt.Config.1.SCPassword    flexoran-5gnr sc-manager BaseParams SCPassword    123456    123456    string(256)    0
Set_Value_FAP_SCMgmt_Config_1_SCPassword2    FAP.SCMgmt.Config.1.SCPassword    flexoran-5gnr sc-manager BaseParams SCPassword    123abc,    123abc,    string(256)    0
Set_Value_FAP_SCMgmt_Config_1_SCPort      FAP.SCMgmt.Config.1.SCPort    flexoran-5gnr sc-manager BaseParams SCPort     confdValue    confdValue    string    0


Set_Value_FAP_SCMgmt_Config_1_SCSamplingBeginTime1    FAP.SCMgmt.Config.1.SCSamplingBeginTime    flexoran-5gnr sc-manager BaseParams SCSamplingBeginTime     confdValue    confdValue    dateTime    0
Set_Value_FAP_SCMgmt_Config_1_SCSamplingBeginTime2    FAP.SCMgmt.Config.1.SCSamplingBeginTime    flexoran-5gnr sc-manager BaseParams SCSamplingBeginTime     2025-12-01T12:12:59    2025-12-01T12:12:59-00:00    dateTime    0
Set_Value_FAP_SCMgmt_Config_1_SCSamplingEndTime1    FAP.SCMgmt.Config.1.SCSamplingEndTime    flexoran-5gnr sc-manager BaseParams SCSamplingEndTime     confdValue    confdValue    dateTime    0
Set_Value_FAP_SCMgmt_Config_1_SCSamplingEndTime2    FAP.SCMgmt.Config.1.SCSamplingEndTime    flexoran-5gnr sc-manager BaseParams SCSamplingEndTime     2025-12-01T12:12:59    2025-12-01T12:12:59-00:00    dateTime    0
Set_Value_FAP_SCMgmt_Config_1_SCSamplingTimeType1    FAP.SCMgmt.Config.1.SCSamplingTimeType    flexoran-5gnr sc-manager BaseParams SCSamplingTimeType     0    Continuous    dateTime    0
Set_Value_FAP_SCMgmt_Config_1_SCSamplingTimeType2    FAP.SCMgmt.Config.1.SCSamplingTimeType    flexoran-5gnr sc-manager BaseParams SCSamplingTimeType     1    Periodic    dateTime    0
Set_Value_FAP_SCMgmt_Config_1_SCSamplingTimeType3    FAP.SCMgmt.Config.1.SCSamplingTimeType    flexoran-5gnr sc-manager BaseParams SCSamplingTimeType     2    BothSupport    dateTime    0
Set_Value_FAP_SCMgmt_Config_1_SCTimePeriod1    FAP.SCMgmt.Config.1.SCTimePeriod1    flexoran-5gnr sc-manager BaseParams SCTimePeriod1    confdValue    confdValue    string    0
Set_Value_FAP_SCMgmt_Config_1_SCTimePeriod2    FAP.SCMgmt.Config.1.SCTimePeriod2    flexoran-5gnr sc-manager BaseParams SCTimePeriod2    confdValue    confdValue    string    0
Set_Value_FAP_SCMgmt_Config_1_SCTimePeriod3    FAP.SCMgmt.Config.1.SCTimePeriod3    flexoran-5gnr sc-manager BaseParams SCTimePeriod3    confdValue    confdValue    string    0
Set_Value_FAP_SCMgmt_Config_1_SCTimePeriod4    FAP.SCMgmt.Config.1.SCTimePeriod4    flexoran-5gnr sc-manager BaseParams SCTimePeriod4    confdValue    confdValue    string    0
Set_Value_FAP_SCMgmt_Config_1_SCTimePeriod5    FAP.SCMgmt.Config.1.SCTimePeriod5    flexoran-5gnr sc-manager BaseParams SCTimePeriod5    confdValue    confdValue    string    0
# not confirmed
#Set_Value_FAP_SCMgmt_Config_1_SamplePeriod1    FAP.SCMgmt.Config.1.SamplePeriod    flexoran-5gnr sc-manager BaseParams SamplePeriod    confdValue    confdValue    unsignedInt    0
#Set_Value_FAP_SCMgmt_Config_1_SamplePeriod2    FAP.SCMgmt.Config.1.SamplePeriod    flexoran-5gnr sc-manager BaseParams SamplePeriod    1    1min    unsignedInt    0
#Set_Value_FAP_SCMgmt_Config_1_SamplePeriod3    FAP.SCMgmt.Config.1.SamplePeriod    flexoran-5gnr sc-manager BaseParams SamplePeriod    6    6min    unsignedInt    0
#Set_Value_FAP_SCMgmt_Config_1_SamplePeriod4    FAP.SCMgmt.Config.1.SamplePeriod    flexoran-5gnr sc-manager BaseParams SamplePeriod    10    10s    unsignedInt    0
#Set_Value_FAP_SCMgmt_Config_1_SamplePeriod5    FAP.SCMgmt.Config.1.SamplePeriod    flexoran-5gnr sc-manager BaseParams SamplePeriod    2048    2048ms    unsignedInt    0
#Set_Value_FAP_SCMgmt_Config_1_SamplePeriod6    FAP.SCMgmt.Config.1.SamplePeriod    flexoran-5gnr sc-manager BaseParams SamplePeriod    5120    5120ms    unsignedInt    0
Set_Value_FAP_SCMgmt_Config_1_UuAllEnable1    FAP.SCMgmt.Config.1.UuAllEnable    flexoran-5gnr sc-manager BaseParams UuAllEnable    0    false    boolean    0
Set_Value_FAP_SCMgmt_Config_1_UuAllEnable2    FAP.SCMgmt.Config.1.UuAllEnable    flexoran-5gnr sc-manager BaseParams UuAllEnable    1    true    boolean     0
Set_Value_FAP_SCMgmt_Config_1_UuCounterCheckEnable1    FAP.SCMgmt.Config.1.UuCounterCheckEnable    flexoran-5gnr sc-manager UuInterface UuCounterCheckEnable    0    false    boolean    0
Set_Value_FAP_SCMgmt_Config_1_UuCounterCheckEnable2    FAP.SCMgmt.Config.1.UuCounterCheckEnable    flexoran-5gnr sc-manager UuInterface UuCounterCheckEnable    1    true    boolean    0
Set_Value_FAP_SCMgmt_Config_1_UuCounterCheckResponseEnable1    FAP.SCMgmt.Config.1.UuCounterCheckResponseEnable    flexoran-5gnr sc-manager UuInterface UuCounterCheckResponseEnable    0    false    boolean    0
Set_Value_FAP_SCMgmt_Config_1_UuCounterCheckResponseEnable2    FAP.SCMgmt.Config.1.UuCounterCheckResponseEnable    flexoran-5gnr sc-manager UuInterface UuCounterCheckResponseEnable    1    true    boolean    0
Set_Value_FAP_SCMgmt_Config_1_UuDLInformationTransferEnable1    FAP.SCMgmt.Config.1.UuDLInformationTransferEnable    flexoran-5gnr sc-manager UuInterface UuDLInformationTransferEnable     0    false    boolean    0
Set_Value_FAP_SCMgmt_Config_1_UuDLInformationTransferEnable2    FAP.SCMgmt.Config.1.UuDLInformationTransferEnable    flexoran-5gnr sc-manager UuInterface UuDLInformationTransferEnable     1    true    boolean    0
Set_Value_FAP_SCMgmt_Config_1_UuEnable1    FAP.SCMgmt.Config.1.UuEnable    flexoran-5gnr sc-manager BaseParams UuEnable    0    false    boolean    0
Set_Value_FAP_SCMgmt_Config_1_UuEnable2    FAP.SCMgmt.Config.1.UuEnable    flexoran-5gnr sc-manager BaseParams UuEnable    1    true    boolean    0
Set_Value_FAP_SCMgmt_Config_1_UuExtendAllEnable1    FAP.SCMgmt.Config.1.UuExtendAllEnable    flexoran-5gnr sc-manager BaseParams UuExtendAllEnable    0    false    boolean    0
Set_Value_FAP_SCMgmt_Config_1_UuExtendAllEnable2    FAP.SCMgmt.Config.1.UuExtendAllEnable    flexoran-5gnr sc-manager BaseParams UuExtendAllEnable    1    true    boolean    0
Set_Value_FAP_SCMgmt_Config_1_UuExtendCQIEnable1    FAP.SCMgmt.Config.1.UuExtendCQIEnable    flexoran-5gnr sc-manager UuExtendInterface UuExtendCQIEnable    0    false    boolean    0
Set_Value_FAP_SCMgmt_Config_1_UuExtendCQIEnable2    FAP.SCMgmt.Config.1.UuExtendCQIEnable    flexoran-5gnr sc-manager UuExtendInterface UuExtendCQIEnable    1    true    boolean    0
Set_Value_FAP_SCMgmt_Config_1_UuExtendDtchPrbAssnDlEnable1    FAP.SCMgmt.Config.1.UuExtendDtchPrbAssnDlEnable    flexoran-5gnr sc-manager UuExtendInterface UuExtendDtchPrbAssnDlEnable    0    false    boolean    0
Set_Value_FAP_SCMgmt_Config_1_UuExtendDtchPrbAssnDlEnable2    FAP.SCMgmt.Config.1.UuExtendDtchPrbAssnDlEnable    flexoran-5gnr sc-manager UuExtendInterface UuExtendDtchPrbAssnDlEnable    1    true    boolean    0
Set_Value_FAP_SCMgmt_Config_1_UuExtendDtchPrbAssnUlEnable1    FAP.SCMgmt.Config.1.UuExtendDtchPrbAssnUlEnable    flexoran-5gnr sc-manager UuExtendInterface UuExtendDtchPrbAssnUlEnable    0    false    boolean    0
Set_Value_FAP_SCMgmt_Config_1_UuExtendDtchPrbAssnUlEnable2    FAP.SCMgmt.Config.1.UuExtendDtchPrbAssnUlEnable    flexoran-5gnr sc-manager UuExtendInterface UuExtendDtchPrbAssnUlEnable    1    true    boolean    0
Set_Value_FAP_SCMgmt_Config_1_UuExtendDtchPrbTotDlEnable1    FAP.SCMgmt.Config.1.UuExtendDtchPrbTotDlEnable    flexoran-5gnr sc-manager UuExtendInterface UuExtendDtchPrbTotDlEnable    0    false    boolean    0
Set_Value_FAP_SCMgmt_Config_1_UuExtendDtchPrbTotDlEnable2    FAP.SCMgmt.Config.1.UuExtendDtchPrbTotDlEnable    flexoran-5gnr sc-manager UuExtendInterface UuExtendDtchPrbTotDlEnable    1    true    boolean    0
Set_Value_FAP_SCMgmt_Config_1_UuExtendDtchPrbTotUlEnable1    FAP.SCMgmt.Config.1.UuExtendDtchPrbTotUlEnable    flexoran-5gnr sc-manager UuExtendInterface UuExtendDtchPrbTotUlEnable    0    false    boolean    0
Set_Value_FAP_SCMgmt_Config_1_UuExtendDtchPrbTotUlEnable2    FAP.SCMgmt.Config.1.UuExtendDtchPrbTotUlEnable    flexoran-5gnr sc-manager UuExtendInterface UuExtendDtchPrbTotUlEnable    1    true    boolean    0
Set_Value_FAP_SCMgmt_Config_1_UuExtendEnable1    FAP.SCMgmt.Config.1.UuExtendEnable    flexoran-5gnr sc-manager BaseParams UuExtendEnable    0    false    boolean    0
Set_Value_FAP_SCMgmt_Config_1_UuExtendEnable2    FAP.SCMgmt.Config.1.UuExtendEnable    flexoran-5gnr sc-manager BaseParams UuExtendEnable    1    true    boolean    0
Set_Value_FAP_SCMgmt_Config_1_UuExtendgNBReceivedInterfereEnable1    FAP.SCMgmt.Config.1.UuExtendgNBReceivedInterfereEnable    flexoran-5gnr sc-manager UuExtendInterface UuExtendgNBReceivedInterfereEnable    0    false    boolean    0
Set_Value_FAP_SCMgmt_Config_1_UuExtendgNBReceivedInterfereEnable2    FAP.SCMgmt.Config.1.UuExtendgNBReceivedInterfereEnable    flexoran-5gnr sc-manager UuExtendInterface UuExtendgNBReceivedInterfereEnable    1    true    boolean    0
Set_Value_FAP_SCMgmt_Config_1_UuExtendPHREnable1    FAP.SCMgmt.Config.1.UuExtendPHREnable    flexoran-5gnr sc-manager UuExtendInterface UuExtendPHREnable    0    false    boolean    0
Set_Value_FAP_SCMgmt_Config_1_UuExtendPHREnable2    FAP.SCMgmt.Config.1.UuExtendPHREnable    flexoran-5gnr sc-manager UuExtendInterface UuExtendPHREnable    1    true    boolean    0
Set_Value_FAP_SCMgmt_Config_1_UuExtendTAEnable1    FAP.SCMgmt.Config.1.UuExtendTAEnable    flexoran-5gnr sc-manager UuExtendInterface UuExtendTAEnable    0    false    boolean    0
Set_Value_FAP_SCMgmt_Config_1_UuExtendTAEnable2    FAP.SCMgmt.Config.1.UuExtendTAEnable    flexoran-5gnr sc-manager UuExtendInterface UuExtendTAEnable    1    true    boolean    0
Set_Value_FAP_SCMgmt_Config_1_UuExtendULSINREnable1    FAP.SCMgmt.Config.1.UuExtendULSINREnable    flexoran-5gnr sc-manager UuExtendInterface UuExtendULSINREnable    0    false    boolean    0
Set_Value_FAP_SCMgmt_Config_1_UuExtendULSINREnable2    FAP.SCMgmt.Config.1.UuExtendULSINREnable    flexoran-5gnr sc-manager UuExtendInterface UuExtendULSINREnable    1    true    boolean    0
Set_Value_FAP_SCMgmt_Config_1_UuLocationMeasurementIndicationEnable1    FAP.SCMgmt.Config.1.UuLocationMeasurementIndicationEnable    flexoran-5gnr sc-manager UuInterface UuLocationMeasurementIndicationEnable    0    false    boolean    0
Set_Value_FAP_SCMgmt_Config_1_UuLocationMeasurementIndicationEnable2    FAP.SCMgmt.Config.1.UuLocationMeasurementIndicationEnable    flexoran-5gnr sc-manager UuInterface UuLocationMeasurementIndicationEnable    1    true    boolean    0
Set_Value_FAP_SCMgmt_Config_1_UuMeasurementReportEnable1    FAP.SCMgmt.Config.1.UuMeasurementReportEnable    flexoran-5gnr sc-manager UuInterface UuMeasurementReportEnable    0    false    boolean    0
Set_Value_FAP_SCMgmt_Config_1_UuMeasurementReportEnable2    FAP.SCMgmt.Config.1.UuMeasurementReportEnable    flexoran-5gnr sc-manager UuInterface UuMeasurementReportEnable    1    true    boolean    0
Set_Value_FAP_SCMgmt_Config_1_UuMobilityFromNRCommandEnable1    FAP.SCMgmt.Config.1.UuMobilityFromNRCommandEnable    flexoran-5gnr sc-manager UuInterface UuMobilityFromNRCommandEnable    0    false    boolean    0
Set_Value_FAP_SCMgmt_Config_1_UuMobilityFromNRCommandEnable2    FAP.SCMgmt.Config.1.UuMobilityFromNRCommandEnable    flexoran-5gnr sc-manager UuInterface UuMobilityFromNRCommandEnable    1    true    boolean    0
Set_Value_FAP_SCMgmt_Config_1_UuRRCReconfigurationCompleteEnable1    FAP.SCMgmt.Config.1.UuRRCReconfigurationCompleteEnable    flexoran-5gnr sc-manager UuInterface UuRRCReconfigurationCompleteEnable    0    false    boolean    0
Set_Value_FAP_SCMgmt_Config_1_UuRRCReconfigurationCompleteEnable2    FAP.SCMgmt.Config.1.UuRRCReconfigurationCompleteEnable    flexoran-5gnr sc-manager UuInterface UuRRCReconfigurationCompleteEnable    1    true    boolean    0
Set_Value_FAP_SCMgmt_Config_1_UuRRCReconfigurationEnable1    FAP.SCMgmt.Config.1.UuRRCReconfigurationEnable    flexoran-5gnr sc-manager UuInterface UuRRCReconfigurationEnable    0    false    boolean    0
Set_Value_FAP_SCMgmt_Config_1_UuRRCReconfigurationEnable2    FAP.SCMgmt.Config.1.UuRRCReconfigurationEnable    flexoran-5gnr sc-manager UuInterface UuRRCReconfigurationEnable    1    true    boolean    0
Set_Value_FAP_SCMgmt_Config_1_UuRRCReestablishmentCompleteEnable1    FAP.SCMgmt.Config.1.UuRRCReestablishmentCompleteEnable    flexoran-5gnr sc-manager UuInterface UuRRCReestablishmentCompleteEnable    0    false    boolean    0
Set_Value_FAP_SCMgmt_Config_1_UuRRCReestablishmentCompleteEnable2    FAP.SCMgmt.Config.1.UuRRCReestablishmentCompleteEnable    flexoran-5gnr sc-manager UuInterface UuRRCReestablishmentCompleteEnable    1    true    boolean    0
Set_Value_FAP_SCMgmt_Config_1_UuRRCReestablishmentEnable1    FAP.SCMgmt.Config.1.UuRRCReestablishmentEnable    flexoran-5gnr sc-manager UuInterface UuRRCReestablishmentEnable    0    false    boolean    0
Set_Value_FAP_SCMgmt_Config_1_UuRRCReestablishmentEnable2    FAP.SCMgmt.Config.1.UuRRCReestablishmentEnable    flexoran-5gnr sc-manager UuInterface UuRRCReestablishmentEnable    1    true    boolean    0
Set_Value_FAP_SCMgmt_Config_1_UuRRCReestablishmentRequestEnable1    FAP.SCMgmt.Config.1.UuRRCReestablishmentRequestEnable    flexoran-5gnr sc-manager UuInterface UuRRCReestablishmentRequestEnable    0    false    boolean    0
Set_Value_FAP_SCMgmt_Config_1_UuRRCReestablishmentRequestEnable2    FAP.SCMgmt.Config.1.UuRRCReestablishmentRequestEnable    flexoran-5gnr sc-manager UuInterface UuRRCReestablishmentRequestEnable    1    true    boolean    0
Set_Value_FAP_SCMgmt_Config_1_UuRRCRejectEnable1    FAP.SCMgmt.Config.1.UuRRCRejectEnable    flexoran-5gnr sc-manager UuInterface UuRRCRejectEnable    0    false    boolean    0
Set_Value_FAP_SCMgmt_Config_1_UuRRCRejectEnable2    FAP.SCMgmt.Config.1.UuRRCRejectEnable    flexoran-5gnr sc-manager UuInterface UuRRCRejectEnable    1    true    boolean    0
Set_Value_FAP_SCMgmt_Config_1_UuRRCReleaseEnable1    FAP.SCMgmt.Config.1.UuRRCReleaseEnable    flexoran-5gnr sc-manager UuInterface UuRRCReleaseEnable    0    false    boolean    0
Set_Value_FAP_SCMgmt_Config_1_UuRRCReleaseEnable2    FAP.SCMgmt.Config.1.UuRRCReleaseEnable    flexoran-5gnr sc-manager UuInterface UuRRCReleaseEnable    1    true    boolean    0
Set_Value_FAP_SCMgmt_Config_1_UuRRCResumeCompleteEnable1    FAP.SCMgmt.Config.1.UuRRCResumeCompleteEnable    flexoran-5gnr sc-manager UuInterface UuRRCResumeCompleteEnable    0    false    boolean    0
Set_Value_FAP_SCMgmt_Config_1_UuRRCResumeCompleteEnable2    FAP.SCMgmt.Config.1.UuRRCResumeCompleteEnable    flexoran-5gnr sc-manager UuInterface UuRRCResumeCompleteEnable    1    true    boolean    0
Set_Value_FAP_SCMgmt_Config_1_UuRRCResumeEnable1    FAP.SCMgmt.Config.1.UuRRCResumeEnable    flexoran-5gnr sc-manager UuInterface UuRRCResumeEnable    0    false    boolean    0
Set_Value_FAP_SCMgmt_Config_1_UuRRCResumeEnable2    FAP.SCMgmt.Config.1.UuRRCResumeEnable    flexoran-5gnr sc-manager UuInterface UuRRCResumeEnable    1    true    boolean    0
Set_Value_FAP_SCMgmt_Config_1_UuRRCResumeRequestEnable2    FAP.SCMgmt.Config.1.UuRRCResumeRequestEnable    flexoran-5gnr sc-manager UuInterface UuRRCResumeRequestEnable    0    false    boolean    0
Set_Value_FAP_SCMgmt_Config_1_UuRRCResumeRequestEnable1    FAP.SCMgmt.Config.1.UuRRCResumeRequestEnable    flexoran-5gnr sc-manager UuInterface UuRRCResumeRequestEnable    1    true    boolean    0
Set_Value_FAP_SCMgmt_Config_1_UuRRCSetupCompleteEnable1    FAP.SCMgmt.Config.1.UuRRCSetupCompleteEnable    flexoran-5gnr sc-manager UuInterface UuRRCSetupCompleteEnable    0    false    boolean    0
Set_Value_FAP_SCMgmt_Config_1_UuRRCSetupCompleteEnable2    FAP.SCMgmt.Config.1.UuRRCSetupCompleteEnable    flexoran-5gnr sc-manager UuInterface UuRRCSetupCompleteEnable    1    true    boolean    0
Set_Value_FAP_SCMgmt_Config_1_UuRRCSetupEnable1    FAP.SCMgmt.Config.1.UuRRCSetupEnable    flexoran-5gnr sc-manager UuInterface UuRRCSetupEnable    0    false    boolean    0
Set_Value_FAP_SCMgmt_Config_1_UuRRCSetupEnable2    FAP.SCMgmt.Config.1.UuRRCSetupEnable    flexoran-5gnr sc-manager UuInterface UuRRCSetupEnable    1    true    boolean    0
Set_Value_FAP_SCMgmt_Config_1_UuRRCSetupRequestEnable1    FAP.SCMgmt.Config.1.UuRRCSetupRequestEnable    flexoran-5gnr sc-manager UuInterface UuRRCSetupRequestEnable    0    false    boolean    0
Set_Value_FAP_SCMgmt_Config_1_UuRRCSetupRequestEnable2    FAP.SCMgmt.Config.1.UuRRCSetupRequestEnable    flexoran-5gnr sc-manager UuInterface UuRRCSetupRequestEnable    1    true    boolean    0
Set_Value_FAP_SCMgmt_Config_1_UuSCGFailureInformationNREnable1    FAP.SCMgmt.Config.1.UuSCGFailureInformationNREnable    flexoran-5gnr sc-manager UuInterface UuSCGFailureInformationNREnable    0    false    boolean    0
Set_Value_FAP_SCMgmt_Config_1_UuSCGFailureInformationNREnable2    FAP.SCMgmt.Config.1.UuSCGFailureInformationNREnable    flexoran-5gnr sc-manager UuInterface UuSCGFailureInformationNREnable    1    true    boolean    0
Set_Value_FAP_SCMgmt_Config_1_UuSecurityModeCommandEnable1    FAP.SCMgmt.Config.1.UuSecurityModeCommandEnable    flexoran-5gnr sc-manager UuInterface UuSecurityModeCommandEnable    0    false    boolean    0
Set_Value_FAP_SCMgmt_Config_1_UuSecurityModeCommandEnable2    FAP.SCMgmt.Config.1.UuSecurityModeCommandEnable    flexoran-5gnr sc-manager UuInterface UuSecurityModeCommandEnable    1    true    boolean    0
Set_Value_FAP_SCMgmt_Config_1_UuSecurityModeCompleteEnable1    FAP.SCMgmt.Config.1.UuSecurityModeCompleteEnable    flexoran-5gnr sc-manager UuInterface UuSecurityModeCompleteEnable    0    false    boolean    0
Set_Value_FAP_SCMgmt_Config_1_UuSecurityModeCompleteEnable2    FAP.SCMgmt.Config.1.UuSecurityModeCompleteEnable    flexoran-5gnr sc-manager UuInterface UuSecurityModeCompleteEnable    1    true    boolean    0
Set_Value_FAP_SCMgmt_Config_1_UuSecurityModeFailureEnable1    FAP.SCMgmt.Config.1.UuSecurityModeFailureEnable    flexoran-5gnr sc-manager UuInterface UuSecurityModeFailureEnable    0    false    boolean    0
Set_Value_FAP_SCMgmt_Config_1_UuSecurityModeFailureEnable2    FAP.SCMgmt.Config.1.UuSecurityModeFailureEnable    flexoran-5gnr sc-manager UuInterface UuSecurityModeFailureEnable    1    true    boolean    0
Set_Value_FAP_SCMgmt_Config_1_UuUEAssistanceInformationEnable1    FAP.SCMgmt.Config.1.UuUEAssistanceInformationEnable    flexoran-5gnr sc-manager UuInterface UuUEAssistanceInformationEnable    0    false    boolean    0
Set_Value_FAP_SCMgmt_Config_1_UuUEAssistanceInformationEnable2    FAP.SCMgmt.Config.1.UuUEAssistanceInformationEnable    flexoran-5gnr sc-manager UuInterface UuUEAssistanceInformationEnable    1    true    boolean    0
Set_Value_FAP_SCMgmt_Config_1_UuUECapabilityEnquiryEnable1    FAP.SCMgmt.Config.1.UuUECapabilityEnquiryEnable    flexoran-5gnr sc-manager UuInterface UuUECapabilityEnquiryEnable    0    false    boolean    0
Set_Value_FAP_SCMgmt_Config_1_UuUECapabilityEnquiryEnable2    FAP.SCMgmt.Config.1.UuUECapabilityEnquiryEnable    flexoran-5gnr sc-manager UuInterface UuUECapabilityEnquiryEnable    1    true    boolean    0
Set_Value_FAP_SCMgmt_Config_1_UuUECapabilityInformationEnable1    FAP.SCMgmt.Config.1.UuUECapabilityInformationEnable    flexoran-5gnr sc-manager UuInterface UuUECapabilityInformationEnable    0    false    boolean    0
Set_Value_FAP_SCMgmt_Config_1_UuUECapabilityInformationEnable2    FAP.SCMgmt.Config.1.UuUECapabilityInformationEnable    flexoran-5gnr sc-manager UuInterface UuUECapabilityInformationEnable    1    true    boolean    0
Set_Value_FAP_SCMgmt_Config_1_UuULInformationTransferEnable1    FAP.SCMgmt.Config.1.UuULInformationTransferEnable    flexoran-5gnr sc-manager UuInterface UuULInformationTransferEnable    0    false    boolean    0
Set_Value_FAP_SCMgmt_Config_1_UuULInformationTransferEnable2    FAP.SCMgmt.Config.1.UuULInformationTransferEnable    flexoran-5gnr sc-manager UuInterface UuULInformationTransferEnable    1    true    boolean    0
Set_Value_FAP_SCMgmt_Config_1_X2AllEnable1    FAP.SCMgmt.Config.1.X2AllEnable    flexoran-5gnr sc-manager BaseParams X2AllEnable    0    false    boolean    0
Set_Value_FAP_SCMgmt_Config_1_X2AllEnable2    FAP.SCMgmt.Config.1.X2AllEnable    flexoran-5gnr sc-manager BaseParams X2AllEnable    1    true    boolean    0
Set_Value_FAP_SCMgmt_Config_1_X2Enable1    FAP.SCMgmt.Config.1.X2Enable    flexoran-5gnr sc-manager BaseParams X2Enable    0    false    boolean    0
Set_Value_FAP_SCMgmt_Config_1_X2Enable2    FAP.SCMgmt.Config.1.X2Enable    flexoran-5gnr sc-manager BaseParams X2Enable    1    true    boolean    0
Set_Value_FAP_SCMgmt_Config_1_X2EN-DCCELLACTIVATIONFAILUREEnable1    FAP.SCMgmt.Config.1.X2EN-DCCELLACTIVATIONFAILUREEnable    flexoran-5gnr sc-manager X2Interface X2EN-DCCELLACTIVATIONFAILUREEnable    0    false    boolean    0
Set_Value_FAP_SCMgmt_Config_1_X2EN-DCCELLACTIVATIONFAILUREEnable2    FAP.SCMgmt.Config.1.X2EN-DCCELLACTIVATIONFAILUREEnable    flexoran-5gnr sc-manager X2Interface X2EN-DCCELLACTIVATIONFAILUREEnable    1    true    boolean    0
Set_Value_FAP_SCMgmt_Config_1_X2EN-DCCELLACTIVATIONREQUESTEnable1    FAP.SCMgmt.Config.1.X2EN-DCCELLACTIVATIONREQUESTEnable    flexoran-5gnr sc-manager X2Interface X2EN-DCCELLACTIVATIONREQUESTEnable    0    false    boolean    0
Set_Value_FAP_SCMgmt_Config_1_X2EN-DCCELLACTIVATIONREQUESTEnable2    FAP.SCMgmt.Config.1.X2EN-DCCELLACTIVATIONREQUESTEnable    flexoran-5gnr sc-manager X2Interface X2EN-DCCELLACTIVATIONREQUESTEnable    1    true    boolean    0
Set_Value_FAP_SCMgmt_Config_1_X2EN-DCCELLACTIVATIONRESPONSEEnable1    FAP.SCMgmt.Config.1.X2EN-DCCELLACTIVATIONRESPONSEEnable    flexoran-5gnr sc-manager X2Interface X2EN-DCCELLACTIVATIONRESPONSEEnable    0    false    boolean    0
Set_Value_FAP_SCMgmt_Config_1_X2EN-DCCELLACTIVATIONRESPONSEEnable2    FAP.SCMgmt.Config.1.X2EN-DCCELLACTIVATIONRESPONSEEnable    flexoran-5gnr sc-manager X2Interface X2EN-DCCELLACTIVATIONRESPONSEEnable    1    true    boolean    0
Set_Value_FAP_SCMgmt_Config_1_X2EN-DCCONFIGURATIONUPDATEACKNOWLEDGEEnable1    FAP.SCMgmt.Config.1.X2EN-DCCONFIGURATIONUPDATEACKNOWLEDGEEnable    flexoran-5gnr sc-manager X2Interface X2EN-DCCONFIGURATIONUPDATEACKNOWLEDGEEnable    0    false    boolean    0
Set_Value_FAP_SCMgmt_Config_1_X2EN-DCCONFIGURATIONUPDATEACKNOWLEDGEEnable2    FAP.SCMgmt.Config.1.X2EN-DCCONFIGURATIONUPDATEACKNOWLEDGEEnable    flexoran-5gnr sc-manager X2Interface X2EN-DCCONFIGURATIONUPDATEACKNOWLEDGEEnable    1    true    boolean    0
Set_Value_FAP_SCMgmt_Config_1_X2EN-DCCONFIGURATIONUPDATEEnable1    FAP.SCMgmt.Config.1.X2EN-DCCONFIGURATIONUPDATEEnable    flexoran-5gnr sc-manager X2Interface X2EN-DCCONFIGURATIONUPDATEEnable    0    false    boolean    0
Set_Value_FAP_SCMgmt_Config_1_X2EN-DCCONFIGURATIONUPDATEEnable2    FAP.SCMgmt.Config.1.X2EN-DCCONFIGURATIONUPDATEEnable    flexoran-5gnr sc-manager X2Interface X2EN-DCCONFIGURATIONUPDATEEnable    1    true    boolean    0
Set_Value_FAP_SCMgmt_Config_1_X2EN-DCCONFIGURATIONUPDATEFAILUREEnable1    FAP.SCMgmt.Config.1.X2EN-DCCONFIGURATIONUPDATEFAILUREEnable    flexoran-5gnr sc-manager X2Interface X2EN-DCCONFIGURATIONUPDATEFAILUREEnable    0    false    boolean    0
Set_Value_FAP_SCMgmt_Config_1_X2EN-DCCONFIGURATIONUPDATEFAILUREEnable2    FAP.SCMgmt.Config.1.X2EN-DCCONFIGURATIONUPDATEFAILUREEnable    flexoran-5gnr sc-manager X2Interface X2EN-DCCONFIGURATIONUPDATEFAILUREEnable    1    true    boolean    0
Set_Value_FAP_SCMgmt_Config_1_X2EN-DCX2SETUPFAILUREEnable1    FAP.SCMgmt.Config.1.X2EN-DCX2SETUPFAILUREEnable    flexoran-5gnr sc-manager X2Interface X2EN-DCX2SETUPFAILUREEnable    0    false    boolean    0
Set_Value_FAP_SCMgmt_Config_1_X2EN-DCX2SETUPFAILUREEnable2    FAP.SCMgmt.Config.1.X2EN-DCX2SETUPFAILUREEnable    flexoran-5gnr sc-manager X2Interface X2EN-DCX2SETUPFAILUREEnable    1    true    boolean    0
Set_Value_FAP_SCMgmt_Config_1_X2EN-DCX2SETUPREQUESTEnable1    FAP.SCMgmt.Config.1.X2EN-DCX2SETUPREQUESTEnable    flexoran-5gnr sc-manager X2Interface X2EN-DCX2SETUPREQUESTEnable    0    false    boolean    0
Set_Value_FAP_SCMgmt_Config_1_X2EN-DCX2SETUPREQUESTEnable2    FAP.SCMgmt.Config.1.X2EN-DCX2SETUPREQUESTEnable    flexoran-5gnr sc-manager X2Interface X2EN-DCX2SETUPREQUESTEnable    1    true    boolean    0
Set_Value_FAP_SCMgmt_Config_1_X2EN-DCX2SETUPRESPONSEEnable1    FAP.SCMgmt.Config.1.X2EN-DCX2SETUPRESPONSEEnable    flexoran-5gnr sc-manager X2Interface X2EN-DCX2SETUPRESPONSEEnable    0    false    boolean    0
Set_Value_FAP_SCMgmt_Config_1_X2EN-DCX2SETUPRESPONSEEnable2    FAP.SCMgmt.Config.1.X2EN-DCX2SETUPRESPONSEEnable    flexoran-5gnr sc-manager X2Interface X2EN-DCX2SETUPRESPONSEEnable    1    true    boolean    0
Set_Value_FAP_SCMgmt_Config_1_X2E-UTRA-NRCELLRESOURCECOORDINATIONREQUESTEnable1    FAP.SCMgmt.Config.1.X2E-UTRA-NRCELLRESOURCECOORDINATIONREQUESTEnable    flexoran-5gnr sc-manager X2Interface X2E-UTRA-NRCELLRESOURCECOORDINATIONREQUESTEnable    0    false    boolean    0
Set_Value_FAP_SCMgmt_Config_1_X2E-UTRA-NRCELLRESOURCECOORDINATIONREQUESTEnable2    FAP.SCMgmt.Config.1.X2E-UTRA-NRCELLRESOURCECOORDINATIONREQUESTEnable    flexoran-5gnr sc-manager X2Interface X2E-UTRA-NRCELLRESOURCECOORDINATIONREQUESTEnable    1    true    boolean    0
Set_Value_FAP_SCMgmt_Config_1_X2E-UTRA-NRCELLRESOURCECOORDINATIONRESPONSEEnable1    FAP.SCMgmt.Config.1.X2E-UTRA-NRCELLRESOURCECOORDINATIONRESPONSEEnable    flexoran-5gnr sc-manager X2Interface X2E-UTRA-NRCELLRESOURCECOORDINATIONRESPONSEEnable    0    false    boolean    0
Set_Value_FAP_SCMgmt_Config_1_X2E-UTRA-NRCELLRESOURCECOORDINATIONRESPONSEEnable2    FAP.SCMgmt.Config.1.X2E-UTRA-NRCELLRESOURCECOORDINATIONRESPONSEEnable    flexoran-5gnr sc-manager X2Interface X2E-UTRA-NRCELLRESOURCECOORDINATIONRESPONSEEnable    1    true    boolean    0
Set_Value_FAP_SCMgmt_Config_1_X2PARTIALRESETCONFIRMEnable1    FAP.SCMgmt.Config.1.X2PARTIALRESETCONFIRMEnable    flexoran-5gnr sc-manager X2Interface X2PARTIALRESETCONFIRMEnable    0    false    boolean    0
Set_Value_FAP_SCMgmt_Config_1_X2PARTIALRESETCONFIRMEnable2    FAP.SCMgmt.Config.1.X2PARTIALRESETCONFIRMEnable    flexoran-5gnr sc-manager X2Interface X2PARTIALRESETCONFIRMEnable    1    true    boolean    0
Set_Value_FAP_SCMgmt_Config_1_X2PARTIALRESETREQUIREDEnable1    FAP.SCMgmt.Config.1.X2PARTIALRESETREQUIREDEnable    flexoran-5gnr sc-manager X2Interface X2PARTIALRESETREQUIREDEnable    0    false    boolean    0
Set_Value_FAP_SCMgmt_Config_1_X2PARTIALRESETREQUIREDEnable2    FAP.SCMgmt.Config.1.X2PARTIALRESETREQUIREDEnable    flexoran-5gnr sc-manager X2Interface X2PARTIALRESETREQUIREDEnable    1    true    boolean    0
Set_Value_FAP_SCMgmt_Config_1_X2RRCTRANSFEREnable1    FAP.SCMgmt.Config.1.X2RRCTRANSFEREnable    flexoran-5gnr sc-manager X2Interface X2RRCTRANSFEREnable    0    false    boolean    0
Set_Value_FAP_SCMgmt_Config_1_X2RRCTRANSFEREnable2    FAP.SCMgmt.Config.1.X2RRCTRANSFEREnable    flexoran-5gnr sc-manager X2Interface X2RRCTRANSFEREnable    1    true    boolean    0
Set_Value_FAP_SCMgmt_Config_1_X2SECONDARYRATDATAUSAGEREPORTEnable1    FAP.SCMgmt.Config.1.X2SECONDARYRATDATAUSAGEREPORTEnable    flexoran-5gnr sc-manager X2Interface X2SECONDARYRATDATAUSAGEREPORTEnable    0    false    boolean    0
Set_Value_FAP_SCMgmt_Config_1_X2SECONDARYRATDATAUSAGEREPORTEnable2    FAP.SCMgmt.Config.1.X2SECONDARYRATDATAUSAGEREPORTEnable    flexoran-5gnr sc-manager X2Interface X2SECONDARYRATDATAUSAGEREPORTEnable    1    true    boolean    0
Set_Value_FAP_SCMgmt_Config_1_X2SGNBACTIVITYNOTIFICATIONEnable1    FAP.SCMgmt.Config.1.X2SGNBACTIVITYNOTIFICATIONEnable    flexoran-5gnr sc-manager X2Interface X2SGNBACTIVITYNOTIFICATIONEnable    0    false    boolean    0
Set_Value_FAP_SCMgmt_Config_1_X2SGNBACTIVITYNOTIFICATIONEnable2    FAP.SCMgmt.Config.1.X2SGNBACTIVITYNOTIFICATIONEnable    flexoran-5gnr sc-manager X2Interface X2SGNBACTIVITYNOTIFICATIONEnable    1    true    boolean    0
Set_Value_FAP_SCMgmt_Config_1_X2SGNBADDITIONREQUESTACKNOWLEDGEEnable1    FAP.SCMgmt.Config.1.X2SGNBADDITIONREQUESTACKNOWLEDGEEnable    flexoran-5gnr sc-manager X2Interface X2SGNBADDITIONREQUESTACKNOWLEDGEEnable    0    false    boolean    0
Set_Value_FAP_SCMgmt_Config_1_X2SGNBADDITIONREQUESTACKNOWLEDGEEnable2    FAP.SCMgmt.Config.1.X2SGNBADDITIONREQUESTACKNOWLEDGEEnable    flexoran-5gnr sc-manager X2Interface X2SGNBADDITIONREQUESTACKNOWLEDGEEnable    1    true    boolean    0
Set_Value_FAP_SCMgmt_Config_1_X2SGNBADDITIONREQUESTEnable1    FAP.SCMgmt.Config.1.X2SGNBADDITIONREQUESTEnable    flexoran-5gnr sc-manager X2Interface X2SGNBADDITIONREQUESTEnable    0    false    boolean    0
Set_Value_FAP_SCMgmt_Config_1_X2SGNBADDITIONREQUESTEnable2    FAP.SCMgmt.Config.1.X2SGNBADDITIONREQUESTEnable    flexoran-5gnr sc-manager X2Interface X2SGNBADDITIONREQUESTEnable    1    true    boolean    0
Set_Value_FAP_SCMgmt_Config_1_X2SGNBADDITIONREQUESTREJECTEnable1    FAP.SCMgmt.Config.1.X2SGNBADDITIONREQUESTREJECTEnable    flexoran-5gnr sc-manager X2Interface X2SGNBADDITIONREQUESTREJECTEnable    0    false    boolean    0
Set_Value_FAP_SCMgmt_Config_1_X2SGNBADDITIONREQUESTREJECTEnable2    FAP.SCMgmt.Config.1.X2SGNBADDITIONREQUESTREJECTEnable    flexoran-5gnr sc-manager X2Interface X2SGNBADDITIONREQUESTREJECTEnable    1    true    boolean    0
Set_Value_FAP_SCMgmt_Config_1_X2SGNBCHANGECONFIRMEnable1    FAP.SCMgmt.Config.1.X2SGNBCHANGECONFIRMEnable    flexoran-5gnr sc-manager X2Interface X2SGNBCHANGECONFIRMEnable    0    false    boolean    0
Set_Value_FAP_SCMgmt_Config_1_X2SGNBCHANGECONFIRMEnable2    FAP.SCMgmt.Config.1.X2SGNBCHANGECONFIRMEnable    flexoran-5gnr sc-manager X2Interface X2SGNBCHANGECONFIRMEnable    1    true    boolean    0
Set_Value_FAP_SCMgmt_Config_1_X2SGNBCHANGEREFUSEEnable1    FAP.SCMgmt.Config.1.X2SGNBCHANGEREFUSEEnable    flexoran-5gnr sc-manager X2Interface X2SGNBCHANGEREFUSEEnable    0    false    boolean    0
Set_Value_FAP_SCMgmt_Config_1_X2SGNBCHANGEREFUSEEnable2    FAP.SCMgmt.Config.1.X2SGNBCHANGEREFUSEEnable    flexoran-5gnr sc-manager X2Interface X2SGNBCHANGEREFUSEEnable    1    true    boolean    0
Set_Value_FAP_SCMgmt_Config_1_X2SGNBCHANGEREQUIREDEnable1    FAP.SCMgmt.Config.1.X2SGNBCHANGEREQUIREDEnable    flexoran-5gnr sc-manager X2Interface X2SGNBCHANGEREQUIREDEnable    0    false    boolean    0
Set_Value_FAP_SCMgmt_Config_1_X2SGNBCHANGEREQUIREDEnable2    FAP.SCMgmt.Config.1.X2SGNBCHANGEREQUIREDEnable    flexoran-5gnr sc-manager X2Interface X2SGNBCHANGEREQUIREDEnable    1    true    boolean    0
Set_Value_FAP_SCMgmt_Config_1_X2SGNBCOUNTERCHECKREQUESTEnable1    FAP.SCMgmt.Config.1.X2SGNBCOUNTERCHECKREQUESTEnable    flexoran-5gnr sc-manager X2Interface X2SGNBCOUNTERCHECKREQUESTEnable    0    false    boolean    0
Set_Value_FAP_SCMgmt_Config_1_X2SGNBCOUNTERCHECKREQUESTEnable2    FAP.SCMgmt.Config.1.X2SGNBCOUNTERCHECKREQUESTEnable    flexoran-5gnr sc-manager X2Interface X2SGNBCOUNTERCHECKREQUESTEnable    1    true    boolean    0
Set_Value_FAP_SCMgmt_Config_1_X2SGNBMODIFICATIONCONFIRMEnable1    FAP.SCMgmt.Config.1.X2SGNBMODIFICATIONCONFIRMEnable    flexoran-5gnr sc-manager X2Interface X2SGNBMODIFICATIONCONFIRMEnable    0    false    boolean    0
Set_Value_FAP_SCMgmt_Config_1_X2SGNBMODIFICATIONCONFIRMEnable2    FAP.SCMgmt.Config.1.X2SGNBMODIFICATIONCONFIRMEnable    flexoran-5gnr sc-manager X2Interface X2SGNBMODIFICATIONCONFIRMEnable    1    true    boolean    0
Set_Value_FAP_SCMgmt_Config_1_X2SGNBMODIFICATIONREFUSEEnable1    FAP.SCMgmt.Config.1.X2SGNBMODIFICATIONREFUSEEnable    flexoran-5gnr sc-manager X2Interface X2SGNBMODIFICATIONREFUSEEnable    0    false    boolean    0
Set_Value_FAP_SCMgmt_Config_1_X2SGNBMODIFICATIONREFUSEEnable2    FAP.SCMgmt.Config.1.X2SGNBMODIFICATIONREFUSEEnable    flexoran-5gnr sc-manager X2Interface X2SGNBMODIFICATIONREFUSEEnable    1    true    boolean    0
Set_Value_FAP_SCMgmt_Config_1_X2SGNBMODIFICATIONREQUESTACKNOWLEDGEEnable1    FAP.SCMgmt.Config.1.X2SGNBMODIFICATIONREQUESTACKNOWLEDGEEnable    flexoran-5gnr sc-manager X2Interface X2SGNBMODIFICATIONREQUESTACKNOWLEDGEEnable    0    false    boolean    0
Set_Value_FAP_SCMgmt_Config_1_X2SGNBMODIFICATIONREQUESTACKNOWLEDGEEnable2    FAP.SCMgmt.Config.1.X2SGNBMODIFICATIONREQUESTACKNOWLEDGEEnable    flexoran-5gnr sc-manager X2Interface X2SGNBMODIFICATIONREQUESTACKNOWLEDGEEnable    1    true    boolean    0
Set_Value_FAP_SCMgmt_Config_1_X2SGNBMODIFICATIONREQUESTEnable1    FAP.SCMgmt.Config.1.X2SGNBMODIFICATIONREQUESTEnable    flexoran-5gnr sc-manager X2Interface X2SGNBMODIFICATIONREQUESTEnable    0    false    boolean    0
Set_Value_FAP_SCMgmt_Config_1_X2SGNBMODIFICATIONREQUESTEnable2    FAP.SCMgmt.Config.1.X2SGNBMODIFICATIONREQUESTEnable    flexoran-5gnr sc-manager X2Interface X2SGNBMODIFICATIONREQUESTEnable    1    true    boolean    0
Set_Value_FAP_SCMgmt_Config_1_X2SGNBMODIFICATIONREQUESTREJECTEnable1    FAP.SCMgmt.Config.1.X2SGNBMODIFICATIONREQUESTREJECTEnable    flexoran-5gnr sc-manager X2Interface X2SGNBMODIFICATIONREQUESTREJECTEnable    0    false    boolean    0
Set_Value_FAP_SCMgmt_Config_1_X2SGNBMODIFICATIONREQUESTREJECTEnable2    FAP.SCMgmt.Config.1.X2SGNBMODIFICATIONREQUESTREJECTEnable    flexoran-5gnr sc-manager X2Interface X2SGNBMODIFICATIONREQUESTREJECTEnable    1    true    boolean    0
Set_Value_FAP_SCMgmt_Config_1_X2SGNBMODIFICATIONREQUIREDEnable1    FAP.SCMgmt.Config.1.X2SGNBMODIFICATIONREQUIREDEnable    flexoran-5gnr sc-manager X2Interface X2SGNBMODIFICATIONREQUIREDEnable    0    false    boolean    0
Set_Value_FAP_SCMgmt_Config_1_X2SGNBMODIFICATIONREQUIREDEnable2    FAP.SCMgmt.Config.1.X2SGNBMODIFICATIONREQUIREDEnable    flexoran-5gnr sc-manager X2Interface X2SGNBMODIFICATIONREQUIREDEnable    1    true    boolean    0
Set_Value_FAP_SCMgmt_Config_1_X2SGNBRECONFIGURATIONCOMPLETEEnable1    FAP.SCMgmt.Config.1.X2SGNBRECONFIGURATIONCOMPLETEEnable    flexoran-5gnr sc-manager X2Interface X2SGNBRECONFIGURATIONCOMPLETEEnable    0    false    boolean    0
Set_Value_FAP_SCMgmt_Config_1_X2SGNBRECONFIGURATIONCOMPLETEEnable2    FAP.SCMgmt.Config.1.X2SGNBRECONFIGURATIONCOMPLETEEnable    flexoran-5gnr sc-manager X2Interface X2SGNBRECONFIGURATIONCOMPLETEEnable    1    true    boolean    0
Set_Value_FAP_SCMgmt_Config_1_X2SGNBRELEASECONFIRMEnable1    FAP.SCMgmt.Config.1.X2SGNBRELEASECONFIRMEnable    flexoran-5gnr sc-manager X2Interface X2SGNBRELEASECONFIRMEnable    0    false    boolean    0
Set_Value_FAP_SCMgmt_Config_1_X2SGNBRELEASECONFIRMEnable2    FAP.SCMgmt.Config.1.X2SGNBRELEASECONFIRMEnable    flexoran-5gnr sc-manager X2Interface X2SGNBRELEASECONFIRMEnable    1    true    boolean    0
Set_Value_FAP_SCMgmt_Config_1_X2SGNBRELEASEREQUESTACKNOWLEDGEEnable1    FAP.SCMgmt.Config.1.X2SGNBRELEASEREQUESTACKNOWLEDGEEnable    flexoran-5gnr sc-manager X2Interface X2SGNBRELEASEREQUESTACKNOWLEDGEEnable    0    false    boolean    0
Set_Value_FAP_SCMgmt_Config_1_X2SGNBRELEASEREQUESTACKNOWLEDGEEnable2    FAP.SCMgmt.Config.1.X2SGNBRELEASEREQUESTACKNOWLEDGEEnable    flexoran-5gnr sc-manager X2Interface X2SGNBRELEASEREQUESTACKNOWLEDGEEnable    1    true    boolean    0
Set_Value_FAP_SCMgmt_Config_1_X2SGNBRELEASEREQUESTEnable1    FAP.SCMgmt.Config.1.X2SGNBRELEASEREQUESTEnable    flexoran-5gnr sc-manager X2Interface X2SGNBRELEASEREQUESTEnable    0    false    boolean    0
Set_Value_FAP_SCMgmt_Config_1_X2SGNBRELEASEREQUESTEnable2    FAP.SCMgmt.Config.1.X2SGNBRELEASEREQUESTEnable    flexoran-5gnr sc-manager X2Interface X2SGNBRELEASEREQUESTEnable    1    true    boolean    0
Set_Value_FAP_SCMgmt_Config_1_X2SGNBRELEASEREQUESTREJECTEnable1    FAP.SCMgmt.Config.1.X2SGNBRELEASEREQUESTREJECTEnable    flexoran-5gnr sc-manager X2Interface X2SGNBRELEASEREQUESTREJECTEnable    0    false    boolean    0
Set_Value_FAP_SCMgmt_Config_1_X2SGNBRELEASEREQUESTREJECTEnable2    FAP.SCMgmt.Config.1.X2SGNBRELEASEREQUESTREJECTEnable    flexoran-5gnr sc-manager X2Interface X2SGNBRELEASEREQUESTREJECTEnable    1    true    boolean    0
Set_Value_FAP_SCMgmt_Config_1_X2SGNBRELEASEREQUIREDEnable1    FAP.SCMgmt.Config.1.X2SGNBRELEASEREQUIREDEnable    flexoran-5gnr sc-manager X2Interface X2SGNBRELEASEREQUIREDEnable    0    false    boolean    0
Set_Value_FAP_SCMgmt_Config_1_X2SGNBRELEASEREQUIREDEnable2    FAP.SCMgmt.Config.1.X2SGNBRELEASEREQUIREDEnable    flexoran-5gnr sc-manager X2Interface X2SGNBRELEASEREQUIREDEnable    1    true    boolean    0
Set_Value_FAP_SCMgmt_Config_1_XnACTIVITYNOTIFICATIONEnable1    FAP.SCMgmt.Config.1.XnACTIVITYNOTIFICATIONEnable    flexoran-5gnr sc-manager XnInterface XnACTIVITYNOTIFICATIONEnable    0    false    boolean    0
Set_Value_FAP_SCMgmt_Config_1_XnACTIVITYNOTIFICATIONEnable2    FAP.SCMgmt.Config.1.XnACTIVITYNOTIFICATIONEnable    flexoran-5gnr sc-manager XnInterface XnACTIVITYNOTIFICATIONEnable    1    true    boolean    0
Set_Value_FAP_SCMgmt_Config_1_XnAllEnable1    FAP.SCMgmt.Config.1.XnAllEnable    flexoran-5gnr sc-manager BaseParams XnAllEnable    0    false    boolean    0
Set_Value_FAP_SCMgmt_Config_1_XnAllEnable2    FAP.SCMgmt.Config.1.XnAllEnable    flexoran-5gnr sc-manager BaseParams XnAllEnable    1    true    boolean    0
Set_Value_FAP_SCMgmt_Config_1_XnCELLACTIVATIONFAILUREEnable1    FAP.SCMgmt.Config.1.XnCELLACTIVATIONFAILUREEnable    flexoran-5gnr sc-manager XnInterface XnCELLACTIVATIONFAILUREEnable    0    false    boolean    0
Set_Value_FAP_SCMgmt_Config_1_XnCELLACTIVATIONFAILUREEnable2    FAP.SCMgmt.Config.1.XnCELLACTIVATIONFAILUREEnable    flexoran-5gnr sc-manager XnInterface XnCELLACTIVATIONFAILUREEnable    1    true    boolean    0
Set_Value_FAP_SCMgmt_Config_1_XnCELLACTIVATIONREQUESTEnable1    FAP.SCMgmt.Config.1.XnCELLACTIVATIONREQUESTEnable    flexoran-5gnr sc-manager XnInterface XnCELLACTIVATIONREQUESTEnable    0    false    boolean    0
Set_Value_FAP_SCMgmt_Config_1_XnCELLACTIVATIONREQUESTEnable2    FAP.SCMgmt.Config.1.XnCELLACTIVATIONREQUESTEnable    flexoran-5gnr sc-manager XnInterface XnCELLACTIVATIONREQUESTEnable    1    true    boolean    0
Set_Value_FAP_SCMgmt_Config_1_XnCELLACTIVATIONRESPONSEEnable1    FAP.SCMgmt.Config.1.XnCELLACTIVATIONRESPONSEEnable    flexoran-5gnr sc-manager XnInterface XnCELLACTIVATIONRESPONSEEnable    0    false    boolean    0
Set_Value_FAP_SCMgmt_Config_1_XnCELLACTIVATIONRESPONSEEnable2    FAP.SCMgmt.Config.1.XnCELLACTIVATIONRESPONSEEnable    flexoran-5gnr sc-manager XnInterface XnCELLACTIVATIONRESPONSEEnable    1    true    boolean    0
Set_Value_FAP_SCMgmt_Config_1_XnDATAFORWARDINGADDRESSINDICATIONEnable1    FAP.SCMgmt.Config.1.XnDATAFORWARDINGADDRESSINDICATIONEnable    flexoran-5gnr sc-manager XnInterface XnDATAFORWARDINGADDRESSINDICATIONEnable    0    false    boolean    0
Set_Value_FAP_SCMgmt_Config_1_XnDATAFORWARDINGADDRESSINDICATIONEnable2    FAP.SCMgmt.Config.1.XnDATAFORWARDINGADDRESSINDICATIONEnable    flexoran-5gnr sc-manager XnInterface XnDATAFORWARDINGADDRESSINDICATIONEnable    1    true    boolean    0
Set_Value_FAP_SCMgmt_Config_1_XnEnable1    FAP.SCMgmt.Config.1.XnEnable    flexoran-5gnr sc-manager BaseParams XnEnable    0    false    boolean    0
Set_Value_FAP_SCMgmt_Config_1_XnEnable2    FAP.SCMgmt.Config.1.XnEnable    flexoran-5gnr sc-manager BaseParams XnEnable    1    true    boolean    0
Set_Value_FAP_SCMgmt_Config_1_XnERRORINDICATIONEnable1    FAP.SCMgmt.Config.1.XnERRORINDICATIONEnable    flexoran-5gnr sc-manager XnInterface XnERRORINDICATIONEnable    0    false    boolean    0
Set_Value_FAP_SCMgmt_Config_1_XnERRORINDICATIONEnable2    FAP.SCMgmt.Config.1.XnERRORINDICATIONEnable    flexoran-5gnr sc-manager XnInterface XnERRORINDICATIONEnable    1    true    boolean    0
Set_Value_FAP_SCMgmt_Config_1_XnETRIEVEUECONTEXTREQUESTEnable1    FAP.SCMgmt.Config.1.XnETRIEVEUECONTEXTREQUESTEnable    flexoran-5gnr sc-manager XnInterface XnETRIEVEUECONTEXTREQUESTEnable    0    false    boolean    0
Set_Value_FAP_SCMgmt_Config_1_XnETRIEVEUECONTEXTREQUESTEnable2    FAP.SCMgmt.Config.1.XnETRIEVEUECONTEXTREQUESTEnable    flexoran-5gnr sc-manager XnInterface XnETRIEVEUECONTEXTREQUESTEnable    1    true    boolean    0
Set_Value_FAP_SCMgmt_Config_1_XnE-UTRA-NRCELLRESOURCECOORDINATIONREQUESTEnable1    FAP.SCMgmt.Config.1.XnE-UTRA-NRCELLRESOURCECOORDINATIONREQUESTEnable    flexoran-5gnr sc-manager XnInterface XnE-UTRA-NRCELLRESOURCECOORDINATIONREQUESTEnable    0    false    boolean    0
Set_Value_FAP_SCMgmt_Config_1_XnE-UTRA-NRCELLRESOURCECOORDINATIONREQUESTEnable2    FAP.SCMgmt.Config.1.XnE-UTRA-NRCELLRESOURCECOORDINATIONREQUESTEnable    flexoran-5gnr sc-manager XnInterface XnE-UTRA-NRCELLRESOURCECOORDINATIONREQUESTEnable    1    true    boolean    0
Set_Value_FAP_SCMgmt_Config_1_XnE-UTRA-NRCELLRESOURCECOORDINATIONRESPONSEEnable1    FAP.SCMgmt.Config.1.XnE-UTRA-NRCELLRESOURCECOORDINATIONRESPONSEEnable    flexoran-5gnr sc-manager XnInterface XnE-UTRA-NRCELLRESOURCECOORDINATIONRESPONSEEnable    0    false    boolean    0
Set_Value_FAP_SCMgmt_Config_1_XnE-UTRA-NRCELLRESOURCECOORDINATIONRESPONSEEnable2    FAP.SCMgmt.Config.1.XnE-UTRA-NRCELLRESOURCECOORDINATIONRESPONSEEnable    flexoran-5gnr sc-manager XnInterface XnE-UTRA-NRCELLRESOURCECOORDINATIONRESPONSEEnable    1    true    boolean    0
Set_Value_FAP_SCMgmt_Config_1_XnHANDOVERCANCELEnable1    FAP.SCMgmt.Config.1.XnHANDOVERCANCELEnable    flexoran-5gnr sc-manager XnInterface XnHANDOVERCANCELEnable    0    false    boolean    0
Set_Value_FAP_SCMgmt_Config_1_XnHANDOVERCANCELEnable2    FAP.SCMgmt.Config.1.XnHANDOVERCANCELEnable    flexoran-5gnr sc-manager XnInterface XnHANDOVERCANCELEnable    1    true    boolean    0
Set_Value_FAP_SCMgmt_Config_1_XnHANDOVERPREPARATIONFAILUREEnable1    FAP.SCMgmt.Config.1.XnHANDOVERPREPARATIONFAILUREEnable    flexoran-5gnr sc-manager XnInterface XnHANDOVERPREPARATIONFAILUREEnable    0    false    boolean    0
Set_Value_FAP_SCMgmt_Config_1_XnHANDOVERPREPARATIONFAILUREEnable2    FAP.SCMgmt.Config.1.XnHANDOVERPREPARATIONFAILUREEnable    flexoran-5gnr sc-manager XnInterface XnHANDOVERPREPARATIONFAILUREEnable    1    true    boolean    0
Set_Value_FAP_SCMgmt_Config_1_XnHANDOVERREQUESTACKNOWLEDGEEnable1    FAP.SCMgmt.Config.1.XnHANDOVERREQUESTACKNOWLEDGEEnable    flexoran-5gnr sc-manager XnInterface XnHANDOVERREQUESTACKNOWLEDGEEnable    0    false    boolean    0
Set_Value_FAP_SCMgmt_Config_1_XnHANDOVERREQUESTACKNOWLEDGEEnable2    FAP.SCMgmt.Config.1.XnHANDOVERREQUESTACKNOWLEDGEEnable    flexoran-5gnr sc-manager XnInterface XnHANDOVERREQUESTACKNOWLEDGEEnable    1    true    boolean    0
Set_Value_FAP_SCMgmt_Config_1_XnHANDOVERREQUESTEnable1    FAP.SCMgmt.Config.1.XnHANDOVERREQUESTEnable    flexoran-5gnr sc-manager XnInterface XnHANDOVERREQUESTEnable    0    false    boolean    0
Set_Value_FAP_SCMgmt_Config_1_XnHANDOVERREQUESTEnable2    FAP.SCMgmt.Config.1.XnHANDOVERREQUESTEnable    flexoran-5gnr sc-manager XnInterface XnHANDOVERREQUESTEnable    1    true    boolean    0
Set_Value_FAP_SCMgmt_Config_1_XnNG-RANNODECONFIGURATIONUPDATEACKNOWLEDGEEnable1    FAP.SCMgmt.Config.1.XnNG-RANNODECONFIGURATIONUPDATEACKNOWLEDGEEnable    flexoran-5gnr sc-manager XnInterface XnNG-RANNODECONFIGURATIONUPDATEACKNOWLEDGEEnable    0    false    boolean    0
Set_Value_FAP_SCMgmt_Config_1_XnNG-RANNODECONFIGURATIONUPDATEACKNOWLEDGEEnable2    FAP.SCMgmt.Config.1.XnNG-RANNODECONFIGURATIONUPDATEACKNOWLEDGEEnable    flexoran-5gnr sc-manager XnInterface XnNG-RANNODECONFIGURATIONUPDATEACKNOWLEDGEEnable    1    true    boolean    0
Set_Value_FAP_SCMgmt_Config_1_XnNG-RANNODECONFIGURATIONUPDATEEnable1    FAP.SCMgmt.Config.1.XnNG-RANNODECONFIGURATIONUPDATEEnable    flexoran-5gnr sc-manager XnInterface XnNG-RANNODECONFIGURATIONUPDATEEnable    0    false    boolean    0
Set_Value_FAP_SCMgmt_Config_1_XnNG-RANNODECONFIGURATIONUPDATEEnable2    FAP.SCMgmt.Config.1.XnNG-RANNODECONFIGURATIONUPDATEEnable    flexoran-5gnr sc-manager XnInterface XnNG-RANNODECONFIGURATIONUPDATEEnable    1    true    boolean    0
Set_Value_FAP_SCMgmt_Config_1_XnNG-RANNODECONFIGURATIONUPDATEFAILUREEnable1    FAP.SCMgmt.Config.1.XnNG-RANNODECONFIGURATIONUPDATEFAILUREEnable    flexoran-5gnr sc-manager XnInterface XnNG-RANNODECONFIGURATIONUPDATEFAILUREEnable    0    false    boolean    0
Set_Value_FAP_SCMgmt_Config_1_XnNG-RANNODECONFIGURATIONUPDATEFAILUREEnable2    FAP.SCMgmt.Config.1.XnNG-RANNODECONFIGURATIONUPDATEFAILUREEnable    flexoran-5gnr sc-manager XnInterface XnNG-RANNODECONFIGURATIONUPDATEFAILUREEnable    1    true    boolean    0
Set_Value_FAP_SCMgmt_Config_1_XnNOTIFICATIONCONTROLINDICATIONEnable1    FAP.SCMgmt.Config.1.XnNOTIFICATIONCONTROLINDICATIONEnable    flexoran-5gnr sc-manager XnInterface XnNOTIFICATIONCONTROLINDICATIONEnable    0    false    boolean    0
Set_Value_FAP_SCMgmt_Config_1_XnNOTIFICATIONCONTROLINDICATIONEnable2    FAP.SCMgmt.Config.1.XnNOTIFICATIONCONTROLINDICATIONEnable    flexoran-5gnr sc-manager XnInterface XnNOTIFICATIONCONTROLINDICATIONEnable    1    true    boolean    0
Set_Value_FAP_SCMgmt_Config_1_XnRANPAGINGEnable1    FAP.SCMgmt.Config.1.XnRANPAGINGEnable    flexoran-5gnr sc-manager XnInterface XnRANPAGINGEnable    0    false    boolean    0
Set_Value_FAP_SCMgmt_Config_1_XnRANPAGINGEnable2    FAP.SCMgmt.Config.1.XnRANPAGINGEnable    flexoran-5gnr sc-manager XnInterface XnRANPAGINGEnable    1    true    boolean    0
Set_Value_FAP_SCMgmt_Config_1_XnRESETREQUESTEnable1    FAP.SCMgmt.Config.1.XnRESETREQUESTEnable    flexoran-5gnr sc-manager XnInterface XnRESETREQUESTEnable    0    false    boolean    0
Set_Value_FAP_SCMgmt_Config_1_XnRESETREQUESTEnable2    FAP.SCMgmt.Config.1.XnRESETREQUESTEnable    flexoran-5gnr sc-manager XnInterface XnRESETREQUESTEnable    1    true    boolean    0
Set_Value_FAP_SCMgmt_Config_1_XnRESETRESPONSEEnable1    FAP.SCMgmt.Config.1.XnRESETRESPONSEEnable    flexoran-5gnr sc-manager XnInterface XnRESETRESPONSEEnable    0    false    boolean    0
Set_Value_FAP_SCMgmt_Config_1_XnRESETRESPONSEEnable2    FAP.SCMgmt.Config.1.XnRESETRESPONSEEnable    flexoran-5gnr sc-manager XnInterface XnRESETRESPONSEEnable    1    true    boolean    0
Set_Value_FAP_SCMgmt_Config_1_XnRETRIEVEUECONTEXTFAILUREEnable1    FAP.SCMgmt.Config.1.XnRETRIEVEUECONTEXTFAILUREEnable    flexoran-5gnr sc-manager XnInterface XnRETRIEVEUECONTEXTFAILUREEnable    0    false    boolean    0
Set_Value_FAP_SCMgmt_Config_1_XnRETRIEVEUECONTEXTFAILUREEnable2    FAP.SCMgmt.Config.1.XnRETRIEVEUECONTEXTFAILUREEnable    flexoran-5gnr sc-manager XnInterface XnRETRIEVEUECONTEXTFAILUREEnable    1    true    boolean    0
# XnRETRIEVEUECONTEXTREQUESTEnable1 xpath not exist.
#Set_Value_FAP_SCMgmt_Config_1_XnRETRIEVEUECONTEXTREQUESTEnable1    FAP.SCMgmt.Config.1.XnRETRIEVEUECONTEXTREQUESTEnable    flexoran-5gnr sc-manager XnInterface XnRETRIEVEUECONTEXTREQUESTEnable    0    false    boolean    0
#Set_Value_FAP_SCMgmt_Config_1_XnRETRIEVEUECONTEXTREQUESTEnable2    FAP.SCMgmt.Config.1.XnRETRIEVEUECONTEXTREQUESTEnable    flexoran-5gnr sc-manager XnInterface XnRETRIEVEUECONTEXTREQUESTEnable    1    true    boolean    0
Set_Value_FAP_SCMgmt_Config_1_XnRETRIEVEUECONTEXTRESPONSEEnable1    FAP.SCMgmt.Config.1.XnRETRIEVEUECONTEXTRESPONSEEnable    flexoran-5gnr sc-manager XnInterface XnRETRIEVEUECONTEXTRESPONSEEnable    0    false    boolean    0
Set_Value_FAP_SCMgmt_Config_1_XnRETRIEVEUECONTEXTRESPONSEEnable2    FAP.SCMgmt.Config.1.XnRETRIEVEUECONTEXTRESPONSEEnable    flexoran-5gnr sc-manager XnInterface XnRETRIEVEUECONTEXTRESPONSEEnable    1    true    boolean    0
Set_Value_FAP_SCMgmt_Config_1_XnRRCTRANSFEREnable1    FAP.SCMgmt.Config.1.XnRRCTRANSFEREnable    flexoran-5gnr sc-manager XnInterface XnRRCTRANSFEREnable    0    false    boolean    0
Set_Value_FAP_SCMgmt_Config_1_XnRRCTRANSFEREnable2    FAP.SCMgmt.Config.1.XnRRCTRANSFEREnable    flexoran-5gnr sc-manager XnInterface XnRRCTRANSFEREnable    1    true    boolean    0
Set_Value_FAP_SCMgmt_Config_1_XnSENBRECONFIGURATIONCOMPLETEEnable1    FAP.SCMgmt.Config.1.XnSENBRECONFIGURATIONCOMPLETEEnable    flexoran-5gnr sc-manager XnInterface XnSENBRECONFIGURATIONCOMPLETEEnable    0    false    boolean    0
Set_Value_FAP_SCMgmt_Config_1_XnSENBRECONFIGURATIONCOMPLETEEnable2    FAP.SCMgmt.Config.1.XnSENBRECONFIGURATIONCOMPLETEEnable    flexoran-5gnr sc-manager XnInterface XnSENBRECONFIGURATIONCOMPLETEEnable    1    true    boolean    0
Set_Value_FAP_SCMgmt_Config_1_XnS-NODEADDITIONREQUESTACKNOWLEDGEEnable1    FAP.SCMgmt.Config.1.XnS-NODEADDITIONREQUESTACKNOWLEDGEEnable    flexoran-5gnr sc-manager XnInterface XnS-NODEADDITIONREQUESTACKNOWLEDGEEnable    0    false    boolean    0
Set_Value_FAP_SCMgmt_Config_1_XnS-NODEADDITIONREQUESTACKNOWLEDGEEnable2    FAP.SCMgmt.Config.1.XnS-NODEADDITIONREQUESTACKNOWLEDGEEnable    flexoran-5gnr sc-manager XnInterface XnS-NODEADDITIONREQUESTACKNOWLEDGEEnable    1    true    boolean    0
Set_Value_FAP_SCMgmt_Config_1_XnS-NODEADDITIONREQUESTEnable1    FAP.SCMgmt.Config.1.XnS-NODEADDITIONREQUESTEnable    flexoran-5gnr sc-manager XnInterface XnS-NODEADDITIONREQUESTEnable    0    false    boolean    0
Set_Value_FAP_SCMgmt_Config_1_XnS-NODEADDITIONREQUESTEnable2    FAP.SCMgmt.Config.1.XnS-NODEADDITIONREQUESTEnable    flexoran-5gnr sc-manager XnInterface XnS-NODEADDITIONREQUESTEnable    1    true    boolean    0
Set_Value_FAP_SCMgmt_Config_1_XnS-NODEADDITIONREQUESTREJECTEnable1    FAP.SCMgmt.Config.1.XnS-NODEADDITIONREQUESTREJECTEnable    flexoran-5gnr sc-manager XnInterface XnS-NODEADDITIONREQUESTREJECTEnable    0    false    boolean    0
Set_Value_FAP_SCMgmt_Config_1_XnS-NODEADDITIONREQUESTREJECTEnable2    FAP.SCMgmt.Config.1.XnS-NODEADDITIONREQUESTREJECTEnable    flexoran-5gnr sc-manager XnInterface XnS-NODEADDITIONREQUESTREJECTEnable    1    true    boolean    0
Set_Value_FAP_SCMgmt_Config_1_XnS-NODECHANGECONFIRMEnable1    FAP.SCMgmt.Config.1.XnS-NODECHANGECONFIRMEnable    flexoran-5gnr sc-manager XnInterface XnS-NODECHANGECONFIRMEnable    0    false    boolean    0
Set_Value_FAP_SCMgmt_Config_1_XnS-NODECHANGECONFIRMEnable2    FAP.SCMgmt.Config.1.XnS-NODECHANGECONFIRMEnable    flexoran-5gnr sc-manager XnInterface XnS-NODECHANGECONFIRMEnable    1    true    boolean    0
Set_Value_FAP_SCMgmt_Config_1_XnS-NODECHANGEREFUSEEnable1    FAP.SCMgmt.Config.1.XnS-NODECHANGEREFUSEEnable    flexoran-5gnr sc-manager XnInterface XnS-NODECHANGEREFUSEEnable    0    false    boolean    0
Set_Value_FAP_SCMgmt_Config_1_XnS-NODECHANGEREFUSEEnable2    FAP.SCMgmt.Config.1.XnS-NODECHANGEREFUSEEnable    flexoran-5gnr sc-manager XnInterface XnS-NODECHANGEREFUSEEnable    1    true    boolean    0
Set_Value_FAP_SCMgmt_Config_1_XnS-NODECHANGEREQUIREDEnable1    FAP.SCMgmt.Config.1.XnS-NODECHANGEREQUIREDEnable    flexoran-5gnr sc-manager XnInterface XnS-NODECHANGEREQUIREDEnable    0    false    boolean    0
Set_Value_FAP_SCMgmt_Config_1_XnS-NODECHANGEREQUIREDEnable2    FAP.SCMgmt.Config.1.XnS-NODECHANGEREQUIREDEnable    flexoran-5gnr sc-manager XnInterface XnS-NODECHANGEREQUIREDEnable    1    true    boolean    0
Set_Value_FAP_SCMgmt_Config_1_XnS-NODECOUNTERCHECKREQUESTEnable1    FAP.SCMgmt.Config.1.XnS-NODECOUNTERCHECKREQUESTEnable    flexoran-5gnr sc-manager XnInterface XnS-NODECOUNTERCHECKREQUESTEnable    0    false    boolean    0
Set_Value_FAP_SCMgmt_Config_1_XnS-NODECOUNTERCHECKREQUESTEnable2    FAP.SCMgmt.Config.1.XnS-NODECOUNTERCHECKREQUESTEnable    flexoran-5gnr sc-manager XnInterface XnS-NODECOUNTERCHECKREQUESTEnable    1    true    boolean    0
Set_Value_FAP_SCMgmt_Config_1_XnS-NODEMODIFICATIONCONFIRMEnable1    FAP.SCMgmt.Config.1.XnS-NODEMODIFICATIONCONFIRMEnable    flexoran-5gnr sc-manager XnInterface XnS-NODEMODIFICATIONCONFIRMEnable    0    false    boolean    0
Set_Value_FAP_SCMgmt_Config_1_XnS-NODEMODIFICATIONCONFIRMEnable2    FAP.SCMgmt.Config.1.XnS-NODEMODIFICATIONCONFIRMEnable    flexoran-5gnr sc-manager XnInterface XnS-NODEMODIFICATIONCONFIRMEnable    1    true    boolean    0
Set_Value_FAP_SCMgmt_Config_1_XnS-NODEMODIFICATIONREFUSEEnable1    FAP.SCMgmt.Config.1.XnS-NODEMODIFICATIONREFUSEEnable    flexoran-5gnr sc-manager XnInterface XnS-NODEMODIFICATIONREFUSEEnable    0    false    boolean    0
Set_Value_FAP_SCMgmt_Config_1_XnS-NODEMODIFICATIONREFUSEEnable2    FAP.SCMgmt.Config.1.XnS-NODEMODIFICATIONREFUSEEnable    flexoran-5gnr sc-manager XnInterface XnS-NODEMODIFICATIONREFUSEEnable    1    true    boolean    0
Set_Value_FAP_SCMgmt_Config_1_XnS-NODEMODIFICATIONREQUESTACKNOWLEDGEEnable1    FAP.SCMgmt.Config.1.XnS-NODEMODIFICATIONREQUESTACKNOWLEDGEEnable    flexoran-5gnr sc-manager XnInterface XnS-NODEMODIFICATIONREQUESTACKNOWLEDGEEnable    0    false    boolean    0
Set_Value_FAP_SCMgmt_Config_1_XnS-NODEMODIFICATIONREQUESTACKNOWLEDGEEnable2    FAP.SCMgmt.Config.1.XnS-NODEMODIFICATIONREQUESTACKNOWLEDGEEnable    flexoran-5gnr sc-manager XnInterface XnS-NODEMODIFICATIONREQUESTACKNOWLEDGEEnable    1    true    boolean    0
Set_Value_FAP_SCMgmt_Config_1_XnS-NODEMODIFICATIONREQUESTEnable1    FAP.SCMgmt.Config.1.XnS-NODEMODIFICATIONREQUESTEnable    flexoran-5gnr sc-manager XnInterface XnS-NODEMODIFICATIONREQUESTEnable    0    false    boolean    0
Set_Value_FAP_SCMgmt_Config_1_XnS-NODEMODIFICATIONREQUESTEnable2    FAP.SCMgmt.Config.1.XnS-NODEMODIFICATIONREQUESTEnable    flexoran-5gnr sc-manager XnInterface XnS-NODEMODIFICATIONREQUESTEnable    1    true    boolean    0
Set_Value_FAP_SCMgmt_Config_1_XnS-NODEMODIFICATIONREQUESTREJECTEnable1    FAP.SCMgmt.Config.1.XnS-NODEMODIFICATIONREQUESTREJECTEnable    flexoran-5gnr sc-manager XnInterface XnS-NODEMODIFICATIONREQUESTREJECTEnable    0    false    boolean    0
Set_Value_FAP_SCMgmt_Config_1_XnS-NODEMODIFICATIONREQUESTREJECTEnable2    FAP.SCMgmt.Config.1.XnS-NODEMODIFICATIONREQUESTREJECTEnable    flexoran-5gnr sc-manager XnInterface XnS-NODEMODIFICATIONREQUESTREJECTEnable    1    true    boolean    0
Set_Value_FAP_SCMgmt_Config_1_XnS-NODEMODIFICATIONREQUIREDEnable1    FAP.SCMgmt.Config.1.XnS-NODEMODIFICATIONREQUIREDEnable    flexoran-5gnr sc-manager XnInterface XnS-NODEMODIFICATIONREQUIREDEnable    0    false    boolean    0
Set_Value_FAP_SCMgmt_Config_1_XnS-NODEMODIFICATIONREQUIREDEnable2    FAP.SCMgmt.Config.1.XnS-NODEMODIFICATIONREQUIREDEnable    flexoran-5gnr sc-manager XnInterface XnS-NODEMODIFICATIONREQUIREDEnable    1    true    boolean    0
Set_Value_FAP_SCMgmt_Config_1_XnS-NODERELEASECONFIRMEnable1    FAP.SCMgmt.Config.1.XnS-NODERELEASECONFIRMEnable    flexoran-5gnr sc-manager XnInterface XnS-NODERELEASECONFIRMEnable    0    false    boolean    0
Set_Value_FAP_SCMgmt_Config_1_XnS-NODERELEASECONFIRMEnable2    FAP.SCMgmt.Config.1.XnS-NODERELEASECONFIRMEnable    flexoran-5gnr sc-manager XnInterface XnS-NODERELEASECONFIRMEnable    1    true    boolean    0
Set_Value_FAP_SCMgmt_Config_1_XnS-NODERELEASEREJECTEnable1    FAP.SCMgmt.Config.1.XnS-NODERELEASEREJECTEnable    flexoran-5gnr sc-manager XnInterface XnS-NODERELEASEREJECTEnable    0    false    boolean    0
Set_Value_FAP_SCMgmt_Config_1_XnS-NODERELEASEREJECTEnable2    FAP.SCMgmt.Config.1.XnS-NODERELEASEREJECTEnable    flexoran-5gnr sc-manager XnInterface XnS-NODERELEASEREJECTEnable    1    true    boolean    0
Set_Value_FAP_SCMgmt_Config_1_XnS-NODERELEASEREQUESTACKNOWLEDGEEnable1    FAP.SCMgmt.Config.1.XnS-NODERELEASEREQUESTACKNOWLEDGEEnable    flexoran-5gnr sc-manager XnInterface XnS-NODERELEASEREQUESTACKNOWLEDGEEnable    0    false    boolean    0
Set_Value_FAP_SCMgmt_Config_1_XnS-NODERELEASEREQUESTACKNOWLEDGEEnable2    FAP.SCMgmt.Config.1.XnS-NODERELEASEREQUESTACKNOWLEDGEEnable    flexoran-5gnr sc-manager XnInterface XnS-NODERELEASEREQUESTACKNOWLEDGEEnable    1    true    boolean    0
Set_Value_FAP_SCMgmt_Config_1_XnS-NODERELEASEREQUESTEnable1    FAP.SCMgmt.Config.1.XnS-NODERELEASEREQUESTEnable    flexoran-5gnr sc-manager XnInterface XnS-NODERELEASEREQUESTEnable    0    false    boolean    0
Set_Value_FAP_SCMgmt_Config_1_XnS-NODERELEASEREQUESTEnable2    FAP.SCMgmt.Config.1.XnS-NODERELEASEREQUESTEnable    flexoran-5gnr sc-manager XnInterface XnS-NODERELEASEREQUESTEnable    1    true    boolean    0
Set_Value_FAP_SCMgmt_Config_1_XnS-NODERELEASEREQUIREDEnable1    FAP.SCMgmt.Config.1.XnS-NODERELEASEREQUIREDEnable    flexoran-5gnr sc-manager XnInterface XnS-NODERELEASEREQUIREDEnable    0    false    boolean    0
Set_Value_FAP_SCMgmt_Config_1_XnS-NODERELEASEREQUIREDEnable2    FAP.SCMgmt.Config.1.XnS-NODERELEASEREQUIREDEnable    flexoran-5gnr sc-manager XnInterface XnS-NODERELEASEREQUIREDEnable    1    true    boolean    0
Set_Value_FAP_SCMgmt_Config_1_XnSNSTATUSTRANSFEREnable1    FAP.SCMgmt.Config.1.XnSNSTATUSTRANSFEREnable    flexoran-5gnr sc-manager XnInterface XnSNSTATUSTRANSFEREnable    0    false    boolean    0
Set_Value_FAP_SCMgmt_Config_1_XnSNSTATUSTRANSFEREnable2    FAP.SCMgmt.Config.1.XnSNSTATUSTRANSFEREnable    flexoran-5gnr sc-manager XnInterface XnSNSTATUSTRANSFEREnable    1    true    boolean    0
# XnUADDRESSINDICATIONEnable xpath not exist. not confirmed
#Set_Value_FAP_SCMgmt_Config_1_XnUADDRESSINDICATIONEnable1    FAP.SCMgmt.Config.1.XnUADDRESSINDICATIONEnable    flexoran-5gnr sc-manager XnInterface XnUADDRESSINDICATIONEnable    0    false    boolean    0
#Set_Value_FAP_SCMgmt_Config_1_XnUADDRESSINDICATIONEnable2    FAP.SCMgmt.Config.1.XnUADDRESSINDICATIONEnable    flexoran-5gnr sc-manager XnInterface XnUADDRESSINDICATIONEnable    1    true    boolean    0
Set_Value_FAP_SCMgmt_Config_1_XnUEContextReleaseEnable1    FAP.SCMgmt.Config.1.XnUEContextReleaseEnable    flexoran-5gnr sc-manager XnInterface XnUEContextReleaseEnable    0    false    boolean    0
Set_Value_FAP_SCMgmt_Config_1_XnUEContextReleaseEnable2    FAP.SCMgmt.Config.1.XnUEContextReleaseEnable    flexoran-5gnr sc-manager XnInterface XnUEContextReleaseEnable    1    true    boolean    0
Set_Value_FAP_SCMgmt_Config_1_XnXNREMOVALFAILUREEnable1    FAP.SCMgmt.Config.1.XnXNREMOVALFAILUREEnable    flexoran-5gnr sc-manager XnInterface XnXNREMOVALFAILUREEnable    0    false    boolean    0
Set_Value_FAP_SCMgmt_Config_1_XnXNREMOVALFAILUREEnable2    FAP.SCMgmt.Config.1.XnXNREMOVALFAILUREEnable    flexoran-5gnr sc-manager XnInterface XnXNREMOVALFAILUREEnable    1    true    boolean    0
Set_Value_FAP_SCMgmt_Config_1_XnXNREMOVALREQUESTEnable1    FAP.SCMgmt.Config.1.XnXNREMOVALREQUESTEnable    flexoran-5gnr sc-manager XnInterface XnXNREMOVALREQUESTEnable    0    false    boolean    0
Set_Value_FAP_SCMgmt_Config_1_XnXNREMOVALREQUESTEnable2    FAP.SCMgmt.Config.1.XnXNREMOVALREQUESTEnable    flexoran-5gnr sc-manager XnInterface XnXNREMOVALREQUESTEnable    1    true    boolean    0
Set_Value_FAP_SCMgmt_Config_1_XnXNREMOVALRESPONSEEnable1    FAP.SCMgmt.Config.1.XnXNREMOVALRESPONSEEnable    flexoran-5gnr sc-manager XnInterface XnXNREMOVALRESPONSEEnable    0    false    boolean    0
Set_Value_FAP_SCMgmt_Config_1_XnXNREMOVALRESPONSEEnable2    FAP.SCMgmt.Config.1.XnXNREMOVALRESPONSEEnable    flexoran-5gnr sc-manager XnInterface XnXNREMOVALRESPONSEEnable    1    true    boolean    0
Set_Value_FAP_SCMgmt_Config_1_XnXNSETUPFAILUREEnable1    FAP.SCMgmt.Config.1.XnXNSETUPFAILUREEnable    flexoran-5gnr sc-manager XnInterface XnXNSETUPFAILUREEnable    0    false    boolean    0
Set_Value_FAP_SCMgmt_Config_1_XnXNSETUPFAILUREEnable2    FAP.SCMgmt.Config.1.XnXNSETUPFAILUREEnable    flexoran-5gnr sc-manager XnInterface XnXNSETUPFAILUREEnable    1    true    boolean    0
Set_Value_FAP_SCMgmt_Config_1_XnXNSETUPREQUESTEnable1    FAP.SCMgmt.Config.1.XnXNSETUPREQUESTEnable    flexoran-5gnr sc-manager XnInterface XnXNSETUPREQUESTEnable    0    false    boolean    0
Set_Value_FAP_SCMgmt_Config_1_XnXNSETUPREQUESTEnable2    FAP.SCMgmt.Config.1.XnXNSETUPREQUESTEnable    flexoran-5gnr sc-manager XnInterface XnXNSETUPREQUESTEnable    1    true    boolean    0
Set_Value_FAP_SCMgmt_Config_1_XnXNSETUPRESPONSEEnable1    FAP.SCMgmt.Config.1.XnXNSETUPRESPONSEEnable    flexoran-5gnr sc-manager XnInterface XnXNSETUPRESPONSEEnable    0    false    boolean    0
Set_Value_FAP_SCMgmt_Config_1_XnXNSETUPRESPONSEEnable2    FAP.SCMgmt.Config.1.XnXNSETUPRESPONSEEnable    flexoran-5gnr sc-manager XnInterface XnXNSETUPRESPONSEEnable    1    true    boolean    0


