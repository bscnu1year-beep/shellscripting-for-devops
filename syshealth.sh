#!/bin/bash 

# Define the directory 
LOG_DIR="/var/log/myapp"

# find files ending in .log older than 30 days and delete them 
find "$LOG_DIR" -type f -name "*.log" -mtime +30 -delete 

echo "old logs cleaned up at $(date)"
