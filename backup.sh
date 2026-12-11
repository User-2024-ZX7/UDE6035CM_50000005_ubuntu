#!/bin/bash
set -euo pipefail
DATE=$(date +%F)
WORK=$(mktemp -d)
trap 'rm -rf "$WORK" ' EXIT
tar -czf "$WORK/web.tar.gz" /var/www/html /etc/apache2 /srv/studentdata 2>/dev/null ||  true
gpg --batch --yes --pinentry-mode loopback --passphrase-file /root/.backup_pass \
    --symmetric --cipher-algo AES256 -o "/backup/web-$DATE.tar.gz.gpg" "$WORK/web.tar.gz"
find /backup -name "web-*.tar.gz.gpg" -mtime +7 -delete
logger -t backup "Encrypted backup web-$DATE.tar.gz.gpg completed"
