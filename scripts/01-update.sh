#!/data/data/com.termux/files/usr/bin/bash

set -e

echo "==> Updating package index..."

DEBIAN_FRONTEND=noninteractive \
apt -o Dpkg::Options::="--force-confold" update -y

echo

echo "==> Upgrading installed packages..."

DEBIAN_FRONTEND=noninteractive \
apt -o Dpkg::Options::="--force-confold" upgrade -y

echo

echo "Setup completed successfully."
