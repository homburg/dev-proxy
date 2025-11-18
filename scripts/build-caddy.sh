#!/usr/bin/env bash

set -eou pipefail

xcaddy build \
    --with github.com/tailscale/caddy-tailscale \
    --with github.com/caddy-dns/cloudflare
