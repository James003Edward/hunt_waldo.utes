/*
    Vehicle Initialization
    Arma 2 Operation Arrowhead
    SP / MP
*/

private ["_vehicle", "_position", "_null"];

_vehicle = _this select 0;


/*
    Server-side vehicle initialization
*/

if (isServer) then {

    _position = getPosASL _vehicle;
    _position set [2, 15.9];

    _vehicle setPosASL _position;

    _null = [_vehicle, 20] execVM "scripts\vehicleArmor.sqf";

    _null = [_vehicle] execVM "scripts\vehicledrivercheck.sqf";

    _null = [_vehicle] execVM "scripts\vehicle_ammo_refill.sqf";

    _null = [_vehicle] execVM "scripts\loadoutAir.sqf";

    _null = [_vehicle, 500] execVM "scripts\GNT_Lookout.sqf";

    _vehicle setVehicleLock "unlocked";
};


/*
    Client-side actions
*/

if (!isDedicated) then {

    _vehicle addAction [
        "Get Equipment Preset",
        "bon_loadoutpresets\bon_loadout_presets.sqf",
        [],
        3,
        false,
        true,
        "",
        "_this in _target"
    ];

    _vehicle addAction [
        "Save Loadout",
        "bon_loadoutpresets\cly_saveloadout.sqf",
        [],
        5,
        false,
        true,
        "",
        ""
    ];

    _vehicle addAction [
        "Move In Units",
        "scripts\getin\groupGetIn3.sqf",
        [],
        5,
        false,
        true,
        "",
        ""
    ];
};


/*
    GetOut event handler
*/

_vehicle addEventHandler ["GetOut", {

    private [
        "_vehicle", "_unit", "_group", "_gunner"
    ];

    _vehicle = _this select 0;
    _unit = _this select 2;
    _group = group _unit;

    if (local _vehicle) then {
        _vehicle setDamage 0;
        _vehicle setVehicleAmmo 1;
        _vehicle setFuel 1;
    };

    {
        _gunner = _vehicle turretUnit _x;

        if (!isNull _gunner && local _gunner) then {
            _gunner commandTarget objNull;
            _gunner doTarget objNull;
            _gunner disableAI "AUTOTARGET";
            _gunner disableAI "TARGET";
        };

    } forEach [[0], [1]];


    if (isPlayer _unit &&
        (_this select 1) == "driver") then {

        {
            if ((_x distance _vehicle) < 10 &&
                local _x) then {

                _x enableAI "MOVE";
                _x setBehaviour "COMBAT";
            };

        } forEach units _group;
    };


    if (local _unit) then {

        _unit allowDamage false;

        [_vehicle, _unit] spawn {

            private ["_vehicle", "_unit"];

            _vehicle = _this select 0;
            _unit = _this select 1;

            waitUntil {
                sleep 1;

                isNull _unit ||
                (_unit distance _vehicle) > 40
            };

            if (!isNull _unit) then {
                _unit allowDamage true;
            };
        };
    };
}];


/*
    Hit event handler
*/

_vehicle addEventHandler ["Hit", {

    private ["_vehicle"];

    _vehicle = _this select 0;

    if (local _vehicle) then {
        _vehicle setDamage 0;
        _vehicle setVehicleAmmo 1;
        _vehicle setFuel 1;
    };
}];


/*
    GetIn event handler
*/

_vehicle addEventHandler ["GetIn", {

    private ["_vehicle", "_gunner"];

    _vehicle = _this select 0;

    if (local _vehicle) then {
        _vehicle setDamage 0;
        _vehicle setVehicleAmmo 1;
        _vehicle setFuel 1;
    };

    {
        _gunner = _vehicle turretUnit _x;

        if (!isNull _gunner && local _gunner) then {
            _gunner enableAI "AUTOTARGET";
            _gunner enableAI "TARGET";
        };

    } forEach [[0], [1]];
}];
