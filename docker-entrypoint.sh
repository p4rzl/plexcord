#!/bin/sh
set -eu

DATA_DIR="${PLEXCORD_DATA:-/app/data}"
PUID="${PUID:-10001}"
PGID="${PGID:-10001}"

if [ "$(id -u)" = "0" ]; then
    mkdir -p "$DATA_DIR"
    chown -R "${PUID}:${PGID}" "$DATA_DIR" 2>/dev/null || true
    export HOME=/home/plexcord
    exec setpriv --reuid="$PUID" --regid="$PGID" --clear-groups "$@"
fi

exec "$@"
