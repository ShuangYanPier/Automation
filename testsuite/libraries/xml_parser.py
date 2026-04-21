# -*- coding: utf-8 -*-
"""
2023/03/ first version by @author: chuj@certusnet.com.cn
: ReadXmlFile function not complete
: ReadXmlText For test OMC, if need new function, need to upgrade.
"""

from xml.etree import ElementTree as et
try:
    from .logger import Logging
except:
    from logger import Logging
import os
import xmltodict



class ReadXmlFile(object):
    def __init__(self, log_path=None, file=None, *args, **kwargs):
        self.log_path = log_path
        self.xml_file = file
        __logger_name = os.path.basename(__file__)
        self.log = Logging(self.log_path, __logger_name).log()
        # self.log = Logging(self.log_path, __name__).log()

    def get_xmlns(self, root_tag):
        """
        Get the namespace of xlm file.
        :param root_tag:
        :return:
        """
        # print(root_tag.index("{"))
        # print(root_tag.index("}"))
        if "{" in root_tag:
            # print(root_tag.index("{"))
            self.ns = root_tag[root_tag.index("{"): root_tag.index("}") + 1]
        self.log.info("the file or string xmlns:%s" % (self.ns))

    def get_root_object_with_ns_py(self):
        """
        Parser the xml file with namespace
        :param managed_object_dist_name:
        :return:
        """
        xml_root = et.parse(self.scf_file).getroot()
        self.get_xmlns(xml_root.tag)
        print("xml_root:%s" % xml_root)

    def get_one_para(self, para):
        # print("type:", type(para.attrib['name']))
        if para.attrib['name'] in self.paras:
            self.paras_result[para.attrib['name']] = para.text


class ReadXmlText(object):
    def __init__(self, log_path=None, input_text=None, *args, **kwargs):
        self.log_path = log_path
        self.input_text = input_text
        self.name_space = ''
        __logger_name = os.path.basename(__file__)
        self.log = Logging(self.log_path, __logger_name).log()
        # self.log = Logging(self.log_path, __name__).log()
        self.key = ''
        self.key_sub = ''
        self.result = {}
        self.result_keys = []
        self.aa = []

    def get_xmlns(self, root_tag):
        """
        Get the namespace of xlm file.
        :param root_tag:
        :return:
        """
        # print(root_tag.index("{"))
        # print(root_tag.index("}"))
        if "{" in root_tag:
            # print(root_tag.index("{"))
            self.name_space = root_tag[root_tag.index("{"): root_tag.index("}") + 1]
        self.log.info("the file or string xmlns:%s" % self.name_space)

    def get_tail(self, xml_root):
        """
        parser all the items for omc.
        Only deal for the simple struct of xml. such as only one branch.
        """
        for child in xml_root:
            if not child.text.strip():
                if "Header" in child.tag:
                    self.key = "Header"
                    self.result_keys.append(self.key)
                elif "Body" in child.tag:
                    self.key = "Body"
                    self.result_keys.append(self.key)
                else:
                    self.key_sub = child.tag.split("}")[-1].strip()
                    self.key = self.key.split(".")[:-1] if "." in self.key else self.key
                    self.key = ".".join(self.key) if type(self.key) is list else self.key
                    self.key = self.key + '.' + self.key_sub
                    self.result_keys.append(self.key_sub)
            else:
                self.key_sub = child.tag.split("}")[-1].strip()
                key_tmp = self.key + '.' + self.key_sub
                self.result[key_tmp] = child.text.strip()
                self.result_keys.append(self.key_sub)
            self.get_tail(child)

    def xml_parser(self):
        """
        Parser the xml file with namespace
        :return:
        """
        xml_root = et.XML(self.input_text)
        self.get_tail(xml_root)
        print(self.result)
        self.log.info("parser dict result:%s" % self.result)
        self.log.info("parser list result:%s" % self.result_keys)
        return self.result, self.result_keys


class ReadXmlStringToDict(object):
    def __init__(self, log_path, input_text=None, *args, **kwargs):
        self.log_path = log_path
        self.input_text = input_text
        self.name_space = ''
        __logger_name = os.path.basename(__file__)
        self.log = Logging(self.log_path, __logger_name).log()
        #self.log=Logging(self.log_path,__name__).log()

    def xml_convert(self):
        restult = xmltodict.parse(self.input_text)
        # print(restult)
        return restult

if __name__ == "__main__":
    # managedObject_distName = "MRBTS-1/NRBTS-1/NRCELLGRP-0"
    # paras = ["maxUlHarqTx", "dataFlowResumeThrFR1"]
    # managedObject_distName = "MRBTS-1/NRBTS-1/NRDRB_5QI-3"
    # paras = ["fiveqiValueList"]
    log_path = r"d:/results"
    input_text = """
        <soap:Envelope
        xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/"
        xmlns:cwmp="urn:dslforum-org:cwmp-1-0"
        xmlns:soapenc="http://schemas.xmlsoap.org/soap/encoding/"
        xmlns:xsd="http://www.w3.org/2001/XMLSchema"
        xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"
        soap:encodingStyle="http://schemas.xmlsoap.org/soap/encoding/">
        <soap:Header>
            <cwmp:ID
                soap:mustUnderstand="1">
                1677842497597.25661431
                </cwmp:ID>
            <cwmp:HoldRequests
                soap:mustUnderstand="1">
                false
                </cwmp:HoldRequests>
            <cwmp:NoMoreRequests>
                0
                </cwmp:NoMoreRequests>
            </soap:Header>
        <soap:Body>
            <cwmp:GetParameterValues>
                <ParameterNames
                    soapenc:arrayType="xsd:string[1]">
                    <string>
                        Device.DeviceInfo.3GPPSpecVersion
                        </string>
                    </ParameterNames>
                </cwmp:GetParameterValues>
            </soap:Body>
        </soap:Envelope>
    """
    input_text_response = """
        <soap_env:Envelope
        xmlns:soap_env="http://schemas.xmlsoap.org/soap/envelope/"
        xmlns:soap_enc="http://schemas.xmlsoap.org/soap/encoding/"
        xmlns:xsd="http://www.w3.org/2001/XMLSchema"
        xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"
        xmlns:cwmp="urn:dslforum-org:cwmp-1-0">
        <soap_env:Header>
            <cwmp:ID
                soap_env:mustUnderstand="1">
                1678062800175.-1034504242
                </cwmp:ID>
            </soap_env:Header>
        <soap_env:Body>
            <cwmp:GetParameterValuesResponse>
                <ParameterList
                    soap_enc:arrayType="cwmp:ParameterValueStruct[1]">
                    <ParameterValueStruct>
                        <Name>
                            Device.DeviceInfo.HardwareVersion
                            </Name>
                        <Value
                            xsi:type="xsd:string">
                            1.0
                            </Value>
                        </ParameterValueStruct>
                    </ParameterList>
                </cwmp:GetParameterValuesResponse>
                                    <ParameterValueStruct>
                        <Name>
                            Device.DeviceInfo.MU.1.HardwarePlatform
                            </Name>
                        <Value
                            xsi:type="xsd:string">
                            INTEL
                            </Value>
                        </ParameterValueStruct>
                    <ParameterValueStruct>
                        <Name>
                            Device.DeviceInfo.MU.1.ProvisioningCode
                            </Name>
                        <Value
                            xsi:type="xsd:string">
                            00461A
                            </Value>
                        </ParameterValueStruct>
                    <ParameterValueStruct>
                        <Name>
                            Device.DeviceInfo.UpTime
                            </Name>
                        <Value
                            xsi:type="xsd:string">
                            1331087
                            </Value>
                        </ParameterValueStruct>
            </soap_env:Body>
        </soap_env:Envelope>
        """

    # readxml_obj = ReadXmlText(log_path=log_path, input_text=input_text_response)
    # readxml_obj.parser_xml_text()
    readxml_obj = ReadXmlStringtoDict(log_path=log_path, input_text=input_text_response)
    readxml_obj.xmlconvert()
