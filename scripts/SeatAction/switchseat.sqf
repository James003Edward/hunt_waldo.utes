//////////////////////////////////////////////////////////////////
// uh1y seating position
//////////////////////////////////////////////////////////////////
private ["_unit", "_veh","_pilot","_gunner","_observer","_role","_isInCargo","_cargoUnits","_cargoUnitsTrue","_cargoUnit","_hov","_actionArray","_action"];

_unit = player;
_veh = vehicle _unit;
_pilot = driver _veh;
_gunner = gunner _veh;
_observer = _veh turretUnit [2];
_role = assignedVehicleRole player;
_isInCargo = (vehicle player != player) && {count _role > 0} && {(_role select 0) == "Cargo"};
_cargoUnits = assignedCargo _veh;
_cargoUnitsTrue = (count _cargoUnits) > 0;
_cargoUnit = if (_cargoUnitsTrue) then {_cargoUnits select 0} else {objNull};
_hov = getPosATL _veh select 2;
_actionArray = _this select 3;
_action = _actionArray select 0;
hint format ["%1,%2,%3,%4,%5,%6,%7,%8,%9,%10",_unit,_veh,_pilot,_gunner,_observer,_role,_isInCargo,_hov,_actionArray,_action];
copyToClipboard format ["%1,%2,%3,%4,%5,%6,%7,%8,%9,%10",_unit,_veh,_pilot,_gunner,_observer,_role,_isInCargo,_hov,_actionArray,_action];
// Bravo1_1,UH1,Bravo1_2,Bravo1_4,Bravo1_1,["Turret",[2]],false,190.252,["pilot"],pilot
// Bravo1_1,UH1,Bravo1_1,Bravo1_4,Bravo1_2,["Driver"],false,114.962,["back"],back


if (_hov > 2000) then
{
	hint format ["Too high to perform that action!"];
};
	
if (_action == "pilot") then
{
	if ((!isNull _pilot) && (!isplayer _pilot) && _isInCargo) then
	{
		_pilot action ["eject", _veh];  
		_unit action ["eject", _veh];
		sleep .5; 
		_unit assignasdriver _veh;
		_unit moveindriver _veh;
		_pilot assignascargo _veh;
		_pilot moveincargo _veh;
		_unit action ["engineOn", _veh];
		hint format ["You are now pilot!"];
	};

	if ((!isNull _pilot) && (!isplayer _pilot) && (isplayer _observer)) then
	{
		_pilot action ["eject", _veh];  
		_observer action ["eject", _veh];
		sleep .5; 
		_observer assignasdriver _veh;
		_observer moveindriver _veh;
		_pilot moveInTurret [_veh, [2]];
		_observer action ["engineOn", _veh];
		hint format ["You are now pilot!"];
	};

	if ((!isNull _pilot) && (!isplayer _pilot) && (isplayer _gunner)) then
	{
		_pilot action ["eject", _veh];  
		_gunner action ["eject", _veh];
		sleep .5; 
		_gunner assignasdriver _veh;
		_gunner moveindriver _veh;
		_pilot assignasgunner _veh;
		_pilot moveingunner _veh;
		_gunner action ["engineOn", _veh];
		hint format ["You are now pilot!"];
	};
};

if (_action == "observer") then
{
	if ((isplayer _pilot) && (!isNull _pilot) && (!isNull _observer) && (!isplayer _observer)) then
	{
		_pilot action ["eject", _veh];  
		_observer action ["eject", _veh];
		sleep .5; 
		_pilot moveInTurret [_veh, [2]];
		_observer assignasdriver _veh;
		_observer moveindriver _veh;
		_observer action ["engineOn", _veh];
		hint format ["You are now observer!"];
	};

	if ((isplayer _gunner) && (!isNull _gunner) && (!isNull _observer) && (!isplayer _observer)) then
	{
		_gunner action ["eject", _veh];  
		_observer action ["eject", _veh];
		sleep .5; 
		_gunner moveInTurret [_veh, [2]];
		_observer assignasgunner _veh;
		_observer moveingunner _veh;
		_observer action ["engineOn", _veh];
		hint format ["You are now observer!"];
	};
};

if (_action == "gunner") then
{
	if ((isplayer _pilot) && (!isNull _pilot) && (!isplayer _gunner) && (!isNull _gunner)) then
	{
		_pilot action ["eject", _veh]; 
		_gunner action ["eject", _veh];  
		sleep .5; 
		_gunner assignascargo _veh;
		_gunner moveincargo _veh;
		_pilot action ["eject", _veh];
		sleep .5;
		_pilot assignasgunner _veh;
		_pilot moveingunner _veh;
		_gunner action ["eject", _veh];  
		sleep .5; 
		_gunner assignasdriver _veh;
		_gunner moveindriver _veh;
		_gunner action ["engineOn", _veh];
		hint format ["You are now gunner!"];
	};

	if ((isplayer _pilot) && (!isNull _pilot) && (!isNull _gunner) && (count _cargoUnits != 0)) then
	{
		_gunner action ["eject", _veh];  
		sleep .5; 
		_gunner assignascargo _veh;
		_gunner moveincargo _veh;
		_pilot action ["eject", _veh];
		sleep .5;
		_pilot assignasgunner _veh;
		_pilot moveingunner _veh;
		_gunner action ["eject", _veh];  
		sleep .5; 
		_gunner assignasdriver _veh;
		_gunner moveindriver _veh;
		_gunner action ["engineOn", _veh];
		hint format ["You are now gunner!"];
	};
};

if (_action == "back") then
{
	if ((isplayer _pilot) && _cargoUnitsTrue) then
	{
		_pilot action ["eject", _veh];  
		_cargoUnit action ["eject", _veh];
		sleep .5; 
		_pilot assignascargo _veh;
		_pilot moveincargo _veh;
		_cargoUnit assignasdriver _veh;
		_cargoUnit moveindriver _veh;
		_cargoUnit action ["engineOn", _veh];
		hint format ["Ai pilot is now pilot!"];
	};

	if ((isplayer _gunner) && _cargoUnitsTrue) then
	{
		_gunner action ["eject", _veh];  
		_cargoUnit action ["eject", _veh];
		sleep .5; 
		_gunner assignascargo _veh;
		_gunner moveincargo _veh;
		_cargoUnit assignasgunner _veh;
		_cargoUnit moveingunner _veh;
		_cargoUnit action ["engineOn", _veh];
		hint format ["Ai gunner is now gunner!"];
	};

	if ((isplayer _observer) && _cargoUnitsTrue) then
	{
		_cargoUnit action ["eject", _veh];  
		_observer action ["eject", _veh];
		sleep .5; 
		_observer assignascargo _veh;
		_observer moveincargo _veh;
		_cargoUnit moveInTurret [_veh, [2]];
		_cargoUnit action ["engineOn", _veh];
		hint format ["Ai observer is now observer!"];
	};
};
/* 
KK_fnc_commonTurrets = {
    private ["_arr", "_trts"];
    _arr = [];
    _trts = configFile / "CfgVehicles" / typeOf _this / "Turrets";
    for "_i" from 0 to count _trts - 1 do {
        _arr set [count _arr, [_i]];
        for "_j" from 0 to count (_trts / configName (_trts select _i) / "Turrets") - 1 do {
            _arr set [count _arr, [_i, _j]];
        };
    };
    _arr;
};
hint str (vehicle player call KK_fnc_commonTurrets); // e.g., [[0],[0,0]]

 */