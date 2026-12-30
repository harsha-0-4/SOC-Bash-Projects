# Linux Authentication Log Analyzer

## Project Overview
A Bash-based security monitoring tool that analyzes Linux authentication logs to identify failed login attempts and flag IP addresses exceeding a configurable threshold.

## Objectives
- Analyze Linux authentication logs.
- Count failed login attempts.
- Extract and group source IP addresses.
- Detect IPs exceeding a configurable threshold.
- Generate an automatic security report.

## Technologies Used
- Bash Scripting
- Linux
- grep
- awk
- sort
- uniq
- tee

## Project Structure
```text
01-Authentication-Log-Analyzer/
├── auth_analyzer.sh
├── sample_auth.log
├── security_report.txt
└── README.md
```

## Features
- Failed login detection
- IP address extraction
- Failed attempt counting
- Threshold-based alerting
- Automatic report generation
- Basic error handling

## Usage
```bash
chmod +x auth_analyzer.sh
./auth_analyzer.sh
```

The script analyzes `sample_auth.log` and generates `security_report.txt`.

## Sample Detection
An IP address exceeding the configured threshold is flagged for further investigation.

## Disclaimer
This project uses synthetic sample authentication logs for educational purposes. Threshold alerts indicate activity requiring investigation and do not independently confirm malicious behavior.

## Learning Outcomes
- Bash scripting fundamentals
- Linux log analysis
- Text processing
- Basic security event detection
- SOC monitoring automation
