//////////////////////////////////////////////////////////////////
private ["_addObject","_caller","_vehicles","_vehicle","_units","_u","_skipCommander","_turretSeats","_seatAssigned","_vehClass","_vehicleProfiles","_classList","_turretPath"];
_addObject = _this select 0;
_caller = _this select 1;

_vehicles = [];
_vehicles = nearestObjects [_addObject, ["RHIB","RHIB2Turret","Zodiac","PBX"], 200];

if ((count _vehicles) == 0) exitWith {
    hintSilent "No boat found within 200m.";
};

_vehicle = _vehicles select 0;
_vehClass = typeOf _vehicle;
_skipCommander = false;
_turretSeats = [[0],[1],[2],[3],[4],[5],[0,1],[0,2],[1,1],[1,2]];

_units = [];
{if ((_x distance _vehicle) < 100) then {_units = _units + [_x]}} forEach units _caller;

// [classnames, turret seat order, skipCommander]
_vehicleProfiles = [
    [["RHIB","RHIB2Turret","Zodiac","PBX"], [[0],[1],[2]], true]
];

{
    _classList = _x select 0;
    if (_vehClass in _classList) exitWith {
        _turretSeats = _x select 1;
        _skipCommander = _x select 2;
    };
} forEach _vehicleProfiles;

{
    _u = _x;
    if (alive _u && vehicle _u == _u) then {
        if ((_vehicle emptyPositions "Driver") > 0) then {
            _u moveInDriver _vehicle;
        } else {
            _seatAssigned = false;
            {
                _turretPath = _x;
                if (isNull (_vehicle turretUnit _turretPath) && !(_u in _vehicle)) then {
                    _u moveInTurret [_vehicle, _turretPath];
                    if (_u in _vehicle) then {
                        _seatAssigned = true;
                    };
                };
                if (_seatAssigned) exitWith {};
            } forEach _turretSeats;

            if (!_seatAssigned) then {
                if (!_skipCommander && (_vehicle emptyPositions "Commander") > 0) then {
                    _u moveInCommander _vehicle;
                } else {
                    if ((_vehicle emptyPositions "Cargo") > 0) then {
                        _u moveInCargo _vehicle;
                    };
                };
            };
        };
    };
} forEach _units;

hintSilent parseText format["<t size='1' font='Zeppelin33' color='#FFFF00'>Assigned Vehicle Role: %1</t>", assignedVehicleRole player];

