Update all service images to their latest versions with zero downtime where possible.

Steps:
1. Run: docker compose pull
2. Run: docker compose up -d --remove-orphans
3. Run: docker compose ps to confirm everything is running
4. Run: docker image prune -f to clean up old images
5. Report which images were updated (compare digests if possible) and which services were restarted
