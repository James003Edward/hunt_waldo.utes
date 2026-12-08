// _null=[_group,_vehicle] execVM "lk\oth\eject.sqf"; //
private ["_group","_vehicle","_leader","_GrpPlayer"];

_group = _this select 0;
_vehicle = _this select 1;
_leader = leader _group;
_GrpPlayer = !isNull player && {_group == group player};

if (isServer) then {
	enableRadio false;
	enableSentences false;
	{_x disableConversation true} forEach units _group;

	sleep 2;

	{
		unassignvehicle _x;
		_x action ["EJECT", _vehicle];
		sleep 0.3;
	} foreach units _group;
};

[getPos _leader,20,_leader] execVM "allRoundDefense.sqf";

waitUntil {((getPosATL _leader) select 2) < 1 || !alive _leader};

enableRadio true;
enableSentences true;
{_x disableConversation false} forEach units _group
