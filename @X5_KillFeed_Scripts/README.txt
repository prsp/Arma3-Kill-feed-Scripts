X5 KillFeed Scripts
====================

Standalone Arma 3 kill-feed addon, converted from the original mission-script implementation into a loadable mod.

Installation:
1. Copy the @X5_KillFeed_Scripts folder into your Arma 3 directory.
2. Enable @X5_KillFeed_Scripts in the Arma 3 Launcher.
3. No mission initServer.sqf or description.ext CfgFunctions entry is required.

Addon layout:
@X5_KillFeed_Scripts\addons\x5_killfeed.pbo

Registered functions:
- X5_fnc_serverInit
- X5_fnc_killfeed

Tested functionality:
- EntityKilled event handling on the server.
- Kill feed with killer, victim, weapon name and distance.
- Personal kill confirmation for the killer and victim.
- Weapon/vehicle picture fallback.

Original project: https://github.com/prsp/Arma3-Kill-feed-Scripts
Original script author attribution is retained in the source files.

Version: 1.0.0
Status: In-game tested working build.
