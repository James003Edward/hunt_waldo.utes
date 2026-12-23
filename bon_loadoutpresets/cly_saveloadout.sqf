private ["_unit","_backpack","_backpackType","_backpackMags","_backpackWeapons"];

if (count _this == 0) exitWith {
	diag_log "CLY loadout: No unit provided for saving.";
	hint "Unable to save loadout.";
	sleep 6;
	hintSilent "";
};

if (count _this > 1) then {
	_unit = _this select 1;
} else {
	_unit = _this select 0;
};

if (isNil "_unit" || {typeName _unit != "OBJECT"}) exitWith {
	diag_log "CLY loadout: Invalid unit provided for saving.";
	hint "Unable to save loadout.";
	sleep 6;
	hintSilent "";
};
if (isNull _unit || !local _unit) exitWith {
	diag_log "CLY loadout: Cannot save loadout for a null or non-local unit.";
	hint "Unable to save loadout.";
	sleep 6;
	hintSilent "";
};

_backpack = unitBackpack _unit;
_backpackType = "";
_backpackMags = [[],[]];
_backpackWeapons = [[],[]];
if (!isNull _backpack) then {
	_backpackType = typeOf _backpack;
	_backpackMags = getMagazineCargo _backpack;
	_backpackWeapons = getWeaponCargo _backpack;
};

CLY_savedLoadout = [weapons _unit,magazines _unit,_backpackType,_backpackMags,_backpackWeapons];

CLY_fnc_registerLoadoutRespawn = {
	private ["_unit","_handler"];
	_unit = _this select 0;
	if (isNil {_unit getVariable "CLY_loadoutRespawnEH"}) then {
		_handler = _unit addEventHandler ["Respawn", {
			private ["_new","_old","_handler"];
			_new = _this select 0;
			_old = _this select 1;
			_handler = _old getVariable "CLY_loadoutRespawnEH";
			if (!isNil "_handler") then {
				_new setVariable ["CLY_loadoutRespawnEH",_handler];
			};
			[_new] execVM "bon_loadoutpresets\cly_restoreloadout.sqf";
		}];
		_unit setVariable ["CLY_loadoutRespawnEH",_handler];
	};
};

[_unit] call CLY_fnc_registerLoadoutRespawn;
hint "Loadout saved!";
sleep 6;
hintSilent "";
