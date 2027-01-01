# Working on the hub

- `hub.lua` is edited in place and pushed to `main`. There is no separate source: always start from the newest `origin/main` (`git fetch` first), never from an older copy.
- Before pushing: it has to compile, and the changelog entry at the top needs its own version number.
- After a version has proven itself, put its commit in `GOOD` in `load.lua` and in the list of older versions in `hub.lua`.
- No player names, emails or recordings in this repository.
