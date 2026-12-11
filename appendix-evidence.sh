#!bin/bash
h() { echo' echo "=================== $1 ==================="; }
h "C.1 sshd hardening";  sudo cat /etc/ssh/sshd_config.d/99-hardening.conf
h "C.2 TLS hardening";   cat /etc/apache2/conf-available/tls-hardening.conf; a2query -c tls-hardening
h "C.3 sudoers";         sudo cat /etc/sudoers.d/staff-limited; sudo visudo -cf /etc/sudoers.d/staff-limited
h "C.4 dnsmasq";         cat /etc/dnsmasq.d/college.conf; systemctl is-active  dnsmasq
h "C.5 netplan (YAML)"   sudo netplan get ethernets.enp0s8
h "C.6 password policy"; grep -E "^(minlen|minclass|maxrepeat|dictcheck)" /etc/security/pwquality.conf; grep -E "^PASS_(MAX|MIN|WARN)" /etc/login.defs
h "B.4 crontab";         sudo crontab -l
