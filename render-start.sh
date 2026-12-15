#!/bin/sh
set -e

export QUARKUS_HTTP_PORT="${PORT:-10000}"
export FLOCI_OCI_PORT="${PORT:-10000}"

if [ -n "${RENDER_EXTERNAL_HOSTNAME:-}" ]; then
  export FLOCI_OCI_BASE_URL="https://${RENDER_EXTERNAL_HOSTNAME}"
  export FLOCI_OCI_HOSTNAME="${RENDER_EXTERNAL_HOSTNAME}"
fi

exec /usr/local/bin/docker-entrypoint.sh "$@"
