X5 KillFeed Scripts
====================

Standalone Arma 3 kill-feed addon, converted from the original mission-script implementation into a loadable mod.

Installation:
1. Copy the @X5_KillFeed_Scripts folder into your Arma 3 directory.
2. Enable @X5_KillFeed_Scripts in the Arma 3 Launcher.
3. No mission-side initServer.sqf or description.ext CfgFunctions entry is required.

Addon source layout:
@X5_KillFeed_Scripts\
├── mod.cpp
├── logo.paa
├── logoOver.paa
├── logo_small.paa
├── data\
│   └── overview.paa
└── addons\
    └── x5_killfeed\
        ├── config.cpp
        ├── cfgfunctions.hpp
        └── functions\
            ├── fn_killfeed.sqf
            └── fn_serverInit.sqf

The repository intentionally stores editable source and Mod Presentation assets, not a release PBO.

Registered functions:
- X5_fnc_serverInit
- X5_fnc_killfeed

v1.1 features:
- Standalone addon with no CBA dependency.
- Server-side kill detection with client-side kill-feed display.
- Global stacked kill feed.
- Personal killer/victim notifications.
- Faction-aware presentation for NATO, CSAT, Independent and Civilian forces.
- Configurable kill-feed colors.
- Weapon name and picture fallback for vehicle kills.
- Vehicle-kill classification.
- Teamkill classification.
- Suicide classification.
- Best-effort headshot classification.
- Network-ID based player matching.
- Optional toggles for global feed, personal messages, weapon icons, distance, headshots, teamkills, suicides and vehicle kills.
- Centralized CfgX5KillFeed configuration.
- Configurable UI position, sizing, spacing and fade timings.
- Mod Presentation assets: logo, logoOver, logoSmall and overview.

No CBA setup is required.

Credits:
Based on the original Arma 3 Kill Feed Scripts by superogira / catgg.
Original attribution is retained in the script source.

Version: 1.1.0 - development build.
Test in-game before release.
