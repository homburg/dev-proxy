#!/usr/bin/env bash

set -x

set -eou pipefail

export CF_API_TOKEN="$(op read "op://agurkecluster/cloudflare-api-token-secret/api-token")"
export TS_AUTHKEY="$(op read "op://Private/caddy tailscale dev-proxy auth key/password")"

./caddy run --config ./Caddyfile
