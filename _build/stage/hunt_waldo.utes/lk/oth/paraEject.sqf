/*
    group_paradrop.sqf
    Drops an entire group from an aircraft at a given altitude.

    PARAMETERS:
    0: GROUP - group to paradrop
    1: OBJECT - aircraft performing the drop
    2: NUMBER - drop altitude (meters)

    EXAMPLE:
    [group1, plane1, 250] execVM "group_paradrop.sqf";
*/

private ["_grp","_plane","_alt","_units","_pos","_chute"];

_grp   = _this select 0;
_plane = _this select 1;
_alt   = _this select 2;

_units = units _grp;

// Ensure aircraft is high enough
_plane flyInHeight _alt;

// Small delay for safety
sleep 2;

// Loop through group members
{
    if (alive _x) then {

        // Get drop position under plane
        _pos = getPosASL _plane;
        _pos set [2, _alt];

        // Move unit out of aircraft
        moveOut _x;
		gameLogic action ["User", _x, 3];
        sleep 0.2;

        // Create parachute
        _chute = createVehicle ["ParachuteBigWest", _pos, [], 0, "FLY"];

        // Attach unit to parachute harness
        _x attachTo [_chute, [0,0,-1.6]];

        // Match chute direction
        _x setDir (getDir _plane);

        // Give chute downward velocity
        _chute setVelocity [0,0,-2];
    };
    sleep 0.3; // stagger drops slightly
} forEach _units;


/* 
private ["_group", "_plane", "_units", "_count", "_unit", "_pos", "_chute"];

_group = _this select 0;
_plane = _this select 1;
_units = units _group;
_count = (count _units) - 1;

while {_count > -1} do {
	_unit = _units select _count;

	if (alive _unit && vehicle _unit == _plane) then {
		_pos = getPos _plane;
		_pos = [_pos select 0, _pos select 1, (_pos select 2) - 8];
		_chute = createVehicle ["ParachuteBigWest", _pos, [], 0, "FLY"];
		 moveOut _unit;
		_unit assignAsDriver _chute;
		_unit moveInDriver _chute;
	};

	_count = _count - 1;
	sleep 0.1;
};
 */








