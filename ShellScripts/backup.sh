
#!/bin/bash

# Author: Madhav Vats
# Roll Number: 2601420045
# Purpose: Create compressed backups of directories

# Check whether an argument is provided
if [ -z "$1" ]; then
    echo "Usage: ./backup.sh <folder>"
    exit 1
fi

source_folder="$1"

# Check whether the source folder exists
if [ ! -d "$source_folder" ]; then
    echo "Error: Folder does not exist."
    exit 1
fi

# Create backup directory
backup_dir="$HOME/DeveloperPortfolio_Backups"
mkdir -p "$backup_dir"

# Generate timestamp
timestamp=$(date +"%Y-%m-%d_%H-%M-%S")

# Create backup filename
backup_file="$backup_dir/backup_$timestamp.tar.gz"

# Create compressed archive
tar -czf "$backup_file" -C "$(dirname "$source_folder")" "$(basename "$source_folder")"

# Check backup result
if [ $? -eq 0 ]; then
    backup_size=$(du -h "$backup_file" | awk '{print $1}')

    echo "Backup created successfully!"
    echo "Backup file: $backup_file"
    echo "Backup size: $backup_size"

    echo "$(date): SUCCESS - $backup_file ($backup_size)" >> "$backup_dir/backup.log"
else
    echo "Error: Backup creation failed."
    echo "$(date): FAILED - $source_folder" >> "$backup_dir/backup.log"
    exit 1
fi
