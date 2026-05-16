# Static file server for the published vehicle-tracker dashboard.
# Deployed to Railway by pushing to the connected GitHub repo.
FROM caddy:2-alpine

COPY Caddyfile /etc/caddy/Caddyfile
COPY index.html /srv/
COPY data.json /srv/

# snapshots/ may be empty on first publish — copy if present
COPY snapshots /srv/snapshots/

# Railway sets $PORT — Caddyfile honours it (defaults to 80 if unset locally)
