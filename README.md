# X5 KillFeed Scripts

Standalone Arma 3 kill-feed addon, converted from the original mission-script implementation into a loadable mod.

## Installation

1. Copy `@X5_KillFeed_Scripts` into your Arma 3 directory.
2. Enable `@X5_KillFeed_Scripts` in the Arma 3 Launcher.
3. No mission-side `initServer.sqf` or `description.ext` function registration is required.

## Addon structure

```text
@X5_KillFeed_Scripts/
├── README.txt
└── addons/
    ├── x5_killfeed.pbo
    └── x5_killfeed/                 # editable source
        ├── config.cpp
        ├── cfgfunctions.hpp
        └── functions/
            ├── fn_killfeed.sqf
            └── fn_serverInit.sqf
```

## Functions

- `X5_fnc_serverInit`
- `X5_fnc_killfeed`

## Features

- Server-side `EntityKilled` event handling.
- Kill-feed notification with killer, victim, weapon name and distance.
- Personal kill confirmation for killer and victim.
- Weapon picture with vehicle-picture fallback.

## Credits

Based on the original Arma 3 Kill Feed Scripts by superogira / catgg. Original attribution is retained in the script source.

## Version

1.0.0 — in-game tested working build.
