X5 KillFeed Scripts
====================

Addon structure:
@X5_KillFeed\addons\x5_killfeed.pbo

Functions:
- X5_fnc_serverInit
- X5_fnc_killfeed

The addon initializes the EntityKilled handler automatically.
No mission initServer.sqf or description.ext CfgFunctions entry is required.

This first port preserves the original kill-feed behavior while changing
the function namespace to X5.
