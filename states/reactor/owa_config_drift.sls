# Remediate: someone changed a watched OWA config file, so re-apply the state that owns it (owa_config, from pillar).
# The state only writes a file when it differs, so its own write does not raise another event: the loop ends.
{% if data.get('change') in ('modify', 'create', 'delete', 'attrib') %}
restore_owa_config:
  local.state.apply:
    - tgt: {{ data['id'] }}
    - arg:
      - owa.owa_config
    - kwarg:
        queue: True
{% endif %}
