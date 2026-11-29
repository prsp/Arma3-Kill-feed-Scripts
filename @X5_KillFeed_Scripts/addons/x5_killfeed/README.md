# X5 KillFeed Scripts — Addon Source

This folder contains the editable SQF and config sources for the tested `x5_killfeed.pbo`.

## Files

- `config.cpp` — addon patch and function registration entry point.
- `cfgfunctions.hpp` — X5 function namespace and addon-relative path.
- `functions/fn_serverInit.sqf` — server-side `EntityKilled` handler.
- `functions/fn_killfeed.sqf` — client-side kill-feed UI.

## Build requirement

The packed PBO must use the addon prefix `x5_killfeed`, matching the path registered in `cfgfunctions.hpp`:

```cpp
file = "\\x5_killfeed\\functions";
```
