//////////////////////////////////////////////////////////////////////////////////////////////
// _null=[group name, vehicle name] execVM "lk\oth\ejectGroup.sqf"; 						//
// hint 'Close the map and don''t forget to open your chute!';                              //
//////////////////////////////////////////////////////////////////////////////////////////////
private ["_grp","_leader","_grpPlayer","_units","_unit","_i"];

if ((count _this) == 0) exitWith {};

_grp = _this select 0;
if ((typeName _grp) != "GROUP") exitWith {};

_leader = leader _grp;

_grpPlayer = (!isNull player) && {_grp == group player};
_units = units _grp;

enableRadio false;
enableSentences false;
{_x disableConversation true} forEach _units;

for "_i" from 0 to ((count _units) - 1) do {
	_unit = _units select _i;
	if (_unit == _leader) then {
		_unit setDir (getDir (vehicle _leader));
		[_unit,5000] call BIS_fnc_halo;
		_unit move getMarkerPos "LZ_Halo";
	};
};
if (_grpPlayer) then {
	vehicle player setDir (getDir (vehicle _leader));
};
for "_i" from 0 to ((count _units) - 1) do {
	_unit = _units select _i;
	if (_unit != _leader) then {
		_unit setPos [(getPos _leader select 0)-10*sin(random 359),(getPos _leader select 1)-10*cos(random 359)];
		_unit setDir direction _leader;
		[_unit,5000] call BIS_fnc_halo;
		_unit move getMarkerPos "LZ_Halo";
	};
};

[getPos _leader,20,_leader] execVM "allRoundDefense.sqf";

waitUntil {((getPos _leader) select 2) < 1600 || !alive _leader};

if (_grpPlayer) then {
	titleText ["Pull the ripcord before height 300 meters!", "PLAIN DOWN"];

[_leader] execVM "008\altimeter.sqf";
};

waitUntil {((getPos _leader) select 2) < 400 || !alive _leader};

{_x action ["OpenParachute", _x]} forEach _units;

waitUntil {((getPos _leader) select 2) < 1 || !alive _leader};

enableRadio true;
enableSentences true;
{_x disableConversation false} forEach _units;
