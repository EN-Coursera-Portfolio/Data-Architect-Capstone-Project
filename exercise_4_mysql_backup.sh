#!/bin/bash
# FutureMart Automated MySQL Backup Script
# Author: Coursera Learner (EN)

# Declare variables
DBUSERNAME="backup_user"
DBPASSWORD="SecurePassword123"
HOST="localhost"
DB_NAME="FutureMart_OLTP"
BACKUP_DIRECTORY="/var/backups/mysql"

# Create backup directory if it does not exist
mkdir -p "$BACKUP_DIRECTORY"

# Perform database backup using mysqldump
mysqldump -h "$HOST" -u "$DBUSERNAME" -p"$DBPASSWORD" "$DB_NAME" > "$BACKUP_DIRECTORY/backup_$(date +%F).sql"

if [ $? -eq 0 ]; then
    echo "Backup completed successfully!"
else
    echo "Backup failed!"
fi
