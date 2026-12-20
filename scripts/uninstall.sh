#!/bin/bash
# Turn the mode off and remove everything NeSpat installed.
pkill -x NeSpat 2>/dev/null || true
sudo /usr/bin/pmset -a disablesleep 0
sudo rm -f /etc/sudoers.d/nespat
rm -rf "$HOME/Applications/NeSpat.app"
echo "NeSpat removed."
