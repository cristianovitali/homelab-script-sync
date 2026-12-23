#!/bin/bash
set -u

INTERVAL="${SYNC_INTERVAL:-300}"

trap 'exit 0' TERM INT

echo "HomeLab Script Sync 1.0.2"
echo "Synchronization interval: ${INTERVAL}s"

while true; do
    if /usr/local/sbin/homelab-script-sync; then
        echo "Synchronization completed"
    else
        echo "Synchronization failed; retry at next interval"
    fi

    sleep "$INTERVAL" &
    wait $!
done
