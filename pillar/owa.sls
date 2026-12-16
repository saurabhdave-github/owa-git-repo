owa:
  port: 443
  # One directory per minion, so a change on one host is one event (the sim minions share a filesystem).
  config_dir: /tmp/owa/{{ grains['id'] }}
  # Files the Exchange/OWA team wants watched, relative to config_dir (see owa_beacons.sls).
  watch_files:
    - app.conf
    - transport.conf
