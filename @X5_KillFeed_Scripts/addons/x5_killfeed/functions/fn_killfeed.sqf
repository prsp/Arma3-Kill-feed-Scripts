/*
    X5 KillFeed Scripts
    Client KillFeed Display

    Original system:
    superogira / catgg

    Converted and renamed:
    X5
*/

params
[
    "_killData"
];

private _killer     = _killData select 0;
private _victim     = _killData select 1;
private _killWeapon = _killData select 2;
private _distance   = _killData select 3;
private _pic        = _killData select 4;

private _weaponNameColor = "#FFCC00";
private _distanceColor   = "#FFCC00";
private _killerColor     = "#00FF00";
private _victimColor     = "#FF0000";

if ((name player) isEqualTo _killer) then
{
    private _popup = format
    [
        "
        <t size='1.5' shadow='1' color='%2' shadowColor='#000000'>You</t>
        <t size='1.2' shadow='1' color='#FFFFFF' shadowColor='#000000'>killed</t>
        <t size='1.5' shadow='1' color='%3' shadowColor='#000000'>%1</t><br/>

        <t size='1.2' shadow='1' color='#FFFFFF' shadowColor='#000000'>(</t>
        <t size='1.2' shadow='1' color='#FFCC00' shadowColor='#000000'>%4</t>
        <t size='1.2' shadow='1' color='#FFFFFF' shadowColor='#000000'>M)</t>
        ",
        _victim,
        _killerColor,
        _victimColor,
        _distance
    ];

    [
        _popup,
        0,
        0.8,
        2,
        0,
        0,
        7017
    ] spawn BIS_fnc_dynamicText;
};

if ((name player) isEqualTo _victim) then
{
    private _popup = format
    [
        "
        <t size='1.5' shadow='1' color='%2' shadowColor='#000000'>%1</t>
        <t size='1.2' shadow='1' color='#FFFFFF' shadowColor='#000000'>killed</t>
        <t size='1.5' shadow='1' color='%3' shadowColor='#000000'>You</t><br/>

        <t size='1.2' shadow='1' color='#FFFFFF' shadowColor='#000000'>(</t>
        <t size='1.2' shadow='1' color='#FFCC00' shadowColor='#000000'>%4</t>
        <t size='1.2' shadow='1' color='#FFFFFF' shadowColor='#000000'>M)</t><br/>

        <img size='5' shadow='1' image='%5'/>
        ",
        _killer,
        _killerColor,
        _victimColor,
        _distance,
        _pic
    ];

    [
        _popup,
        0,
        0.5,
        7,
        0,
        0,
        7017
    ] spawn BIS_fnc_dynamicText;
};

private _killFeedTopLeft = format
[
    "
    <t size='0.8' align='left' shadow='1' color='%6'>%1</t>
    <t size='0.6' align='left' shadow='1'>  Killed  </t>
    <t size='0.8' align='left' shadow='1' color='%7'>%2</t><br/>

    <t size='0.6' align='left' shadow='1'> With: </t>
    <t size='0.7' align='left' shadow='1' color='%8'>%3</t>

    <t size='0.6' align='left' shadow='1'> - Distance: </t>
    <t size='0.7' align='left' shadow='1' color='%9'>%4</t>

    <t size='0.6' align='left' shadow='1'> m</t><br/>

    <img size='2.5' align='left' shadow='1' image='%5'/>
    ",
    _killer,
    _victim,
    _killWeapon,
    _distance,
    _pic,
    _killerColor,
    _victimColor,
    _weaponNameColor,
    _distanceColor
];

[
    _killFeedTopLeft,
    [safeZoneX + 0.43 * safeZoneW, 3.0],
    [safeZoneY + 0.01 * safeZoneH, 0.5],
    3,
    0.2,
    0,
    7002
] spawn BIS_fnc_dynamicText;
