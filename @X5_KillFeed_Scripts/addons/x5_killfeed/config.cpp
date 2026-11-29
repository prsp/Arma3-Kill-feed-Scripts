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
    feedDuration = 4;
    killerMessageDuration = 2.5;
    victimMessageDuration = 5;
    fadeInTime = 0.15;

    feedX = 0.43;
    feedY = 0.01;
    feedTextSize = 0.80;
    feedSubTextSize = 0.62;
    feedWeaponSize = 1.80;
    feedSpacing = 0.35;

    personalTextSize = 1.35;
    personalSubTextSize = 1.05;
    personalWeaponSize = 3.00;
    personalKillerY = 0.80;
    personalVictimY = 0.50;

    killerColor = "#7CFF7C";
    victimColor = "#FF7777";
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
