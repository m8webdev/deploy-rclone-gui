#!/bin/bash

echo "Running optional Rclone background tasks..."
date

#############################################
# Add any background sync jobs you want    #
# (they run AFTER the Web GUI boots)       #
#############################################

# Example:
# rclone sync "drive:Folder" "s3:bucket/Folder" --progress --log-file=/app/sync.log


echo "Background tasks complete."
date
