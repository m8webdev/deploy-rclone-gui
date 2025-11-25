#!/bin/bash

echo "Booting container..."

# Load rclone.conf from base64 env var (optional)
if [ ! -z "$RCLONE_CONF_BASE64" ]; then
    echo "Loading rclone.conf from base64..."
    echo "$RCLONE_CONF_BASE64" | base64 -d > /root/.config/rclone/rclone.conf
    chmod 600 /root/.config/rclone/rclone.conf
else
    echo "WARNING: No RCLONE_CONF_BASE64 found. GUI will start but remotes may be empty."
fi

# Start Rclone Web GUI in the background
echo "Starting Rclone Web GUI on port 8080..."
rclone rcd \
    --rc-web-gui \
    --rc-addr=:8080 \
    --rc-user="$RCLONE_USER" \
    --rc-pass="$RCLONE_PASS" \
    --log-file=/app/rclone-gui.log \
    --log-level=INFO &

# Run any custom tasks (optional)
bash /app/main.sh

# Keep container alive
wait
