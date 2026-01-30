#!/bin/bash

DATE=$(date +"%Y-%m-%d_%H-%M")
BACKUP_DIR="/opt/backups"
LOG_FILE="/opt/backups/backup.log"
S3_BUCKET="s3://haider-linux-backups"

SOURCE="/var/www/ecom /etc/apache2 /var/log"

# Create backup archive
tar -czf $BACKUP_DIR/backup_$DATE.tar.gz $SOURCE >> $LOG_FILE 2>&1

# Upload to S3
aws s3 cp $BACKUP_DIR/backup_$DATE.tar.gz $S3_BUCKET/ >> $LOG_FILE 2>&1

# Status logging
if [ $? -eq 0 ]; then
    echo "$DATE - Backup & Upload SUCCESS" >> $LOG_FILE
else
    echo "$DATE - Backup or Upload FAILED" >> $LOG_FILE
