# X5 KillFeed Scripts — Addon Source

This directory contains the editable source used to build `x5_killfeed.pbo`.

## Files

- `config.cpp` — addon patch and function registration entry point.
- `cfgfunctions.hpp` — X5 function namespace and addon-relative path.
- `functions/fn_serverInit.sqf` — server-side `EntityKilled` handler.
- `functions/fn_killfeed.sqf` — client-side kill-feed UI.

## Build notes

The packed PBO must use the addon prefix `x5_killfeed` so the function path resolves as `\\x5_killfeed\\functions`.
