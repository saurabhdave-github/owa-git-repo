# Writes the owa configuration from pillar. Only touches /tmp/owa.
{% set app = salt['pillar.get']('owa', {}) %}
{% set log_level = salt['pillar.get']('global_settings:log_level', 'info') %}

owa_config_dir:
  file.directory:
    - name: {{ app.get('config_dir', '/tmp/owa') }}
    - mode: '0755'
    - makedirs: True

owa_config_file:
  file.managed:
    - name: {{ app.get('config_dir', '/tmp/owa') }}/app.conf
    - mode: '0644'
    - contents: |
        port={{ app.get('port') }}
        log_level={{ log_level }}
        owner={{ salt['pillar.get']('global_settings:owner', 'unknown') }}
    - require:
      - file: owa_config_dir

owa_transport_file:
  file.managed:
    - name: {{ app.get('config_dir', '/tmp/owa') }}/transport.conf
    - mode: '0644'
    - contents: |
        max_message_size_mb=25
        owner={{ salt['pillar.get']('global_settings:owner', 'unknown') }}
    - require:
      - file: owa_config_dir
