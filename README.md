# X5 KillFeed Scripts

Standalone Arma 3 kill-feed addon, converted from the original mission-script implementation into a loadable mod.

## Installation

1. Copy `@X5_KillFeed_Scripts` into your Arma 3 directory.
2. Enable `@X5_KillFeed_Scripts` in the Arma 3 Launcher.
3. No mission-side `initServer.sqf` or `description.ext` function registration is required.

## Repository layout

This repository stores the editable addon source and Mod Presentation assets. It intentionally does **not** store a release `.pbo`.

```text
@X5_KillFeed_Scripts/
├── mod.cpp
├── logo.paa
├── logoOver.paa
├── logo_small.paa
├── data/
│   └── overview.paa
└── addons/
    └── x5_killfeed/
        ├── config.cpp
        ├── cfgfunctions.hpp
        └── functions/
            ├── fn_killfeed.sqf
            └── fn_serverInit.sqf
```

## Functions

- `X5_fnc_serverInit`
- `X5_fnc_killfeed`

## v1.1 features

- Standalone addon with no CBA dependency.
- Server-side kill detection with client-side kill-feed display.
- Stacked global kill feed with configurable entry count and duration.
- Personal killer/victim notifications.
- Faction-aware kill-feed presentation for NATO, CSAT, Independent and Civilian forces.
- Configurable colors for killer, victim, weapon, distance, teamkill and headshot states.
- Weapon name and weapon-picture fallback for vehicle kills.
- Vehicle-kill classification.
- Teamkill classification.
- Suicide classification.
- Best-effort headshot classification from recent damage-hit data.
- Network-ID based player matching for personal notifications.
- Optional toggles for global feed, personal messages, weapon icons, distance, headshots, teamkills, suicides and vehicle kills.
- Centralized UI and feature configuration in `CfgX5KillFeed`.
- Configurable feed position, text sizes, spacing and notification fade timings.
- Arma 3 Mod Presentation assets: `logo`, `logoOver`, `logoSmall` and `overview`.

## Configuration

The addon exposes its main settings through `CfgX5KillFeed` in `config.cpp`.

Current configuration includes:

- Enable/disable the addon.
- Global feed and personal notification toggles.
- Weapon icons and distance display.
- Headshot, teamkill, suicide and vehicle-kill toggles.
- Maximum global feed entries and display durations.
- Feed position, text sizes, weapon icon size and spacing.
- Personal notification text sizes and vertical positions.
- Fade-in and fade-out timings.
- Kill-feed colors.

## Mission integration

No CBA setup is required.

The addon initializes itself through `CfgFunctions` and its server initialization function. Existing missions should not need to add the old mission-side `description.ext` or `initServer.sqf` registration used by the original script version.

## Credits

Based on the original Arma 3 Kill Feed Scripts by superogira / catgg. Original attribution is retained in the script source.

## Version

**1.1.0 — development build**

Test in-game before release. The repository is currently maintained as editable source; release PBO packaging is intentionally kept outside GitHub.
