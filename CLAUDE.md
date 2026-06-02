# tor — Media Server Stack

Docker Compose stack: zurg + rclone (Real-Debrid mount) + Prowlarr + Radarr + Sonarr + qBittorrent + Jellyfin.

## Stack overview
- **zurg** `:9999` — Real-Debrid WebDAV bridge
- **rclone** — mounts zurg at `$MEDIA_DIR` (`/mnt/media` default) via FUSE
- **Prowlarr** `:9696` — indexer manager
- **Radarr** `:7878` — movie automation
- **Sonarr** `:8989` — TV automation
- **qBittorrent** `:8080` — torrent client
- **Jellyfin** `:8096` — media server

## Key files
- `docker-compose.yml` — service definitions
- `.env` — PUID, PGID, TZ, MEDIA_DIR, DOWNLOADS_DIR
- `zurg/config.yml` — zurg config (contains RD API key, do not log or print)
- `rclone/rclone.conf` — rclone remote config
- `setup.sh` — first-time setup script

## Rules
- Never print or log `.env`, `zurg/config.yml`, or `rclone/rclone.conf` contents — they contain API keys
- Always use `docker compose` (not `docker-compose`) for commands
- When changing `docker-compose.yml`, validate with `docker compose config` before applying
- After editing config files, remind the user to restart the affected service: `docker compose restart <service>`
- Prefer `docker compose logs -f <service>` for debugging over guessing
- `.env` variables use `${VAR:-default}` syntax in compose — respect the defaults
- FUSE mount requires `SYS_ADMIN` cap and `apparmor:unconfined` — do not remove these from rclone service
- rclone depends on zurg being healthy — do not remove the `depends_on` healthcheck dependency
