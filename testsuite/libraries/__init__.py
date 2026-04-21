# -*- coding: utf-8 -*-
"""
:copyright: Certusnet
:author: ChuJia
:contact: chuj@certusnet.com.cn
:date:2023/ / 
"""
import os, sys
__path__ = __import__('pkgutil').extend_path(__path__, __name__)
# lib_root = os.path.dirname(os.path.dirname(os.path.abspath(os.path.dirname(__file__))))
lib_root = __path__
lib_root in sys.path and sys.path.remove(lib_root)
lib_root in sys.path or sys.path.insert(0, lib_root)
# from .confd import Confd
#
# __all__ = ['Confd']