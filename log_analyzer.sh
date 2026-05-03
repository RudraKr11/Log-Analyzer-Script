#!/bin/bash

# =============================
# Log Analyzer Script
# Author: Rudra
# =============================

LOG_FILE="sample.log"
REPORT_DIR="$HOME/projects/log-analyzer/reports"
REPORT_FILE="$REPORT_DIR/report_$(date +%Y-%m-%d_%H-%M).txt"

mkdir -p $REPORT_DIR

if [ ! -f "$LOG_FILE" ]; then
    echo "Log file not found"
    exit 1
fi

echo "Analyzing: $LOG_FILE"
echo ""

echo "============================="
echo " LOG ANALYZER REPORT"
echo " $(date)"
echo "============================="
echo ""

TOTAL=$(wc -l < "$LOG_FILE")
echo "Total Requests: $TOTAL"
echo ""

echo "--- TOP IP ADDRESSES ---"
awk '{print $1}' "$LOG_FILE" | sort | uniq -c | sort -nr | head -5
echo ""

echo "--- TOP URLS ---"
awk '{print $7}' "$LOG_FILE" | sort | uniq -c | sort -nr | head -5
echo ""

echo "--- STATUS CODES ---"
awk '{print $9}' "$LOG_FILE" | sort | uniq -c | sort -nr
echo ""

echo "--- ERROR ANALYSIS ---"

ERRORS=$(awk '$9 >= 400' "$LOG_FILE" | wc -l)
SUCCESS=$(awk '$9 < 400' "$LOG_FILE" | wc -l)

ERROR_RATE=$(awk "BEGIN {printf \"%.2f\", ($ERRORS/$TOTAL)*100}")

echo "Errors: $ERRORS"
echo "Success: $SUCCESS"
echo "Error Rate: $ERROR_RATE%"
echo ""

THRESHOLD=20

if (( $(echo "$ERROR_RATE > $THRESHOLD" | bc -l) )); then
    echo "High error rate!"
else
    echo "System healthy"
fi
