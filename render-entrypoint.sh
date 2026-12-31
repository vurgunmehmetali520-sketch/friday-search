#!/bin/sh
set -eu

CONFIG="/etc/searxng/settings.yml"
SOURCE="/usr/local/searxng/friday-settings.yml"

# /etc/searxng is a volume in the official image, so copy config at startup.
mkdir -p /etc/searxng
cp -f "$SOURCE" "$CONFIG"

# Generate a secret if Render has not supplied one.
if [ -z "${SEARXNG_SECRET:-}" ]; then
    SEARXNG_SECRET="$(head -c 48 /dev/urandom | base64 | tr -dc 'A-Za-z0-9' | head -c 48 || true)"
    export SEARXNG_SECRET
fi

# Render provides PORT (normally 10000). SearXNG's container entrypoint
# reads SEARXNG_PORT and SEARXNG_BIND_ADDRESS.
if [ -n "${PORT:-}" ]; then
    export SEARXNG_PORT="$PORT"
fi
export SEARXNG_BIND_ADDRESS="${SEARXNG_BIND_ADDRESS:-0.0.0.0}"

exec /usr/local/searxng/entrypoint.sh "$@"
