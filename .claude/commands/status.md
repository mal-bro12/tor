Check the status of all services in the stack, show any that are unhealthy or stopped, and tail recent logs for anything that looks broken.

Run: docker compose ps
Then for any service not in "running"/"healthy" state, run: docker compose logs --tail=50 <service>

Summarize what's healthy, what's not, and suggest a fix if something is down.
