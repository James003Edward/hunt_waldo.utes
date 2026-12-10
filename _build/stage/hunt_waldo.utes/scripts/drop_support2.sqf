//////////// drop_support2.sqf /////////////
private ["_caller", "_actionId", "_dropPos", "_existingBoxes", "_box"];

_caller = _this select 1;
_actionId = _this select 2;

_dropPos = (vehicle _caller) modelToWorld [0, 20, 0];
_existingBoxes = nearestObjects [getPos (vehicle _caller), "Misc_palletsfoiled", 200];

hintSilent parseText "<t size='1' font='Zeppelin33' color='#FFFF00'>Supply box deploying...</t>";

{deleteVehicle _x} foreach _existingBoxes;

sleep 5;

_box = createVehicle ["Misc_palletsfoiled", _dropPos, [], 0, "CAN_COLLIDE"];

_box setPos [(getPos _box) select 0, (getPos _box) select 1, 0];

_box setVectorUp [0,0,1];

hintSilent parseText "<t size='1' font='Zeppelin33' color='#FFFF00'>Supply box deployed!</t>";

_caller removeAction _actionId;

_box addAction ["BUILD MASH", "scripts\buildrespawn.sqf", [], 5, false, true, "", ""];