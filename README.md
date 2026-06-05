- https://github.com/tailscale/caddy-tailscale
- https://github.com/caddy-dns/cloudflare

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
