
#!/bin/bash

# Author: Madhav Vats
# Roll Number: 2601420045
# Purpose: Display system information report

echo "=========================================="
echo "        SYSTEM INFORMATION REPORT"
echo "=========================================="
echo "Name: Madhav Vats"
echo "Roll Number: 2601420045"
echo "Date: $(date)"
echo "------------------------------------------"

# CPU Information
echo "CPU INFORMATION"
cpu_model=$(lscpu | awk -F: '/Model name/ {print $2; exit}')
cores=$(lscpu | awk -F: '/Core\(s\) per socket/ {cores=$2} /Socket\(s\)/ {sockets=$2} END {gsub(/ /,"",cores); gsub(/ /,"",sockets); print cores*sockets}')

echo "CPU Model: $cpu_model"
echo "Number of Cores: $cores"
echo "------------------------------------------"

# Memory Information
echo "MEMORY INFORMATION"
free -h | awk '/^Mem:/ {
    print "Total Memory: " $2
    print "Used Memory: " $3
}'
echo "------------------------------------------"

# Top 3 Processes by CPU Usage
echo "TOP 3 PROCESSES BY CPU USAGE"
ps -eo pid,comm,%cpu --sort=-%cpu | head -4

echo "------------------------------------------"
echo "Report generated successfully."
