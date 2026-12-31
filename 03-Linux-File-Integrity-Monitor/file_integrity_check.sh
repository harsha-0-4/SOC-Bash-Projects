
#!/bin/bash

# Linux File Integrity Monitoring System

BASELINE="baseline/file_hashes.txt"
MONITORED_DIR="monitored_files"
REPORT="reports/integrity_report.txt"

# Create reports directory if needed
mkdir -p reports

# Generate timestamp
timestamp=$(date "+%Y-%m-%d %H:%M:%S")

# Function to display and save report messages
report() {
    echo "[$timestamp] $1" | tee -a "$REPORT"
}

report "Starting File Integrity Check"

# Check whether baseline exists
if [ ! -f "$BASELINE" ]; then
    report "ERROR: Baseline file not found"
    exit 1
fi

# Check whether monitored directory exists
if [ ! -d "$MONITORED_DIR" ]; then
    report "ERROR: Monitored directory not found"
    exit 1
fi

# Check each file recorded in the baseline
while read -r baseline_hash baseline_file; do

    # Skip empty or incomplete lines
    if [ -z "$baseline_hash" ] || [ -z "$baseline_file" ]; then
        continue
    fi

    # Check whether the baseline file still exists
    if [ ! -f "$baseline_file" ]; then
        report "ALERT: File missing: $baseline_file"
        continue
    fi

    # Calculate current SHA-256 hash
    current_hash=$(sha256sum "$baseline_file" | awk '{print $1}')

    # Compare baseline and current hashes
    if [ "$baseline_hash" = "$current_hash" ]; then
        report "OK: File integrity verified: $baseline_file"
    else
        report "ALERT: File integrity mismatch: $baseline_file"
    fi

done < "$BASELINE"

report "File Integrity Check Completed"

