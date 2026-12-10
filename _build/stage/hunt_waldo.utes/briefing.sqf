// briefing.sqf //
private ["_forceRefresh"];
_forceRefresh = false;
if !(isNil "_this") then
{
	if ((count _this) > 0) then {_forceRefresh = _this select 0;};
};
[] execVM "Briefing_start.sqf";

[_forceRefresh] execVM "scripts\tasks_fix.sqf";
