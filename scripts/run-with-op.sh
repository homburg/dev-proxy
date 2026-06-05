#!/usr/bin/env bash

set -euo pipefail

: "${CF_API_TOKEN_OP_REF:?Set CF_API_TOKEN_OP_REF in mise.local.toml}"
: "${TS_AUTHKEY_OP_REF:?Set TS_AUTHKEY_OP_REF in mise.local.toml}"

export CF_API_TOKEN="${CF_API_TOKEN:-$(op read "$CF_API_TOKEN_OP_REF")}"
export TS_AUTHKEY="${TS_AUTHKEY:-$(op read "$TS_AUTHKEY_OP_REF")}"

./scripts/run.sh
