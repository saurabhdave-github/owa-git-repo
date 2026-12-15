# owa-git-repo

Demo content for the **owa** application.

| Use | Git source settings |
|---|---|
| `gitfs` | root directory `states` (states and `_modules`), assigned to the owa master |
| `git_pillar` | root directory `pillar`, assigned to the owa master |

Pillar `owa` is matched to minions by the grain `application:owa`.
It keeps the global log level.

Try: `salt '<minion>' saltutil.sync_modules`, then `salt '<minion>' owa_health.status`
and `salt '<minion>' state.apply owa_healthcheck`.
