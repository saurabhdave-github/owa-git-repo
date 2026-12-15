# Alert only: the Exchange/OWA team wants to review a change before anything is put back.
# Writes one line to the minion's syslog (journalctl -t owa-fim), tagged with the event data.
alert_owa_config_changed:
  local.cmd.run:
    - tgt: {{ data['id'] }}
    - arg:
      - "logger -t owa-fim 'owa config {{ data.get('change') }}: {{ data.get('path') }} on {{ data['id'] }}'"
