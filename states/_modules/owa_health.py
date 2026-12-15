"""
Health helpers for the owa application. Read-only.
"""

import os

__virtualname__ = "owa_health"


def __virtual__():
    return __virtualname__


def config():
    """
    Return the owa pillar.

    CLI Example:

        salt '<minion>' owa_health.config
    """
    return __pillar__.get("owa", {})


def status():
    """
    Report whether the app config exists and carries a port.

    CLI Example:

        salt '<minion>' owa_health.status
    """
    cfg = config()
    path = os.path.join(cfg.get("config_dir", "/tmp/owa"), "app.conf")
    present = os.path.isfile(path)
    return {
        "app": "owa",
        "minion": __grains__.get("id"),
        "config_file": path,
        "config_present": present,
        "port": cfg.get("port"),
        "log_level": __pillar__.get("global_settings", {}).get("log_level"),
        "healthy": present and cfg.get("port") is not None,
    }


def quota_mb():
    """
    Return the configured mailbox quota in MB.

    CLI Example:

        salt '<minion>' owa_health.quota_mb
    """
    return config().get("mailbox_quota_mb", 0)
