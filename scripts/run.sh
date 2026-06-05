#!/usr/bin/env bash

set -x

set -eou pipefail

: "${CF_API_TOKEN:?Set CF_API_TOKEN}"
: "${TS_AUTHKEY:?Set TS_AUTHKEY}"

export CF_API_TOKEN
export TS_AUTHKEY

./caddy run --config ./Caddyfile
