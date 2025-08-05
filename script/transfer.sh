#!/bin/bash


# Source and destination
SRC_DIR="/home/tripleh/upload"

DEST="ubuntu-s-2vcpu-4gb-lon1-01@188.166.168.133:/root/group/"

LOG_FILE="/home/tripleh/myProject/logs/transfer.log"

# Create log directory if not exists
mkdir -p "$(dirname "$LOG_FILE")"

# Transfer using rsync
rsync -avz -e ssh "$SRC_DIR" "$DEST" >> "$LOG_FILE" 2>&1
echo "Completed"

# Check if the command succeeded
if [ $? -eq 0 ]; then
    echo "$(date): Transfer successful." >> "$LOG_FILE"
    echo "Transfer Complete"
else
    echo "$(date): Transfer FAILED!" >> "$LOG_FILE"
    # Optional: alert with sound or notify-send
    echo -e "\a"
fi
