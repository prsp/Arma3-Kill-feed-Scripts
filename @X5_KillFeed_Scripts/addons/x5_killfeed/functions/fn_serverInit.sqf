/*
    X5 KillFeed Scripts v1.1.0
    Server Initialization

    Original system:
    superogira / catgg

    Converted and expanded:
    X5
*/

if (!isServer) exitWith {};

private _cfg = configFile >> "CfgX5KillFeed";

if (getNumber (_cfg >> "enabled") == 0) exitWith {};

/*
    Track recent head hits.
    This is intentionally a short-lived marker so a previous head hit
    cannot incorrectly turn a later body kill into a headshot.
*/
{
    if (_x isKindOf "Man") then
    {
        _x addEventHandler
        [
            "Dammaged",
            {
                params
                [
                    "_unit",
                    "_hitSelection",
                    "_damage",
                    "_hitPartIndex",
                    "_hitPoint",
                    "_shooter"
                ];

                if (toLower _hitSelection in ["head", "face", "neck"]) then
                {
                    _unit setVariable
                    [
                        "X5_lastHeadHit",
                        [diag_tickTime, _shooter],
                        false
                    ];
                };
            }
        ];
    };
} forEach allUnits;

addMissionEventHandler
[
    "EntityCreated",
    {
        params ["_entity"];

        if (_entity isKindOf "Man") then
        {
            _entity addEventHandler
            [
                "Dammaged",
                {
                    params
                    [
                        "_unit",
                        "_hitSelection",
                        "_damage",
                        "_hitPartIndex",
                        "_hitPoint",
                        "_shooter"
                    ];

                    if (toLower _hitSelection in ["head", "face", "neck"]) then
                    {
                        _unit setVariable
                        [
                            "X5_lastHeadHit",
                            [diag_tickTime, _shooter],
                            false
                        ];
                    };
                }
            ];
        };
    }
];

addMissionEventHandler
[
    "EntityKilled",
    {
        params
        [
            "_victim",
            "_killer",
            "_instigator"
        ];

        private _cfg = configFile >> "CfgX5KillFeed";

        if (getNumber (_cfg >> "enabled") == 0) exitWith {};
        if !(_victim isKindOf "AllVehicles") exitWith {};

        /*
            Resolve the real trigger-puller where possible.
            EntityKilled provides killer (vehicle/person) and instigator
            (person who pulled the trigger).
        */
        private _actor = _instigator;

        if (isNull _actor) then
        {
            if (_killer isKindOf "Man") then
            {
                _actor = _killer;
            }
            else
            {
                private _uavOperator = UAVControl _killer select 0;

                if (!isNull _uavOperator) then
                {
                    _actor = _uavOperator;
                }
                else
                {
                    _actor = _killer;
                };
            };
        };

        /*
            Suicide is now a valid feed event instead of being silently ignored.
        */
        private _isSuicide =
            (_killer isEqualTo _victim)
            ||
            (_actor isEqualTo _victim);

        private _killerName = "";
        private _victimName = "";

        if (_isSuicide) then
        {
            if (isPlayer _victim) then
            {
                _killerName = name _victim;
            }
            else
            {
                _killerName =
                    getText
                    (
                        configFile >>
                        "CfgVehicles" >>
                        typeOf _victim >>
                        "displayName"
                    );
            };
        }
        else
        {
            if (isPlayer _killer) then
            {
                _killerName = name _killer;
            }
            else
            {
                _killerName =
                    getText
                    (
                        configFile >>
                        "CfgVehicles" >>
                        typeOf _killer >>
                        "displayName"
                    );

                if (vehicle _killer != _killer) then
                {
                    _killerName =
                        getText
                        (
                            configFile >>
                            "CfgVehicles" >>
                            format ["%1 crew", typeOf vehicle _killer] >>
                            "displayName"
                        );
                };

                if (_killerName == "") then
                {
                    if (isPlayer _actor) then
                    {
                        _killerName = name _actor;
                    };
                };
            };
        };

        if (isPlayer _victim) then
        {
            _victimName = name _victim;
        }
        else
        {
            _victimName =
                getText
                (
                    configFile >>
                    "CfgVehicles" >>
                    typeOf _victim >>
                    "displayName"
                );

            if (vehicle _victim != _victim) then
            {
                _victimName =
                    getText
                    (
                        configFile >>
                        "CfgVehicles" >>
                        format ["%1 crew", typeOf vehicle _victim] >>
                        "displayName"
                    );
            };
        };

        /*
            Vehicle weapons are queried from the killer first because
            currentWeapon returns the selected weapon of a vehicle's
            primary turret. If unavailable, fall back to the instigator.
        */
        private _weapon = "";

        if (!_isSuicide) then
        {
            _weapon = currentWeapon _killer;

            if (_weapon == "" && {!isNull _actor}) then
            {
                _weapon = currentWeapon _actor;
            };
        };

        private _weaponName = "";

        if (_weapon != "") then
        {
            _weaponName =
                getText
                (
                    configFile >>
                    "CfgWeapons" >>
                    _weapon >>
                    "displayName"
                );
        };

        private _weaponPicture = "";

        if (_weapon != "") then
        {
            _weaponPicture =
                getText
                (
                    configFile >>
                    "CfgWeapons" >>
                    _weapon >>
                    "picture"
                );
        };

        /*
            Fallback for vehicle / turret kills where no weapon picture
            is available.
        */
        if (_weaponPicture == "") then
        {
            private _killerVehicle = typeOf vehicle _killer;

            if (_killerVehicle != "") then
            {
                _weaponPicture =
                    getText
                    (
                        configFile >>
                        "CfgVehicles" >>
                        _killerVehicle >>
                        "picture"
                    );
            };
        };

        if (_weaponName == "") then
        {
            private _killerVehicle = typeOf vehicle _killer;

            if (_killerVehicle != "") then
            {
                _weaponName =
                    getText
                    (
                        configFile >>
                        "CfgVehicles" >>
                        _killerVehicle >>
                        "displayName"
                    );
            };
        };

        if (_weaponName == "") then
        {
            _weaponName = "Unknown";
        };

        private _distance = round (_victim distance _killer);

        /*
            Teamkill is only classified when the actual trigger-puller
            is a player and both victim and actor are human units.
        */
        private _isTeamkill = false;

        if
        (
            !_isSuicide
            &&
            {isPlayer _actor}
            &&
            {_victim isKindOf "Man"}
            &&
            {_actor isKindOf "Man"}
        ) then
        {
            _isTeamkill =
                (side group _actor) isEqualTo (side group _victim);
        };

        /*
            Headshot detection is best-effort. It requires a recent
            Dammaged event on the head/face/neck and matching shooter.
        */
        private _isHeadshot = false;

        if
        (
            !_isSuicide
            &&
            {_victim isKindOf "Man"}
        ) then
        {
            private _lastHeadHit =
                _victim getVariable ["X5_lastHeadHit", []];

            if (count _lastHeadHit >= 2) then
            {
                private _headHitTime = _lastHeadHit select 0;
                private _headHitShooter = _lastHeadHit select 1;

                if
                (
                    (diag_tickTime - _headHitTime) <= 0.25
                    &&
                    (
                        _headHitShooter isEqualTo _actor
                        ||
                        _headHitShooter isEqualTo _killer
                    )
                ) then
                {
                    _isHeadshot = true;
                };
            };
        };

        private _isVehicleKill =
            !_isSuicide
            &&
            {!isNull _instigator}
            &&
            {_killer isKindOf "AllVehicles"}
            &&
            {_killer != _instigator};

        private _killType = "normal";

        if (_isSuicide) then
        {
            _killType = "suicide";
        }
        else
        {
            if (_isTeamkill) then
            {
                _killType = "teamkill";
            }
            else
            {
                if (_isHeadshot) then
                {
                    _killType = "headshot";
                }
                else
                {
                    if (_isVehicleKill) then
                    {
                        _killType = "vehicle";
                    };
                };
            };
        };

        private _killerSide = "UNKNOWN";
        private _victimSide = "UNKNOWN";

        if (!_isSuicide) then
        {
            if (!isNull _actor) then
            {
                _killerSide = toUpper (str (side group _actor));
            };

            if (!isNull _victim) then
            {
                _victimSide = toUpper (str (side group _victim));
            };
        }
        else
        {
            if (!isNull _victim) then
            {
                _victimSide = toUpper (str (side group _victim));
                _killerSide = _victimSide;
            };
        };

        private _killFeed =
        [
            _killerName,
            _victimName,
            _weaponName,
            _distance,
            _weaponPicture,
            if (isPlayer _actor) then {netId _actor} else {""},
            if (isPlayer _victim) then {netId _victim} else {""},
            _killType,
            _killerSide,
            _victimSide
        ];

        [_killFeed] remoteExec
        [
            "X5_fnc_killfeed",
            0,
            false
        ];
    }
];
