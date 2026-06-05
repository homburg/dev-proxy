# Dev-Proxy

Caddy-based development proxy with Tailscale integration and Cloudflare DNS.

## Commands

```bash
./scripts/build-caddy.sh  # Build custom Caddy with tailscale + cloudflare plugins (requires xcaddy)
./scripts/run.sh          # Run the proxy (requires 1Password CLI for secrets)
./caddy run --config ./Caddyfile  # Run directly (needs CF_API_TOKEN and TS_AUTHKEY env vars)
```

## Architecture

- **Caddyfile**: Main configuration - defines reverse proxy rules for `*.dev.jfjf.dk`
- **caddy**: Custom-built Caddy binary with plugins
- **scripts/**: Build and run helpers

## Plugins

- [caddy-tailscale](https://github.com/tailscale/caddy-tailscale): Tailscale network binding
- [caddy-dns/cloudflare](https://github.com/caddy-dns/cloudflare): Cloudflare DNS challenge for TLS
