#!/bin/sh
cd "$(dirname "$0")"
. venv/bin/activate
export SEARXNG_SETTINGS_PATH="$PWD/settings.yml"
export SEARXNG_BIND_ADDRESS=0.0.0.0
export SEARXNG_PORT="${PORT:-8888}"
exec python -m searx.webapp
