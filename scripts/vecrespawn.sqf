/*
    Vehicle Respawn
    Arma 2 Operation Arrowhead
    SP / MP

    Server-controlled respawn.

    Usage:
    [this,30] execVM "scripts\vecrespawn.sqf";

    Or:
    [this,30,"Markername"] execVM "scripts\vecrespawn.sqf";
*/

if (!isServer) exitWith {};

private [
    "_vehicle", "_spawntime", "_startpos",
    "_pos", "_dir", "_typ", "_marker",
    "_markerName", "_time", "_respawn"
];

_vehicle = vehicle (_this select 0);

_spawntime = 30;
if (count _this > 1) then {
    _spawntime = _this select 1;
};

_marker = false;
_markerName = "";

_startpos = getPos _vehicle;
_pos = _startpos;

if (count _this > 2) then {
    _marker = true;
    _markerName = _this select 2;
};

_dir = getDir _vehicle;
_typ = typeOf _vehicle;


/*
    Main respawn loop
*/

while {true} do {

    _respawn = false;

    waitUntil {
        sleep 1;

        (getDammage _vehicle > 0.9) ||
        (!canMove _vehicle) ||
        (fuel _vehicle == 0)
    };


    /*
        Damage check
    */

    if (getDammage _vehicle > 0.9) then {
        sleep 1;

        if (getDammage _vehicle > 0.9) then {
            _respawn = true;
        };
    };


    /*
        Movement check
        Preserve original 600-second timeout
    */

    if (!_respawn && !canMove _vehicle) then {

        _time = time;

        waitUntil {
            sleep 1;

            (getDammage _vehicle >= 1) ||
            (canMove _vehicle) ||
            (time > _time + 600)
        };

        if ((getDammage _vehicle >= 1) ||
            (!canMove _vehicle)) then {
            _respawn = true;
        };
    };


    /*
        Fuel check
        Preserve original 600-second timeout
    */

    if (!_respawn && fuel _vehicle == 0) then {

        _time = time;

        waitUntil {
            sleep 1;

            (getDammage _vehicle >= 1) ||
            (fuel _vehicle > 0) ||
            (time > _time + 600)
        };

        if ((getDammage _vehicle >= 1) ||
            (fuel _vehicle == 0)) then {
            _respawn = true;
        };
    };


    /*
        Respawn vehicle
    */

    if (_respawn) then {

        _vehicle setDamage 1;

        sleep _spawntime;

        deleteVehicle _vehicle;

        if (_marker) then {
            _pos = getMarkerPos _markerName;
        };

        _vehicle = _typ createVehicle _pos;

        _vehicle setPosASL [
            _pos select 0,
            _pos select 1,
            15.9
        ];

        _vehicle setDir _dir;


        /*
            Initialize replacement vehicle
            on server and clients.
        */

        _vehicle setVehicleInit "
            _null = [this] execVM 'scripts\vehicleInit.sqf';
        ";

        processInitCommands;


        /*
            Special MH60S initialization
        */

        if (_typ == "MH60S") then {

            _vehicle setVehicleInit "
                MH60 = this;
                lift = [this] execVM 'scripts_by_Xeno\x_helilift.sqf';
                _null = [this] execVM 'scripts\vehicle_ammo_refill.sqf';
            ";

            processInitCommands;
        };


        /*
            Support system reset
        */

        if ((_typ == "UH1Y") ||
            (_typ == "RHIB") ||
            (_typ == "RHIB2Turret")) then {

            if (Support_Loaded > 0) then {
                Support_Loaded = 0;
                publicVariable "Support_Loaded";
            };

            supportreload_lock = false;
            publicVariable "supportreload_lock";
        };
    };
};
