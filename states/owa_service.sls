# Simulated service: records the desired state in a marker file.
include:
  - owa_config

owa_service_marker:
  file.managed:
    - name: /tmp/owa/service.state
    - contents: running
    - require:
      - file: owa_config_file
