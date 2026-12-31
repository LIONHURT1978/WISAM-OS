#!/usr/bin/env bash
set -euo pipefail

if [[ "${EUID}" -eq 0 ]]; then
  SUDO=""
else
  SUDO="sudo"
fi

echo "WISAM OS Lite: installing browser, office and printing support..."
$SUDO apt-get update
$SUDO apt-get install -y \
  firefox-esr \
  libreoffice-writer libreoffice-calc libreoffice-impress \
  cups system-config-printer printer-driver-gutenprint

echo
echo "Installation finished. Enable printing service with:"
echo "  sudo systemctl enable --now cups"
