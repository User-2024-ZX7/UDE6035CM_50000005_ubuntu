#!/bin/bash
LOG=/var/log/college-monitor.log
TS=$(date '+%F %T')
for svc in apache2 ssh fail2ban dnsmasq; do
  if systemctl is-active --quiet $svc; then
    echo "$TS OK   $svc running" >> $LOG
  else
    echo "$TS FAIL $svc down - restarting" >> $LOG
    systemctl restart $svc
  fi
done
DISK=$(df /backup --output=pcent | tail -1 | tr -dc '0-9')
if [ "$DISK" -gt 80 ]; then echo "$TS WARN backup disk ${DISK}% full" >> $LOG; fi
FAILS=$(journalctl -u ssh --since today 2>/dev/null | grep -c 'Failed' || true)
echo "$TS INFO failed SSH logins today: $FAILS" >> $LOG
