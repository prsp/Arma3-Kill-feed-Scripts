/*
    X5 KillFeed Scripts v1.1.0
    Client KillFeed Display

    Original system:
    superogira / catgg

    Converted and expanded:
    X5
*/

params ["_killData"];

private _killer = _killData param [0, "Unknown"];
private _victim = _killData param [1, "Unknown"];
private _killWeapon = _killData param [2, "Unknown"];
private _distance = _killData param [3, 0];
private _pic = _killData param [4, ""];
private _killerNetId = _killData param [5, ""];
private _victimNetId = _killData param [6, ""];
private _killType = _killData param [7, "normal"];
private _killerSide = _killData param [8, "UNKNOWN"];
private _victimSide = _killData param [9, "UNKNOWN"];

private _cfg = configFile >> "CfgX5KillFeed";

if (getNumber (_cfg >> "enabled") == 0) exitWith {};

private _showGlobalFeed = getNumber (_cfg >> "showGlobalFeed") > 0;
private _showPersonal = getNumber (_cfg >> "showPersonalMessages") > 0;
private _showWeaponIcon = getNumber (_cfg >> "showWeaponIcon") > 0;
private _showDistance = getNumber (_cfg >> "showDistance") > 0;
private _showHeadshot = getNumber (_cfg >> "showHeadshot") > 0;
private _showTeamkill = getNumber (_cfg >> "showTeamkill") > 0;
private _showSuicide = getNumber (_cfg >> "showSuicide") > 0;
private _showVehicleKill = getNumber (_cfg >> "showVehicleKill") > 0;

private _maxEntries = getNumber (_cfg >> "maxFeedEntries");
private _feedDuration = getNumber (_cfg >> "feedDuration");
private _killerDuration = getNumber (_cfg >> "killerMessageDuration");
private _victimDuration = getNumber (_cfg >> "victimMessageDuration");
private _fadeIn = getNumber (_cfg >> "fadeInTime");
private _fadeOut = getNumber (_cfg >> "fadeOutTime");

private _feedX = getNumber (_cfg >> "feedX");
private _feedY = getNumber (_cfg >> "feedY");
private _feedTextSize = getNumber (_cfg >> "feedTextSize");
private _feedSubTextSize = getNumber (_cfg >> "feedSubTextSize");
private _feedWeaponSize = getNumber (_cfg >> "feedWeaponSize");
private _feedSpacing = getNumber (_cfg >> "feedSpacing");

private _personalTextSize = getNumber (_cfg >> "personalTextSize");
private _personalSubTextSize = getNumber (_cfg >> "personalSubTextSize");
private _personalWeaponSize = getNumber (_cfg >> "personalWeaponSize");
private _personalKillerY = getNumber (_cfg >> "personalKillerY");
private _personalVictimY = getNumber (_cfg >> "personalVictimY");

private _killerColor = getText (_cfg >> "killerColor");
private _victimColor = getText (_cfg >> "victimColor");
private _weaponColor = getText (_cfg >> "weaponColor");
private _distanceColor = getText (_cfg >> "distanceColor");
private _teamkillColor = getText (_cfg >> "teamkillColor");
private _headshotColor = getText (_cfg >> "headshotColor");
private _neutralColor = getText (_cfg >> "neutralColor");

private _getSideColor =
{
    params ["_side"];

    switch (toUpper _side) do
    {
        case "WEST":
        {
            getText (_cfg >> "westColor")
        };

        case "EAST":
        {
            getText (_cfg >> "eastColor")
        };

        case "CIV":
        {
            getText (_cfg >> "civilianColor")
        };

        case "GUER":
        {
            getText (_cfg >> "independentColor")
        };

        default
        {
            getText (_cfg >> "unknownSideColor")
        };
    };
};

private _killerSideColor = [_killerSide] call _getSideColor;
private _victimSideColor = [_victimSide] call _getSideColor;

private _isKiller =
    _killerNetId != ""
    &&
    {netId player isEqualTo _killerNetId};

private _isVictim =
    _victimNetId != ""
    &&
    {netId player isEqualTo _victimNetId};

/*
    Personal message.
*/
if (_showPersonal && {_isKiller || _isVictim}) then
{
    private _popup = "";

    if (_isKiller) then
    {
        switch (_killType) do
        {
            case "teamkill":
            {
                if (_showTeamkill) then
                {
                    _popup = format
                    [
                        "<t size='%2' shadow='1' color='%3' shadowColor='#000000'>TEAMKILL</t><br/>" +
                        "<t size='%4' shadow='1' color='%5' shadowColor='#000000'>%1</t><br/>" +
                        "<t size='%6' shadow='1' color='%7' shadowColor='#000000'>%8</t>",
                        _victim,
                        _personalTextSize,
                        _teamkillColor,
                        _personalSubTextSize,
                        _victimSideColor,
                        _personalSubTextSize,
                        _distanceColor,
                        if (_showDistance) then {format ["%1 m", _distance]} else {""}
                    ];
                };
            };

            case "suicide":
            {
                if (_showSuicide) then
                {
                    _popup = format
                    [
                        "<t size='%1' shadow='1' color='%2' shadowColor='#000000'>SUICIDE</t>",
                        _personalTextSize,
                        _teamkillColor
                    ];
                };
            };

            default
            {
                private _statusLine = "";

                if (_killType == "headshot" && _showHeadshot) then
                {
                    _statusLine =
                        format
                        [
                            "<t size='%1' shadow='1' color='%2' shadowColor='#000000'>HEADSHOT</t>",
                            _personalSubTextSize,
                            _headshotColor
                        ];
                };

                // Distance is intentionally omitted from the personal notification.
                // It is already shown in the global kill feed.

                _popup = format
                [
                    "<t size='%1' shadow='1' color='%2' shadowColor='#000000'>You killed </t>" +
                    "<t size='%1' shadow='1' color='%3' shadowColor='#000000'>%4</t>" +
                    "%5",
                    _personalTextSize,
                    _neutralColor,
                    _victimSideColor,
                    _victim,
                    if (_statusLine != "") then {format ["<br/>%1", _statusLine]} else {""}
                ];
            };
        };

        if (_popup != "") then
        {
            [
                _popup,
                -1,
                _personalKillerY,
                _killerDuration,
                _fadeIn,
                _fadeOut,
                7017
            ] spawn BIS_fnc_dynamicText;
        };
    };

    if (_isVictim && {!_isKiller}) then
    {
        switch (_killType) do
        {
            case "teamkill":
            {
                if (_showTeamkill) then
                {
                    _popup = format
                    [
                        "<t size='%1' shadow='1' color='%2' shadowColor='#000000'>TEAMKILLED</t><br/>" +
                        "<t size='%3' shadow='1' color='%4' shadowColor='#000000'>%5</t>",
                        _personalTextSize,
                        _teamkillColor,
                        _personalSubTextSize,
                        _killerSideColor,
                        _killer
                    ];
                };
            };

            case "suicide":
            {
                _popup = "";
            };

            default
            {
                _popup = format
                [
                    "<t size='%2' shadow='1' color='%3' shadowColor='#000000'>%1</t>" +
                    "<t size='%4' shadow='1' color='%5' shadowColor='#000000'> killed </t>" +
                    "<t size='%2' shadow='1' color='%6' shadowColor='#000000'>You</t>",
                    _killer,
                    _personalTextSize,
                    _killerSideColor,
                    _personalSubTextSize,
                    _neutralColor,
                    _victimSideColor
                ];

                if (_showWeaponIcon && {_pic != ""}) then
                {
                    _popup = _popup +
                    format
                    [
                        "<br/><img size='%1' shadow='1' image='%2'/>",
                        _personalWeaponSize,
                        _pic
                    ];
                };
            };
        };

        if (_popup != "") then
        {
            [
                _popup,
                -1,
                _personalVictimY,
                _victimDuration,
                _fadeIn,
                _fadeOut,
                7018
            ] spawn BIS_fnc_dynamicText;
        };
    };
};

/*
    Global feed.
*/
private _displayGlobal =
    _showGlobalFeed
    &&
    !(_killType == "headshot" && {!_showHeadshot})
    &&
    !(_killType == "teamkill" && {!_showTeamkill})
    &&
    !(_killType == "suicide" && {!_showSuicide})
    &&
    !(_killType == "vehicle" && {!_showVehicleKill});

if (_displayGlobal) then
{
    private _headline = "";
    private _subline = "";

    switch (_killType) do
    {
        case "teamkill":
        {
            _headline = format
            [
                "<t size='%1' align='left' shadow='1'>" +
                "<t align='left' color='%2'>%3</t>" +
                "<t align='left' color='%4'>  TEAMKILL  </t>" +
                "<t align='left' color='%5'>%6</t>" +
                "</t>",
                _feedTextSize,
                _killerSideColor,
                _killer,
                _teamkillColor,
                _victimSideColor,
                _victim
            ];

            _subline = "Friendly fire";
        };

        case "suicide":
        {
            _headline = format
            [
                "<t size='%1' align='left' shadow='1'>" +
                "<t align='left' color='%2'>%3</t>" +
                "<t align='left' color='%4'>  SUICIDE</t>" +
                "</t>",
                _feedTextSize,
                _killerSideColor,
                _killer,
                _teamkillColor
            ];

            _subline = "";
        };

        case "headshot":
        {
            _headline = format
            [
                "<t size='%1' align='left' shadow='1'>" +
                "<t align='left' color='%2'>%3</t>" +
                "<t align='left' color='%4'>  Killed  </t>" +
                "<t align='left' color='%5'>%6</t>" +
                "</t>",
                _feedTextSize,
                _killerSideColor,
                _killer,
                _neutralColor,
                _victimSideColor,
                _victim
            ];

            _subline = "HEADSHOT";
        };

        case "vehicle":
        {
            _headline = format
            [
                "<t size='%1' align='left' shadow='1'>" +
                "<t align='left' color='%2'>%3</t>" +
                "<t align='left' color='%4'>  Killed  </t>" +
                "<t align='left' color='%5'>%6</t>" +
                "</t>",
                _feedTextSize,
                _killerSideColor,
                _killer,
                _neutralColor,
                _victimSideColor,
                _victim
            ];

            _subline = "VEHICLE KILL";
        };

        default
        {
            _headline = format
            [
                "<t size='%1' align='left' shadow='1'>" +
                "<t color='%2'>%3</t>" +
                "<t color='%4'>  Killed  </t>" +
                "<t color='%5'>%6</t>" +
                "</t>",
                _feedTextSize,
                _killerSideColor,
                _killer,
                _neutralColor,
                _victimSideColor,
                _victim
            ];

            _subline = "";
        };
    };

    private _details = "";

    if (_subline != "") then
    {
        _details = format
        [
            "<t size='%1' align='left' shadow='1' color='%2'>%3</t>",
            _feedSubTextSize,
            if (_killType == "headshot") then {_headshotColor} else {_teamkillColor},
            _subline
        ];
    };

    if (_killType != "suicide") then
    {
        private _weaponLine = "";

        if (_killWeapon != "") then
        {
            _weaponLine =
                format
                [
                    "<t size='%1' align='left' shadow='1'>With: </t>" +
                    "<t size='%2' align='left' shadow='1' color='%3'>%4</t>",
                    _feedSubTextSize,
                    _feedSubTextSize + 0.05,
                    _weaponColor,
                    _killWeapon
                ];
        };

        private _distanceLine = "";

        if (_showDistance) then
        {
            _distanceLine =
                format
                [
                    "<t size='%1' align='left' shadow='1'>  -  Distance: </t>" +
                    "<t size='%2' align='left' shadow='1' color='%3'>%4 m</t>",
                    _feedSubTextSize,
                    _feedSubTextSize + 0.05,
                    _distanceColor,
                    _distance
                ];
        };

        _details = _details +
        format
        [
            "%1%2",
            if (_details != "") then {"<br/>"} else {""},
            _weaponLine + _distanceLine
        ];
    };

    if (_showWeaponIcon && {_pic != ""} && {_killType != "suicide"}) then
    {
        _details = _details +
        format
        [
            "<br/><img size='%1' align='left' shadow='1' image='%2'/>",
            _feedWeaponSize,
            _pic
        ];
    };

    private _entry = format
    [
        "%1<br/>%2",
        _headline,
        _details
    ];

    private _entries =
        uiNamespace getVariable ["X5_killFeedEntries", []];

    private _freshEntries = [];

    {
        if
        (
            (diag_tickTime - (_x select 1)) < _feedDuration
        ) then
        {
            _freshEntries pushBack _x;
        };
    } forEach _entries;

    _freshEntries pushBack [_entry, diag_tickTime];

    while {count _freshEntries > _maxEntries} do
    {
        _freshEntries deleteAt 0;
    };

    uiNamespace setVariable
    [
        "X5_killFeedEntries",
        _freshEntries
    ];

    private _stackText = "";

    {
        _stackText = _stackText + (_x select 0);

        if (_forEachIndex < (count _freshEntries - 1)) then
        {
            _stackText = _stackText +
                format
                [
                    "<br/><t size='%1' shadow='0'> </t>",
                    _feedSpacing
                ];
        };
    } forEach _freshEntries;

    [
        _stackText,
        [safeZoneX + _feedX * safeZoneW, 3.0],
        [safeZoneY + _feedY * safeZoneH, 0.5],
        _feedDuration,
        _fadeIn,
        0,
        7002
    ] spawn BIS_fnc_dynamicText;
};