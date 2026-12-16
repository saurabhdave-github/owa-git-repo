# Beacons are delivered to the minion as pillar. This file is part of the owa git repository, so the Exchange/OWA
# team owns what its hosts watch: add a name to owa:watch_files (pillar/owa.sls) and it is watched.
# Interval and mask come from the company-wide defaults (global_fim, order 50, rendered first).
{% set fim = pillar.get('global_fim', {}) %}
{% set owa = pillar.get('owa', {}) %}
{% set dir = owa.get('config_dir', '/tmp/owa/' ~ grains['id']) %}
beacons:
  inotify:
    - beacon_module: owa_inotify
    - files:
{% for name in owa.get('watch_files', ['app.conf']) %}
        {{ dir }}/{{ name }}:
          mask: {{ fim.get('mask', ['modify', 'create', 'delete', 'attrib']) }}
{% endfor %}
    - interval: {{ fim.get('interval', 5) }}
