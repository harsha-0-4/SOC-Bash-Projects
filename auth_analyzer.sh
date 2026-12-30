#!/usr/bin/env bash


# Save terminal output to a report file
REPORT_FILE="security_report.txt"
exec > >(tee "$REPORT_FILE") 2>&1


LOG_FILE="sample_auth.log"

echo "================================="
echo "    SOC AUTH LOG ANALYZER"
echo "================================="


if [ ! -f "$LOG_FILE" ]; then
	echo "Error: Log File Not Found!"
	exit 1
fi


FAILED_COUNT=$(grep -c "Failed password" "$LOG_FILE")

echo ""
echo "Total Failed Login Attempts Per IP: $FAILED_COUNT"
echo ""

echo "Failed Login Attempts Per IP: "
echo ""

grep "Failed password" "$LOG_FILE" |
awk '{print $11}' |
sort |
uniq -c | sort -nr


# Detect IPs exceeding the threshold

THRESHOLD=4

echo ""
echo "Suspicious IP Detection:"
echo "Threshold: More than $THRESHOLD failed attempts"
echo ""

grep "Failed password" "$LOG_FILE" |
awk '{print $11}' |
sort |
uniq -c |
awk -v threshold="$THRESHOLD" '$1 > threshold {print "ALERT: " $2 " has " $1 " failed login attempts"}'



echo ""
echo "================================="
echo "       ANALYSIS COMPLETE         "
echo "================================="



