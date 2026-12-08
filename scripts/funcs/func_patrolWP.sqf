private ["_formations","_modes","_grp","_chooseformation","_choosemode","_orientation","_radius","_wp"];

_grp = _this select 0;
_orientation = _this select 1;
_radius = _this select 2;

_wp = _grp addWayPoint [_orientation,0];
_wp setWayPointType "MOVE";

_wp = _grp addWayPoint [_orientation,200];
_wp = _grp addWayPoint [_orientation,200];
_wp = _grp addWayPoint [_orientation,200];
_wp = _grp addWayPoint [_orientation,200]; _wp setWayPointType "CYCLE";

//_modes = ["BLUE","GREEN","WHITE","YELLOW","RED"];
_modes = ["YELLOW","RED"];
_choosemode = floor random count _modes;
_grp setCombatMode (_modes select _choosemode);

_formations = ["COLUMN","STAG COLUMN","WEDGE","ECH LEFT","ECH RIGHT","VEE","LINE","FILE","DIAMOND"];
_chooseformation = floor random count _formations;
_grp setFormation (_formations select _chooseformation);

_grp setSpeedMode "NORMAL";
_grp setBehaviour "AWARE";