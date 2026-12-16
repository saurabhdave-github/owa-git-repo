# owa-git-repo

Demo content for the **owa** application: an inotify beacon, the reactor that handles its events, and the pillar that
configures them.

| Path | What it is | Git source |
|---|---|---|
| `states/_beacons/owa_inotify.py` | inotify beacon (ctypes, nothing to install on the minion) | gitfs, root `states` |
| `states/reactor/owa_config_drift.sls` | reactor that handles the beacon event | gitfs, root `states` |
| `states/owa_config.sls` | writes `/tmp/owa/app.conf` from pillar (the file the beacon watches) | gitfs, root `states` |
| `pillar/owa_beacons.sls` | delivers the beacon configuration to the minions; the interval comes from the global repository | git_pillar, root `pillar` |
| `pillar/owa.sls`, `top.sls` | application settings, matched by grain `application:owa` | git_pillar, root `pillar` |
| `reactor/map.conf` | event tag to reactor map, set as `reactor_map` on the gitfs source | gitfs source setting |
