# -*- coding: utf-8 -*-
"""
:copyright: CertusNet
:author: ChuJia
:contact: chuj@certus.com.cn
:maintainer: ChuJia
:contact: chuj@certus.com.cn

"""
import os
import tempfile
import logging
# from easyprocess import EasyProcess
from platform import python_version
from functools import wraps

from .common import PagePart


class Debug(PagePart):
    def __init__(self, driver, debug_dir=None):
        super(Debug, self).__init__(driver)
        if debug_dir is None:
            self._debug_dir = tempfile.mkdtemp(prefix="selenium_debug")
        else:
            self._debug_dir = debug_dir
        if not os.path.exists(self._debug_dir):
            os.makedirs(self._debug_dir)


def catch_interface_exception(func):
    """
    Method to catch exception if function raises an error
    """

    @wraps(func)
    def interface_func(*args, **kwargs):
        try:
            outcome = func(*args, **kwargs)
        except Exception as err:
            logging.info("Current using python version is: %s \n, Cause:%s" % (python_version(), err))
            raise
        return outcome

    return interface_func
