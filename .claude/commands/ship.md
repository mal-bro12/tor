Validate docker-compose.yml, commit all staged changes, push to the current branch, and summarize what changed.

Steps:
1. Run: docker compose config to validate the compose file — stop and report errors if invalid
2. Run: git status to see what's changed
3. Run: git diff to review changes
4. Write a concise commit message describing what changed (do NOT include "claude" or model names)
5. Run: git add -A && git commit -m "<message>"
6. Run: git push -u origin HEAD
7. Confirm success and show the commit hash
