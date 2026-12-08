#!/usr/bin/env bash
set -euo pipefail
[[ $EUID -eq 0 ]] || exec sudo "$0" "$@"
cd "$(dirname "$(readlink -f "$0")")"
install -m 755 -o root -g root intel-xpu-bar /usr/local/sbin/intel-xpu-bar
install -m 644 -o root -g root intel-xpu-bar.service /etc/systemd/system/intel-xpu-bar.service
systemctl daemon-reload
systemctl enable intel-xpu-bar.service
systemctl restart intel-xpu-bar.service
systemctl --no-pager status intel-xpu-bar.service
