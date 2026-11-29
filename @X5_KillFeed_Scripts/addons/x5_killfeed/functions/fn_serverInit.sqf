/*
    X5 KillFeed Scripts
    Server Initialization

    Original system:
    superogira / catgg

    Converted and renamed:
    X5
*/

if (!isServer) exitWith {};

addMissionEventHandler ["EntityKilled",
{
    params ["_victim", "_killer"];

    private _killerName = "";
    private _victimName = "";

    if !(_victim isKindOf "AllVehicles") exitWith {};
    if (_killer isEqualTo _victim) exitWith {};

    if !(isPlayer _killer) then
    {
        _killerName =
            getText (
                configFile >>
                "CfgVehicles" >>
                typeOf _killer >>
                "displayName"
            );

        if (vehicle _killer != _killer) then
        {
            _killerName =
                getText (
                    configFile >>
                    "CfgVehicles" >>
                    format ["%1 crew", typeOf vehicle _killer] >>
                    "displayName"
                );
        };
    }
    else
    {
        _killerName = name _killer;
    };

    if !(isPlayer _victim) then
    {
        _victimName =
            getText (
                configFile >>
                "CfgVehicles" >>
                typeOf _victim >>
                "displayName"
            );

        if (vehicle _victim != _victim) then
        {
            _victimName =
                getText (
                    configFile >>
                    "CfgVehicles" >>
                    format ["%1 crew", typeOf vehicle _victim] >>
                    "displayName"
                );
        };
    }
    else
    {
        _victimName = name _victim;
    };

    private _weapon = currentWeapon _killer;

    private _weaponName =
        getText (
            configFile >>
            "CfgWeapons" >>
            _weapon >>
            "displayName"
        );

    private _weaponPicture =
        getText (
            configFile >>
            "CfgWeapons" >>
            _weapon >>
            "picture"
        );

    if (_weaponPicture isEqualTo "") then
    {
        private _killerVehicle = typeOf vehicle _killer;

        _weaponPicture =
            getText (
                configFile >>
                "CfgVehicles" >>
                _killerVehicle >>
                "picture"
            );
    };

    private _distance = round (_victim distance _killer);

    private _killFeed =
    [
        _killerName,
        _victimName,
        _weaponName,
        _distance,
        _weaponPicture
    ];

    [_killFeed] remoteExec
    [
        "X5_fnc_killfeed",
        0,
        false
    ];
}];
