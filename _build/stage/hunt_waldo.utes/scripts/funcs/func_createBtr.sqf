private ["_grp","_vec","_pos","_x","_y","_radius","_Com","_Driver","_Gunner"];

_grp = _this select 0;
_pos = _this select 1;
_radius = _this select 2;
_x = _pos select 0;
_y = _pos select 1;

_vec ="BTR90" createVehicle [_x + _radius - random (_radius*2), _y + _radius - random (_radius*2), 0];

_Com = "RU_Soldier_Crew" createUnit [_pos, _grp, "BTRCommander=this", 1, "LIEUTENANT"];
_Driver = "RU_Soldier_Crew" createUnit [_pos, _grp, "BTRDriver=this", 1, "SERGEANT"];
_Gunner = "RU_Soldier_Crew" createUnit [_pos, _grp, "BTRGunner=this", 1, "SERGEANT"];
BTRDriver moveInDriver _vec;
BTRGunner moveInGunner _vec;
BTRCommander moveInCommander _vec;
{_x setVehicleVarName "";} foreach units _grp;

_vec