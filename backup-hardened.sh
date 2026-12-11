#!/bin/bash
set -euo pipefail
DATE=$(date +%F)
WORK=$(mktemp -d)
trap 'rm -rf "$WORK"' EXIT
FILES="/var/www/html /etc/apache2 /srv/studentdata"
if systemctl is-active --quiet mariadb; then
  mariadb-dump --databases college > "$WORK/college.sql"
  FILES="$FILES $WORK/college.sql"
fi
# tar exit 1 = a file changed while being read (warning); 2 or more = fatal
rc=0
tar -czf "$WORK/web.tar.gz" $FILES || rc=$?
if [ "$rc" -gt 1 ]; then logger -t backup "FAILED: tar exit $rc"; exit "$rc"; fi
tar -tzf "$WORK/web.tar.gz" > /dev/null
gpg --batch --yes --pinentry-mode loopback --passphrase-file /root/.backup_pass \
    --symmetric --cipher-algo AES256 -o "/backup/web-$DATE.tar.gz.gpg" "$WORK/web.tar.gz"
gpg --batch --pinentry-mode loopback --passphrase-file /root/.backup_pass \
    -d "/backup/web-$DATE.tar.gz.gpg" | tar -tz > /dev/null
find /backup -name "web-*.tar.gz.gpg" -mtime +7 -delete
logger -t backup "Verified encrypted backup web-$DATE.tar.gz.gpg completed"
