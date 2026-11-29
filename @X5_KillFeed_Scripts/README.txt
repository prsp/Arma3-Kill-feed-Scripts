X5 KillFeed Scripts
====================

Addon structure:
@X5_KillFeed_Scripts\addons\x5_killfeed.pbo

Functions:
- X5_fnc_serverInit
- X5_fnc_killfeed

The addon initializes the EntityKilled handler automatically.
No mission initServer.sqf or description.ext CfgFunctions entry is required.

This version fixes the CfgFunctions addon path and packages the PBO
with the x5_killfeed addon prefix.
