# X5 KillFeed Scripts

Standalone Arma 3 kill-feed addon, converted from the original mission-script implementation into a loadable mod.

## Installation

1. Copy `@X5_KillFeed_Scripts` into your Arma 3 directory.
2. Enable `@X5_KillFeed_Scripts` in the Arma 3 Launcher.
3. No mission-side `initServer.sqf` or `description.ext` function registration is required.

## Source structure

```text
@X5_KillFeed_Scripts/
├── README.txt
└── addons/
    └── x5_killfeed/
        ├── config.cpp
        ├── cfgfunctions.hpp
        └── functions/
            ├── fn_killfeed.sqf
            └── fn_serverInit.sqf
```

This repository intentionally stores the editable source, not the release PBO.

## Functions

- `X5_fnc_serverInit`
- `X5_fnc_killfeed`

## v1.1 features

- Refined kill-feed typography, spacing, and sizing.
- Personal killer/victim messages use network IDs rather than player-name matching.
- Stacked global kill feed with configurable entry count and duration.
- Centralized UI and feature configuration in `CfgX5KillFeed`.
- Weapon-name and weapon-picture fallback for vehicle kills.
- Vehicle-kill classification.
- Teamkill classification.
- Suicide classification.
- Best-effort headshot classification from recent damage-hit data.
- Optional toggles for global feed, personal messages, weapon icons, distance, headshots, teamkills, suicides, and vehicle kills.

## Credits

Based on the original Arma 3 Kill Feed Scripts by superogira / catgg. Original attribution is retained in the script source.

## Version

1.1.0 — development build. Test in-game before release.
