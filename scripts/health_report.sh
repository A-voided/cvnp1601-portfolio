#!/usr/bin/env bash
# Script: health_report.sh
# Author: James
# Date: 2026-11-13
# Purpose: Collects basic system health metrics into a timestamped report file.

# Set variables so file paths and timestamps are easy to manage and reuse
REPORT_DIR="$HOME/reports"
HOST="$(hostname)"
TIMESTAMP="$(date +%Y%m%d_%H%M%S)"
REPORT_FILE="$REPORT_DIR/health_${HOST}_${TIMESTAMP}.log"

# Ensure the reports directory exists before redirecting output
mkdir -p "$REPORT_DIR"

# Collect all health sections and write to the timestamped report file
{
    echo "Hostname: $HOST"
    echo "Date: $(date)"
    echo ""

    echo "Disk:"
    df -h
    echo ""

    echo "Inodes:"
    df -i
    echo ""

    echo "Memory:"
    free -h
    echo ""

    echo "Load:"
    nproc
    uptime
    echo ""

    echo "vmstat:"
    # Use count 5 so vmstat exits after 5 samples instead of running forever
    vmstat 1 5
    echo ""

    echo "Listening Services:"
    ss -tlnp
} > "$REPORT_FILE"
