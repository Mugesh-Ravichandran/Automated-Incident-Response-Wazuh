#!/bin/bash
# Wazuh Active Response script to block attacker IP using UFW in Ubuntu

ACTION=$1
USER=$2
IP=$3

if [ "$ACTION" = "add" ]; then
    # Attacker IP-a block pannu
    ufw deny from $IP to any
    echo "$(date) - [ALERT] Blocked Malicious IP: $IP" >> /var/log/wazuh_active_response.log
elif [ "$ACTION" = "delete" ]; then
    # 60 seconds pirahu IP-a unblock pannu (Timeout rule)
    ufw delete deny from $IP to any
    echo "$(date) - [INFO] Unblocked IP: $IP" >> /var/log/wazuh_active_response.log
fi
