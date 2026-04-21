# -*- coding: utf-8 -*-
"""
:copyright: Certusnet
:author: Li Xiang
:contact: chuj@certusnet.com.cn
:date:2023/06/
"""


from abc import ABCMeta, abstractmethod
from six import with_metaclass

import logging
logger = logging.getLogger(__name__)
logger.addHandler(logging.NullHandler())


class AliasLookupError(KeyError):
    """
    Raised when a lookup store is asked to resolve an unrecognized alias.
    """


class Store(with_metaclass(ABCMeta, object)):
    """
    Store abstraction.
    """

    @abstractmethod
    def __len__(self):
        raise NotImplementedError

    @abstractmethod
    def add(self, instance, alias):
        """ Remember instance by given alias. """
        raise NotImplementedError

    @abstractmethod
    def get(self, alias):
        """ Return instance remembered by given alias. """
        raise NotImplementedError

    @abstractmethod
    def remove(self, alias):
        """ Forget given alias. """
        raise NotImplementedError

    @abstractmethod
    def remove_object(self, instance):
        """ Forget every alias that this instance is remembered by. """
        raise NotImplementedError

    @abstractmethod
    def reset(self):
        """ Forget everything and revert to starting state. """


class AliasStore(Store):
    """ Basic lookup store implementation.
    """
    DEFAULT_ALIAS = 'default'

    def __init__(self, name=None):
        self._store = {}
        self.name = name
        self._log_init()


    def _log_init(self):
        logger.debug("Initialized store: {!r}.".format(self))

    def __len__(self):
        return len(self._store)

    def __repr__(self):
        reprstr = (
            "<{name} {clsname} at {id}>"
            if self.name is not None else
            "<{clsname} at {id}>"
        )
        return reprstr.format(
            name=self.name, clsname=self.__class__.__name__, id=hex(id(self))
        )

    def add(self, instance, alias=None):
        """ Bind given instance to an alias.

        If the alias is already taken by another instance, that alias will be
        unbound from it, possibly making garbage collector collect it.
        """
        # self._log_add(instance, alias)
        alias = self._get_default_if_needed(alias)
        self._store[alias] = instance

    def _log_add(self, instance, alias):
        logger.debug(
            "Binding {!r} to alias {!r} in {!r}.".format(instance, alias, self)
        )

    def get(self, alias=None):
        """ Retrieve instance previously bound to the given alias.

        Raises AliasLookupError if unrecognized alias is given.
        """
        instance = self._get(alias)
        self._log_get(instance, alias)
        return instance

    def _get(self, alias=None):
        alias = self._get_default_if_needed(alias)
        self._check_alias_exists(alias)
        return self._store[alias]

    def _log_get(self, instance, alias):
        msg = "Resolved alias {!r} to {!r} from {!r}."
        logger.debug(msg.format(alias, instance, self))

    @property
    def all(self):
        """ Retrieve list of all stored items.

        :return: All aliases with corresponding instances.
        :rtype: list
        """
        return self._store.items()

    @classmethod
    def _get_default_if_needed(cls, alias):
        return alias or cls.DEFAULT_ALIAS

    def _check_alias_exists(self, alias):
        if alias not in self._store:
            if alias == self.DEFAULT_ALIAS:
                self._raise_no_default_set()
            self._raise_unrecognized_alias(alias)

    def _raise_no_default_set(self):
        logger.debug("Resolving default alias failed in {!r}.".format(self))
        raise AliasLookupError(
            "Default alias used, but no object set as default."
        )

    def _raise_unrecognized_alias(self, alias):
        logger.debug("Resolving alias failed in {!r}.".format(self))
        raise AliasLookupError("Unrecognized alias: {!r}.".format(alias))

    # XXX: why is this removing all aliasses? In the next major version, change
    # it to only the one specified.
    def remove(self, alias=None):
        """
        Remove instance bound to the given alias.
        """
        instance = self._get(alias)
        bound_aliases = self._find_all_aliases_of_instance(instance)
        for alias in bound_aliases:
            del self._store[alias]
        self._log_removed_all_occurences(instance, bound_aliases)

    def _find_all_aliases_of_instance(self, instance):
        return [k for k, v in self._store.items() if v == instance]

    def remove_object(self, instance):
        """
        Find and remove every occurence of instance in the store.
        """
        if instance not in self._store.values():
            return False
        aliases = self._find_all_aliases_of_instance(instance)
        for alias in aliases:
            del self._store[alias]

        self._log_removed_all_occurences(instance, aliases)
        return True

    def _log_removed_all_occurences(self, instance, aliases):
        aliases_list = ', '.join(repr(alias) for alias in aliases)
        msg = "Unbound {!r} from all its aliases in {!r}: {}."
        logger.debug(msg.format(instance, self, aliases_list))

    def reset(self):
        self._log_reset()
        self.__init__()

    def _log_reset(self):
        logger.debug("Resetting {!r}.".format(self))