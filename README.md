## NoBotsPls × NGINX (Docker)

Reverse-proxy example that filters bot traffic with the NoBotsPls /probe API

What it is: A tiny, production-style example that runs NGINX in front of your app and calls NoBotsPls as an auth subrequest for sensitive paths (e.g. /signup, /checkout, /api/...).
Behavior: If the probe says block → return 403. If the probe fails (timeout / 5xx / rate-limit) → fail-open and forward traffic so your site stays up.

```
Client ──► NGINX (auth_request /_nobotspls_auth) ── HTTPS ──► NoBotsPls /probe
           │             └────── allow/deny decision ───────┘
           └────────────────────► your origin app (upstream)
```

https://nobotspls.com

### Whats inside
```
.
├── docker-compose.yml           # spins up reverse proxy + demo app
└── reverse-proxy/
    ├── Dockerfile               # nginx with CA certs for TLS to nobotspls.com
    └── nobotspls.conf           # nginx config (auth subrequest, TLS, fail-open)
```


### Quick start

1. (Optional) Set your API key. In docker-compose or export as env

```
export AFK_API_KEY="afk_xxx..."   # from NoBotsPls
```

2. Run

```
export AFK_API_KEY="afk_xxx..."   # from NoBotsPls

```

3. Hit a protected path

```
curl -i http://localhost:8081/signup/
# → 200 OK from the demo app (allow) or 403 (blocked)
```

4. Hit an unprotected path

```
curl -i http://localhost:8081/
# → always proxied to the demo app (no probe)
```
