# Beacons are delivered to the minion as pillar. This file is part of the owa git repository, so the Exchange/OWA
# team owns what its hosts watch. The interval comes from the company-wide defaults (global_fim, order 50, rendered first).
{% set fim = pillar.get('global_fim', {}) %}
{% set dir = pillar.get('owa', {}).get('config_dir', '/tmp/owa') %}
beacons:
  inotify:
    - beacon_module: owa_inotify
    - files:
        {{ dir }}/app.conf:
          mask: {{ fim.get('mask', ['modify', 'create', 'delete', 'attrib']) }}
    - interval: {{ fim.get('interval', 5) }}
