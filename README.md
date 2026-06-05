- https://github.com/tailscale/caddy-tailscale
- https://github.com/caddy-dns/cloudflare

## Run locally with mise

Keep private 1Password references in ignored local mise config:

```toml
# mise.local.toml
[env]
CF_API_TOKEN_OP_REF = "op://.../api-token"
TS_AUTHKEY_OP_REF = "op://.../password"
```

Then run:

```bash
mise run proxy
```

The task reads the 1Password items at runtime, so 1Password can prompt/unlock when the proxy starts. The actual Caddy runner still expects `CF_API_TOKEN` and `TS_AUTHKEY` in the environment and can be run directly if you set them yourself:

```bash
CF_API_TOKEN=... TS_AUTHKEY=... ./scripts/run.sh
```

## Proxyman rewrite script

The `*.dev.jfjf.dk` host rewrite logic lives in `proxyman/dev-jfjf-rewrite.js`.

Install it into Proxyman as a symlink:

```bash
./scripts/install-proxyman-rule.sh
```

The installer replaces Proxyman's active script file with a symlink and backs up any existing file first. By default it targets the Setapp Proxyman script path used by the active rule:

```text
~/Library/Application Support/com.proxyman.NSProxy-setapp/scripts/39B443E7.js
```

Override the target if needed:

```bash
PROXYMAN_SCRIPT_PATH="/path/to/script.js" ./scripts/install-proxyman-rule.sh
```
