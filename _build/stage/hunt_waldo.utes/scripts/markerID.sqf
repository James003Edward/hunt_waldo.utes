// markerID.sqf //
if (isDedicated) exitWith {};

private [
	"_unit",
	"_corpse",
	"_baseName",
	"_rank",
	"_deadCount",
	"_markerColor",
	"_liveMarker",
	"_unitPosATL",
	"_deadMarkerName",
	"_deadMarker"
];

_unit = objNull;
_corpse = objNull;

if ((typeName _this) == "ARRAY") then {
	if ((count _this) > 0) then {_unit = _this select 0;};
	if ((count _this) > 1) then {_corpse = _this select 1;};
} else {
	if ((typeName _this) == "OBJECT") then {
		_unit = _this;
	};
};

if (isNull _unit) exitWith {};

if (!(isNull _corpse) && {isNil {_unit getVariable "XFIRE_MarkerIDBase"}}) then {
	if !(isNil {_corpse getVariable "XFIRE_MarkerIDBase"}) then {
		_unit setVariable ["XFIRE_MarkerIDBase", _corpse getVariable "XFIRE_MarkerIDBase"];
	};
};

if (!(isNull _corpse) && {isNil {_unit getVariable "XFIRE_MarkerIDDeadCount"}}) then {
	if !(isNil {_corpse getVariable "XFIRE_MarkerIDDeadCount"}) then {
		_unit setVariable ["XFIRE_MarkerIDDeadCount", _corpse getVariable "XFIRE_MarkerIDDeadCount"];
	};
};

_baseName = "";
if !(isNil {_unit getVariable "XFIRE_MarkerIDBase"}) then {
	_baseName = _unit getVariable "XFIRE_MarkerIDBase";
};

if (_baseName == "") then {
	_baseName = vehicleVarName _unit;
};

if (_baseName == "") then {
	_baseName = format ["unit_%1_%2", typeOf _unit, floor random 100000];
};

_unit setVariable ["XFIRE_MarkerIDBase", _baseName];

_deadCount = 0;
if !(isNil {_unit getVariable "XFIRE_MarkerIDDeadCount"}) then {
	_deadCount = _unit getVariable "XFIRE_MarkerIDDeadCount";
};

if (local _unit) then {
	if (isNil {_unit getVariable "XFIRE_MarkerIDRespawnEH"}) then {
		_unit addEventHandler ["Respawn", {
			[_this select 0, _this select 1] execVM "scripts\markerID.sqf";
		}];
		_unit setVariable ["XFIRE_MarkerIDRespawnEH", true];
	};
};

_rank = rank _unit;
_markerColor = switch (_rank) do {
	case "COLONEL": {"ColorBlack"};
	case "MAJOR": {"ColorBrown"};
	case "CAPTAIN": {"ColorRed"};
	case "LIEUTENANT": {"ColorOrange"};
	case "SERGEANT": {"ColorYellow"};
	case "CORPORAL": {"ColorGreen"};
	case "PRIVATE": {"ColorBlue"};
	default {"ColorWhite"};
};

_liveMarker = createMarker [_baseName, getPos _unit];
_liveMarker setMarkerType "Start";
_liveMarker setMarkerShape "ICON";
_liveMarker setMarkerColor _markerColor;
_liveMarker setMarkerText "";
_liveMarker setMarkerSize [0.5, 0.5];

while {alive _unit} do {
	_liveMarker setMarkerPos (getPos _unit);
	_liveMarker setMarkerDir (getDir _unit);
	_unitPosATL = getPosATL _unit;
	if ((vehicle _unit != _unit) || {(_unitPosATL select 2) > 10}) then {
		_liveMarker setMarkerAlpha 0;
	} else {
		_liveMarker setMarkerAlpha 1;
	};
	sleep 0.5;
};

deleteMarker _liveMarker;

_deadCount = _deadCount + 1;
_unit setVariable ["XFIRE_MarkerIDDeadCount", _deadCount];

_deadMarkerName = format ["%1_dead_%2", _baseName, _deadCount];
_deadMarker = createMarker [_deadMarkerName, getPos _unit];
_deadMarker setMarkerType "End";
_deadMarker setMarkerShape "ICON";
_deadMarker setMarkerColor "ColorBlack";
_deadMarker setMarkerText "";
_deadMarker setMarkerSize [0.5, 0.5];
_deadMarker setMarkerAlpha 0.5;
