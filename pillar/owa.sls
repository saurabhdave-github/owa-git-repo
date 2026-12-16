owa:
  port: 443
  config_dir: /tmp/owa
  smtp_relay: smtp-relay.example.internal
  mailbox_quota_mb: 5120
  # Files the Exchange/OWA team wants watched, relative to config_dir (see owa_beacons.sls).
  watch_files:
    - app.conf
