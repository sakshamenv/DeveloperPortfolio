#!/usr/bin/env bash
# Author: Saksham Bhardwaj
set -eu
export LC_ALL=C
echo "Saksham Bhardwaj | 2601010108 | $(date +%F)"
echo "--------------------------------------------"
lscpu | awk -F ': +' '/^Model name:/ {print "CPU:", $2}
 /^Core\(s\) per socket:/ {cores=$2} /^Socket\(s\):/ {sockets=$2}
 END {print "Cores:", cores*sockets}'
free -h | awk '/^Mem:/ {print "RAM:", $2, "total,", $3, "used"}'
echo
echo "Top 3 processes by CPU usage"
printf '%5s %7s %s\n' '%CPU' 'PID' 'COMMAND'
ps -eo pcpu=,pid=,comm= | sort -k1,1nr | head -3
echo "Report generated successfully."
