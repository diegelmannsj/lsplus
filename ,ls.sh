#!/bin/bash

# Display the current version
echo "Script version: 1.1.0"

# Find items in CWD, sort by modification time (newest first), take top 10
# We use a loop to process each item to handle size calculations correctly
find . -maxdepth 1 -not -path '.' -printf '%T@ %p\n' | sort -rn | head -n 10 | cut -d' ' -f2- | while read -r item; do
    # Calculate size: du -sh for files and dirs, avoiding errors for restricted files
    size=$(du -sh "$item" 2>/dev/null | cut -f1)

    # Extract modification date in YYYY-MM-DD HH:MM format
    mod_date=$(date -r "$item" "+%Y-%m-%d %H:%M")

    # Print formatted output: 10 chars for size, 16 for date/time, then the item name
    printf "%-10s %-16s %s\n" "$size" "$mod_date" "$item"
done
