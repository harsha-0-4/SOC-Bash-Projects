# Linux Host Reconnaissance & Security Inventory

## Overview

A Bash-based Linux host inventory tool designed to collect basic system information and security-relevant details from a Linux endpoint.

The script generates a report containing host information, logged-in sessions, memory and CPU information, disk usage, running processes, active services, and listening network ports.

## Features

- Hostname and operating system identification
- Current executing user identification
- Logged-in session enumeration
- Memory and CPU information
- Disk usage monitoring
- Disk usage warning for filesystems at or above 80%
- Top 10 CPU-consuming processes
- Running systemd services
- Listening TCP and UDP ports
- Automatic report generation

## Technologies Used

- Bash
- Linux
- grep
- awk
- ps
- systemctl
- ss
- tee

## Project Structure

```text
02-Linux-Host-Security-Inventory/
├── host_inventory.sh
├── system_report.txt
└── README.md
```

## Usage

Clone the repository:

```bash
git clone https://github.com/harsha-0-4/SOC-Bash-Projects.git
```

Navigate to the project:

```bash
cd SOC-Bash-Projects/02-Linux-Host-Security-Inventory
```

Make the script executable:

```bash
chmod +x host_inventory.sh
```

Run the script:

```bash
./host_inventory.sh
```

The generated report is saved as `system_report.txt`.

## Security Relevance

Host inventory is useful during endpoint security assessments and incident response.

A SOC analyst can use this information to establish basic endpoint context and identify items that may require further investigation, such as unexpected services, unfamiliar processes, unusual listening ports, or high disk utilization.

## Scope and Limitations

- The script collects information from the local Linux endpoint where it runs.
- It does not remotely investigate other machines.
- It does not identify malicious processes automatically.
- A listening port does not necessarily mean a service is externally accessible.
- The disk usage threshold is a basic warning, not a confirmed security alert.
- Some process details may require elevated privileges.

## Learning Outcomes

- Bash variables and command substitution
- Conditional statements
- Output redirection and process substitution
- Linux system administration commands
- Text processing with grep and awk
- Process and service inspection
- Basic network socket inspection
- Generating automated security reports

## Disclaimer

This project is intended for educational and defensive security purposes. Run it only on systems you own or are authorized to administer.
