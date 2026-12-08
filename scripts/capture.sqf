_unit = _this select 0;
_grp = group _unit;

//_unit allowFleeing 0;

[_unit] join player;
_unit setVehicleInit "this removeAction Cap;"; processInitCommands;

WaitUntil{not alive (leader _unit)};
_unit setVehicleInit "Cap = _unit addAction ['Capture','scripts\capture.sqf',[this],5,false]"; processInitCommands;


/*
WaitUntil{(_unit distance player)>75};

commandStop _unit;

sleep 5;

[_unit] join _grp;

_unit allowFleeing 1;

_unit setVehicleInit "Cap = _unit addAction ['Capture','scripts\capture.sqf',[this],5,false]"; processInitCommands;
*/

if(true) exitWith{};