# Fails when the config written by owa_config is missing.
{% set health = salt['owa_health.status']() %}

{% if health.healthy %}
owa_healthy:
  test.succeed_without_changes:
    - name: owa on {{ health.minion }} is healthy (port {{ health.port }}, log {{ health.log_level }})
{% else %}
owa_unhealthy:
  test.fail_without_changes:
    - name: owa on {{ health.minion }} has no config yet, apply owa_service first
{% endif %}
