#!/bin/bash

REPORT_FILE="system_report.txt"

exec > >(tee "$REPORT_FILE") 2>&1

echo "=========================================="
echo "       LINUX HOST SECURITY INVENTORY"
echo "=========================================="

echo "Report Generated: $(date)"

echo ""
echo "========== HOST INFORMATION =========="

echo "Hostname: $(hostname)"

echo "Current User: $(whoami)"

echo "Operating System: "

grep "^PRETTY_NAME=" /etc/os-release

echo ""
echo "========== LOGGED-IN USERS =========="

who

echo ""
echo "========== MEMORY USAGE ============="

free -h

echo ""
echo "========== CPU INFORMATION =========="

lscpu | grep -iE "Model Name|^CPU\(s\)"

echo ""
echo "========== DISK USAGE =========="

df -h

echo ""
echo "========== DISK USAGE ALERTS =========="

df -P | awk 'NR > 1 {
	usage = $5
	gsub("%","",usage)

	if (usage >= 80){
		print "Warning: "$6" is using "usage"% disk space"
	}
}'

echo ""
echo "========== TOP 10 RUNNING PROCESSES =========="

ps aux --sort=-%cpu | head -n 11

echo ""
echo "========== Running Services =========="

if command -v systemctl >/dev/null 2>&1;then
	systemctl list-units --type=service --state=running
else
	echo "systemctl is not available on this system"
fi

echo ""
echo "========== LISTENING NETWORK PORTS =========="

if command -v ss >/dev/null 2>&1; then
    ss -tuln
else
    echo "The ss command is not available on this system."
fi


