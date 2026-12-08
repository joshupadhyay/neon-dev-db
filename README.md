# Dev database scripts

Two commands for your own Neon dev branch:

- `./reset-db.sh` resets the branch to a fresh copy of main.
- `./connect-db.sh` opens `psql` on it.

## Setup

1. `cp .env.example .env` and fill in the values you were given. `.env` is git-ignored.
2. You need `curl`, `jq`, and `psql`.

`reset-db.sh` refuses to run on a protected or default branch, so it can't reset main. Agents: read `AGENTS.md`.
