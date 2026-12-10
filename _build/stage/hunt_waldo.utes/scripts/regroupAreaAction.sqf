// regroupAreaAction.sqf //
private ["_args", "_radius"];
_args = if ((count _this) > 3) then {_this select 3} else {[50]};
_radius = if ((count _args) > 0) then {_args select 0} else {50};

[_radius] execVM "scripts\joinPlayerArea.sqf";
