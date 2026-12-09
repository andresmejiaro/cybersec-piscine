#!/bin/bash
/usr/sbin/sshd
tor &
while [ ! -s /var/lib/tor/hidden_service/hostname ]; do
    sleep 1
done
exec nginx -g "daemon off;"