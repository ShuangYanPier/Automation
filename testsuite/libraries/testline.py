# -*- coding: utf-8 -*-
"""
:copyright: Certusnet
:author: Li Xiang
:contact: chuj@certusnet.com.cn
:date:2023/02/15
"""

import os
import sys
from robot.libraries.BuiltIn import BuiltIn

lib_root = os.path.dirname(os.path.dirname(os.path.abspath(os.path.dirname(__file__))))
lib_root in sys.path and sys.path.remove(lib_root)
lib_root in sys.path or sys.path.insert(0, lib_root)
# logger.warning("path:%s" % sys.path)
import logging
logger = logging.getLogger(__name__)
logger.addHandler(logging.NullHandler())

from testsuite.libraries.stores import AliasStore
global alias_store
alias_store = AliasStore()

def get_tl_info_py(config="testsuite.config.bj_6_48"):
    """
    get the test line information.
    """
    try:
        configuration = BuiltIn().get_variable_value("${CONFIGURATION}")
    except:
        configuration = config
    last_module = configuration.split(".")[-1]
    module = __import__(configuration, fromlist=(last_module,))
    # import testsuite.config.bj_10
    tl = module.tl
    global alias_store
    alias_store.add(tl, 'tl')
    return tl


if __name__ == "__main__":
    get_tl_info_py()

