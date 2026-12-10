if (droplock) exitWith {};

private ["_unit", "_startPos", "_startTime", "_dropPos", "_box"];

_unit = _this select 0;
_startPos = getPos _unit;
_startTime = time;
/* 
if((not Cleared_Airfield) && ((getPos _unit) select 1) > ((getPos BuildBound1) select 1)) exitWith{hintSilent "Too far to deploy."};
if((not Cleared_Kameny) && ((getPos _unit ) select 1) > ((getPos BuildBound2) select 1)) exitWith{hintSilent "Too far to deploy."};
 */
if (Support_Loaded == 0) exitWith {hint "Nothing to deploy."};
if ((_startPos select 2) > 5) exitWith {hint "Too High to deploy."};

droplock = true;
hintSilent "5 seconds. Keep it easy dude.";
waitUntil {time > _startTime + 5 || ((getPos _unit) distance _startPos) > 5 || ((getPos _unit) select 2) > 5};
if (((getPos _unit) distance _startPos) > 5) exitWith {hintSilent "Too fast. Try again."; droplock = false};
if (((getPos _unit) select 2) > 5) exitWith {hintSilent "Too High to deploy."; droplock = false};

_dropPos = (vehicle _unit) modelToWorld [0, 10, 0];

_box = createVehicle [SupportBoxType, _dropPos, [], 0, "CAN_COLLIDE"];
_box setPos [(getPos _box) select 0, (getPos _box) select 1, 0];
_box setVectorUp [0,0,1];

Support_Loaded = Support_Loaded - 1;
publicVariable "Support_Loaded";
if (Support_Loaded == 0) then {
    PosCoin = getPos _box;
    publicVariable "PosCoin";
    CoinTrigger setPos PosCoin;
    COIN setPos PosCoin;
};
hint "DEPLOYED.";
droplock = false;
supportreload_lock = true;
publicVariable "supportreload_lock";
if (Support_Loaded < 1) then {_unit removeAction Drop};
_box addAction ["BUILD MASH", "scripts\buildrespawn.sqf", [], 5, false, true, "", ""];