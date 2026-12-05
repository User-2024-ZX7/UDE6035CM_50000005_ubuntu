#!/bin/bash
tar -czf /backup/web-$(date +%F).tar.gz /var/www/html /etc/apache2
find /backup -name "web-*.taar.gz" -mtime  +7 -delete

