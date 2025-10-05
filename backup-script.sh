#!/bin/bash

# Simple Backup Script for Important Files
# Created by: Palak Seth
# This script creates backups and uploads to S3

echo "=== Starting Backup Process ==="
echo "Time: $(date)"

# Create backup directory if it doesn't exist
BACKUP_DIR="/home/ubuntu/backups"
mkdir -p $BACKUP_DIR

# Create timestamp for backup file
TIMESTAMP=$(date +%Y%m%d_%H%M%S)
BACKUP_FILE="backup_$TIMESTAMP.tar.gz"

echo "Creating backup: $BACKUP_FILE"

# Backup important directories
echo "Backing up important files..."
tar -czf $BACKUP_DIR/$BACKUP_FILE /var/log /etc/nginx 2>/dev/null

# Check if backup was created successfully
if [ -f "$BACKUP_DIR/$BACKUP_FILE" ]; then
    echo "✅ Backup created successfully: $BACKUP_DIR/$BACKUP_FILE"
    
    # Get file size
    FILE_SIZE=$(du -h $BACKUP_DIR/$BACKUP_FILE | cut -f1)
    echo "Backup size: $FILE_SIZE"
    
    # Upload to S3 (optional - remove if you don't want to upload)
    # echo "Uploading to S3..."
    # aws s3 cp $BACKUP_DIR/$BACKUP_FILE s3://my-backup-bucket/
    # echo "✅ Upload completed"
    
else
    echo "❌ Backup failed!"
    exit 1
fi

# Clean up old backups (keep only last 7 days)
echo "Cleaning up old backups..."
find $BACKUP_DIR -name "backup_*.tar.gz" -mtime +7 -delete
echo "Old backups cleaned"

echo "=== Backup Process Complete ==="