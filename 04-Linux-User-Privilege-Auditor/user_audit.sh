#!/bin/bash

exec > >(tee reports/audit_report.txt) 2>&1

passwd_file="${1:-/etc/passwd}"

if [[ ! -r "$passwd_file" ]]; then
	echo "ERROR: Cannot read $passwd_file"
	exit 1
fi


echo "=====Linux User & Privilege Audit====="
echo "Date: $(date)"
echo "Host: $(hostname)"
echo "Account File: $passwd_file"

echo ""
echo "=====UID 0 Check====="

extra_root=$(awk -F: '$3 == 0 && $1 != "root" {print $1}' "$passwd_file")

if [[ -n "$extra_root" ]]; then
	echo "[REVIEW] Non-Root accounts with UID 0"
	echo "User: $extra_root"
else
	echo "[OK] No NON-Root accounts with UID 0"
fi


echo ""
echo "=====Login Shell Review====="

awk -F: '$7 !~ /(nologin|false|sync)$/ {print "User: " $1 " | UID: " $3 " | Shell: " $7}' "$passwd_file"


echo ""
echo "=====Sudo Group Members (this host)====="

sudo_members=$(getent group sudo | awk -F: '{print $4}')

if [[ -n "$sudo_members" ]]; then
	echo "[REVIEW] Confirm these are authorised: $sudo_members"
else
	echo "[INFO] No members listed in this sudo group"
fi


echo ""
echo "=====NOPASSWD Rules (this host======)"

if [[ $EUID -ne 0 ]]; then
	echo "[SKIPPED] Run with sudo to check sudo rules"
else
	nopass=$(grep -rn "NOPASSWD" /etc/sudoers /etc/sudoers.d/ | grep -vE '^[^:]+:[0-9]+:[[:space:]]*#')

	if [[ -n "$nopass" ]]; then
		echo "[REVIEW] Active NOPASSWD lines:"
		echo "$nopass"
	else
		echo "[OK] No active NOPASSWD lines found"
	fi
fi


echo
echo "--- Empty Password Check (this host) ---"

if [[ $EUID -ne 0 ]]; then
    echo "[SKIPPED] Run with sudo to check password status"
elif ! status=$(passwd -S -a); then
    echo "[ERROR] Could not read password status"
else
    no_password=$(echo "$status" | awk '$2 == "NP" {print $1}')

    if [[ -n "$no_password" ]]; then
        echo "[REVIEW] Accounts with no password:"
        echo "$no_password"
    else
        echo "[OK] No accounts reported as NP"
    fi
fi
