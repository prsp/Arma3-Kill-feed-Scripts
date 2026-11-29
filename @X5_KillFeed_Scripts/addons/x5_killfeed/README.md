# X5 KillFeed Scripts — Addon Source

This folder contains the editable SQF and config sources for the X5 KillFeed addon.

## Files

- `config.cpp` — addon patch, version, and X5 KillFeed settings.
- `cfgfunctions.hpp` — X5 function namespace and addon-relative path.
- `functions/fn_serverInit.sqf` — server-side kill detection and classification.
- `functions/fn_killfeed.sqf` — client-side kill-feed UI.

## Build requirement

The packed PBO must use the addon prefix `x5_killfeed`, matching the path registered in `cfgfunctions.hpp`:

```cpp
file = "\\x5_killfeed\\functions";
```

## Configuration

All presentation and feature toggles are in `config.cpp` under:

```cpp
class CfgX5KillFeed
{
    ...
};
```

This keeps the UI tuning out of the SQF logic.

## v1.1 features

- Refined kill-feed typography and sizing.
- Separate killer/victim personal messages.
- Global feed stacking with configurable entry limit and duration.
- Configurable colors, sizes, positions, and display times.
- Weapon-name and weapon-picture fallback for vehicle kills.
- Vehicle-kill classification.
- Teamkill classification.
- Suicide classification.
- Best-effort headshot classification using recent damage-hit data.
- Personal messages identify the player by network ID instead of comparing player names.
- Optional toggles for global feed, personal messages, weapon icons, distance, headshots, teamkills, suicides, and vehicle kills.
