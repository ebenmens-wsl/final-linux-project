# Final Project: Automated Backup System

## Overview
This project automates daily backups of the ~/myproject directory by compressing it and storing backups with timestamps. It logs each backup's date, filename, and size.

## Requirements
- Ubuntu 24.04 or compatible
- `tar`, `bc`utilities
- (Optional) Docker

## Setup
1. Copy `backup_myproject.sh` to `~/myproject/scripts/`
2. Make executable: `chmod +x backup_myproject.sh`
3. Run script manually: `./backup_myproject.sh`
4. Schedule cron job to run daily at midnight: `crontab -e` and add `0 0 * * * /home/$USER/myproject/scripts/backup_myproject.sh`

## Usage
Check backups in `~/backups/`  
Check logs in `~/myproject/logs/backup.log`

## Troubleshooting
- No backups? Confirm cron job with `crontab -l`  
- Script errors? Run `shellcheck backup_myproject.sh`


