#!/bin/bash
set -euo pipefail
export PATH=/usr/local/bin:/usr/bin:/bin:/usr/sbin:/sbin
export REPO=/mnt/homelab-scripts
export CONFIG=/root/homelab/config/script-sync.conf
export LOCK_FILE=/root/homelab/state/script-sync.lock
export EXPECTED_SERVER=192.0.2.10
export EXPECTED_EXPORT=/exports/scripts
export REQUIRE_RO=1
exec 8>/root/homelab/state/scheduler.lock
flock -n 8 || exit 0
mkdir -p "$REPO"
if ! awk -v p="$REPO" '$5 == p {found=1} END {exit !found}' /proc/self/mountinfo; then
    timeout 30s mount -t nfs -o ro,vers=4,nosuid,nodev,noexec,soft "$EXPECTED_SERVER:$EXPECTED_EXPORT" "$REPO"
fi
exec /root/homelab/homelab-script-sync
