#!/bin/bash

umask 077

{
echo "SYSTEM INFORMATION REPORT"
date

echo "Hostname:"
hostname

echo "Operating System:"
cat /etc/os-release

echo "System Uptime:"
uptime -p

echo "Kernel Version:"
uname -r

echo "CPU Information:"
lscpu

echo "Memory Information:"
free -h

echo "Network Information:"
ip addr show

echo "Filesystem Utilization:"
df -hT

echo "Last Five Error Entries:"
if [ -r /var/log/syslog ]; then
    grep -i error /var/log/syslog | tail -n 5
else
    journalctl --no-pager | grep -i error | tail -n 5
fi

echo "Routing Table:"
ip route

echo "Block Devices:"
lsblk

echo "Logged In Users:"
who

} > system_info.txt

echo "System report completed."
