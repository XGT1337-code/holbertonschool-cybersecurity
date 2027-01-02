#!/bin/bash
dpkg -s "$1" 2>/dev/null | grep -q "install ok installed" || apt-get install -y "$1" &>/dev/null
sed -i '/pam_pwquality\.so/d' "$2"
sed -i '/^password.*pam_unix\.so/i password requisite pam_pwquality.so retry=3 minlen=12 minclass=3' "$2"
grep -q 'pam_pwquality\.so' "$2" || echo "password requisite pam_pwquality.so retry=3 minlen=12 minclass=3" >> "$2"
