class CfgPatches
{
    class X5_KillFeed
    {
        name = "X5 KillFeed Scripts";
        author = "X5";
        version = "1.1.0";
        requiredVersion = 1.00;
        requiredAddons[] = {};
        units[] = {};
        weapons[] = {};
    };
};

class CfgX5KillFeed
{
    enabled = 1;

    showGlobalFeed = 1;
    showPersonalMessages = 1;
    showWeaponIcon = 1;
    showDistance = 1;

    showHeadshot = 1;
    showTeamkill = 1;
    showSuicide = 1;
    showVehicleKill = 1;

    maxFeedEntries = 5;
    feedDuration = 4.5;
    killerMessageDuration = 2.2;
    victimMessageDuration = 4.0;
    fadeInTime = 0.12;
    fadeOutTime = 0.35;

    feedX = 0.43;
    feedY = 0.01;
    feedTextSize = 0.65;
    feedSubTextSize = 0.52;
    feedWeaponSize = 1.15;
    feedSpacing = 0.18;

    personalTextSize = 1.15;
    personalSubTextSize = 0.88;
    personalWeaponSize = 2.20;
    personalKillerY = 0.55;
    personalVictimY = 0.55;

    // Legacy fallback colors
    killerColor = "#7CFF7C";
    victimColor = "#FF7777";

    // Faction colors
    westColor = "#4DA6FF";
    eastColor = "#FF4D4D";
    civilianColor = "#B86BFF";
    independentColor = "#66CC66";
    unknownSideColor = "#FFFFFF";

    weaponColor = "#FFCC66";
    distanceColor = "#FFCC66";
    teamkillColor = "#FF5555";
    headshotColor = "#FFFFFF";
    neutralColor = "#FFFFFF";
};

class CfgFunctions
{
    #include "cfgfunctions.hpp"
};
