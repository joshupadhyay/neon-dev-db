# Rules for agents in this repo

This repo gives you two commands for the user's **dev** database. Use only these:

- `./reset-db.sh`: replaces the dev branch with a fresh copy of main. It asks for confirmation; ask the user before answering `y`.
- `./connect-db.sh`: opens `psql` on the dev branch. Pass a query with `-c '...'`.

**Never touch main.**

- Don't run `neonctl`, `neon`, or any Neon API call other than these scripts.
- Don't look up, print, or use any connection string except `DEV_DATABASE_URL` in `.env`.
- Don't change `.env`. If a value is missing or a script refuses, stop and tell the user.
- Never print or commit the contents of `.env`.
