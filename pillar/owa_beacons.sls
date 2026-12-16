# Beacons are delivered to the minion as pillar. This file is part of the owa git repository, so the Exchange/OWA
# team owns what its hosts watch: add a name to owa:watch_files (pillar/owa.sls) and it is watched.
# The beacon interval is not set here: the global repository adds it (pillar/global_fim.sls), and the masters merge
# the two lists (pillar_merge_lists).
# Files of one repository cannot read each other through `pillar`, so owa.sls is imported.
{% import_yaml 'owa.sls' as owa_file with context %}
{% set owa = owa_file.get('owa', {}) %}
{% set dir = owa.get('config_dir', '/tmp/owa/' ~ grains['id']) %}
beacons:
  inotify:
    - beacon_module: owa_inotify
    - files:
{% for name in owa.get('watch_files', ['app.conf']) %}
        {{ dir }}/{{ name }}:
          mask: [modify, create, delete, attrib]
{% endfor %}
