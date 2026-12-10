private ["_forceRefresh", "_taskOwner"];
_forceRefresh = false;
if !(isNil "_this") then
{
	if ((count _this) > 0) then {_forceRefresh = _this select 0;};
};
_taskOwner = missionNamespace getVariable "BriefingTaskOwner";
if (isNil "_taskOwner") then {_taskOwner = objNull;};

if((isNull _taskOwner) || (_taskOwner != player)) then
{
	_forceRefresh = true;
};

if(_forceRefresh) then
{
	private ["_briefingTasksVar"];
	_briefingTasksVar = player getVariable "BriefingTasks";
	if (isNil "_briefingTasksVar") then {_briefingTasksVar = [];};
	{
		player removeSimpleTask _x;
	} forEach _briefingTasksVar;
	player setVariable ["BriefingTasks", []];

	if !(isNil "obj1") then {player removeSimpleTask obj1; obj1 = nil;};
	if !(isNil "obj2") then {player removeSimpleTask obj2; obj2 = nil;};
	if !(isNil "obj3") then {player removeSimpleTask obj3; obj3 = nil;};
	if !(isNil "obj4") then {player removeSimpleTask obj4; obj4 = nil;};
	if !(isNil "obj5") then {player removeSimpleTask obj5; obj5 = nil;};
	if !(isNil "obj6") then {player removeSimpleTask obj6; obj6 = nil;};
};

missionNamespace setVariable ["BriefingTaskOwner", player];

["Start"] execVM "Briefing_live.sqf"; sleep 1;
if(Cleared_Strelka) then{["Strelka"] execVM "Briefing_live.sqf"}; sleep 1;
if(Cleared_Airfield) then{["Airfield"] execVM "Briefing_live.sqf"}; sleep 1;
if(Cleared_Kameny) then{["Kameny"] execVM "Briefing_live.sqf"};

private ["_briefingTasks"];
_briefingTasks = [];
if !(isNil "obj1") then {_briefingTasks set [count _briefingTasks, obj1];};
if !(isNil "obj2") then {_briefingTasks set [count _briefingTasks, obj2];};
if !(isNil "obj3") then {_briefingTasks set [count _briefingTasks, obj3];};
if !(isNil "obj4") then {_briefingTasks set [count _briefingTasks, obj4];};
if !(isNil "obj5") then {_briefingTasks set [count _briefingTasks, obj5];};
if !(isNil "obj6") then {_briefingTasks set [count _briefingTasks, obj6];};
player setVariable ["BriefingTasks", _briefingTasks];

if(true) exitWith{};