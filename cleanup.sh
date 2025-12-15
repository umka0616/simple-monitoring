#!/bin/bash

echo "Stopping Netdata..."
systemctl stop netdata
systemctl disable netdata

echo "Removing Netdata..."
apt remove --purge -y netdata
rm -rf /etc/netdata /var/lib/netdata /var/log/netdata

echo "Netdata removed."
