# Project 03 — Linux File Integrity Monitoring System

## Overview
A Bash-based File Integrity Monitoring (FIM) tool that uses SHA-256 cryptographic hashes to detect changes in monitored files.

The tool compares the current hash of each monitored file against a previously generated trusted baseline.

## SOC Use Case
In a Security Operations Center, unexpected changes to important configuration files, application files, or system files may indicate unauthorized activity.

This tool demonstrates a basic method of detecting:
- Modified files
- Newly created files
- Deleted files

**Important:** An integrity alert is an investigation lead, not proof of malicious activity.

## Project Structure

```text
03-Linux-File-Integrity-Monitor/
├── monitored_files/
│   ├── app.txt
│   ├── config.txt
│   └── test_file.txt
├── baseline/
│   └── file_hashes.txt
├── reports/
│   └── integrity_report.txt
├── file_integrity_check.sh
└── README.md
```

## Requirements
- Linux operating system
- Bash
- `sha256sum`
- `find`
- `awk`

## How to Run

1. Clone or download the repository.
2. Navigate to the project directory.
3. Make the script executable:

```bash
chmod +x file_integrity_check.sh
```

4. Run the monitor:

```bash
./file_integrity_check.sh
```

5. Review the generated report:

```bash
cat reports/integrity_report.txt
```

## Detection Logic

| Detection | Description |
|---|---|
| Modified file | Current SHA-256 hash differs from baseline |
| Deleted file | File recorded in baseline no longer exists |
| New file | File exists in monitored directory but not in baseline |
| Unchanged file | Current hash matches baseline |

## Example Alerts

```text
ALERT: File integrity mismatch: monitored_files/config.txt
ALERT: File missing: monitored_files/app.txt
ALERT: New file detected: monitored_files/new_file.txt
```

## Security Considerations
- SHA-256 is used to detect content changes.
- The baseline should be protected from unauthorized modification.
- Baseline updates should be authorized and documented.
- File changes may be legitimate maintenance activity.
- Alerts require investigation and contextual validation.

## Limitations
- Monitors only files inside the configured directory.
- Does not continuously monitor files; checks occur when the script runs.
- Does not identify which user or process changed a file.
- Does not track file permissions, ownership, or timestamps.
- Assumes file paths do not contain whitespace.
- Baseline integrity is not independently verified.

## Learning Outcomes
- Bash scripting and command substitution
- SHA-256 hashing
- File and directory validation
- Loops and conditional statements
- Baseline comparison
- Security alert generation
- Basic SOC investigation concepts

## Disclaimer
This project is intended for educational and defensive security monitoring in a controlled Linux lab.
