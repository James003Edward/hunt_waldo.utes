// [laserTarget player,"M_Ch29_AT",200] execvm "scripts\launchmissile.sqf" //
_unit = _this select 0;  
_caller = _this select 1;  
_action = _this select 2; 
_laserTarget = objNull;
_primaryTarget = objNull;

_primaryTarget 		= (_this select 3) select 0; //target for the missile
_missileType 		= (_this select 3) select 1; //type of the missile
_missileSpeed 		= (_this select 3) select 2; //speed of the missile
_defaultTargetPos 	= (_this select 3) select 3; //default position where unguided missiles

_laserTarget = laserTarget _unit;
if (!isNull _laserTarget) then {_primaryTarget = _laserTarget;};

if (isNull _primarytarget) exitWith {
	hintSilent "No Target Found!";
	sleep 1;
	hintSilent "";
	};
	
_sourcePoint = _caller;
_randDir = getDir vehicle _sourcePoint - 180;
_randDir = _randDir + random(10);
_randDist = (random 100) + 500;
_missileStart =	[(getPos vehicle _sourcePoint select 0) + (_randDist * sin(_randDir)), (getPos vehicle _sourcePoint select 1) + (_randDist * cos(_randDir)), 500];

_perSecondChecks = 25; //direction checks per second
_getPrimaryTarget = {if (typeName _primaryTarget == typename {}) then {call _primaryTarget} else {_primaryTarget}}; //code can be used for laser dots
_target = call _getPrimaryTarget;

_missile = _missileType createVehicle _missileStart;
_missile setPos _missileStart;

//secondary target used for random trajectory when laser designator is turned off prematurily
if (!isNull _laserTarget) then {_defaultTargetPos = getPos _laserTarget;};
_secondaryTarget = "HeliHEmpty" createVehicle _defaultTargetPos;
_secondaryTarget setPos _defaultTargetPos;

_guidedRandomly = FALSE;

//procedure for guiding the missile
_homeMissile = {

//here we switch to secondary target at random position if the laser dot no longer exists
//if the designator is turned on again, the missile will return to it's original target (providing it hadn't flown too far)
private ["_velocityX", "_velocityY", "_velocityZ", "_target", "_travelTime", "_relDirHor", "_relDirVer"];
_target = _secondaryTarget;
_velocityX = (velocity _missile) select 0;
_velocityY = (velocity _missile) select 1;
_velocityZ = (velocity _missile) select 2;
if (!(_guidedRandomly) && _missile distance _target > _missileSpeed * 1.5) then {
_guidedRandomly = TRUE;
_target = _secondaryTarget;
_dispersion = (_missile distance _defaultTargetPos) / 20;
_dispersionMin = _dispersion / 10;
_target setPos [(_defaultTargetPos select 0) + _dispersionMin - (_dispersion / 2) + random _dispersion, (_defaultTargetPos select 1) + _dispersionMin - (_dispersion / 2) + random _dispersion, 0];
};
if (!(isNull (call _getPrimaryTarget))) then {_target = call _getPrimaryTarget; _defaultTargetPos = position _target; _guidedRandomly = FALSE};

//altering the direction, pitch and trajectory of the missile
if (_missile distance _target > (_missileSpeed / 20)) then {
_travelTime = (_target distance _missile) / _missileSpeed;

_relDirHor = [_missile, _target] call BIS_fnc_DirTo;
_missile setDir _relDirHor;

_relDirVer = asin ((((getPosASL _missile) select 2) - ((getPosASL _target) select 2)) / (_target distance _missile));
_relDirVer = (_relDirVer * -1);
[_missile, _relDirVer, 0] call BIS_fnc_setPitchBank;

_velocityX = (((getPosASL _target) select 0) - ((getPosASL _missile) select 0)) / _travelTime;
_velocityY = (((getPosASL _target) select 1) - ((getPosASL _missile) select 1)) / _travelTime;
_velocityZ = (((getPosASL _target) select 2) - ((getPosASL _missile) select 2)) / _travelTime;

//_defaultTargetPos = position _target;
};

[_velocityX, _velocityY, _velocityZ]
};

call _homeMissile;

//fuel burning should illuminate the landscape
_fireLight = "#lightpoint" createVehicle position _missile;
_fireLight setLightBrightness 0.5;
_fireLight setLightAmbient [1.0, 1.0, 1.0];
_fireLight setLightColor [1.0, 1.0, 1.0];
_fireLight lightAttachObject [_missile, [0, -0.5, 0]];

//missile flying
while {alive _missile} do {
_velocityForCheck = call _homeMissile;
if (
	(typeName _velocityForCheck == "ARRAY") &&
	{(count _velocityForCheck) == 3} &&
	{typeName (_velocityForCheck select 0) == "SCALAR"} &&
	{typeName (_velocityForCheck select 1) == "SCALAR"} &&
	{typeName (_velocityForCheck select 2) == "SCALAR"}
) then {
	_missile setVelocity _velocityForCheck;
};
sleep (1 / _perSecondChecks)
};

deleteVehicle _fireLight;
deleteVehicle _secondaryTarget;