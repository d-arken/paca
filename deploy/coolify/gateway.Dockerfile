# Gateway image for the Coolify deployment (docker-compose.coolify.yml).
# Bakes deploy/caddy/Caddyfile in, so the compose file needs no bind mount from the repository
# (Coolify only keeps repository files around when "Preserve repository during deployment" is on).
# Build context: deploy/
FROM caddy:2-alpine
COPY caddy/Caddyfile /etc/caddy/Caddyfile
