owa:
  port: 443
  config_dir: /tmp/owa
  # Files the Exchange/OWA team wants watched, relative to config_dir (see owa_beacons.sls).
  watch_files:
    - app.conf
    - transport.conf
