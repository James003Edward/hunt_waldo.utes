private ["_grp","_pos","_x","_y","_radius","_Inf1","_Inf2","_Inf3","_Inf4","_Inf5","_Inf6","_Inf7","_Inf8","_Inf9"];

_grp = _this select 0;
_pos = _this select 1;
_radius = _this select 2;
_x = _pos select 0;
_y = _pos select 1;


_Inf1 = "RU_Soldier_SL" createUnit [[_x + _radius - random (_radius*2), _y + _radius - random (_radius*2), 0], _grp, "", 1, "LIEUTENANT"];
_Inf2 = "RU_Soldier_MG" createUnit [[_x + _radius - random (_radius*2), _y + _radius - random (_radius*2), 0], _grp, "", 1, "SERGEANT"];
_Inf3 = "RU_Soldier_GL" createUnit [[_x + _radius - random (_radius*2), _y + _radius - random (_radius*2), 0], _grp, "", 1, "SERGEANT"];
_Inf4 = "RU_Soldier_Medic" createUnit [[_x + _radius - random (_radius*2), _y + _radius - random (_radius*2), 0], _grp, "", 1, "SERGEANT"];
_Inf5 = "RU_Soldier_Marksman" createUnit [[_x + _radius - random (_radius*2), _y + _radius - random (_radius*2), 0], _grp, "", 1, "SERGEANT"];
_Inf6 = "RU_Soldier_GL" createUnit [[_x + _radius - random (_radius*2), _y + _radius - random (_radius*2), 0], _grp, "", 1, "SERGEANT"];
_Inf7 = "RU_Soldier_AT" createUnit [[_x + _radius - random (_radius*2), _y + _radius - random (_radius*2), 0], _grp, "", 1, "SERGEANT"];
_Inf8 = "RU_Soldier_Medic" createUnit [[_x + _radius - random (_radius*2), _y + _radius - random (_radius*2), 0], _grp, "", 1, "SERGEANT"];
_Inf9 = "RU_Soldier_AR" createUnit [[_x + _radius - random (_radius*2), _y + _radius - random (_radius*2), 0], _grp, "", 1, "SERGEANT"];