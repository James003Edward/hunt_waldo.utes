private ["_markerName", "_markerPos", "_triggerPos", "_triggerArea", "_dx", "_dy", "_angle", "_localX", "_localY", "_isInsideSeaTrigger"];

_markerName = "respawn_west_1";
_markerPos = getMarkerPos _markerName;

if ((_markerPos select 0) == 0 && (_markerPos select 1) == 0 && {markerType _markerName == ""}) exitWith {
	PAPABEAR = [playerSide, "HQ"];
	PAPABEAR SideChat format ["Marker %1 was not found.", _markerName];
	hintSilent parseText format ["<t size='1.1' color='#FF0000'>Marker %1 was not found.</t>", _markerName];
	uisleep 2;
	hintSilent "";
};

_triggerPos = getPos jsrs_sea_1;
_triggerArea = triggerArea jsrs_sea_1;
_dx = (_markerPos select 0) - (_triggerPos select 0);
_dy = (_markerPos select 1) - (_triggerPos select 1);
_angle = _triggerArea select 2;
_localX = _dx * cos _angle + _dy * sin _angle;
_localY = _dy * cos _angle - _dx * sin _angle;

if (_triggerArea select 3) then {
	_isInsideSeaTrigger = abs _localX <= (_triggerArea select 0) && abs _localY <= (_triggerArea select 1);
} else {
	_isInsideSeaTrigger = (_localX / (_triggerArea select 0)) ^ 2 + (_localY / (_triggerArea select 1)) ^ 2 <= 1;
};

if (_isInsideSeaTrigger) then {
	player setPosASL [_markerPos select 0, _markerPos select 1, 15.9];
} else {
	player setPos _markerPos;
};

PAPABEAR = [playerSide, "HQ"];
PAPABEAR SideChat format ["Teleport complete: %1.", _markerName];

hintSilent parseText format ["<t size='1.1' color='#00FFFF'>Teleported to %1</t>", _markerName];
uisleep 2;
hintSilent "";