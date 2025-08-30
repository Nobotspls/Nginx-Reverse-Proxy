#!/bin/sh
set -e

# Default values if not set
: "${AFK_BASE:=https://nobotspls.com}"
: "${LISTEN_PORT:=8081}"

envsubst '${AFK_API_KEY} ${AFK_BASE} ${LISTEN_PORT}' \
  < /etc/nginx/templates/nobotspls.conf.template \
  > /etc/nginx/conf.d/nobotspls.conf

echo "=== /etc/nginx/conf.d/nobotspls.conf ==="
cat /etc/nginx/conf.d/nobotspls.conf
echo "========================================"

exec "$@"

