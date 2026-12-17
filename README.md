# owa-git-repo

Demo content for the **owa** application: an inotify beacon, the reactor that handles its events, and the pillar that
configures them.

| Path | What it is | Git source |
|---|---|---|
| `states/reactor/owa_config_drift.sls` | reactor that handles the beacon event | gitfs, root `states`, mount point `owa` |
| `states/owa_config.sls` | writes `/tmp/owa/app.conf` from pillar (the file the beacon watches) | gitfs, root `states`, mount point `owa` |
| `pillar/owa_beacons.sls` | delivers the beacon configuration to the minions; the interval comes from the global repository | git_pillar, root `pillar` |
| `pillar/owa.sls`, `top.sls` | application settings, matched by grain `application:owa` | git_pillar, root `pillar` |
| `reactor/map.conf` | event tag to reactor map, set as `reactor_map` on the gitfs source | gitfs source setting |

## Mount point

The gitfs source of this repository has the mount point `owa`, so RaaS can show which source serves each file.
The states are therefore addressed with the prefix: `state.apply owa.owa_config`, `salt://owa/reactor/owa_config_drift.sls`.

The inotify beacon module (`_beacons/owa_inotify.py`) is not here: Salt looks for `_beacons` at the root of the
environment, which a mount point moves. It lives in the shared `global-git-repo` (`states/_beacons/`), served without a mount point.
