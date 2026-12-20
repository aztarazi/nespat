#!/bin/bash
# Allow your user to run exactly two commands without a password:
#   pmset -a disablesleep 1
#   pmset -a disablesleep 0
set -euo pipefail
TMP="$(mktemp)"
printf '%s ALL=(root) NOPASSWD: /usr/bin/pmset -a disablesleep 1, /usr/bin/pmset -a disablesleep 0\n' "$USER" > "$TMP"
/usr/sbin/visudo -cf "$TMP"
sudo install -m 440 -o root -g wheel "$TMP" /etc/sudoers.d/nespat
rm -f "$TMP"
echo "Done. Add the 'Keep Awake' control: Control Center -> Edit Controls."
