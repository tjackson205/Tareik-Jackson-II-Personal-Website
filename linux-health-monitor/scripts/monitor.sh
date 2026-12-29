#!/bin/bash

# Linux System Health Monitor
# Author: Tareik Jackson II
# Purpose: Monitor Linux system performance

# Warning thersholds
CPU_THRESHOLD=80
RAM_THRESHOLD=80
DISK_THRESHOLD=80

# Default system status
OVERALL_STATUS="HEALTHY"

# System information

TIMESTAMP=$(date '+%Y-%m-%d %H:%M:%S')
HOSTNAME_INFO=$(hostname)

# Configure Logging
PROJECT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
LOG_DIR="$PROJECT_DIR/logs"
LOG_FILE="$LOG_DIR/health_$(date +%Y-%m-%d).log"

mkdir -p "$LOG_DIR"

# Resource utilization
CPU_USAGE=$(LC_ALL=C top -bn2 -d 1 | grep "Cpu(s)" | tail -1 | awk '{print 100 - $8}')

RAM_USAGE=$(free | awk '/Mem:/ {printf "%.2f", ($2-$7)/$2 * 100}')

DISK_USAGE=$(df -h / | awk 'NR==2 {print $5}' | tr -d '%')

# Check network connectivity

if ping -c 1 -w 2 8.8.8.8 > /dev/null 2>&1; then
	NETWORK_STATUS="Connected"
else
	NETWORK_STATUS="Unreachable"
fi


# Check cron service

if systemctl is-active --quiet cron; then
	CRON_STATUS="Active"
else
	CRON_STATUS="Inactive or unavailable"
fi

if awk "BEGIN {exit !($CPU_USAGE >= $CPU_THRESHOLD)}"; then
	CPU_STATUS="WARNING"
	OVERALL_STATUS="WARNING"
else
	CPU_STATUS="OK"
fi

# Check RAM utilization
if awk "BEGIN {exit !($RAM_USAGE >= $RAM_THRESHOLD)}"; then
	RAM_STATUS="WARNING"
	OVERALL_STATUS="WARNING"
else
	RAM_STATUS="OK"
fi

# Check disk utilization
if [ "$DISK_USAGE" -ge "$DISK_THRESHOLD" ]; then
	DISK_STATUS="WARNING"
	OVERALL_STATUS="WARNING"
else
	DISK_STATUS="OK"
fi

# Check network and service health
if [ "$NETWORK_STATUS" != "Connected" ] || \
   [ "$CRON_STATUS" != "Active" ]; then
	OVERALL_STATUS="WARNING"
fi

#Generate and log system health report

{

	echo "=============================="
	echo "    SYSTEM HEALTH REPORT      "
	echo "=============================="
	echo "Timestamp: $TIMESTAMP"
	echo "Hostname: $HOSTNAME_INFO"
	echo "Cpu Usage: $CPU_USAGE% [$CPU_STATUS]"
	echo "RAM Usage: $RAM_USAGE% [$RAM_STATUS]"
	echo "Disk Usage: $DISK_USAGE% [$DISK_STATUS]"
	echo "Network Status: $NETWORK_STATUS"
	echo "Cron Service: $CRON_STATUS"
	echo "-------------------------------"
	echo "Overall Status: $OVERALL_STATUS"
	echo "=============================="
	echo ""
} | tee -a "$LOG_FILE"
