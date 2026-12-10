/*
*
* Vehicle Respawn Skript. In die InitZeile des Fahrzeugs kommt:
* resp = [this,30] execVM "scripts\vecrespawn.sqf"
* so dass das Fahrzeug nach Spawnzeit am Ausgangspunkt spawnt, ODER
* resp = [this,30,"Markername"] execVM "scripts\vecrespawn.sqf"
* so dass das Fahrzeug am Marker mit Namen "Markername" spawnt.
* Der Marker kann dann dynamisch versetzt werden.
* Das Skript läuft nur auf dem Server (isServer).
*
*/


if (!isServer) exitWith {};

private ["_marker","_markerName","_vehicle","_spawntime","_startpos","_pos","_dir","_typ","_CHECK_DAMAGE","_CHECK_MOVE","_CHECK_FUEL","_DESTRUCT"];

_marker = false;
_markerName = "";
_vehicle = vehicle (_this select 0);
_spawntime = 30;
if (count _this > 1) then {_spawntime = _this select 1;};
_startpos = getPos _vehicle; _marker = false;
_pos = _startpos;
if (count _this > 2) then {_marker = true; _markerName = _this select 2;};
_dir = getDir _vehicle;
_typ = typeOf _vehicle;


/******* Hier kann individuelle Spawnzeit gesetzt werden *****/
//_spawntime = 60;
//if(_typ isKindOf "Car") then{_spawntime=30};
//if(_typ isKindOf "Tank") then{_spawntime=60};
//if(_typ isKindOf "Air") then{_spawntime=10};


_CHECK_DAMAGE = 
{
	sleep 1;
	if(getDammage _vehicle > 0.9) then{[] call _DESTRUCT};
};

_CHECK_MOVE = 
{
	private ["_time"];
	_time = time;
	WaitUntil{(getDammage _vehicle) == 1 || canMove _vehicle || time>_time+1200};
	if((getDammage _vehicle) == 1 || not canMove _vehicle) then{[] call _DESTRUCT};
};

_CHECK_FUEL = 
{
	private ["_time"];
	_time = time;
	WaitUntil{(getDammage _vehicle) == 1 || (fuel _vehicle) > 0 || time>_time+1200};
	if((getDammage _vehicle) == 1 || (fuel _vehicle) == 0) then{[] call _DESTRUCT};
};


_DESTRUCT = 
{
	_vehicle setDamage 1;
	sleep _spawntime;
	deleteVehicle _vehicle;
	if (_marker) then {_pos = getMarkerPos _markerName};
	_vehicle = _typ createVehicle _pos;
	_vehicle setPosASL [_pos select 0, _pos select 1, 15.9];
	_vehicle setDir _dir;
	if(_typ=="MH60S") then
	{
		_vehicle setVehicleInit "MH60=this; lift = [this] execVM 'scripts_by_Xeno\x_helilift.sqf'; _null = [this] execVM 'scripts\vehicle_ammo_refill.sqf'";
		processInitCommands;
	};
	if(_typ=="UH1Y" || _typ=="F35B") then
	{
		_vehicle setVehicleInit "_null = [this] execVM 'scripts\vehicleInit.sqf'";
		processInitCommands;
	};
	if(_typ=="UH1Y") then
	{
		if(Support_Loaded>0) then{Support_Loaded=0; publicVariable "Support_Loaded"; supportreload_lock=false; publicVariable "supportreload_lock"};
	};
	[_vehicle] execVM "scripts\vehicledrivercheck.sqf";
};


While{true} do{
	WaitUntil{(getDammage _vehicle) > 0.9 || not(canMove _vehicle) || (fuel _vehicle) == 0};
	if(getDammage _vehicle > 0.9) then{[] call _CHECK_DAMAGE};
	if(not canMove _vehicle) then{[] call _CHECK_MOVE};
	if(fuel _vehicle == 0) then{[] call _CHECK_FUEL};
};