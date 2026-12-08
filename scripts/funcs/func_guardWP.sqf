private ["_wp","_formations","_grp","_chooseformation","_orientation","_radius"];

_grp = _this select 0;
_orientation = _this select 1;
_radius = _this select 2;

_wp = _grp addWayPoint [_orientation,_radius];
_wp setWayPointType "GUARD";

_formations = ["COLUMN","STAG COLUMN","WEDGE","ECH LEFT","ECH RIGHT","VEE","LINE","FILE","DIAMOND"];
_grp setCombatMode "YELLOW";
_chooseformation = floor random count _formations;
_grp setFormation (_formations select _chooseformation);
_grp setFormDir (floor random 360);
_grp setSpeedMode "NORMAL";
_grp setBehaviour "AWARE";