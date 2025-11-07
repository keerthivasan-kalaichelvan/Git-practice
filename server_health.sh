#!/usr/bin/env bash
#set -euo pipefail   
#optionally enable strict mode during testing

LOG_DIR="$HOME/devops-learning/week1/day2/git-practice"
LOG_FILE="$LOG_DIR/server_health.log"

# ensure log dir exists
mkdir -p "$LOG_DIR"

# log everything to file and to stdout
exec > >(tee -a "$LOG_FILE") 2>&1

echo "========== $(date) =========="
echo "System Health Check Starting..."

echo
echo "CPU Usage:"
# Use a robust grep (case-insensitive) and take first CPU line
top -b -n 1 | grep -i "cpu" | head -n 1

echo
echo "Memory (free -h):"
free -h

echo
echo "Disk usage for /:"
df -h / | awk 'NR==1; NR==2 {print $0}'

echo
echo "Currently logged in users:"
who

echo
echo "Ending System Health check..."
echo

