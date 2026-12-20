#!/usr/bin/env bash

set -euo pipefail

source_port="${1:?Missing source port}"
bridge_port="${2:?Missing bridge port}"
timeout_seconds="${3:-60}"

elapsed=0

echo "[firebase-emulators] Waiting for 127.0.0.1:${source_port}..."

while ! nc -z 127.0.0.1 "${source_port}" 2>/dev/null; do
    if (( elapsed >= timeout_seconds )); then
        echo "[firebase-emulators] ERROR: Port ${source_port} unavailable" >&2
        exit 1
    fi

    sleep 1
    ((elapsed += 1))
done

echo "[firebase-emulators] Forwarding 0.0.0.0:${bridge_port} -> 127.0.0.1:${source_port}"

exec socat \
    "TCP-LISTEN:${bridge_port},bind=0.0.0.0,fork,reuseaddr" \
    "TCP:127.0.0.1:${source_port}"