*** Settings ***
Documentation
...  Case name: test_tl_info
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

Test Template        OMC Invalid Param Set


*** Variables ***
${wireshark_name}       wireshark_omc
${wireshark_filter}     "http and xml"




*** Test Cases ***
# case name  ->  omc path  ->  confd path  ->  modify value
# # FAP -> MRMgmt
# not confirmed
#Set_Value_FAP_MRMgmt_Config_1_MRNCGIList1                   FAP.MRMgmt.Config.1.MRNCGIList    flexoran-5gnr mr-manager mr-mgmt mr-mgmt-instance 0 MRNCGIList    46000163841
#Set_Value_FAP_MRMgmt_Config_1_MRNCGIList2                   FAP.MRMgmt.Config.1.MRNCGIList    flexoran-5gnr mr-manager mr-mgmt mr-mgmt-instance 0 MRNCGIList    46000
#Set_Value_FAP_MRMgmt_Config_1_MeasureItems1                FAP.MRMgmt.Config.1.MeasureItems    flexoran-5gnr mr-manager mr-mgmt mr-mgmt-instance 0 MeasureItems    MR.abc
#Set_Value_FAP_MRMgmt_Config_1_MeasureItems2                FAP.MRMgmt.Config.1.MeasureItems    flexoran-5gnr mr-manager mr-mgmt mr-mgmt-instance 0 MeasureItems    abc
#Set_Value_FAP_MRMgmt_Config_1_MeasureItems3                FAP.MRMgmt.Config.1.MeasureItems    flexoran-5gnr mr-manager mr-mgmt mr-mgmt-instance 0 MeasureItems    1
#Set_Value_FAP_MRMgmt_Config_1_MeasureType1                 FAP.MRMgmt.Config.1.MeasureType    flexoran-5gnr mr-manager mr-mgmt mr-mgmt-instance 0 MeasureType    MRa
#Set_Value_FAP_MRMgmt_Config_1_MeasureType2                 FAP.MRMgmt.Config.1.MeasureType    flexoran-5gnr mr-manager mr-mgmt mr-mgmt-instance 0 MeasureType    abc
#Set_Value_FAP_MRMgmt_Config_1_MeasureType3                 FAP.MRMgmt.Config.1.MeasureType    flexoran-5gnr mr-manager mr-mgmt mr-mgmt-instance 0 MeasureType    1
Set_Value_FAP_MRMgmt_Config_1_MrEnable1                     FAP.MRMgmt.Config.1.MrEnable    flexoran-5gnr mr-manager mr-mgmt mr-mgmt-instance 0 MrEnable    -1
Set_Value_FAP_MRMgmt_Config_1_MrEnable2                     FAP.MRMgmt.Config.1.MrEnable    flexoran-5gnr mr-manager mr-mgmt mr-mgmt-instance 0 MrEnable    2
Set_Value_FAP_MRMgmt_Config_1_MrEnable3                     FAP.MRMgmt.Config.1.MrEnable    flexoran-5gnr mr-manager mr-mgmt mr-mgmt-instance 0 MrEnable    a
Set_Value_FAP_MRMgmt_Config_1_MrPassword                   FAP.MRMgmt.Config.1.MrPassword    flexoran-5gnr mr-manager mr-mgmt mr-mgmt-instance 0 MrPassword    ${string_257}
Set_Value_FAP_MRMgmt_Config_1_MrUrl                        FAP.MRMgmt.Config.1.MrUrl    flexoran-5gnr mr-manager mr-mgmt mr-mgmt-instance 0 MrUrl    ${string_257}
Set_Value_FAP_MRMgmt_Config_1_MrUsername                   FAP.MRMgmt.Config.1.MrUsername    flexoran-5gnr mr-manager mr-mgmt mr-mgmt-instance 0 MrUsername    ${string_257}
# not confirmed
#Set_Value_FAP_MRMgmt_Config_1_PrbNum1                       FAP.MRMgmt.Config.1.PrbNum     flexoran-5gnr mr-manager mr-mgmt mr-mgmt-instance 0 PrbNum    a,b,c
#Set_Value_FAP_MRMgmt_Config_1_PrbNum2                       FAP.MRMgmt.Config.1.PrbNum     flexoran-5gnr mr-manager mr-mgmt mr-mgmt-instance 0 PrbNum    1-10
#Set_Value_FAP_MRMgmt_Config_1_PrbNum3                       FAP.MRMgmt.Config.1.PrbNum     flexoran-5gnr mr-manager mr-mgmt mr-mgmt-instance 0 PrbNum    1:10
#Set_Value_FAP_MRMgmt_Config_1_PrbNum4                       FAP.MRMgmt.Config.1.PrbNum     flexoran-5gnr mr-manager mr-mgmt mr-mgmt-instance 0 PrbNum    274
#Set_Value_FAP_MRMgmt_Config_1_PrbNum5                       FAP.MRMgmt.Config.1.PrbNum     flexoran-5gnr mr-manager mr-mgmt mr-mgmt-instance 0 PrbNum    280
#Set_Value_FAP_MRMgmt_Config_1_PrbNum6                       FAP.MRMgmt.Config.1.PrbNum     flexoran-5gnr mr-manager mr-mgmt mr-mgmt-instance 0 PrbNum    1,2,3,2..10
Set_Value_FAP_MRMgmt_Config_1_PrbNum7                       FAP.MRMgmt.Config.1.PrbNum     flexoran-5gnr mr-manager mr-mgmt mr-mgmt-instance 0 PrbNum    ${rb_lst}
Set_Value_FAP_MRMgmt_Config_1_SampleBeginTime1              FAP.MRMgmt.Config.1.SampleBeginTime    flexoran-5gnr mr-manager mr-mgmt mr-mgmt-instance 0 SampleBeginTime    ${invalid_time_1}
Set_Value_FAP_MRMgmt_Config_1_SampleBeginTime2              FAP.MRMgmt.Config.1.SampleBeginTime    flexoran-5gnr mr-manager mr-mgmt mr-mgmt-instance 0 SampleBeginTime    ${invalid_time_2}
Set_Value_FAP_MRMgmt_Config_1_SampleBeginTime3              FAP.MRMgmt.Config.1.SampleBeginTime    flexoran-5gnr mr-manager mr-mgmt mr-mgmt-instance 0 SampleBeginTime    ${invalid_time_3}
Set_Value_FAP_MRMgmt_Config_1_SampleBeginTime4              FAP.MRMgmt.Config.1.SampleBeginTime    flexoran-5gnr mr-manager mr-mgmt mr-mgmt-instance 0 SampleBeginTime    ${invalid_time_4}
Set_Value_FAP_MRMgmt_Config_1_SampleBeginTime5              FAP.MRMgmt.Config.1.SampleBeginTime    flexoran-5gnr mr-manager mr-mgmt mr-mgmt-instance 0 SampleBeginTime    ${invalid_time_5}
Set_Value_FAP_MRMgmt_Config_1_SampleBeginTime6              FAP.MRMgmt.Config.1.SampleBeginTime    flexoran-5gnr mr-manager mr-mgmt mr-mgmt-instance 0 SampleBeginTime    ${invalid_time_6}
Set_Value_FAP_MRMgmt_Config_1_SampleBeginTime7              FAP.MRMgmt.Config.1.SampleBeginTime    flexoran-5gnr mr-manager mr-mgmt mr-mgmt-instance 0 SampleBeginTime    ${invalid_time_7}
Set_Value_FAP_MRMgmt_Config_1_SampleBeginTime70             FAP.MRMgmt.Config.1.SampleBeginTime    flexoran-5gnr mr-manager mr-mgmt mr-mgmt-instance 0 SampleBeginTime    ${invalid_time_70}
Set_Value_FAP_MRMgmt_Config_1_SampleBeginTime71             FAP.MRMgmt.Config.1.SampleBeginTime    flexoran-5gnr mr-manager mr-mgmt mr-mgmt-instance 0 SampleBeginTime    ${invalid_time_71}
Set_Value_FAP_MRMgmt_Config_1_SampleBeginTime72             FAP.MRMgmt.Config.1.SampleBeginTime    flexoran-5gnr mr-manager mr-mgmt mr-mgmt-instance 0 SampleBeginTime    ${invalid_time_72}
Set_Value_FAP_MRMgmt_Config_1_SampleBeginTime73             FAP.MRMgmt.Config.1.SampleBeginTime    flexoran-5gnr mr-manager mr-mgmt mr-mgmt-instance 0 SampleBeginTime    ${invalid_time_73}
Set_Value_FAP_MRMgmt_Config_1_SampleBeginTime74             FAP.MRMgmt.Config.1.SampleBeginTime    flexoran-5gnr mr-manager mr-mgmt mr-mgmt-instance 0 SampleBeginTime    ${invalid_time_74}
Set_Value_FAP_MRMgmt_Config_1_SampleBeginTime75             FAP.MRMgmt.Config.1.SampleBeginTime    flexoran-5gnr mr-manager mr-mgmt mr-mgmt-instance 0 SampleBeginTime    ${invalid_time_75}
Set_Value_FAP_MRMgmt_Config_1_SampleBeginTime76             FAP.MRMgmt.Config.1.SampleBeginTime    flexoran-5gnr mr-manager mr-mgmt mr-mgmt-instance 0 SampleBeginTime    ${invalid_time_76}
Set_Value_FAP_MRMgmt_Config_1_SampleBeginTime77             FAP.MRMgmt.Config.1.SampleBeginTime    flexoran-5gnr mr-manager mr-mgmt mr-mgmt-instance 0 SampleBeginTime    ${invalid_time_77}
Set_Value_FAP_MRMgmt_Config_1_SampleBeginTime78             FAP.MRMgmt.Config.1.SampleBeginTime    flexoran-5gnr mr-manager mr-mgmt mr-mgmt-instance 0 SampleBeginTime    ${invalid_time_78}
Set_Value_FAP_MRMgmt_Config_1_SampleBeginTime79             FAP.MRMgmt.Config.1.SampleBeginTime    flexoran-5gnr mr-manager mr-mgmt mr-mgmt-instance 0 SampleBeginTime    ${invalid_time_79}
Set_Value_FAP_MRMgmt_Config_1_SampleBeginTime8              FAP.MRMgmt.Config.1.SampleBeginTime    flexoran-5gnr mr-manager mr-mgmt mr-mgmt-instance 0 SampleBeginTime    ${invalid_time_8}
Set_Value_FAP_MRMgmt_Config_1_SampleBeginTime9              FAP.MRMgmt.Config.1.SampleBeginTime    flexoran-5gnr mr-manager mr-mgmt mr-mgmt-instance 0 SampleBeginTime    ${invalid_time_9}
Set_Value_FAP_MRMgmt_Config_1_SampleBeginTime91              FAP.MRMgmt.Config.1.SampleBeginTime    flexoran-5gnr mr-manager mr-mgmt mr-mgmt-instance 0 SampleBeginTime    ${invalid_time_91}
Set_Value_FAP_MRMgmt_Config_1_SampleBeginTime10             FAP.MRMgmt.Config.1.SampleBeginTime    flexoran-5gnr mr-manager mr-mgmt mr-mgmt-instance 0 SampleBeginTime    ${invalid_time_10}
# not confirmed
#Set_Value_FAP_MRMgmt_Config_1_SampleBeginTime11             FAP.MRMgmt.Config.1.SampleBeginTime    flexoran-5gnr mr-manager mr-mgmt mr-mgmt-instance 0 SampleBeginTime    ${invalid_time_11}
Set_Value_FAP_MRMgmt_Config_1_SampleEndTime1                FAP.MRMgmt.Config.1.SampleEndTime    flexoran-5gnr mr-manager mr-mgmt mr-mgmt-instance 0 SampleEndTime    ${invalid_time_1}
Set_Value_FAP_MRMgmt_Config_1_SampleEndTime2                FAP.MRMgmt.Config.1.SampleEndTime    flexoran-5gnr mr-manager mr-mgmt mr-mgmt-instance 0 SampleEndTime    ${invalid_time_2}
Set_Value_FAP_MRMgmt_Config_1_SampleEndTime3                FAP.MRMgmt.Config.1.SampleEndTime    flexoran-5gnr mr-manager mr-mgmt mr-mgmt-instance 0 SampleEndTime    ${invalid_time_3}
Set_Value_FAP_MRMgmt_Config_1_SampleEndTime4                FAP.MRMgmt.Config.1.SampleEndTime    flexoran-5gnr mr-manager mr-mgmt mr-mgmt-instance 0 SampleEndTime    ${invalid_time_4}
Set_Value_FAP_MRMgmt_Config_1_SampleEndTime5                FAP.MRMgmt.Config.1.SampleEndTime    flexoran-5gnr mr-manager mr-mgmt mr-mgmt-instance 0 SampleEndTime    ${invalid_time_5}
Set_Value_FAP_MRMgmt_Config_1_SampleEndTime6                FAP.MRMgmt.Config.1.SampleEndTime    flexoran-5gnr mr-manager mr-mgmt mr-mgmt-instance 0 SampleEndTime    ${invalid_time_6}
Set_Value_FAP_MRMgmt_Config_1_SampleEndTime7                FAP.MRMgmt.Config.1.SampleEndTime    flexoran-5gnr mr-manager mr-mgmt mr-mgmt-instance 0 SampleEndTime    ${invalid_time_7}
Set_Value_FAP_MRMgmt_Config_1_SampleEndTime70               FAP.MRMgmt.Config.1.SampleEndTime    flexoran-5gnr mr-manager mr-mgmt mr-mgmt-instance 0 SampleEndTime    ${invalid_time_70}
Set_Value_FAP_MRMgmt_Config_1_SampleEndTime71               FAP.MRMgmt.Config.1.SampleEndTime    flexoran-5gnr mr-manager mr-mgmt mr-mgmt-instance 0 SampleEndTime    ${invalid_time_71}
Set_Value_FAP_MRMgmt_Config_1_SampleEndTime72               FAP.MRMgmt.Config.1.SampleEndTime    flexoran-5gnr mr-manager mr-mgmt mr-mgmt-instance 0 SampleEndTime    ${invalid_time_72}
Set_Value_FAP_MRMgmt_Config_1_SampleEndTime73               FAP.MRMgmt.Config.1.SampleEndTime    flexoran-5gnr mr-manager mr-mgmt mr-mgmt-instance 0 SampleEndTime    ${invalid_time_73}
Set_Value_FAP_MRMgmt_Config_1_SampleEndTime74               FAP.MRMgmt.Config.1.SampleEndTime    flexoran-5gnr mr-manager mr-mgmt mr-mgmt-instance 0 SampleEndTime    ${invalid_time_74}
Set_Value_FAP_MRMgmt_Config_1_SampleEndTime75               FAP.MRMgmt.Config.1.SampleEndTime    flexoran-5gnr mr-manager mr-mgmt mr-mgmt-instance 0 SampleEndTime    ${invalid_time_75}
Set_Value_FAP_MRMgmt_Config_1_SampleEndTime76               FAP.MRMgmt.Config.1.SampleEndTime    flexoran-5gnr mr-manager mr-mgmt mr-mgmt-instance 0 SampleEndTime    ${invalid_time_76}
Set_Value_FAP_MRMgmt_Config_1_SampleEndTime77               FAP.MRMgmt.Config.1.SampleEndTime    flexoran-5gnr mr-manager mr-mgmt mr-mgmt-instance 0 SampleEndTime    ${invalid_time_77}
Set_Value_FAP_MRMgmt_Config_1_SampleEndTime78               FAP.MRMgmt.Config.1.SampleEndTime    flexoran-5gnr mr-manager mr-mgmt mr-mgmt-instance 0 SampleEndTime    ${invalid_time_78}
Set_Value_FAP_MRMgmt_Config_1_SampleEndTime79               FAP.MRMgmt.Config.1.SampleEndTime    flexoran-5gnr mr-manager mr-mgmt mr-mgmt-instance 0 SampleEndTime    ${invalid_time_79}
Set_Value_FAP_MRMgmt_Config_1_SampleEndTime8                FAP.MRMgmt.Config.1.SampleEndTime    flexoran-5gnr mr-manager mr-mgmt mr-mgmt-instance 0 SampleEndTime    ${invalid_time_8}
Set_Value_FAP_MRMgmt_Config_1_SampleEndTime9                FAP.MRMgmt.Config.1.SampleEndTime    flexoran-5gnr mr-manager mr-mgmt mr-mgmt-instance 0 SampleEndTime    ${invalid_time_9}
Set_Value_FAP_MRMgmt_Config_1_SampleEndTime91               FAP.MRMgmt.Config.1.SampleEndTime    flexoran-5gnr mr-manager mr-mgmt mr-mgmt-instance 0 SampleEndTime    ${invalid_time_91}
Set_Value_FAP_MRMgmt_Config_1_SampleEndTime10               FAP.MRMgmt.Config.1.SampleEndTime    flexoran-5gnr mr-manager mr-mgmt mr-mgmt-instance 0 SampleEndTime    ${invalid_time_10}
# not confirmed
#Set_Value_FAP_MRMgmt_Config_1_SampleEndTime11               FAP.MRMgmt.Config.1.SampleEndTime    flexoran-5gnr mr-manager mr-mgmt mr-mgmt-instance 0 SampleEndTime    ${invalid_time_11}
#Set_Value_FAP_MRMgmt_Config_1_SamplePeriod1                 FAP.MRMgmt.Config.1.SamplePeriod    flexoran-5gnr mr-manager mr-mgmt mr-mgmt-instance 0 SamplePeriod    4294967296
#Set_Value_FAP_MRMgmt_Config_1_SamplePeriod2                 FAP.MRMgmt.Config.1.SamplePeriod    flexoran-5gnr mr-manager mr-mgmt mr-mgmt-instance 0 SamplePeriod    -1
#Set_Value_FAP_MRMgmt_Config_1_SamplePeriod3                 FAP.MRMgmt.Config.1.SamplePeriod    flexoran-5gnr mr-manager mr-mgmt mr-mgmt-instance 0 SamplePeriod    a
#Set_Value_FAP_MRMgmt_Config_1_SubFrameNum1                  FAP.MRMgmt.Config.1.SubFrameNum    flexoran-5gnr mr-manager mr-mgmt mr-mgmt-instance 0 SubFrameNum    -1
#Set_Value_FAP_MRMgmt_Config_1_SubFrameNum2                  FAP.MRMgmt.Config.1.SubFrameNum    flexoran-5gnr mr-manager mr-mgmt mr-mgmt-instance 0 SubFrameNum    10
#Set_Value_FAP_MRMgmt_Config_1_SubFrameNum3                  FAP.MRMgmt.Config.1.SubFrameNum    flexoran-5gnr mr-manager mr-mgmt mr-mgmt-instance 0 SubFrameNum    20
#Set_Value_FAP_MRMgmt_Config_1_SubFrameNum4                  FAP.MRMgmt.Config.1.SubFrameNum    flexoran-5gnr mr-manager mr-mgmt mr-mgmt-instance 0 SubFrameNum    ,
#Set_Value_FAP_MRMgmt_Config_1_SubFrameNum5                  FAP.MRMgmt.Config.1.SubFrameNum    flexoran-5gnr mr-manager mr-mgmt mr-mgmt-instance 0 SubFrameNum    a

# FAP -> PerfMgmt
Set_Value_FAP_PerfMgmt_Config_1_Alias1                      FAP.PerfMgmt.Config.1.Alias    flexoran-5gnr pm-manager pm-mgmt pm-mgmt-instance 0 Alias    ${string_65}
Set_Value_FAP_PerfMgmt_Config_1_Enable1                     FAP.PerfMgmt.Config.1.Enable   flexoran-5gnr pm-manager pm-mgmt pm-mgmt-instance 0 PeriodicUploadEnable    -1
Set_Value_FAP_PerfMgmt_Config_1_Enable2                     FAP.PerfMgmt.Config.1.Enable   flexoran-5gnr pm-manager pm-mgmt pm-mgmt-instance 0 PeriodicUploadEnable    2
Set_Value_FAP_PerfMgmt_Config_1_Enable3                     FAP.PerfMgmt.Config.1.Enable   flexoran-5gnr pm-manager pm-mgmt pm-mgmt-instance 0 PeriodicUploadEnable    1.0
Set_Value_FAP_PerfMgmt_Config_1_Enable4                     FAP.PerfMgmt.Config.1.Enable   flexoran-5gnr pm-manager pm-mgmt pm-mgmt-instance 0 PeriodicUploadEnable    a
Set_Value_FAP_PerfMgmt_Config_1_Password1                   FAP.PerfMgmt.Config.1.Password    flexoran-5gnr pm-manager pm-mgmt pm-mgmt-instance 0 Password    ${string_257}
Set_Value_FAP_PerfMgmt_Config_1_PeriodicUploadInterval1     FAP.PerfMgmt.Config.1.PeriodicUploadInterval    flexoran-5gnr pm-manager pm-mgmt pm-mgmt-instance 0 PeriodicUploadInterval    0
Set_Value_FAP_PerfMgmt_Config_1_PeriodicUploadInterval2     FAP.PerfMgmt.Config.1.PeriodicUploadInterval    flexoran-5gnr pm-manager pm-mgmt pm-mgmt-instance 0 PeriodicUploadInterval    65536
Set_Value_FAP_PerfMgmt_Config_1_PeriodicUploadTime1         FAP.PerfMgmt.Config.1.PeriodicUploadTime    flexoran-5gnr pm-manager pm-mgmt pm-mgmt-instance 0 PeriodicUploadTime    ${invalid_time_1}
Set_Value_FAP_PerfMgmt_Config_1_PeriodicUploadTime2         FAP.PerfMgmt.Config.1.PeriodicUploadTime    flexoran-5gnr pm-manager pm-mgmt pm-mgmt-instance 0 PeriodicUploadTime    ${invalid_time_2}
Set_Value_FAP_PerfMgmt_Config_1_PeriodicUploadTime3         FAP.PerfMgmt.Config.1.PeriodicUploadTime    flexoran-5gnr pm-manager pm-mgmt pm-mgmt-instance 0 PeriodicUploadTime    ${invalid_time_3}
Set_Value_FAP_PerfMgmt_Config_1_PeriodicUploadTime4         FAP.PerfMgmt.Config.1.PeriodicUploadTime    flexoran-5gnr pm-manager pm-mgmt pm-mgmt-instance 0 PeriodicUploadTime    ${invalid_time_4}
Set_Value_FAP_PerfMgmt_Config_1_PeriodicUploadTime5         FAP.PerfMgmt.Config.1.PeriodicUploadTime    flexoran-5gnr pm-manager pm-mgmt pm-mgmt-instance 0 PeriodicUploadTime    ${invalid_time_5}
Set_Value_FAP_PerfMgmt_Config_1_PeriodicUploadTime6         FAP.PerfMgmt.Config.1.PeriodicUploadTime    flexoran-5gnr pm-manager pm-mgmt pm-mgmt-instance 0 PeriodicUploadTime    ${invalid_time_6}
Set_Value_FAP_PerfMgmt_Config_1_PeriodicUploadTime7         FAP.PerfMgmt.Config.1.PeriodicUploadTime    flexoran-5gnr pm-manager pm-mgmt pm-mgmt-instance 0 PeriodicUploadTime    ${invalid_time_7}
Set_Value_FAP_PerfMgmt_Config_1_PeriodicUploadTime70        FAP.PerfMgmt.Config.1.PeriodicUploadTime    flexoran-5gnr pm-manager pm-mgmt pm-mgmt-instance 0 PeriodicUploadTime    ${invalid_time_70}
Set_Value_FAP_PerfMgmt_Config_1_PeriodicUploadTime71        FAP.PerfMgmt.Config.1.PeriodicUploadTime    flexoran-5gnr pm-manager pm-mgmt pm-mgmt-instance 0 PeriodicUploadTime    ${invalid_time_71}
Set_Value_FAP_PerfMgmt_Config_1_PeriodicUploadTime72        FAP.PerfMgmt.Config.1.PeriodicUploadTime    flexoran-5gnr pm-manager pm-mgmt pm-mgmt-instance 0 PeriodicUploadTime    ${invalid_time_72}
Set_Value_FAP_PerfMgmt_Config_1_PeriodicUploadTime73        FAP.PerfMgmt.Config.1.PeriodicUploadTime    flexoran-5gnr pm-manager pm-mgmt pm-mgmt-instance 0 PeriodicUploadTime    ${invalid_time_73}
Set_Value_FAP_PerfMgmt_Config_1_PeriodicUploadTime74        FAP.PerfMgmt.Config.1.PeriodicUploadTime    flexoran-5gnr pm-manager pm-mgmt pm-mgmt-instance 0 PeriodicUploadTime    ${invalid_time_74}
Set_Value_FAP_PerfMgmt_Config_1_PeriodicUploadTime75        FAP.PerfMgmt.Config.1.PeriodicUploadTime    flexoran-5gnr pm-manager pm-mgmt pm-mgmt-instance 0 PeriodicUploadTime    ${invalid_time_75}
Set_Value_FAP_PerfMgmt_Config_1_PeriodicUploadTime76        FAP.PerfMgmt.Config.1.PeriodicUploadTime    flexoran-5gnr pm-manager pm-mgmt pm-mgmt-instance 0 PeriodicUploadTime    ${invalid_time_76}
Set_Value_FAP_PerfMgmt_Config_1_PeriodicUploadTime77        FAP.PerfMgmt.Config.1.PeriodicUploadTime    flexoran-5gnr pm-manager pm-mgmt pm-mgmt-instance 0 PeriodicUploadTime    ${invalid_time_77}
Set_Value_FAP_PerfMgmt_Config_1_PeriodicUploadTime78        FAP.PerfMgmt.Config.1.PeriodicUploadTime    flexoran-5gnr pm-manager pm-mgmt pm-mgmt-instance 0 PeriodicUploadTime    ${invalid_time_78}
Set_Value_FAP_PerfMgmt_Config_1_PeriodicUploadTime79        FAP.PerfMgmt.Config.1.PeriodicUploadTime    flexoran-5gnr pm-manager pm-mgmt pm-mgmt-instance 0 PeriodicUploadTime    ${invalid_time_79}
Set_Value_FAP_PerfMgmt_Config_1_PeriodicUploadTime8         FAP.PerfMgmt.Config.1.PeriodicUploadTime    flexoran-5gnr pm-manager pm-mgmt pm-mgmt-instance 0 PeriodicUploadTime    ${invalid_time_8}
Set_Value_FAP_PerfMgmt_Config_1_PeriodicUploadTime9         FAP.PerfMgmt.Config.1.PeriodicUploadTime    flexoran-5gnr pm-manager pm-mgmt pm-mgmt-instance 0 PeriodicUploadTime    ${invalid_time_9}
Set_Value_FAP_PerfMgmt_Config_1_PeriodicUploadTime91        FAP.PerfMgmt.Config.1.PeriodicUploadTime    flexoran-5gnr pm-manager pm-mgmt pm-mgmt-instance 0 PeriodicUploadTime    ${invalid_time_91}
Set_Value_FAP_PerfMgmt_Config_1_PeriodicUploadTime10        FAP.PerfMgmt.Config.1.PeriodicUploadTime    flexoran-5gnr pm-manager pm-mgmt pm-mgmt-instance 0 PeriodicUploadTime    ${invalid_time_10}
# not confirmed
#Set_Value_FAP_PerfMgmt_Config_1_PeriodicUploadTime11        FAP.PerfMgmt.Config.1.PeriodicUploadTime    flexoran-5gnr pm-manager pm-mgmt pm-mgmt-instance 0 PeriodicUploadTime    ${invalid_time_11}
Set_Value_FAP_PerfMgmt_Config_1_ReplenishEnable1            FAP.PerfMgmt.Config.1.ReplenishEnable    flexoran-5gnr pm-manager pm-mgmt pm-mgmt-instance 0 ReplenishEnable    2
Set_Value_FAP_PerfMgmt_Config_1_ReplenishEnable2            FAP.PerfMgmt.Config.1.ReplenishEnable    flexoran-5gnr pm-manager pm-mgmt pm-mgmt-instance 0 ReplenishEnable    -1
Set_Value_FAP_PerfMgmt_Config_1_ReplenishEnable3            FAP.PerfMgmt.Config.1.ReplenishEnable    flexoran-5gnr pm-manager pm-mgmt pm-mgmt-instance 0 ReplenishEnable    2.0
Set_Value_FAP_PerfMgmt_Config_1_ReplenishEnable4            FAP.PerfMgmt.Config.1.ReplenishEnable    flexoran-5gnr pm-manager pm-mgmt pm-mgmt-instance 0 ReplenishEnable    01
Set_Value_FAP_PerfMgmt_Config_1_ReplenishEndTime1           FAP.PerfMgmt.Config.1.ReplenishEndTime    flexoran-5gnr pm-manager pm-mgmt pm-mgmt-instance 0 ReplenishEndTime    ${invalid_time_1}
Set_Value_FAP_PerfMgmt_Config_1_ReplenishEndTime2           FAP.PerfMgmt.Config.1.ReplenishEndTime    flexoran-5gnr pm-manager pm-mgmt pm-mgmt-instance 0 ReplenishEndTime    ${invalid_time_2}
Set_Value_FAP_PerfMgmt_Config_1_ReplenishEndTime3           FAP.PerfMgmt.Config.1.ReplenishEndTime    flexoran-5gnr pm-manager pm-mgmt pm-mgmt-instance 0 ReplenishEndTime    ${invalid_time_3}
Set_Value_FAP_PerfMgmt_Config_1_ReplenishEndTime4           FAP.PerfMgmt.Config.1.ReplenishEndTime    flexoran-5gnr pm-manager pm-mgmt pm-mgmt-instance 0 ReplenishEndTime    ${invalid_time_4}
Set_Value_FAP_PerfMgmt_Config_1_ReplenishEndTime5           FAP.PerfMgmt.Config.1.ReplenishEndTime    flexoran-5gnr pm-manager pm-mgmt pm-mgmt-instance 0 ReplenishEndTime    ${invalid_time_5}
Set_Value_FAP_PerfMgmt_Config_1_ReplenishEndTime6           FAP.PerfMgmt.Config.1.ReplenishEndTime    flexoran-5gnr pm-manager pm-mgmt pm-mgmt-instance 0 ReplenishEndTime    ${invalid_time_6}
Set_Value_FAP_PerfMgmt_Config_1_ReplenishEndTime7           FAP.PerfMgmt.Config.1.ReplenishEndTime    flexoran-5gnr pm-manager pm-mgmt pm-mgmt-instance 0 ReplenishEndTime    ${invalid_time_7}
Set_Value_FAP_PerfMgmt_Config_1_ReplenishEndTime70          FAP.PerfMgmt.Config.1.ReplenishEndTime    flexoran-5gnr pm-manager pm-mgmt pm-mgmt-instance 0 ReplenishEndTime    ${invalid_time_70}
Set_Value_FAP_PerfMgmt_Config_1_ReplenishEndTime71          FAP.PerfMgmt.Config.1.ReplenishEndTime    flexoran-5gnr pm-manager pm-mgmt pm-mgmt-instance 0 ReplenishEndTime    ${invalid_time_71}
Set_Value_FAP_PerfMgmt_Config_1_ReplenishEndTime72          FAP.PerfMgmt.Config.1.ReplenishEndTime    flexoran-5gnr pm-manager pm-mgmt pm-mgmt-instance 0 ReplenishEndTime    ${invalid_time_72}
Set_Value_FAP_PerfMgmt_Config_1_ReplenishEndTime73          FAP.PerfMgmt.Config.1.ReplenishEndTime    flexoran-5gnr pm-manager pm-mgmt pm-mgmt-instance 0 ReplenishEndTime    ${invalid_time_73}
Set_Value_FAP_PerfMgmt_Config_1_ReplenishEndTime74          FAP.PerfMgmt.Config.1.ReplenishEndTime    flexoran-5gnr pm-manager pm-mgmt pm-mgmt-instance 0 ReplenishEndTime    ${invalid_time_74}
Set_Value_FAP_PerfMgmt_Config_1_ReplenishEndTime75          FAP.PerfMgmt.Config.1.ReplenishEndTime    flexoran-5gnr pm-manager pm-mgmt pm-mgmt-instance 0 ReplenishEndTime    ${invalid_time_75}
Set_Value_FAP_PerfMgmt_Config_1_ReplenishEndTime76          FAP.PerfMgmt.Config.1.ReplenishEndTime    flexoran-5gnr pm-manager pm-mgmt pm-mgmt-instance 0 ReplenishEndTime    ${invalid_time_76}
Set_Value_FAP_PerfMgmt_Config_1_ReplenishEndTime77          FAP.PerfMgmt.Config.1.ReplenishEndTime    flexoran-5gnr pm-manager pm-mgmt pm-mgmt-instance 0 ReplenishEndTime    ${invalid_time_77}
Set_Value_FAP_PerfMgmt_Config_1_ReplenishEndTime78          FAP.PerfMgmt.Config.1.ReplenishEndTime    flexoran-5gnr pm-manager pm-mgmt pm-mgmt-instance 0 ReplenishEndTime    ${invalid_time_78}
Set_Value_FAP_PerfMgmt_Config_1_ReplenishEndTime79          FAP.PerfMgmt.Config.1.ReplenishEndTime    flexoran-5gnr pm-manager pm-mgmt pm-mgmt-instance 0 ReplenishEndTime    ${invalid_time_79}
Set_Value_FAP_PerfMgmt_Config_1_ReplenishEndTime8           FAP.PerfMgmt.Config.1.ReplenishEndTime    flexoran-5gnr pm-manager pm-mgmt pm-mgmt-instance 0 ReplenishEndTime    ${invalid_time_8}
Set_Value_FAP_PerfMgmt_Config_1_ReplenishEndTime9           FAP.PerfMgmt.Config.1.ReplenishEndTime    flexoran-5gnr pm-manager pm-mgmt pm-mgmt-instance 0 ReplenishEndTime    ${invalid_time_9}
Set_Value_FAP_PerfMgmt_Config_1_ReplenishEndTime91          FAP.PerfMgmt.Config.1.ReplenishEndTime    flexoran-5gnr pm-manager pm-mgmt pm-mgmt-instance 0 ReplenishEndTime    ${invalid_time_91}
Set_Value_FAP_PerfMgmt_Config_1_ReplenishEndTime10          FAP.PerfMgmt.Config.1.ReplenishEndTime    flexoran-5gnr pm-manager pm-mgmt pm-mgmt-instance 0 ReplenishEndTime    ${invalid_time_10}
# not confirmed
#Set_Value_FAP_PerfMgmt_Config_1_ReplenishEndTime11          FAP.PerfMgmt.Config.1.ReplenishEndTime    flexoran-5gnr pm-manager pm-mgmt pm-mgmt-instance 0 ReplenishEndTime    ${invalid_time_11}
Set_Value_FAP_PerfMgmt_Config_1_ReplenishStartTime1         FAP.PerfMgmt.Config.1.ReplenishStartTime    flexoran-5gnr pm-manager pm-mgmt pm-mgmt-instance 0 ReplenishBeginTime    ${invalid_time_1}
Set_Value_FAP_PerfMgmt_Config_1_ReplenishStartTime2         FAP.PerfMgmt.Config.1.ReplenishStartTime    flexoran-5gnr pm-manager pm-mgmt pm-mgmt-instance 0 ReplenishBeginTime    ${invalid_time_2}
Set_Value_FAP_PerfMgmt_Config_1_ReplenishStartTime3         FAP.PerfMgmt.Config.1.ReplenishStartTime    flexoran-5gnr pm-manager pm-mgmt pm-mgmt-instance 0 ReplenishBeginTime    ${invalid_time_3}
Set_Value_FAP_PerfMgmt_Config_1_ReplenishStartTime4         FAP.PerfMgmt.Config.1.ReplenishStartTime    flexoran-5gnr pm-manager pm-mgmt pm-mgmt-instance 0 ReplenishBeginTime    ${invalid_time_4}
Set_Value_FAP_PerfMgmt_Config_1_ReplenishStartTime5         FAP.PerfMgmt.Config.1.ReplenishStartTime    flexoran-5gnr pm-manager pm-mgmt pm-mgmt-instance 0 ReplenishBeginTime    ${invalid_time_5}
Set_Value_FAP_PerfMgmt_Config_1_ReplenishStartTime6         FAP.PerfMgmt.Config.1.ReplenishStartTime    flexoran-5gnr pm-manager pm-mgmt pm-mgmt-instance 0 ReplenishBeginTime    ${invalid_time_6}
Set_Value_FAP_PerfMgmt_Config_1_ReplenishStartTime7         FAP.PerfMgmt.Config.1.ReplenishStartTime    flexoran-5gnr pm-manager pm-mgmt pm-mgmt-instance 0 ReplenishBeginTime    ${invalid_time_7}
Set_Value_FAP_PerfMgmt_Config_1_ReplenishStartTime70        FAP.PerfMgmt.Config.1.ReplenishStartTime    flexoran-5gnr pm-manager pm-mgmt pm-mgmt-instance 0 ReplenishBeginTime    ${invalid_time_70}
Set_Value_FAP_PerfMgmt_Config_1_ReplenishStartTime71        FAP.PerfMgmt.Config.1.ReplenishStartTime    flexoran-5gnr pm-manager pm-mgmt pm-mgmt-instance 0 ReplenishBeginTime    ${invalid_time_71}
Set_Value_FAP_PerfMgmt_Config_1_ReplenishStartTime72        FAP.PerfMgmt.Config.1.ReplenishStartTime    flexoran-5gnr pm-manager pm-mgmt pm-mgmt-instance 0 ReplenishBeginTime    ${invalid_time_72}
Set_Value_FAP_PerfMgmt_Config_1_ReplenishStartTime73        FAP.PerfMgmt.Config.1.ReplenishStartTime    flexoran-5gnr pm-manager pm-mgmt pm-mgmt-instance 0 ReplenishBeginTime    ${invalid_time_73}
Set_Value_FAP_PerfMgmt_Config_1_ReplenishStartTime74        FAP.PerfMgmt.Config.1.ReplenishStartTime    flexoran-5gnr pm-manager pm-mgmt pm-mgmt-instance 0 ReplenishBeginTime    ${invalid_time_74}
Set_Value_FAP_PerfMgmt_Config_1_ReplenishStartTime75        FAP.PerfMgmt.Config.1.ReplenishStartTime    flexoran-5gnr pm-manager pm-mgmt pm-mgmt-instance 0 ReplenishBeginTime    ${invalid_time_75}
Set_Value_FAP_PerfMgmt_Config_1_ReplenishStartTime76        FAP.PerfMgmt.Config.1.ReplenishStartTime    flexoran-5gnr pm-manager pm-mgmt pm-mgmt-instance 0 ReplenishBeginTime    ${invalid_time_76}
Set_Value_FAP_PerfMgmt_Config_1_ReplenishStartTime77        FAP.PerfMgmt.Config.1.ReplenishStartTime    flexoran-5gnr pm-manager pm-mgmt pm-mgmt-instance 0 ReplenishBeginTime    ${invalid_time_77}
Set_Value_FAP_PerfMgmt_Config_1_ReplenishStartTime78        FAP.PerfMgmt.Config.1.ReplenishStartTime    flexoran-5gnr pm-manager pm-mgmt pm-mgmt-instance 0 ReplenishBeginTime    ${invalid_time_78}
Set_Value_FAP_PerfMgmt_Config_1_ReplenishStartTime79        FAP.PerfMgmt.Config.1.ReplenishStartTime    flexoran-5gnr pm-manager pm-mgmt pm-mgmt-instance 0 ReplenishBeginTime    ${invalid_time_79}

Set_Value_FAP_PerfMgmt_Config_1_ReplenishStartTime8         FAP.PerfMgmt.Config.1.ReplenishStartTime    flexoran-5gnr pm-manager pm-mgmt pm-mgmt-instance 0 ReplenishBeginTime    ${invalid_time_8}
Set_Value_FAP_PerfMgmt_Config_1_ReplenishStartTime9         FAP.PerfMgmt.Config.1.ReplenishStartTime    flexoran-5gnr pm-manager pm-mgmt pm-mgmt-instance 0 ReplenishBeginTime    ${invalid_time_9}
Set_Value_FAP_PerfMgmt_Config_1_ReplenishStartTime91        FAP.PerfMgmt.Config.1.ReplenishStartTime    flexoran-5gnr pm-manager pm-mgmt pm-mgmt-instance 0 ReplenishBeginTime    ${invalid_time_91}
Set_Value_FAP_PerfMgmt_Config_1_ReplenishStartTime10        FAP.PerfMgmt.Config.1.ReplenishStartTime    flexoran-5gnr pm-manager pm-mgmt pm-mgmt-instance 0 ReplenishBeginTime    ${invalid_time_10}
# not confirmed
#Set_Value_FAP_PerfMgmt_Config_1_ReplenishStartTime11        FAP.PerfMgmt.Config.1.ReplenishStartTime    flexoran-5gnr pm-manager pm-mgmt pm-mgmt-instance 0 ReplenishBeginTime    ${invalid_time_11}
Set_Value_FAP_PerfMgmt_Config_1_URL1                        FAP.PerfMgmt.Config.1.URL    flexoran-5gnr pm-manager pm-mgmt pm-mgmt-instance 0 URL    ${string_257}
Set_Value_FAP_PerfMgmt_Config_1_Username1                   FAP.PerfMgmt.Config.1.Username    flexoran-5gnr pm-manager pm-mgmt pm-mgmt-instance 0 Username    ${string_257}
Set_Value_FAP_SCMgmt_Config_1_MaxUEs1                       FAP.SCMgmt.Config.1.MaxUEs    flexoran-5gnr sc-manager BaseParams MaxUEs    -1
Set_Value_FAP_SCMgmt_Config_1_MaxUEs2                       FAP.SCMgmt.Config.1.MaxUEs    flexoran-5gnr sc-manager BaseParams MaxUEs    a
Set_Value_FAP_SCMgmt_Config_1_MaxUEs3                       FAP.SCMgmt.Config.1.MaxUEs    flexoran-5gnr sc-manager BaseParams MaxUEs    4294967296
Set_Value_FAP_SCMgmt_Config_1_P2PNEMode1                    FAP.SCMgmt.Config.1.P2PNEMode    flexoran-5gnr sc-manager BaseParams P2PNEMode    -1
Set_Value_FAP_SCMgmt_Config_1_P2PNEMode2                    FAP.SCMgmt.Config.1.P2PNEMode    flexoran-5gnr sc-manager BaseParams P2PNEMode    3
Set_Value_FAP_SCMgmt_Config_1_P2PNEMode3                    FAP.SCMgmt.Config.1.P2PNEMode    flexoran-5gnr sc-manager BaseParams P2PNEMode    10
# not confirmed
#Set_Value_FAP_SCMgmt_Config_1_SCDatePeriod1                 FAP.SCMgmt.Config.1.SCDatePeriod    flexoran-5gnr sc-manager BaseParams SCDatePeriod    ${invalid_date_range1}
#Set_Value_FAP_SCMgmt_Config_1_SCDatePeriod2                 FAP.SCMgmt.Config.1.SCDatePeriod    flexoran-5gnr sc-manager BaseParams SCDatePeriod    ${invalid_date_range2}
#Set_Value_FAP_SCMgmt_Config_1_SCDatePeriod3                 FAP.SCMgmt.Config.1.SCDatePeriod    flexoran-5gnr sc-manager BaseParams SCDatePeriod    ${invalid_date_range3}
#Set_Value_FAP_SCMgmt_Config_1_SCDatePeriod4                 FAP.SCMgmt.Config.1.SCDatePeriod    flexoran-5gnr sc-manager BaseParams SCDatePeriod    ${invalid_date_range4}
#Set_Value_FAP_SCMgmt_Config_1_SCDatePeriod5                 FAP.SCMgmt.Config.1.SCDatePeriod    flexoran-5gnr sc-manager BaseParams SCDatePeriod    ${invalid_date_range5}
#Set_Value_FAP_SCMgmt_Config_1_SCDatePeriod6                 FAP.SCMgmt.Config.1.SCDatePeriod    flexoran-5gnr sc-manager BaseParams SCDatePeriod    ${invalid_date_range6}
#Set_Value_FAP_SCMgmt_Config_1_SCDatePeriod7                 FAP.SCMgmt.Config.1.SCDatePeriod    flexoran-5gnr sc-manager BaseParams SCDatePeriod    ${invalid_date_range7}
#Set_Value_FAP_SCMgmt_Config_1_SCDatePeriod8                 FAP.SCMgmt.Config.1.SCDatePeriod    flexoran-5gnr sc-manager BaseParams SCDatePeriod    ${invalid_date_range8}
#Set_Value_FAP_SCMgmt_Config_1_SCDatePeriod9                 FAP.SCMgmt.Config.1.SCDatePeriod    flexoran-5gnr sc-manager BaseParams SCDatePeriod    ${invalid_date_range9}
#Set_Value_FAP_SCMgmt_Config_1_SCDatePeriod10                 FAP.SCMgmt.Config.1.SCDatePeriod    flexoran-5gnr sc-manager BaseParams SCDatePeriod    ${invalid_date_range10}
#Set_Value_FAP_SCMgmt_Config_1_SCDatePeriod11                 FAP.SCMgmt.Config.1.SCDatePeriod    flexoran-5gnr sc-manager BaseParams SCDatePeriod    ${invalid_date_range11}
#Set_Value_FAP_SCMgmt_Config_1_SCDatePeriod12                 FAP.SCMgmt.Config.1.SCDatePeriod    flexoran-5gnr sc-manager BaseParams SCDatePeriod    ${invalid_date_range12}
#Set_Value_FAP_SCMgmt_Config_1_SCDatePeriod13                 FAP.SCMgmt.Config.1.SCDatePeriod    flexoran-5gnr sc-manager BaseParams SCDatePeriod    ${invalid_date_range13}
Set_Value_FAP_SCMgmt_Config_1_SCEnable1                     FAP.SCMgmt.Config.1.SCEnable    flexoran-5gnr sc-manager BaseParams SCDatePeriod    -1
Set_Value_FAP_SCMgmt_Config_1_SCEnable2                     FAP.SCMgmt.Config.1.SCEnable    flexoran-5gnr sc-manager BaseParams SCDatePeriod    2
Set_Value_FAP_SCMgmt_Config_1_SCEnable3                     FAP.SCMgmt.Config.1.SCEnable    flexoran-5gnr sc-manager BaseParams SCDatePeriod    01
Set_Value_FAP_SCMgmt_Config_1_SCEnable4                     FAP.SCMgmt.Config.1.SCEnable    flexoran-5gnr sc-manager BaseParams SCDatePeriod    2.0
Set_Value_FAP_SCMgmt_Config_1_SCEnable5                     FAP.SCMgmt.Config.1.SCEnable    flexoran-5gnr sc-manager BaseParams SCDatePeriod    a
# not confirmed
#Set_Value_FAP_SCMgmt_Config_1_SCTimePeriod11    FAP.SCMgmt.Config.1.SCTimePeriod1    flexoran-5gnr sc-manager BaseParams SCTimePeriod1    ${invalid_time_range1}
#Set_Value_FAP_SCMgmt_Config_1_SCTimePeriod12    FAP.SCMgmt.Config.1.SCTimePeriod1    flexoran-5gnr sc-manager BaseParams SCTimePeriod1    ${invalid_time_range2}
#Set_Value_FAP_SCMgmt_Config_1_SCTimePeriod13    FAP.SCMgmt.Config.1.SCTimePeriod1    flexoran-5gnr sc-manager BaseParams SCTimePeriod1    ${invalid_time_range3}
#Set_Value_FAP_SCMgmt_Config_1_SCTimePeriod14    FAP.SCMgmt.Config.1.SCTimePeriod1    flexoran-5gnr sc-manager BaseParams SCTimePeriod1    ${invalid_time_range4}
#Set_Value_FAP_SCMgmt_Config_1_SCTimePeriod15    FAP.SCMgmt.Config.1.SCTimePeriod1    flexoran-5gnr sc-manager BaseParams SCTimePeriod1    ${invalid_time_range5}
#Set_Value_FAP_SCMgmt_Config_1_SCTimePeriod16    FAP.SCMgmt.Config.1.SCTimePeriod1    flexoran-5gnr sc-manager BaseParams SCTimePeriod1    ${invalid_time_range6}
#Set_Value_FAP_SCMgmt_Config_1_SCTimePeriod17    FAP.SCMgmt.Config.1.SCTimePeriod1    flexoran-5gnr sc-manager BaseParams SCTimePeriod1    ${invalid_time_range7}
#Set_Value_FAP_SCMgmt_Config_1_SCTimePeriod18    FAP.SCMgmt.Config.1.SCTimePeriod1    flexoran-5gnr sc-manager BaseParams SCTimePeriod1    ${invalid_time_range8}
#Set_Value_FAP_SCMgmt_Config_1_SCTimePeriod21    FAP.SCMgmt.Config.1.SCTimePeriod2    flexoran-5gnr sc-manager BaseParams SCTimePeriod2    ${invalid_time_range1}
#Set_Value_FAP_SCMgmt_Config_1_SCTimePeriod22    FAP.SCMgmt.Config.1.SCTimePeriod2    flexoran-5gnr sc-manager BaseParams SCTimePeriod2    ${invalid_time_range2}
#Set_Value_FAP_SCMgmt_Config_1_SCTimePeriod23    FAP.SCMgmt.Config.1.SCTimePeriod2    flexoran-5gnr sc-manager BaseParams SCTimePeriod2    ${invalid_time_range3}
#Set_Value_FAP_SCMgmt_Config_1_SCTimePeriod24    FAP.SCMgmt.Config.1.SCTimePeriod2    flexoran-5gnr sc-manager BaseParams SCTimePeriod2    ${invalid_time_range4}
#Set_Value_FAP_SCMgmt_Config_1_SCTimePeriod25    FAP.SCMgmt.Config.1.SCTimePeriod2    flexoran-5gnr sc-manager BaseParams SCTimePeriod2    ${invalid_time_range5}
#Set_Value_FAP_SCMgmt_Config_1_SCTimePeriod26    FAP.SCMgmt.Config.1.SCTimePeriod2    flexoran-5gnr sc-manager BaseParams SCTimePeriod2    ${invalid_time_range6}
#Set_Value_FAP_SCMgmt_Config_1_SCTimePeriod27    FAP.SCMgmt.Config.1.SCTimePeriod2    flexoran-5gnr sc-manager BaseParams SCTimePeriod2    ${invalid_time_range7}
#Set_Value_FAP_SCMgmt_Config_1_SCTimePeriod28    FAP.SCMgmt.Config.1.SCTimePeriod2    flexoran-5gnr sc-manager BaseParams SCTimePeriod2    ${invalid_time_range8}
#Set_Value_FAP_SCMgmt_Config_1_SCTimePeriod31    FAP.SCMgmt.Config.1.SCTimePeriod3    flexoran-5gnr sc-manager BaseParams SCTimePeriod3    ${invalid_time_range1}
#Set_Value_FAP_SCMgmt_Config_1_SCTimePeriod32    FAP.SCMgmt.Config.1.SCTimePeriod3    flexoran-5gnr sc-manager BaseParams SCTimePeriod3    ${invalid_time_range2}
#Set_Value_FAP_SCMgmt_Config_1_SCTimePeriod33    FAP.SCMgmt.Config.1.SCTimePeriod3    flexoran-5gnr sc-manager BaseParams SCTimePeriod3    ${invalid_time_range3}
#Set_Value_FAP_SCMgmt_Config_1_SCTimePeriod34    FAP.SCMgmt.Config.1.SCTimePeriod3    flexoran-5gnr sc-manager BaseParams SCTimePeriod3    ${invalid_time_range4}
#Set_Value_FAP_SCMgmt_Config_1_SCTimePeriod35    FAP.SCMgmt.Config.1.SCTimePeriod3    flexoran-5gnr sc-manager BaseParams SCTimePeriod3    ${invalid_time_range5}
#Set_Value_FAP_SCMgmt_Config_1_SCTimePeriod36    FAP.SCMgmt.Config.1.SCTimePeriod3    flexoran-5gnr sc-manager BaseParams SCTimePeriod3    ${invalid_time_range6}
#Set_Value_FAP_SCMgmt_Config_1_SCTimePeriod37    FAP.SCMgmt.Config.1.SCTimePeriod3    flexoran-5gnr sc-manager BaseParams SCTimePeriod3    ${invalid_time_range7}
#Set_Value_FAP_SCMgmt_Config_1_SCTimePeriod38    FAP.SCMgmt.Config.1.SCTimePeriod3    flexoran-5gnr sc-manager BaseParams SCTimePeriod3    ${invalid_time_range8}
#Set_Value_FAP_SCMgmt_Config_1_SCTimePeriod41    FAP.SCMgmt.Config.1.SCTimePeriod4    flexoran-5gnr sc-manager BaseParams SCTimePeriod4    ${invalid_time_range1}
#Set_Value_FAP_SCMgmt_Config_1_SCTimePeriod42    FAP.SCMgmt.Config.1.SCTimePeriod4    flexoran-5gnr sc-manager BaseParams SCTimePeriod4    ${invalid_time_range2}
#Set_Value_FAP_SCMgmt_Config_1_SCTimePeriod43    FAP.SCMgmt.Config.1.SCTimePeriod4    flexoran-5gnr sc-manager BaseParams SCTimePeriod4    ${invalid_time_range3}
#Set_Value_FAP_SCMgmt_Config_1_SCTimePeriod44    FAP.SCMgmt.Config.1.SCTimePeriod4    flexoran-5gnr sc-manager BaseParams SCTimePeriod4    ${invalid_time_range4}
#Set_Value_FAP_SCMgmt_Config_1_SCTimePeriod45    FAP.SCMgmt.Config.1.SCTimePeriod4    flexoran-5gnr sc-manager BaseParams SCTimePeriod4    ${invalid_time_range5}
#Set_Value_FAP_SCMgmt_Config_1_SCTimePeriod46    FAP.SCMgmt.Config.1.SCTimePeriod4    flexoran-5gnr sc-manager BaseParams SCTimePeriod4    ${invalid_time_range6}
#Set_Value_FAP_SCMgmt_Config_1_SCTimePeriod47    FAP.SCMgmt.Config.1.SCTimePeriod4    flexoran-5gnr sc-manager BaseParams SCTimePeriod4    ${invalid_time_range7}
#Set_Value_FAP_SCMgmt_Config_1_SCTimePeriod48    FAP.SCMgmt.Config.1.SCTimePeriod4    flexoran-5gnr sc-manager BaseParams SCTimePeriod4    ${invalid_time_range8}
#Set_Value_FAP_SCMgmt_Config_1_SCTimePeriod51    FAP.SCMgmt.Config.1.SCTimePeriod5    flexoran-5gnr sc-manager BaseParams SCTimePeriod5    ${invalid_time_range1}
#Set_Value_FAP_SCMgmt_Config_1_SCTimePeriod52    FAP.SCMgmt.Config.1.SCTimePeriod5    flexoran-5gnr sc-manager BaseParams SCTimePeriod5    ${invalid_time_range2}
#Set_Value_FAP_SCMgmt_Config_1_SCTimePeriod53    FAP.SCMgmt.Config.1.SCTimePeriod5    flexoran-5gnr sc-manager BaseParams SCTimePeriod5    ${invalid_time_range3}
#Set_Value_FAP_SCMgmt_Config_1_SCTimePeriod54    FAP.SCMgmt.Config.1.SCTimePeriod5    flexoran-5gnr sc-manager BaseParams SCTimePeriod5    ${invalid_time_range4}
#Set_Value_FAP_SCMgmt_Config_1_SCTimePeriod55    FAP.SCMgmt.Config.1.SCTimePeriod5    flexoran-5gnr sc-manager BaseParams SCTimePeriod5    ${invalid_time_range5}
#Set_Value_FAP_SCMgmt_Config_1_SCTimePeriod56    FAP.SCMgmt.Config.1.SCTimePeriod5    flexoran-5gnr sc-manager BaseParams SCTimePeriod5    ${invalid_time_range6}
#Set_Value_FAP_SCMgmt_Config_1_SCTimePeriod57    FAP.SCMgmt.Config.1.SCTimePeriod5    flexoran-5gnr sc-manager BaseParams SCTimePeriod5    ${invalid_time_range7}
#Set_Value_FAP_SCMgmt_Config_1_SCTimePeriod58    FAP.SCMgmt.Config.1.SCTimePeriod5    flexoran-5gnr sc-manager BaseParams SCTimePeriod5    ${invalid_time_range8}
Set_Value_FAP_SCMgmt_Config_1_SCTimeamplePeriod1     FAP.SCMgmt.Config.1.SamplePeriod    flexoran-5gnr sc-manager BaseParams SamplePeriod    -1
Set_Value_FAP_SCMgmt_Config_1_SCTimeamplePeriod2     FAP.SCMgmt.Config.1.SamplePeriod    flexoran-5gnr sc-manager BaseParams SamplePeriod    4294967296
#
Set_Value_FAP_SCMgmt_Config_1_UuAllEnable1    FAP.SCMgmt.Config.1.UuAllEnable    flexoran-5gnr sc-manager BaseParams UuAllEnable    -1
Set_Value_FAP_SCMgmt_Config_1_UuAllEnable2    FAP.SCMgmt.Config.1.UuAllEnable    flexoran-5gnr sc-manager BaseParams UuAllEnable    2
Set_Value_FAP_SCMgmt_Config_1_UuAllEnable3    FAP.SCMgmt.Config.1.UuAllEnable    flexoran-5gnr sc-manager BaseParams UuAllEnable    01
Set_Value_FAP_SCMgmt_Config_1_UuAllEnable4    FAP.SCMgmt.Config.1.UuAllEnable    flexoran-5gnr sc-manager BaseParams UuAllEnable    2.0
Set_Value_FAP_SCMgmt_Config_1_UuAllEnable5    FAP.SCMgmt.Config.1.UuAllEnable    flexoran-5gnr sc-manager BaseParams UuAllEnable    t
Set_Value_FAP_SCMgmt_Config_1_UuCounterCheckEnable1    FAP.SCMgmt.Config.1.UuCounterCheckEnable    flexoran-5gnr sc-manager UuInterface UuCounterCheckEnable    -1
Set_Value_FAP_SCMgmt_Config_1_UuCounterCheckEnable2    FAP.SCMgmt.Config.1.UuCounterCheckEnable    flexoran-5gnr sc-manager UuInterface UuCounterCheckEnable    2
Set_Value_FAP_SCMgmt_Config_1_UuCounterCheckEnable3    FAP.SCMgmt.Config.1.UuCounterCheckEnable    flexoran-5gnr sc-manager UuInterface UuCounterCheckEnable    01
Set_Value_FAP_SCMgmt_Config_1_UuCounterCheckEnable4    FAP.SCMgmt.Config.1.UuCounterCheckEnable    flexoran-5gnr sc-manager UuInterface UuCounterCheckEnable    2.0
Set_Value_FAP_SCMgmt_Config_1_UuCounterCheckResponseEnable1    FAP.SCMgmt.Config.1.UuCounterCheckResponseEnable    flexoran-5gnr sc-manager UuInterface UuCounterCheckResponseEnable    -1
Set_Value_FAP_SCMgmt_Config_1_UuCounterCheckResponseEnable2    FAP.SCMgmt.Config.1.UuCounterCheckResponseEnable    flexoran-5gnr sc-manager UuInterface UuCounterCheckResponseEnable    2
Set_Value_FAP_SCMgmt_Config_1_UuCounterCheckResponseEnable3    FAP.SCMgmt.Config.1.UuCounterCheckResponseEnable    flexoran-5gnr sc-manager UuInterface UuCounterCheckResponseEnable    01
Set_Value_FAP_SCMgmt_Config_1_UuCounterCheckResponseEnable4    FAP.SCMgmt.Config.1.UuCounterCheckResponseEnable    flexoran-5gnr sc-manager UuInterface UuCounterCheckResponseEnable    2.0

Set_Value_FAP_SCMgmt_Config_1_UuDLInformationTransferEnable1    FAP.SCMgmt.Config.1.UuDLInformationTransferEnable    flexoran-5gnr sc-manager UuInterface UuDLInformationTransferEnable     -1
Set_Value_FAP_SCMgmt_Config_1_UuDLInformationTransferEnable2    FAP.SCMgmt.Config.1.UuDLInformationTransferEnable    flexoran-5gnr sc-manager UuInterface UuDLInformationTransferEnable     2
Set_Value_FAP_SCMgmt_Config_1_UuDLInformationTransferEnable3    FAP.SCMgmt.Config.1.UuDLInformationTransferEnable    flexoran-5gnr sc-manager UuInterface UuDLInformationTransferEnable     01
Set_Value_FAP_SCMgmt_Config_1_UuDLInformationTransferEnable4    FAP.SCMgmt.Config.1.UuDLInformationTransferEnable    flexoran-5gnr sc-manager UuInterface UuDLInformationTransferEnable     2.0

Set_Value_FAP_SCMgmt_Config_1_UuEnable1    FAP.SCMgmt.Config.1.UuEnable    flexoran-5gnr sc-manager BaseParams UuEnable    -1
Set_Value_FAP_SCMgmt_Config_1_UuEnable2    FAP.SCMgmt.Config.1.UuEnable    flexoran-5gnr sc-manager BaseParams UuEnable    2
Set_Value_FAP_SCMgmt_Config_1_UuEnable3    FAP.SCMgmt.Config.1.UuEnable    flexoran-5gnr sc-manager BaseParams UuEnable    01
Set_Value_FAP_SCMgmt_Config_1_UuEnable4    FAP.SCMgmt.Config.1.UuEnable    flexoran-5gnr sc-manager BaseParams UuEnable    2.0

Set_Value_FAP_SCMgmt_Config_1_UuExtendAllEnable1    FAP.SCMgmt.Config.1.UuExtendAllEnable    flexoran-5gnr sc-manager BaseParams UuExtendAllEnable    -1
Set_Value_FAP_SCMgmt_Config_1_UuExtendAllEnable2    FAP.SCMgmt.Config.1.UuExtendAllEnable    flexoran-5gnr sc-manager BaseParams UuExtendAllEnable    2
Set_Value_FAP_SCMgmt_Config_1_UuExtendCQIEnable1    FAP.SCMgmt.Config.1.UuExtendCQIEnable    flexoran-5gnr sc-manager UuExtendInterface UuExtendCQIEnable    -1
Set_Value_FAP_SCMgmt_Config_1_UuExtendCQIEnable2    FAP.SCMgmt.Config.1.UuExtendCQIEnable    flexoran-5gnr sc-manager UuExtendInterface UuExtendCQIEnable    2
Set_Value_FAP_SCMgmt_Config_1_UuExtendDtchPrbAssnDlEnable1    FAP.SCMgmt.Config.1.UuExtendDtchPrbAssnDlEnable    flexoran-5gnr sc-manager UuExtendInterface UuExtendDtchPrbAssnDlEnable    -1
Set_Value_FAP_SCMgmt_Config_1_UuExtendDtchPrbAssnDlEnable2    FAP.SCMgmt.Config.1.UuExtendDtchPrbAssnDlEnable    flexoran-5gnr sc-manager UuExtendInterface UuExtendDtchPrbAssnDlEnable    2
Set_Value_FAP_SCMgmt_Config_1_UuExtendDtchPrbAssnUlEnable1    FAP.SCMgmt.Config.1.UuExtendDtchPrbAssnUlEnable    flexoran-5gnr sc-manager UuExtendInterface UuExtendDtchPrbAssnUlEnable    -1
Set_Value_FAP_SCMgmt_Config_1_UuExtendDtchPrbAssnUlEnable2    FAP.SCMgmt.Config.1.UuExtendDtchPrbAssnUlEnable    flexoran-5gnr sc-manager UuExtendInterface UuExtendDtchPrbAssnUlEnable    2
Set_Value_FAP_SCMgmt_Config_1_UuExtendDtchPrbTotDlEnable1    FAP.SCMgmt.Config.1.UuExtendDtchPrbTotDlEnable    flexoran-5gnr sc-manager UuExtendInterface UuExtendDtchPrbTotDlEnable    -1
Set_Value_FAP_SCMgmt_Config_1_UuExtendDtchPrbTotDlEnable2    FAP.SCMgmt.Config.1.UuExtendDtchPrbTotDlEnable    flexoran-5gnr sc-manager UuExtendInterface UuExtendDtchPrbTotDlEnable    2
Set_Value_FAP_SCMgmt_Config_1_UuExtendDtchPrbTotUlEnable1    FAP.SCMgmt.Config.1.UuExtendDtchPrbTotUlEnable    flexoran-5gnr sc-manager UuExtendInterface UuExtendDtchPrbTotUlEnable    -1
Set_Value_FAP_SCMgmt_Config_1_UuExtendDtchPrbTotUlEnable2    FAP.SCMgmt.Config.1.UuExtendDtchPrbTotUlEnable    flexoran-5gnr sc-manager UuExtendInterface UuExtendDtchPrbTotUlEnable    2
Set_Value_FAP_SCMgmt_Config_1_UuExtendEnable1    FAP.SCMgmt.Config.1.UuExtendEnable    flexoran-5gnr sc-manager BaseParams UuExtendEnable    -1
Set_Value_FAP_SCMgmt_Config_1_UuExtendEnable2    FAP.SCMgmt.Config.1.UuExtendEnable    flexoran-5gnr sc-manager BaseParams UuExtendEnable    2
Set_Value_FAP_SCMgmt_Config_1_UuExtendgNBReceivedInterfereEnable1    FAP.SCMgmt.Config.1.UuExtendgNBReceivedInterfereEnable    flexoran-5gnr sc-manager UuExtendInterface UuExtendgNBReceivedInterfereEnable    -1
Set_Value_FAP_SCMgmt_Config_1_UuExtendgNBReceivedInterfereEnable2    FAP.SCMgmt.Config.1.UuExtendgNBReceivedInterfereEnable    flexoran-5gnr sc-manager UuExtendInterface UuExtendgNBReceivedInterfereEnable    2
Set_Value_FAP_SCMgmt_Config_1_UuExtendPHREnable1    FAP.SCMgmt.Config.1.UuExtendPHREnable    flexoran-5gnr sc-manager UuExtendInterface UuExtendPHREnable    -1
Set_Value_FAP_SCMgmt_Config_1_UuExtendPHREnable2    FAP.SCMgmt.Config.1.UuExtendPHREnable    flexoran-5gnr sc-manager UuExtendInterface UuExtendPHREnable    2
Set_Value_FAP_SCMgmt_Config_1_UuExtendTAEnable1    FAP.SCMgmt.Config.1.UuExtendTAEnable    flexoran-5gnr sc-manager UuExtendInterface UuExtendTAEnable    -1
Set_Value_FAP_SCMgmt_Config_1_UuExtendTAEnable2    FAP.SCMgmt.Config.1.UuExtendTAEnable    flexoran-5gnr sc-manager UuExtendInterface UuExtendTAEnable    2
Set_Value_FAP_SCMgmt_Config_1_UuExtendULSINREnable1    FAP.SCMgmt.Config.1.UuExtendULSINREnable    flexoran-5gnr sc-manager UuExtendInterface UuExtendULSINREnable    -1
Set_Value_FAP_SCMgmt_Config_1_UuExtendULSINREnable2    FAP.SCMgmt.Config.1.UuExtendULSINREnable    flexoran-5gnr sc-manager UuExtendInterface UuExtendULSINREnable    2
Set_Value_FAP_SCMgmt_Config_1_UuLocationMeasurementIndicationEnable1    FAP.SCMgmt.Config.1.UuLocationMeasurementIndicationEnable    flexoran-5gnr sc-manager UuInterface UuLocationMeasurementIndicationEnable    -1
Set_Value_FAP_SCMgmt_Config_1_UuLocationMeasurementIndicationEnable2    FAP.SCMgmt.Config.1.UuLocationMeasurementIndicationEnable    flexoran-5gnr sc-manager UuInterface UuLocationMeasurementIndicationEnable    2
Set_Value_FAP_SCMgmt_Config_1_UuMeasurementReportEnable1    FAP.SCMgmt.Config.1.UuMeasurementReportEnable    flexoran-5gnr sc-manager UuInterface UuMeasurementReportEnable    -1
Set_Value_FAP_SCMgmt_Config_1_UuMeasurementReportEnable2    FAP.SCMgmt.Config.1.UuMeasurementReportEnable    flexoran-5gnr sc-manager UuInterface UuMeasurementReportEnable    2
Set_Value_FAP_SCMgmt_Config_1_UuMobilityFromNRCommandEnable1    FAP.SCMgmt.Config.1.UuMobilityFromNRCommandEnable    flexoran-5gnr sc-manager UuInterface UuMobilityFromNRCommandEnable    -1
Set_Value_FAP_SCMgmt_Config_1_UuMobilityFromNRCommandEnable2    FAP.SCMgmt.Config.1.UuMobilityFromNRCommandEnable    flexoran-5gnr sc-manager UuInterface UuMobilityFromNRCommandEnable    2
Set_Value_FAP_SCMgmt_Config_1_UuRRCReconfigurationCompleteEnable1    FAP.SCMgmt.Config.1.UuRRCReconfigurationCompleteEnable    flexoran-5gnr sc-manager UuInterface UuRRCReconfigurationCompleteEnable    -1
Set_Value_FAP_SCMgmt_Config_1_UuRRCReconfigurationCompleteEnable2    FAP.SCMgmt.Config.1.UuRRCReconfigurationCompleteEnable    flexoran-5gnr sc-manager UuInterface UuRRCReconfigurationCompleteEnable    2
Set_Value_FAP_SCMgmt_Config_1_UuRRCReconfigurationEnable1    FAP.SCMgmt.Config.1.UuRRCReconfigurationEnable    flexoran-5gnr sc-manager UuInterface UuRRCReconfigurationEnable    -1
Set_Value_FAP_SCMgmt_Config_1_UuRRCReconfigurationEnable2    FAP.SCMgmt.Config.1.UuRRCReconfigurationEnable    flexoran-5gnr sc-manager UuInterface UuRRCReconfigurationEnable    2
Set_Value_FAP_SCMgmt_Config_1_UuRRCReestablishmentCompleteEnable1    FAP.SCMgmt.Config.1.UuRRCReestablishmentCompleteEnable    flexoran-5gnr sc-manager UuInterface UuRRCReestablishmentCompleteEnable    -1
Set_Value_FAP_SCMgmt_Config_1_UuRRCReestablishmentCompleteEnable2    FAP.SCMgmt.Config.1.UuRRCReestablishmentCompleteEnable    flexoran-5gnr sc-manager UuInterface UuRRCReestablishmentCompleteEnable    2
Set_Value_FAP_SCMgmt_Config_1_UuRRCReestablishmentEnable1    FAP.SCMgmt.Config.1.UuRRCReestablishmentEnable    flexoran-5gnr sc-manager UuInterface UuRRCReestablishmentEnable    -1
Set_Value_FAP_SCMgmt_Config_1_UuRRCReestablishmentEnable2    FAP.SCMgmt.Config.1.UuRRCReestablishmentEnable    flexoran-5gnr sc-manager UuInterface UuRRCReestablishmentEnable    2
Set_Value_FAP_SCMgmt_Config_1_UuRRCReestablishmentRequestEnable1    FAP.SCMgmt.Config.1.UuRRCReestablishmentRequestEnable    flexoran-5gnr sc-manager UuInterface UuRRCReestablishmentRequestEnable    -1
Set_Value_FAP_SCMgmt_Config_1_UuRRCReestablishmentRequestEnable2    FAP.SCMgmt.Config.1.UuRRCReestablishmentRequestEnable    flexoran-5gnr sc-manager UuInterface UuRRCReestablishmentRequestEnable    2
Set_Value_FAP_SCMgmt_Config_1_UuRRCRejectEnable1    FAP.SCMgmt.Config.1.UuRRCRejectEnable    flexoran-5gnr sc-manager UuInterface UuRRCRejectEnable    -1
Set_Value_FAP_SCMgmt_Config_1_UuRRCRejectEnable2    FAP.SCMgmt.Config.1.UuRRCRejectEnable    flexoran-5gnr sc-manager UuInterface UuRRCRejectEnable    2
Set_Value_FAP_SCMgmt_Config_1_UuRRCReleaseEnable1    FAP.SCMgmt.Config.1.UuRRCReleaseEnable    flexoran-5gnr sc-manager UuInterface UuRRCReleaseEnable    -1
Set_Value_FAP_SCMgmt_Config_1_UuRRCReleaseEnable2    FAP.SCMgmt.Config.1.UuRRCReleaseEnable    flexoran-5gnr sc-manager UuInterface UuRRCReleaseEnable    2
Set_Value_FAP_SCMgmt_Config_1_UuRRCResumeCompleteEnable1    FAP.SCMgmt.Config.1.UuRRCResumeCompleteEnable    flexoran-5gnr sc-manager UuInterface UuRRCResumeCompleteEnable    -1
Set_Value_FAP_SCMgmt_Config_1_UuRRCResumeCompleteEnable2    FAP.SCMgmt.Config.1.UuRRCResumeCompleteEnable    flexoran-5gnr sc-manager UuInterface UuRRCResumeCompleteEnable    2
Set_Value_FAP_SCMgmt_Config_1_UuRRCResumeEnable1    FAP.SCMgmt.Config.1.UuRRCResumeEnable    flexoran-5gnr sc-manager UuInterface UuRRCResumeEnable    -1
Set_Value_FAP_SCMgmt_Config_1_UuRRCResumeEnable2    FAP.SCMgmt.Config.1.UuRRCResumeEnable    flexoran-5gnr sc-manager UuInterface UuRRCResumeEnable    2
Set_Value_FAP_SCMgmt_Config_1_UuRRCResumeRequestEnable2    FAP.SCMgmt.Config.1.UuRRCResumeRequestEnable    flexoran-5gnr sc-manager UuInterface UuRRCResumeRequestEnable    -1
Set_Value_FAP_SCMgmt_Config_1_UuRRCResumeRequestEnable1    FAP.SCMgmt.Config.1.UuRRCResumeRequestEnable    flexoran-5gnr sc-manager UuInterface UuRRCResumeRequestEnable    2
Set_Value_FAP_SCMgmt_Config_1_UuRRCSetupCompleteEnable1    FAP.SCMgmt.Config.1.UuRRCSetupCompleteEnable    flexoran-5gnr sc-manager UuInterface UuRRCSetupCompleteEnable    -1
Set_Value_FAP_SCMgmt_Config_1_UuRRCSetupCompleteEnable2    FAP.SCMgmt.Config.1.UuRRCSetupCompleteEnable    flexoran-5gnr sc-manager UuInterface UuRRCSetupCompleteEnable    2
Set_Value_FAP_SCMgmt_Config_1_UuRRCSetupEnable1    FAP.SCMgmt.Config.1.UuRRCSetupEnable    flexoran-5gnr sc-manager UuInterface UuRRCSetupEnable    -1
Set_Value_FAP_SCMgmt_Config_1_UuRRCSetupEnable2    FAP.SCMgmt.Config.1.UuRRCSetupEnable    flexoran-5gnr sc-manager UuInterface UuRRCSetupEnable    2
Set_Value_FAP_SCMgmt_Config_1_UuRRCSetupRequestEnable1    FAP.SCMgmt.Config.1.UuRRCSetupRequestEnable    flexoran-5gnr sc-manager UuInterface UuRRCSetupRequestEnable    -1
Set_Value_FAP_SCMgmt_Config_1_UuRRCSetupRequestEnable2    FAP.SCMgmt.Config.1.UuRRCSetupRequestEnable    flexoran-5gnr sc-manager UuInterface UuRRCSetupRequestEnable    2
Set_Value_FAP_SCMgmt_Config_1_UuSCGFailureInformationNREnable1    FAP.SCMgmt.Config.1.UuSCGFailureInformationNREnable    flexoran-5gnr sc-manager UuInterface UuSCGFailureInformationNREnable    -1
Set_Value_FAP_SCMgmt_Config_1_UuSCGFailureInformationNREnable2    FAP.SCMgmt.Config.1.UuSCGFailureInformationNREnable    flexoran-5gnr sc-manager UuInterface UuSCGFailureInformationNREnable    2
Set_Value_FAP_SCMgmt_Config_1_UuSecurityModeCommandEnable1    FAP.SCMgmt.Config.1.UuSecurityModeCommandEnable    flexoran-5gnr sc-manager UuInterface UuSecurityModeCommandEnable    -1
Set_Value_FAP_SCMgmt_Config_1_UuSecurityModeCommandEnable2    FAP.SCMgmt.Config.1.UuSecurityModeCommandEnable    flexoran-5gnr sc-manager UuInterface UuSecurityModeCommandEnable    2
Set_Value_FAP_SCMgmt_Config_1_UuSecurityModeCompleteEnable1    FAP.SCMgmt.Config.1.UuSecurityModeCompleteEnable    flexoran-5gnr sc-manager UuInterface UuSecurityModeCompleteEnable    -1
Set_Value_FAP_SCMgmt_Config_1_UuSecurityModeCompleteEnable2    FAP.SCMgmt.Config.1.UuSecurityModeCompleteEnable    flexoran-5gnr sc-manager UuInterface UuSecurityModeCompleteEnable    2
Set_Value_FAP_SCMgmt_Config_1_UuSecurityModeFailureEnable1    FAP.SCMgmt.Config.1.UuSecurityModeFailureEnable    flexoran-5gnr sc-manager UuInterface UuSecurityModeFailureEnable    -1
Set_Value_FAP_SCMgmt_Config_1_UuSecurityModeFailureEnable2    FAP.SCMgmt.Config.1.UuSecurityModeFailureEnable    flexoran-5gnr sc-manager UuInterface UuSecurityModeFailureEnable    2
Set_Value_FAP_SCMgmt_Config_1_UuUEAssistanceInformationEnable1    FAP.SCMgmt.Config.1.UuUEAssistanceInformationEnable    flexoran-5gnr sc-manager UuInterface UuUEAssistanceInformationEnable    -1
Set_Value_FAP_SCMgmt_Config_1_UuUEAssistanceInformationEnable2    FAP.SCMgmt.Config.1.UuUEAssistanceInformationEnable    flexoran-5gnr sc-manager UuInterface UuUEAssistanceInformationEnable    2
Set_Value_FAP_SCMgmt_Config_1_UuUECapabilityEnquiryEnable1    FAP.SCMgmt.Config.1.UuUECapabilityEnquiryEnable    flexoran-5gnr sc-manager UuInterface UuUECapabilityEnquiryEnable    -1
Set_Value_FAP_SCMgmt_Config_1_UuUECapabilityEnquiryEnable2    FAP.SCMgmt.Config.1.UuUECapabilityEnquiryEnable    flexoran-5gnr sc-manager UuInterface UuUECapabilityEnquiryEnable    2
Set_Value_FAP_SCMgmt_Config_1_UuUECapabilityInformationEnable1    FAP.SCMgmt.Config.1.UuUECapabilityInformationEnable    flexoran-5gnr sc-manager UuInterface UuUECapabilityInformationEnable    -1
Set_Value_FAP_SCMgmt_Config_1_UuUECapabilityInformationEnable2    FAP.SCMgmt.Config.1.UuUECapabilityInformationEnable    flexoran-5gnr sc-manager UuInterface UuUECapabilityInformationEnable    2
Set_Value_FAP_SCMgmt_Config_1_UuULInformationTransferEnable1    FAP.SCMgmt.Config.1.UuULInformationTransferEnable    flexoran-5gnr sc-manager UuInterface UuULInformationTransferEnable    -1
Set_Value_FAP_SCMgmt_Config_1_UuULInformationTransferEnable2    FAP.SCMgmt.Config.1.UuULInformationTransferEnable    flexoran-5gnr sc-manager UuInterface UuULInformationTransferEnable    2
Set_Value_FAP_SCMgmt_Config_1_X2AllEnable1    FAP.SCMgmt.Config.1.X2AllEnable    flexoran-5gnr sc-manager BaseParams X2AllEnable    -1
Set_Value_FAP_SCMgmt_Config_1_X2AllEnable2    FAP.SCMgmt.Config.1.X2AllEnable    flexoran-5gnr sc-manager BaseParams X2AllEnable    2
Set_Value_FAP_SCMgmt_Config_1_X2Enable1    FAP.SCMgmt.Config.1.X2Enable    flexoran-5gnr sc-manager BaseParams X2Enable    -1
Set_Value_FAP_SCMgmt_Config_1_X2Enable2    FAP.SCMgmt.Config.1.X2Enable    flexoran-5gnr sc-manager BaseParams X2Enable    2
Set_Value_FAP_SCMgmt_Config_1_X2EN-DCCELLACTIVATIONFAILUREEnable1    FAP.SCMgmt.Config.1.X2EN-DCCELLACTIVATIONFAILUREEnable    flexoran-5gnr sc-manager X2Interface X2EN-DCCELLACTIVATIONFAILUREEnable    -1
Set_Value_FAP_SCMgmt_Config_1_X2EN-DCCELLACTIVATIONFAILUREEnable2    FAP.SCMgmt.Config.1.X2EN-DCCELLACTIVATIONFAILUREEnable    flexoran-5gnr sc-manager X2Interface X2EN-DCCELLACTIVATIONFAILUREEnable    2
Set_Value_FAP_SCMgmt_Config_1_X2EN-DCCELLACTIVATIONREQUESTEnable1    FAP.SCMgmt.Config.1.X2EN-DCCELLACTIVATIONREQUESTEnable    flexoran-5gnr sc-manager X2Interface X2EN-DCCELLACTIVATIONREQUESTEnable    -1
Set_Value_FAP_SCMgmt_Config_1_X2EN-DCCELLACTIVATIONREQUESTEnable2    FAP.SCMgmt.Config.1.X2EN-DCCELLACTIVATIONREQUESTEnable    flexoran-5gnr sc-manager X2Interface X2EN-DCCELLACTIVATIONREQUESTEnable    2
Set_Value_FAP_SCMgmt_Config_1_X2EN-DCCELLACTIVATIONRESPONSEEnable1    FAP.SCMgmt.Config.1.X2EN-DCCELLACTIVATIONRESPONSEEnable    flexoran-5gnr sc-manager X2Interface X2EN-DCCELLACTIVATIONRESPONSEEnable    -1
Set_Value_FAP_SCMgmt_Config_1_X2EN-DCCELLACTIVATIONRESPONSEEnable2    FAP.SCMgmt.Config.1.X2EN-DCCELLACTIVATIONRESPONSEEnable    flexoran-5gnr sc-manager X2Interface X2EN-DCCELLACTIVATIONRESPONSEEnable    2
Set_Value_FAP_SCMgmt_Config_1_X2EN-DCCONFIGURATIONUPDATEACKNOWLEDGEEnable1    FAP.SCMgmt.Config.1.X2EN-DCCONFIGURATIONUPDATEACKNOWLEDGEEnable    flexoran-5gnr sc-manager X2Interface X2EN-DCCONFIGURATIONUPDATEACKNOWLEDGEEnable    -1
Set_Value_FAP_SCMgmt_Config_1_X2EN-DCCONFIGURATIONUPDATEACKNOWLEDGEEnable2    FAP.SCMgmt.Config.1.X2EN-DCCONFIGURATIONUPDATEACKNOWLEDGEEnable    flexoran-5gnr sc-manager X2Interface X2EN-DCCONFIGURATIONUPDATEACKNOWLEDGEEnable    2
Set_Value_FAP_SCMgmt_Config_1_X2EN-DCCONFIGURATIONUPDATEEnable1    FAP.SCMgmt.Config.1.X2EN-DCCONFIGURATIONUPDATEEnable    flexoran-5gnr sc-manager X2Interface X2EN-DCCONFIGURATIONUPDATEEnable    -1
Set_Value_FAP_SCMgmt_Config_1_X2EN-DCCONFIGURATIONUPDATEEnable2    FAP.SCMgmt.Config.1.X2EN-DCCONFIGURATIONUPDATEEnable    flexoran-5gnr sc-manager X2Interface X2EN-DCCONFIGURATIONUPDATEEnable    2
Set_Value_FAP_SCMgmt_Config_1_X2EN-DCCONFIGURATIONUPDATEFAILUREEnable1    FAP.SCMgmt.Config.1.X2EN-DCCONFIGURATIONUPDATEFAILUREEnable    flexoran-5gnr sc-manager X2Interface X2EN-DCCONFIGURATIONUPDATEFAILUREEnable    -1
Set_Value_FAP_SCMgmt_Config_1_X2EN-DCCONFIGURATIONUPDATEFAILUREEnable2    FAP.SCMgmt.Config.1.X2EN-DCCONFIGURATIONUPDATEFAILUREEnable    flexoran-5gnr sc-manager X2Interface X2EN-DCCONFIGURATIONUPDATEFAILUREEnable    2
Set_Value_FAP_SCMgmt_Config_1_X2EN-DCX2SETUPFAILUREEnable1    FAP.SCMgmt.Config.1.X2EN-DCX2SETUPFAILUREEnable    flexoran-5gnr sc-manager X2Interface X2EN-DCX2SETUPFAILUREEnable    -1
Set_Value_FAP_SCMgmt_Config_1_X2EN-DCX2SETUPFAILUREEnable2    FAP.SCMgmt.Config.1.X2EN-DCX2SETUPFAILUREEnable    flexoran-5gnr sc-manager X2Interface X2EN-DCX2SETUPFAILUREEnable    2
Set_Value_FAP_SCMgmt_Config_1_X2EN-DCX2SETUPREQUESTEnable1    FAP.SCMgmt.Config.1.X2EN-DCX2SETUPREQUESTEnable    flexoran-5gnr sc-manager X2Interface X2EN-DCX2SETUPREQUESTEnable    -1
Set_Value_FAP_SCMgmt_Config_1_X2EN-DCX2SETUPREQUESTEnable2    FAP.SCMgmt.Config.1.X2EN-DCX2SETUPREQUESTEnable    flexoran-5gnr sc-manager X2Interface X2EN-DCX2SETUPREQUESTEnable    2
Set_Value_FAP_SCMgmt_Config_1_X2EN-DCX2SETUPRESPONSEEnable1    FAP.SCMgmt.Config.1.X2EN-DCX2SETUPRESPONSEEnable    flexoran-5gnr sc-manager X2Interface X2EN-DCX2SETUPRESPONSEEnable    -1
Set_Value_FAP_SCMgmt_Config_1_X2EN-DCX2SETUPRESPONSEEnable2    FAP.SCMgmt.Config.1.X2EN-DCX2SETUPRESPONSEEnable    flexoran-5gnr sc-manager X2Interface X2EN-DCX2SETUPRESPONSEEnable    2
Set_Value_FAP_SCMgmt_Config_1_X2E-UTRA-NRCELLRESOURCECOORDINATIONREQUESTEnable1    FAP.SCMgmt.Config.1.X2E-UTRA-NRCELLRESOURCECOORDINATIONREQUESTEnable    flexoran-5gnr sc-manager X2Interface X2E-UTRA-NRCELLRESOURCECOORDINATIONREQUESTEnable    -1
Set_Value_FAP_SCMgmt_Config_1_X2E-UTRA-NRCELLRESOURCECOORDINATIONREQUESTEnable2    FAP.SCMgmt.Config.1.X2E-UTRA-NRCELLRESOURCECOORDINATIONREQUESTEnable    flexoran-5gnr sc-manager X2Interface X2E-UTRA-NRCELLRESOURCECOORDINATIONREQUESTEnable    2
Set_Value_FAP_SCMgmt_Config_1_X2E-UTRA-NRCELLRESOURCECOORDINATIONRESPONSEEnable1    FAP.SCMgmt.Config.1.X2E-UTRA-NRCELLRESOURCECOORDINATIONRESPONSEEnable    flexoran-5gnr sc-manager X2Interface X2E-UTRA-NRCELLRESOURCECOORDINATIONRESPONSEEnable    -1
Set_Value_FAP_SCMgmt_Config_1_X2E-UTRA-NRCELLRESOURCECOORDINATIONRESPONSEEnable2    FAP.SCMgmt.Config.1.X2E-UTRA-NRCELLRESOURCECOORDINATIONRESPONSEEnable    flexoran-5gnr sc-manager X2Interface X2E-UTRA-NRCELLRESOURCECOORDINATIONRESPONSEEnable    2
Set_Value_FAP_SCMgmt_Config_1_X2PARTIALRESETCONFIRMEnable1    FAP.SCMgmt.Config.1.X2PARTIALRESETCONFIRMEnable    flexoran-5gnr sc-manager X2Interface X2PARTIALRESETCONFIRMEnable    -1
Set_Value_FAP_SCMgmt_Config_1_X2PARTIALRESETCONFIRMEnable2    FAP.SCMgmt.Config.1.X2PARTIALRESETCONFIRMEnable    flexoran-5gnr sc-manager X2Interface X2PARTIALRESETCONFIRMEnable    2
Set_Value_FAP_SCMgmt_Config_1_X2PARTIALRESETREQUIREDEnable1    FAP.SCMgmt.Config.1.X2PARTIALRESETREQUIREDEnable    flexoran-5gnr sc-manager X2Interface X2PARTIALRESETREQUIREDEnable    -1
Set_Value_FAP_SCMgmt_Config_1_X2PARTIALRESETREQUIREDEnable2    FAP.SCMgmt.Config.1.X2PARTIALRESETREQUIREDEnable    flexoran-5gnr sc-manager X2Interface X2PARTIALRESETREQUIREDEnable    2
Set_Value_FAP_SCMgmt_Config_1_X2RRCTRANSFEREnable1    FAP.SCMgmt.Config.1.X2RRCTRANSFEREnable    flexoran-5gnr sc-manager X2Interface X2RRCTRANSFEREnable    -1
Set_Value_FAP_SCMgmt_Config_1_X2RRCTRANSFEREnable2    FAP.SCMgmt.Config.1.X2RRCTRANSFEREnable    flexoran-5gnr sc-manager X2Interface X2RRCTRANSFEREnable    2
Set_Value_FAP_SCMgmt_Config_1_X2SECONDARYRATDATAUSAGEREPORTEnable1    FAP.SCMgmt.Config.1.X2SECONDARYRATDATAUSAGEREPORTEnable    flexoran-5gnr sc-manager X2Interface X2SECONDARYRATDATAUSAGEREPORTEnable    -1
Set_Value_FAP_SCMgmt_Config_1_X2SECONDARYRATDATAUSAGEREPORTEnable2    FAP.SCMgmt.Config.1.X2SECONDARYRATDATAUSAGEREPORTEnable    flexoran-5gnr sc-manager X2Interface X2SECONDARYRATDATAUSAGEREPORTEnable    2
Set_Value_FAP_SCMgmt_Config_1_X2SGNBACTIVITYNOTIFICATIONEnable1    FAP.SCMgmt.Config.1.X2SGNBACTIVITYNOTIFICATIONEnable    flexoran-5gnr sc-manager X2Interface X2SGNBACTIVITYNOTIFICATIONEnable    -1
Set_Value_FAP_SCMgmt_Config_1_X2SGNBACTIVITYNOTIFICATIONEnable2    FAP.SCMgmt.Config.1.X2SGNBACTIVITYNOTIFICATIONEnable    flexoran-5gnr sc-manager X2Interface X2SGNBACTIVITYNOTIFICATIONEnable    2
Set_Value_FAP_SCMgmt_Config_1_X2SGNBADDITIONREQUESTACKNOWLEDGEEnable1    FAP.SCMgmt.Config.1.X2SGNBADDITIONREQUESTACKNOWLEDGEEnable    flexoran-5gnr sc-manager X2Interface X2SGNBADDITIONREQUESTACKNOWLEDGEEnable    -1
Set_Value_FAP_SCMgmt_Config_1_X2SGNBADDITIONREQUESTACKNOWLEDGEEnable2    FAP.SCMgmt.Config.1.X2SGNBADDITIONREQUESTACKNOWLEDGEEnable    flexoran-5gnr sc-manager X2Interface X2SGNBADDITIONREQUESTACKNOWLEDGEEnable    2
Set_Value_FAP_SCMgmt_Config_1_X2SGNBADDITIONREQUESTEnable1    FAP.SCMgmt.Config.1.X2SGNBADDITIONREQUESTEnable    flexoran-5gnr sc-manager X2Interface X2SGNBADDITIONREQUESTEnable    -1
Set_Value_FAP_SCMgmt_Config_1_X2SGNBADDITIONREQUESTEnable2    FAP.SCMgmt.Config.1.X2SGNBADDITIONREQUESTEnable    flexoran-5gnr sc-manager X2Interface X2SGNBADDITIONREQUESTEnable    2
Set_Value_FAP_SCMgmt_Config_1_X2SGNBADDITIONREQUESTREJECTEnable1    FAP.SCMgmt.Config.1.X2SGNBADDITIONREQUESTREJECTEnable    flexoran-5gnr sc-manager X2Interface X2SGNBADDITIONREQUESTREJECTEnable    -1
Set_Value_FAP_SCMgmt_Config_1_X2SGNBADDITIONREQUESTREJECTEnable2    FAP.SCMgmt.Config.1.X2SGNBADDITIONREQUESTREJECTEnable    flexoran-5gnr sc-manager X2Interface X2SGNBADDITIONREQUESTREJECTEnable    2
Set_Value_FAP_SCMgmt_Config_1_X2SGNBCHANGECONFIRMEnable1    FAP.SCMgmt.Config.1.X2SGNBCHANGECONFIRMEnable    flexoran-5gnr sc-manager X2Interface X2SGNBCHANGECONFIRMEnable    -1
Set_Value_FAP_SCMgmt_Config_1_X2SGNBCHANGECONFIRMEnable2    FAP.SCMgmt.Config.1.X2SGNBCHANGECONFIRMEnable    flexoran-5gnr sc-manager X2Interface X2SGNBCHANGECONFIRMEnable    2
Set_Value_FAP_SCMgmt_Config_1_X2SGNBCHANGEREFUSEEnable1    FAP.SCMgmt.Config.1.X2SGNBCHANGEREFUSEEnable    flexoran-5gnr sc-manager X2Interface X2SGNBCHANGEREFUSEEnable    -1
Set_Value_FAP_SCMgmt_Config_1_X2SGNBCHANGEREFUSEEnable2    FAP.SCMgmt.Config.1.X2SGNBCHANGEREFUSEEnable    flexoran-5gnr sc-manager X2Interface X2SGNBCHANGEREFUSEEnable    2
Set_Value_FAP_SCMgmt_Config_1_X2SGNBCHANGEREQUIREDEnable1    FAP.SCMgmt.Config.1.X2SGNBCHANGEREQUIREDEnable    flexoran-5gnr sc-manager X2Interface X2SGNBCHANGEREQUIREDEnable    -1
Set_Value_FAP_SCMgmt_Config_1_X2SGNBCHANGEREQUIREDEnable2    FAP.SCMgmt.Config.1.X2SGNBCHANGEREQUIREDEnable    flexoran-5gnr sc-manager X2Interface X2SGNBCHANGEREQUIREDEnable    2
Set_Value_FAP_SCMgmt_Config_1_X2SGNBCOUNTERCHECKREQUESTEnable1    FAP.SCMgmt.Config.1.X2SGNBCOUNTERCHECKREQUESTEnable    flexoran-5gnr sc-manager X2Interface X2SGNBCOUNTERCHECKREQUESTEnable    -1
Set_Value_FAP_SCMgmt_Config_1_X2SGNBCOUNTERCHECKREQUESTEnable2    FAP.SCMgmt.Config.1.X2SGNBCOUNTERCHECKREQUESTEnable    flexoran-5gnr sc-manager X2Interface X2SGNBCOUNTERCHECKREQUESTEnable    2
Set_Value_FAP_SCMgmt_Config_1_X2SGNBMODIFICATIONCONFIRMEnable1    FAP.SCMgmt.Config.1.X2SGNBMODIFICATIONCONFIRMEnable    flexoran-5gnr sc-manager X2Interface X2SGNBMODIFICATIONCONFIRMEnable    -1
Set_Value_FAP_SCMgmt_Config_1_X2SGNBMODIFICATIONCONFIRMEnable2    FAP.SCMgmt.Config.1.X2SGNBMODIFICATIONCONFIRMEnable    flexoran-5gnr sc-manager X2Interface X2SGNBMODIFICATIONCONFIRMEnable    2
Set_Value_FAP_SCMgmt_Config_1_X2SGNBMODIFICATIONREFUSEEnable1    FAP.SCMgmt.Config.1.X2SGNBMODIFICATIONREFUSEEnable    flexoran-5gnr sc-manager X2Interface X2SGNBMODIFICATIONREFUSEEnable    -1
Set_Value_FAP_SCMgmt_Config_1_X2SGNBMODIFICATIONREFUSEEnable2    FAP.SCMgmt.Config.1.X2SGNBMODIFICATIONREFUSEEnable    flexoran-5gnr sc-manager X2Interface X2SGNBMODIFICATIONREFUSEEnable    2
Set_Value_FAP_SCMgmt_Config_1_X2SGNBMODIFICATIONREQUESTACKNOWLEDGEEnable1    FAP.SCMgmt.Config.1.X2SGNBMODIFICATIONREQUESTACKNOWLEDGEEnable    flexoran-5gnr sc-manager X2Interface X2SGNBMODIFICATIONREQUESTACKNOWLEDGEEnable    -1
Set_Value_FAP_SCMgmt_Config_1_X2SGNBMODIFICATIONREQUESTACKNOWLEDGEEnable2    FAP.SCMgmt.Config.1.X2SGNBMODIFICATIONREQUESTACKNOWLEDGEEnable    flexoran-5gnr sc-manager X2Interface X2SGNBMODIFICATIONREQUESTACKNOWLEDGEEnable    2
Set_Value_FAP_SCMgmt_Config_1_X2SGNBMODIFICATIONREQUESTEnable1    FAP.SCMgmt.Config.1.X2SGNBMODIFICATIONREQUESTEnable    flexoran-5gnr sc-manager X2Interface X2SGNBMODIFICATIONREQUESTEnable    -1
Set_Value_FAP_SCMgmt_Config_1_X2SGNBMODIFICATIONREQUESTEnable2    FAP.SCMgmt.Config.1.X2SGNBMODIFICATIONREQUESTEnable    flexoran-5gnr sc-manager X2Interface X2SGNBMODIFICATIONREQUESTEnable    2
Set_Value_FAP_SCMgmt_Config_1_X2SGNBMODIFICATIONREQUESTREJECTEnable1    FAP.SCMgmt.Config.1.X2SGNBMODIFICATIONREQUESTREJECTEnable    flexoran-5gnr sc-manager X2Interface X2SGNBMODIFICATIONREQUESTREJECTEnable    -1
Set_Value_FAP_SCMgmt_Config_1_X2SGNBMODIFICATIONREQUESTREJECTEnable2    FAP.SCMgmt.Config.1.X2SGNBMODIFICATIONREQUESTREJECTEnable    flexoran-5gnr sc-manager X2Interface X2SGNBMODIFICATIONREQUESTREJECTEnable    2
Set_Value_FAP_SCMgmt_Config_1_X2SGNBMODIFICATIONREQUIREDEnable1    FAP.SCMgmt.Config.1.X2SGNBMODIFICATIONREQUIREDEnable    flexoran-5gnr sc-manager X2Interface X2SGNBMODIFICATIONREQUIREDEnable    -1
Set_Value_FAP_SCMgmt_Config_1_X2SGNBMODIFICATIONREQUIREDEnable2    FAP.SCMgmt.Config.1.X2SGNBMODIFICATIONREQUIREDEnable    flexoran-5gnr sc-manager X2Interface X2SGNBMODIFICATIONREQUIREDEnable    2
Set_Value_FAP_SCMgmt_Config_1_X2SGNBRECONFIGURATIONCOMPLETEEnable1    FAP.SCMgmt.Config.1.X2SGNBRECONFIGURATIONCOMPLETEEnable    flexoran-5gnr sc-manager X2Interface X2SGNBRECONFIGURATIONCOMPLETEEnable    -1
Set_Value_FAP_SCMgmt_Config_1_X2SGNBRECONFIGURATIONCOMPLETEEnable2    FAP.SCMgmt.Config.1.X2SGNBRECONFIGURATIONCOMPLETEEnable    flexoran-5gnr sc-manager X2Interface X2SGNBRECONFIGURATIONCOMPLETEEnable    2
Set_Value_FAP_SCMgmt_Config_1_X2SGNBRELEASECONFIRMEnable1    FAP.SCMgmt.Config.1.X2SGNBRELEASECONFIRMEnable    flexoran-5gnr sc-manager X2Interface X2SGNBRELEASECONFIRMEnable    -1
Set_Value_FAP_SCMgmt_Config_1_X2SGNBRELEASECONFIRMEnable2    FAP.SCMgmt.Config.1.X2SGNBRELEASECONFIRMEnable    flexoran-5gnr sc-manager X2Interface X2SGNBRELEASECONFIRMEnable    2
Set_Value_FAP_SCMgmt_Config_1_X2SGNBRELEASEREQUESTACKNOWLEDGEEnable1    FAP.SCMgmt.Config.1.X2SGNBRELEASEREQUESTACKNOWLEDGEEnable    flexoran-5gnr sc-manager X2Interface X2SGNBRELEASEREQUESTACKNOWLEDGEEnable    -1
Set_Value_FAP_SCMgmt_Config_1_X2SGNBRELEASEREQUESTACKNOWLEDGEEnable2    FAP.SCMgmt.Config.1.X2SGNBRELEASEREQUESTACKNOWLEDGEEnable    flexoran-5gnr sc-manager X2Interface X2SGNBRELEASEREQUESTACKNOWLEDGEEnable    2
Set_Value_FAP_SCMgmt_Config_1_X2SGNBRELEASEREQUESTEnable1    FAP.SCMgmt.Config.1.X2SGNBRELEASEREQUESTEnable    flexoran-5gnr sc-manager X2Interface X2SGNBRELEASEREQUESTEnable    -1
Set_Value_FAP_SCMgmt_Config_1_X2SGNBRELEASEREQUESTEnable2    FAP.SCMgmt.Config.1.X2SGNBRELEASEREQUESTEnable    flexoran-5gnr sc-manager X2Interface X2SGNBRELEASEREQUESTEnable    2
Set_Value_FAP_SCMgmt_Config_1_X2SGNBRELEASEREQUESTREJECTEnable1    FAP.SCMgmt.Config.1.X2SGNBRELEASEREQUESTREJECTEnable    flexoran-5gnr sc-manager X2Interface X2SGNBRELEASEREQUESTREJECTEnable    -1
Set_Value_FAP_SCMgmt_Config_1_X2SGNBRELEASEREQUESTREJECTEnable2    FAP.SCMgmt.Config.1.X2SGNBRELEASEREQUESTREJECTEnable    flexoran-5gnr sc-manager X2Interface X2SGNBRELEASEREQUESTREJECTEnable    2
Set_Value_FAP_SCMgmt_Config_1_X2SGNBRELEASEREQUIREDEnable1    FAP.SCMgmt.Config.1.X2SGNBRELEASEREQUIREDEnable    flexoran-5gnr sc-manager X2Interface X2SGNBRELEASEREQUIREDEnable    -1
Set_Value_FAP_SCMgmt_Config_1_X2SGNBRELEASEREQUIREDEnable2    FAP.SCMgmt.Config.1.X2SGNBRELEASEREQUIREDEnable    flexoran-5gnr sc-manager X2Interface X2SGNBRELEASEREQUIREDEnable    2
Set_Value_FAP_SCMgmt_Config_1_XnACTIVITYNOTIFICATIONEnable1    FAP.SCMgmt.Config.1.XnACTIVITYNOTIFICATIONEnable    flexoran-5gnr sc-manager XnInterface XnACTIVITYNOTIFICATIONEnable    -1
Set_Value_FAP_SCMgmt_Config_1_XnACTIVITYNOTIFICATIONEnable2    FAP.SCMgmt.Config.1.XnACTIVITYNOTIFICATIONEnable    flexoran-5gnr sc-manager XnInterface XnACTIVITYNOTIFICATIONEnable    2
Set_Value_FAP_SCMgmt_Config_1_XnAllEnable1    FAP.SCMgmt.Config.1.XnAllEnable    flexoran-5gnr sc-manager BaseParams XnAllEnable    -1
Set_Value_FAP_SCMgmt_Config_1_XnAllEnable2    FAP.SCMgmt.Config.1.XnAllEnable    flexoran-5gnr sc-manager BaseParams XnAllEnable    2
Set_Value_FAP_SCMgmt_Config_1_XnCELLACTIVATIONFAILUREEnable1    FAP.SCMgmt.Config.1.XnCELLACTIVATIONFAILUREEnable    flexoran-5gnr sc-manager XnInterface XnCELLACTIVATIONFAILUREEnable    -1
Set_Value_FAP_SCMgmt_Config_1_XnCELLACTIVATIONFAILUREEnable2    FAP.SCMgmt.Config.1.XnCELLACTIVATIONFAILUREEnable    flexoran-5gnr sc-manager XnInterface XnCELLACTIVATIONFAILUREEnable    2
Set_Value_FAP_SCMgmt_Config_1_XnCELLACTIVATIONREQUESTEnable1    FAP.SCMgmt.Config.1.XnCELLACTIVATIONREQUESTEnable    flexoran-5gnr sc-manager XnInterface XnCELLACTIVATIONREQUESTEnable    -1
Set_Value_FAP_SCMgmt_Config_1_XnCELLACTIVATIONREQUESTEnable2    FAP.SCMgmt.Config.1.XnCELLACTIVATIONREQUESTEnable    flexoran-5gnr sc-manager XnInterface XnCELLACTIVATIONREQUESTEnable    2
Set_Value_FAP_SCMgmt_Config_1_XnCELLACTIVATIONRESPONSEEnable1    FAP.SCMgmt.Config.1.XnCELLACTIVATIONRESPONSEEnable    flexoran-5gnr sc-manager XnInterface XnCELLACTIVATIONRESPONSEEnable    -1
Set_Value_FAP_SCMgmt_Config_1_XnCELLACTIVATIONRESPONSEEnable2    FAP.SCMgmt.Config.1.XnCELLACTIVATIONRESPONSEEnable    flexoran-5gnr sc-manager XnInterface XnCELLACTIVATIONRESPONSEEnable    2
Set_Value_FAP_SCMgmt_Config_1_XnDATAFORWARDINGADDRESSINDICATIONEnable1    FAP.SCMgmt.Config.1.XnDATAFORWARDINGADDRESSINDICATIONEnable    flexoran-5gnr sc-manager XnInterface XnDATAFORWARDINGADDRESSINDICATIONEnable    -1
Set_Value_FAP_SCMgmt_Config_1_XnDATAFORWARDINGADDRESSINDICATIONEnable2    FAP.SCMgmt.Config.1.XnDATAFORWARDINGADDRESSINDICATIONEnable    flexoran-5gnr sc-manager XnInterface XnDATAFORWARDINGADDRESSINDICATIONEnable    2
Set_Value_FAP_SCMgmt_Config_1_XnEnable1    FAP.SCMgmt.Config.1.XnEnable    flexoran-5gnr sc-manager BaseParams XnEnable    -1
Set_Value_FAP_SCMgmt_Config_1_XnEnable2    FAP.SCMgmt.Config.1.XnEnable    flexoran-5gnr sc-manager BaseParams XnEnable    2
Set_Value_FAP_SCMgmt_Config_1_XnERRORINDICATIONEnable1    FAP.SCMgmt.Config.1.XnERRORINDICATIONEnable    flexoran-5gnr sc-manager XnInterface XnERRORINDICATIONEnable    -1
Set_Value_FAP_SCMgmt_Config_1_XnERRORINDICATIONEnable2    FAP.SCMgmt.Config.1.XnERRORINDICATIONEnable    flexoran-5gnr sc-manager XnInterface XnERRORINDICATIONEnable    2
Set_Value_FAP_SCMgmt_Config_1_XnETRIEVEUECONTEXTREQUESTEnable1    FAP.SCMgmt.Config.1.XnETRIEVEUECONTEXTREQUESTEnable    flexoran-5gnr sc-manager XnInterface XnETRIEVEUECONTEXTREQUESTEnable    -1
Set_Value_FAP_SCMgmt_Config_1_XnETRIEVEUECONTEXTREQUESTEnable2    FAP.SCMgmt.Config.1.XnETRIEVEUECONTEXTREQUESTEnable    flexoran-5gnr sc-manager XnInterface XnETRIEVEUECONTEXTREQUESTEnable    2
Set_Value_FAP_SCMgmt_Config_1_XnE-UTRA-NRCELLRESOURCECOORDINATIONREQUESTEnable1    FAP.SCMgmt.Config.1.XnE-UTRA-NRCELLRESOURCECOORDINATIONREQUESTEnable    flexoran-5gnr sc-manager XnInterface XnE-UTRA-NRCELLRESOURCECOORDINATIONREQUESTEnable    -1
Set_Value_FAP_SCMgmt_Config_1_XnE-UTRA-NRCELLRESOURCECOORDINATIONREQUESTEnable2    FAP.SCMgmt.Config.1.XnE-UTRA-NRCELLRESOURCECOORDINATIONREQUESTEnable    flexoran-5gnr sc-manager XnInterface XnE-UTRA-NRCELLRESOURCECOORDINATIONREQUESTEnable    2
Set_Value_FAP_SCMgmt_Config_1_XnE-UTRA-NRCELLRESOURCECOORDINATIONRESPONSEEnable1    FAP.SCMgmt.Config.1.XnE-UTRA-NRCELLRESOURCECOORDINATIONRESPONSEEnable    flexoran-5gnr sc-manager XnInterface XnE-UTRA-NRCELLRESOURCECOORDINATIONRESPONSEEnable    -1
Set_Value_FAP_SCMgmt_Config_1_XnE-UTRA-NRCELLRESOURCECOORDINATIONRESPONSEEnable2    FAP.SCMgmt.Config.1.XnE-UTRA-NRCELLRESOURCECOORDINATIONRESPONSEEnable    flexoran-5gnr sc-manager XnInterface XnE-UTRA-NRCELLRESOURCECOORDINATIONRESPONSEEnable    2
Set_Value_FAP_SCMgmt_Config_1_XnHANDOVERCANCELEnable1    FAP.SCMgmt.Config.1.XnHANDOVERCANCELEnable    flexoran-5gnr sc-manager XnInterface XnHANDOVERCANCELEnable    -1
Set_Value_FAP_SCMgmt_Config_1_XnHANDOVERCANCELEnable2    FAP.SCMgmt.Config.1.XnHANDOVERCANCELEnable    flexoran-5gnr sc-manager XnInterface XnHANDOVERCANCELEnable    2
Set_Value_FAP_SCMgmt_Config_1_XnHANDOVERPREPARATIONFAILUREEnable1    FAP.SCMgmt.Config.1.XnHANDOVERPREPARATIONFAILUREEnable    flexoran-5gnr sc-manager XnInterface XnHANDOVERPREPARATIONFAILUREEnable    -1
Set_Value_FAP_SCMgmt_Config_1_XnHANDOVERPREPARATIONFAILUREEnable2    FAP.SCMgmt.Config.1.XnHANDOVERPREPARATIONFAILUREEnable    flexoran-5gnr sc-manager XnInterface XnHANDOVERPREPARATIONFAILUREEnable    2
Set_Value_FAP_SCMgmt_Config_1_XnHANDOVERREQUESTACKNOWLEDGEEnable1    FAP.SCMgmt.Config.1.XnHANDOVERREQUESTACKNOWLEDGEEnable    flexoran-5gnr sc-manager XnInterface XnHANDOVERREQUESTACKNOWLEDGEEnable    -1
Set_Value_FAP_SCMgmt_Config_1_XnHANDOVERREQUESTACKNOWLEDGEEnable2    FAP.SCMgmt.Config.1.XnHANDOVERREQUESTACKNOWLEDGEEnable    flexoran-5gnr sc-manager XnInterface XnHANDOVERREQUESTACKNOWLEDGEEnable    2
Set_Value_FAP_SCMgmt_Config_1_XnHANDOVERREQUESTEnable1    FAP.SCMgmt.Config.1.XnHANDOVERREQUESTEnable    flexoran-5gnr sc-manager XnInterface XnHANDOVERREQUESTEnable    -1
Set_Value_FAP_SCMgmt_Config_1_XnHANDOVERREQUESTEnable2    FAP.SCMgmt.Config.1.XnHANDOVERREQUESTEnable    flexoran-5gnr sc-manager XnInterface XnHANDOVERREQUESTEnable    2
Set_Value_FAP_SCMgmt_Config_1_XnNG-RANNODECONFIGURATIONUPDATEACKNOWLEDGEEnable1    FAP.SCMgmt.Config.1.XnNG-RANNODECONFIGURATIONUPDATEACKNOWLEDGEEnable    flexoran-5gnr sc-manager XnInterface XnNG-RANNODECONFIGURATIONUPDATEACKNOWLEDGEEnable    -1
Set_Value_FAP_SCMgmt_Config_1_XnNG-RANNODECONFIGURATIONUPDATEACKNOWLEDGEEnable2    FAP.SCMgmt.Config.1.XnNG-RANNODECONFIGURATIONUPDATEACKNOWLEDGEEnable    flexoran-5gnr sc-manager XnInterface XnNG-RANNODECONFIGURATIONUPDATEACKNOWLEDGEEnable    2
Set_Value_FAP_SCMgmt_Config_1_XnNG-RANNODECONFIGURATIONUPDATEEnable1    FAP.SCMgmt.Config.1.XnNG-RANNODECONFIGURATIONUPDATEEnable    flexoran-5gnr sc-manager XnInterface XnNG-RANNODECONFIGURATIONUPDATEEnable    -1
Set_Value_FAP_SCMgmt_Config_1_XnNG-RANNODECONFIGURATIONUPDATEEnable2    FAP.SCMgmt.Config.1.XnNG-RANNODECONFIGURATIONUPDATEEnable    flexoran-5gnr sc-manager XnInterface XnNG-RANNODECONFIGURATIONUPDATEEnable    2
Set_Value_FAP_SCMgmt_Config_1_XnNG-RANNODECONFIGURATIONUPDATEFAILUREEnable1    FAP.SCMgmt.Config.1.XnNG-RANNODECONFIGURATIONUPDATEFAILUREEnable    flexoran-5gnr sc-manager XnInterface XnNG-RANNODECONFIGURATIONUPDATEFAILUREEnable    -1
Set_Value_FAP_SCMgmt_Config_1_XnNG-RANNODECONFIGURATIONUPDATEFAILUREEnable2    FAP.SCMgmt.Config.1.XnNG-RANNODECONFIGURATIONUPDATEFAILUREEnable    flexoran-5gnr sc-manager XnInterface XnNG-RANNODECONFIGURATIONUPDATEFAILUREEnable    2
Set_Value_FAP_SCMgmt_Config_1_XnNOTIFICATIONCONTROLINDICATIONEnable1    FAP.SCMgmt.Config.1.XnNOTIFICATIONCONTROLINDICATIONEnable    flexoran-5gnr sc-manager XnInterface XnNOTIFICATIONCONTROLINDICATIONEnable    -1
Set_Value_FAP_SCMgmt_Config_1_XnNOTIFICATIONCONTROLINDICATIONEnable2    FAP.SCMgmt.Config.1.XnNOTIFICATIONCONTROLINDICATIONEnable    flexoran-5gnr sc-manager XnInterface XnNOTIFICATIONCONTROLINDICATIONEnable    2
Set_Value_FAP_SCMgmt_Config_1_XnRANPAGINGEnable1    FAP.SCMgmt.Config.1.XnRANPAGINGEnable    flexoran-5gnr sc-manager XnInterface XnRANPAGINGEnable    -1
Set_Value_FAP_SCMgmt_Config_1_XnRANPAGINGEnable2    FAP.SCMgmt.Config.1.XnRANPAGINGEnable    flexoran-5gnr sc-manager XnInterface XnRANPAGINGEnable    2
Set_Value_FAP_SCMgmt_Config_1_XnRESETREQUESTEnable1    FAP.SCMgmt.Config.1.XnRESETREQUESTEnable    flexoran-5gnr sc-manager XnInterface XnRESETREQUESTEnable    -1
Set_Value_FAP_SCMgmt_Config_1_XnRESETREQUESTEnable2    FAP.SCMgmt.Config.1.XnRESETREQUESTEnable    flexoran-5gnr sc-manager XnInterface XnRESETREQUESTEnable    2
Set_Value_FAP_SCMgmt_Config_1_XnRESETRESPONSEEnable1    FAP.SCMgmt.Config.1.XnRESETRESPONSEEnable    flexoran-5gnr sc-manager XnInterface XnRESETRESPONSEEnable    -1
Set_Value_FAP_SCMgmt_Config_1_XnRESETRESPONSEEnable2    FAP.SCMgmt.Config.1.XnRESETRESPONSEEnable    flexoran-5gnr sc-manager XnInterface XnRESETRESPONSEEnable    2
Set_Value_FAP_SCMgmt_Config_1_XnRETRIEVEUECONTEXTFAILUREEnable1    FAP.SCMgmt.Config.1.XnRETRIEVEUECONTEXTFAILUREEnable    flexoran-5gnr sc-manager XnInterface XnRETRIEVEUECONTEXTFAILUREEnable    -1
Set_Value_FAP_SCMgmt_Config_1_XnRETRIEVEUECONTEXTFAILUREEnable2    FAP.SCMgmt.Config.1.XnRETRIEVEUECONTEXTFAILUREEnable    flexoran-5gnr sc-manager XnInterface XnRETRIEVEUECONTEXTFAILUREEnable    2
# XnRETRIEVEUECONTEXTREQUESTEnable1 xpath not exist. not confirmed
#Set_Value_FAP_SCMgmt_Config_1_XnRETRIEVEUECONTEXTREQUESTEnable1    FAP.SCMgmt.Config.1.XnRETRIEVEUECONTEXTREQUESTEnable    flexoran-5gnr sc-manager XnInterface XnRETRIEVEUECONTEXTREQUESTEnable    -1
#Set_Value_FAP_SCMgmt_Config_1_XnRETRIEVEUECONTEXTREQUESTEnable2    FAP.SCMgmt.Config.1.XnRETRIEVEUECONTEXTREQUESTEnable    flexoran-5gnr sc-manager XnInterface XnRETRIEVEUECONTEXTREQUESTEnable    2
Set_Value_FAP_SCMgmt_Config_1_XnRETRIEVEUECONTEXTRESPONSEEnable1    FAP.SCMgmt.Config.1.XnRETRIEVEUECONTEXTRESPONSEEnable    flexoran-5gnr sc-manager XnInterface XnRETRIEVEUECONTEXTRESPONSEEnable    -1
Set_Value_FAP_SCMgmt_Config_1_XnRETRIEVEUECONTEXTRESPONSEEnable2    FAP.SCMgmt.Config.1.XnRETRIEVEUECONTEXTRESPONSEEnable    flexoran-5gnr sc-manager XnInterface XnRETRIEVEUECONTEXTRESPONSEEnable    2
Set_Value_FAP_SCMgmt_Config_1_XnRRCTRANSFEREnable1    FAP.SCMgmt.Config.1.XnRRCTRANSFEREnable    flexoran-5gnr sc-manager XnInterface XnRRCTRANSFEREnable    -1
Set_Value_FAP_SCMgmt_Config_1_XnRRCTRANSFEREnable2    FAP.SCMgmt.Config.1.XnRRCTRANSFEREnable    flexoran-5gnr sc-manager XnInterface XnRRCTRANSFEREnable    2
Set_Value_FAP_SCMgmt_Config_1_XnSENBRECONFIGURATIONCOMPLETEEnable1    FAP.SCMgmt.Config.1.XnSENBRECONFIGURATIONCOMPLETEEnable    flexoran-5gnr sc-manager XnInterface XnSENBRECONFIGURATIONCOMPLETEEnable    -1
Set_Value_FAP_SCMgmt_Config_1_XnSENBRECONFIGURATIONCOMPLETEEnable2    FAP.SCMgmt.Config.1.XnSENBRECONFIGURATIONCOMPLETEEnable    flexoran-5gnr sc-manager XnInterface XnSENBRECONFIGURATIONCOMPLETEEnable    2
Set_Value_FAP_SCMgmt_Config_1_XnS-NODEADDITIONREQUESTACKNOWLEDGEEnable1    FAP.SCMgmt.Config.1.XnS-NODEADDITIONREQUESTACKNOWLEDGEEnable    flexoran-5gnr sc-manager XnInterface XnS-NODEADDITIONREQUESTACKNOWLEDGEEnable    -1
Set_Value_FAP_SCMgmt_Config_1_XnS-NODEADDITIONREQUESTACKNOWLEDGEEnable2    FAP.SCMgmt.Config.1.XnS-NODEADDITIONREQUESTACKNOWLEDGEEnable    flexoran-5gnr sc-manager XnInterface XnS-NODEADDITIONREQUESTACKNOWLEDGEEnable    2
Set_Value_FAP_SCMgmt_Config_1_XnS-NODEADDITIONREQUESTEnable1    FAP.SCMgmt.Config.1.XnS-NODEADDITIONREQUESTEnable    flexoran-5gnr sc-manager XnInterface XnS-NODEADDITIONREQUESTEnable    -1
Set_Value_FAP_SCMgmt_Config_1_XnS-NODEADDITIONREQUESTEnable2    FAP.SCMgmt.Config.1.XnS-NODEADDITIONREQUESTEnable    flexoran-5gnr sc-manager XnInterface XnS-NODEADDITIONREQUESTEnable    2
Set_Value_FAP_SCMgmt_Config_1_XnS-NODEADDITIONREQUESTREJECTEnable1    FAP.SCMgmt.Config.1.XnS-NODEADDITIONREQUESTREJECTEnable    flexoran-5gnr sc-manager XnInterface XnS-NODEADDITIONREQUESTREJECTEnable    -1
Set_Value_FAP_SCMgmt_Config_1_XnS-NODEADDITIONREQUESTREJECTEnable2    FAP.SCMgmt.Config.1.XnS-NODEADDITIONREQUESTREJECTEnable    flexoran-5gnr sc-manager XnInterface XnS-NODEADDITIONREQUESTREJECTEnable    2
Set_Value_FAP_SCMgmt_Config_1_XnS-NODECHANGECONFIRMEnable1    FAP.SCMgmt.Config.1.XnS-NODECHANGECONFIRMEnable    flexoran-5gnr sc-manager XnInterface XnS-NODECHANGECONFIRMEnable    -1
Set_Value_FAP_SCMgmt_Config_1_XnS-NODECHANGECONFIRMEnable2    FAP.SCMgmt.Config.1.XnS-NODECHANGECONFIRMEnable    flexoran-5gnr sc-manager XnInterface XnS-NODECHANGECONFIRMEnable    2
Set_Value_FAP_SCMgmt_Config_1_XnS-NODECHANGEREFUSEEnable1    FAP.SCMgmt.Config.1.XnS-NODECHANGEREFUSEEnable    flexoran-5gnr sc-manager XnInterface XnS-NODECHANGEREFUSEEnable    -1
Set_Value_FAP_SCMgmt_Config_1_XnS-NODECHANGEREFUSEEnable2    FAP.SCMgmt.Config.1.XnS-NODECHANGEREFUSEEnable    flexoran-5gnr sc-manager XnInterface XnS-NODECHANGEREFUSEEnable    2
Set_Value_FAP_SCMgmt_Config_1_XnS-NODECHANGEREQUIREDEnable1    FAP.SCMgmt.Config.1.XnS-NODECHANGEREQUIREDEnable    flexoran-5gnr sc-manager XnInterface XnS-NODECHANGEREQUIREDEnable    -1
Set_Value_FAP_SCMgmt_Config_1_XnS-NODECHANGEREQUIREDEnable2    FAP.SCMgmt.Config.1.XnS-NODECHANGEREQUIREDEnable    flexoran-5gnr sc-manager XnInterface XnS-NODECHANGEREQUIREDEnable    2
Set_Value_FAP_SCMgmt_Config_1_XnS-NODECOUNTERCHECKREQUESTEnable1    FAP.SCMgmt.Config.1.XnS-NODECOUNTERCHECKREQUESTEnable    flexoran-5gnr sc-manager XnInterface XnS-NODECOUNTERCHECKREQUESTEnable    -1
Set_Value_FAP_SCMgmt_Config_1_XnS-NODECOUNTERCHECKREQUESTEnable2    FAP.SCMgmt.Config.1.XnS-NODECOUNTERCHECKREQUESTEnable    flexoran-5gnr sc-manager XnInterface XnS-NODECOUNTERCHECKREQUESTEnable    2
Set_Value_FAP_SCMgmt_Config_1_XnS-NODEMODIFICATIONCONFIRMEnable1    FAP.SCMgmt.Config.1.XnS-NODEMODIFICATIONCONFIRMEnable    flexoran-5gnr sc-manager XnInterface XnS-NODEMODIFICATIONCONFIRMEnable    -1
Set_Value_FAP_SCMgmt_Config_1_XnS-NODEMODIFICATIONCONFIRMEnable2    FAP.SCMgmt.Config.1.XnS-NODEMODIFICATIONCONFIRMEnable    flexoran-5gnr sc-manager XnInterface XnS-NODEMODIFICATIONCONFIRMEnable    2
Set_Value_FAP_SCMgmt_Config_1_XnS-NODEMODIFICATIONREFUSEEnable1    FAP.SCMgmt.Config.1.XnS-NODEMODIFICATIONREFUSEEnable    flexoran-5gnr sc-manager XnInterface XnS-NODEMODIFICATIONREFUSEEnable    -1
Set_Value_FAP_SCMgmt_Config_1_XnS-NODEMODIFICATIONREFUSEEnable2    FAP.SCMgmt.Config.1.XnS-NODEMODIFICATIONREFUSEEnable    flexoran-5gnr sc-manager XnInterface XnS-NODEMODIFICATIONREFUSEEnable    2
Set_Value_FAP_SCMgmt_Config_1_XnS-NODEMODIFICATIONREQUESTACKNOWLEDGEEnable1    FAP.SCMgmt.Config.1.XnS-NODEMODIFICATIONREQUESTACKNOWLEDGEEnable    flexoran-5gnr sc-manager XnInterface XnS-NODEMODIFICATIONREQUESTACKNOWLEDGEEnable    -1
Set_Value_FAP_SCMgmt_Config_1_XnS-NODEMODIFICATIONREQUESTACKNOWLEDGEEnable2    FAP.SCMgmt.Config.1.XnS-NODEMODIFICATIONREQUESTACKNOWLEDGEEnable    flexoran-5gnr sc-manager XnInterface XnS-NODEMODIFICATIONREQUESTACKNOWLEDGEEnable    2
Set_Value_FAP_SCMgmt_Config_1_XnS-NODEMODIFICATIONREQUESTEnable1    FAP.SCMgmt.Config.1.XnS-NODEMODIFICATIONREQUESTEnable    flexoran-5gnr sc-manager XnInterface XnS-NODEMODIFICATIONREQUESTEnable    -1
Set_Value_FAP_SCMgmt_Config_1_XnS-NODEMODIFICATIONREQUESTEnable2    FAP.SCMgmt.Config.1.XnS-NODEMODIFICATIONREQUESTEnable    flexoran-5gnr sc-manager XnInterface XnS-NODEMODIFICATIONREQUESTEnable    2
Set_Value_FAP_SCMgmt_Config_1_XnS-NODEMODIFICATIONREQUESTREJECTEnable1    FAP.SCMgmt.Config.1.XnS-NODEMODIFICATIONREQUESTREJECTEnable    flexoran-5gnr sc-manager XnInterface XnS-NODEMODIFICATIONREQUESTREJECTEnable    -1
Set_Value_FAP_SCMgmt_Config_1_XnS-NODEMODIFICATIONREQUESTREJECTEnable2    FAP.SCMgmt.Config.1.XnS-NODEMODIFICATIONREQUESTREJECTEnable    flexoran-5gnr sc-manager XnInterface XnS-NODEMODIFICATIONREQUESTREJECTEnable    2
Set_Value_FAP_SCMgmt_Config_1_XnS-NODEMODIFICATIONREQUIREDEnable1    FAP.SCMgmt.Config.1.XnS-NODEMODIFICATIONREQUIREDEnable    flexoran-5gnr sc-manager XnInterface XnS-NODEMODIFICATIONREQUIREDEnable    -1
Set_Value_FAP_SCMgmt_Config_1_XnS-NODEMODIFICATIONREQUIREDEnable2    FAP.SCMgmt.Config.1.XnS-NODEMODIFICATIONREQUIREDEnable    flexoran-5gnr sc-manager XnInterface XnS-NODEMODIFICATIONREQUIREDEnable    2
Set_Value_FAP_SCMgmt_Config_1_XnS-NODERELEASECONFIRMEnable1    FAP.SCMgmt.Config.1.XnS-NODERELEASECONFIRMEnable    flexoran-5gnr sc-manager XnInterface XnS-NODERELEASECONFIRMEnable    -1
Set_Value_FAP_SCMgmt_Config_1_XnS-NODERELEASECONFIRMEnable2    FAP.SCMgmt.Config.1.XnS-NODERELEASECONFIRMEnable    flexoran-5gnr sc-manager XnInterface XnS-NODERELEASECONFIRMEnable    2
Set_Value_FAP_SCMgmt_Config_1_XnS-NODERELEASEREJECTEnable1    FAP.SCMgmt.Config.1.XnS-NODERELEASEREJECTEnable    flexoran-5gnr sc-manager XnInterface XnS-NODERELEASEREJECTEnable    -1
Set_Value_FAP_SCMgmt_Config_1_XnS-NODERELEASEREJECTEnable2    FAP.SCMgmt.Config.1.XnS-NODERELEASEREJECTEnable    flexoran-5gnr sc-manager XnInterface XnS-NODERELEASEREJECTEnable    2
Set_Value_FAP_SCMgmt_Config_1_XnS-NODERELEASEREQUESTACKNOWLEDGEEnable1    FAP.SCMgmt.Config.1.XnS-NODERELEASEREQUESTACKNOWLEDGEEnable    flexoran-5gnr sc-manager XnInterface XnS-NODERELEASEREQUESTACKNOWLEDGEEnable    -1
Set_Value_FAP_SCMgmt_Config_1_XnS-NODERELEASEREQUESTACKNOWLEDGEEnable2    FAP.SCMgmt.Config.1.XnS-NODERELEASEREQUESTACKNOWLEDGEEnable    flexoran-5gnr sc-manager XnInterface XnS-NODERELEASEREQUESTACKNOWLEDGEEnable    2
Set_Value_FAP_SCMgmt_Config_1_XnS-NODERELEASEREQUESTEnable1    FAP.SCMgmt.Config.1.XnS-NODERELEASEREQUESTEnable    flexoran-5gnr sc-manager XnInterface XnS-NODERELEASEREQUESTEnable    -1
Set_Value_FAP_SCMgmt_Config_1_XnS-NODERELEASEREQUESTEnable2    FAP.SCMgmt.Config.1.XnS-NODERELEASEREQUESTEnable    flexoran-5gnr sc-manager XnInterface XnS-NODERELEASEREQUESTEnable    2
Set_Value_FAP_SCMgmt_Config_1_XnS-NODERELEASEREQUIREDEnable1    FAP.SCMgmt.Config.1.XnS-NODERELEASEREQUIREDEnable    flexoran-5gnr sc-manager XnInterface XnS-NODERELEASEREQUIREDEnable    -1
Set_Value_FAP_SCMgmt_Config_1_XnS-NODERELEASEREQUIREDEnable2    FAP.SCMgmt.Config.1.XnS-NODERELEASEREQUIREDEnable    flexoran-5gnr sc-manager XnInterface XnS-NODERELEASEREQUIREDEnable    2
Set_Value_FAP_SCMgmt_Config_1_XnSNSTATUSTRANSFEREnable1    FAP.SCMgmt.Config.1.XnSNSTATUSTRANSFEREnable    flexoran-5gnr sc-manager XnInterface XnSNSTATUSTRANSFEREnable    -1
Set_Value_FAP_SCMgmt_Config_1_XnSNSTATUSTRANSFEREnable2    FAP.SCMgmt.Config.1.XnSNSTATUSTRANSFEREnable    flexoran-5gnr sc-manager XnInterface XnSNSTATUSTRANSFEREnable    2
# XnUADDRESSINDICATIONEnable xpath not exist. not confirmed
#Set_Value_FAP_SCMgmt_Config_1_XnUADDRESSINDICATIONEnable1    FAP.SCMgmt.Config.1.XnUADDRESSINDICATIONEnable    flexoran-5gnr sc-manager XnInterface XnUADDRESSINDICATIONEnable    -1
#Set_Value_FAP_SCMgmt_Config_1_XnUADDRESSINDICATIONEnable2    FAP.SCMgmt.Config.1.XnUADDRESSINDICATIONEnable    flexoran-5gnr sc-manager XnInterface XnUADDRESSINDICATIONEnable    2
Set_Value_FAP_SCMgmt_Config_1_XnUEContextReleaseEnable1    FAP.SCMgmt.Config.1.XnUEContextReleaseEnable    flexoran-5gnr sc-manager XnInterface XnUEContextReleaseEnable    -1
Set_Value_FAP_SCMgmt_Config_1_XnUEContextReleaseEnable2    FAP.SCMgmt.Config.1.XnUEContextReleaseEnable    flexoran-5gnr sc-manager XnInterface XnUEContextReleaseEnable    2
Set_Value_FAP_SCMgmt_Config_1_XnXNREMOVALFAILUREEnable1    FAP.SCMgmt.Config.1.XnXNREMOVALFAILUREEnable    flexoran-5gnr sc-manager XnInterface XnXNREMOVALFAILUREEnable    -1
Set_Value_FAP_SCMgmt_Config_1_XnXNREMOVALFAILUREEnable2    FAP.SCMgmt.Config.1.XnXNREMOVALFAILUREEnable    flexoran-5gnr sc-manager XnInterface XnXNREMOVALFAILUREEnable    2
Set_Value_FAP_SCMgmt_Config_1_XnXNREMOVALREQUESTEnable1    FAP.SCMgmt.Config.1.XnXNREMOVALREQUESTEnable    flexoran-5gnr sc-manager XnInterface XnXNREMOVALREQUESTEnable    -1
Set_Value_FAP_SCMgmt_Config_1_XnXNREMOVALREQUESTEnable2    FAP.SCMgmt.Config.1.XnXNREMOVALREQUESTEnable    flexoran-5gnr sc-manager XnInterface XnXNREMOVALREQUESTEnable    2
Set_Value_FAP_SCMgmt_Config_1_XnXNREMOVALRESPONSEEnable1    FAP.SCMgmt.Config.1.XnXNREMOVALRESPONSEEnable    flexoran-5gnr sc-manager XnInterface XnXNREMOVALRESPONSEEnable    -1
Set_Value_FAP_SCMgmt_Config_1_XnXNREMOVALRESPONSEEnable2    FAP.SCMgmt.Config.1.XnXNREMOVALRESPONSEEnable    flexoran-5gnr sc-manager XnInterface XnXNREMOVALRESPONSEEnable    2
Set_Value_FAP_SCMgmt_Config_1_XnXNSETUPFAILUREEnable1    FAP.SCMgmt.Config.1.XnXNSETUPFAILUREEnable    flexoran-5gnr sc-manager XnInterface XnXNSETUPFAILUREEnable    -1
Set_Value_FAP_SCMgmt_Config_1_XnXNSETUPFAILUREEnable2    FAP.SCMgmt.Config.1.XnXNSETUPFAILUREEnable    flexoran-5gnr sc-manager XnInterface XnXNSETUPFAILUREEnable    2
Set_Value_FAP_SCMgmt_Config_1_XnXNSETUPREQUESTEnable1    FAP.SCMgmt.Config.1.XnXNSETUPREQUESTEnable    flexoran-5gnr sc-manager XnInterface XnXNSETUPREQUESTEnable    -1
Set_Value_FAP_SCMgmt_Config_1_XnXNSETUPREQUESTEnable2    FAP.SCMgmt.Config.1.XnXNSETUPREQUESTEnable    flexoran-5gnr sc-manager XnInterface XnXNSETUPREQUESTEnable    2
Set_Value_FAP_SCMgmt_Config_1_XnXNSETUPRESPONSEEnable1    FAP.SCMgmt.Config.1.XnXNSETUPRESPONSEEnable    flexoran-5gnr sc-manager XnInterface XnXNSETUPRESPONSEEnable    -1
Set_Value_FAP_SCMgmt_Config_1_XnXNSETUPRESPONSEEnable2    FAP.SCMgmt.Config.1.XnXNSETUPRESPONSEEnable    flexoran-5gnr sc-manager XnInterface XnXNSETUPRESPONSEEnable    2
Set_Value_FAP_SCMgmt_Config_1_XnXNSETUPRESPONSEEnable3    FAP.SCMgmt.Config.1.XnXNSETUPRESPONSEEnable    flexoran-5gnr sc-manager XnInterface XnXNSETUPRESPONSEEnable    f
#
















