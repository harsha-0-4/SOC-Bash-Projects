
# Linux User & Privilege Auditor

A Bash script that audits local accounts and privileges for SOC review.

## Checks
- Non-root accounts with UID 0
- Accounts whose shell is not nologin, false or sync
- Members listed in the sudo group
- Active NOPASSWD sudo rules (needs sudo)
- Accounts with no password (needs sudo)

## Usage
    sudo ./user_audit.sh
    ./user_audit.sh sample_data/passwd_sample

The sample file affects only the UID 0 and shell checks.
The other checks always read the real system.

## Testing
A fake passwd file with an extra UID 0 account (backupadm) was flagged.

## Limitations
- Findings need verification; they are not proof of compromise.
- Does not check SSH keys, password strength or login history.
- Does not fully evaluate sudo rules or list all sudo-capable users.
- Runs only when executed; it is not continuous monitoring.
