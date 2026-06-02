Restart one or more services in the stack safely.

Usage: /restart <service> (or "all" to restart everything)

Steps:
1. If service is "all", run: docker compose down && docker compose up -d
2. Otherwise run: docker compose restart $ARGUMENTS
3. Wait a moment, then run docker compose ps to confirm the service came back up healthy
4. If it didn't come up, run docker compose logs --tail=50 <service> and diagnose

Remind the user which ports the restarted service(s) are accessible on.
