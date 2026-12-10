if(not local Server) exitWith{};
/* 
_radio = _this select 0;

_radio setCaptive true;

[_radio] execVM "scripts_by_Xeno\c4only.sqf";


if(_radio==Radio1) then
{
	WaitUntil{getDammage _radio == 1};
	{[0.4, _x] call BIS_ACM_setIntensityFunc} foreach [ACM1,ACM2];
	Radio1Down=true; publicVariable "Radio1Down";	
};

if(_radio==Radio2) then
{
	WaitUntil{getDammage _radio == 1};
	Radio2Down=true; publicVariable "Radio2Down";
	{[0.2, _x] call BIS_ACM_setIntensityFunc} foreach [ACM1,ACM2];
	supportreload_lock=false;
	"DestroyRadar2" setMarkerColor "ColorGreenAlpha";
	obj4 setTaskState "SUCCEEDED";
	[objNull, ObjNull, obj4, "SUCCEEDED"] execVM "CA\Modules\MP\data\scriptCommands\taskHint.sqf";
};

if(not local Server) exitWith{};
 */
_radio = _this select 0;

_radio setCaptive true;

[_radio] execVM "scripts_by_Xeno\c4only.sqf";

if(!isNil "Radio1" && {_radio == Radio1}) then
{
    WaitUntil{getDammage _radio == 1};
    Radio1Down=true; publicVariable "Radio1Down";
};

if(!isNil "Radio2" && {_radio == Radio2}) then
{
    WaitUntil{getDammage _radio == 1};
    Radio2Down=true; publicVariable "Radio2Down";
    "DestroyRadar2" setMarkerColor "ColorGreenAlpha";
    obj4 setTaskState "SUCCEEDED";
    [objNull, ObjNull, obj4, "SUCCEEDED"] execVM "CA\Modules\MP\data\scriptCommands\taskHint.sqf";
};

if(true) exitWith{};

