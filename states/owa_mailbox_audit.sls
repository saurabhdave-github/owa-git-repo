# Reports the configured mailbox quota. Read-only.
{% set quota = salt['pillar.get']('owa:mailbox_quota_mb', 0) %}
{% if quota >= 1024 %}
owa_quota_ok:
  test.succeed_without_changes:
    - name: mailbox quota {{ quota }} MB meets the 1024 MB minimum
{% else %}
owa_quota_low:
  test.fail_without_changes:
    - name: mailbox quota {{ quota }} MB is below the 1024 MB minimum
{% endif %}
