private ["_unit","_weapons","_magazines","_backpackType","_backpackMags","_backpackWeapons","_backpack","_i","_muzzles"];

_unit = _this select 0;
if (isNull _unit || !local _unit) exitWith {
	diag_log "CLY loadout: Cannot restore loadout for a null or non-local unit.";
	hint "Unable to restore loadout.";
	sleep 6;
	hintSilent "";
};
if (isNil "CLY_savedLoadout") exitWith {
	diag_log "CLY loadout: No saved loadout to restore.";
	hint "No saved loadout to restore.";
	sleep 6;
	hintSilent "";
};

_weapons = CLY_savedLoadout select 0;
_magazines = CLY_savedLoadout select 1;
_backpackType = CLY_savedLoadout select 2;
_backpackMags = CLY_savedLoadout select 3;
_backpackWeapons = CLY_savedLoadout select 4;
_backpack = objNull;

removeAllWeapons _unit;
removeAllItems _unit;
removeBackpack _unit;
{_unit addMagazine _x} forEach _magazines;
{_unit addWeapon _x} forEach _weapons;

if (_backpackType != "") then {
	_unit addBackpack _backpackType;
	_backpack = unitBackpack _unit;
	if (!isNull _backpack) then {
		clearMagazineCargoGlobal _backpack;
		clearWeaponCargoGlobal _backpack;
		for "_i" from 0 to (count (_backpackMags select 0) - 1) do {
			_backpack addMagazineCargoGlobal [(_backpackMags select 0) select _i,(_backpackMags select 1) select _i];
		};
		for "_i" from 0 to (count (_backpackWeapons select 0) - 1) do {
			_backpack addWeaponCargoGlobal [(_backpackWeapons select 0) select _i,(_backpackWeapons select 1) select _i];
		};
	} else {
		diag_log format ["CLY loadout: Failed to restore backpack %1.",_backpackType];
		hint format ["Unable to restore backpack %1.",_backpackType];
		sleep 6;
		hintSilent "";
	};
};

if (primaryWeapon _unit != "") then {
	_unit selectWeapon (primaryWeapon _unit);
	_muzzles = getArray (configFile >> "CfgWeapons" >> primaryWeapon _unit >> "muzzles");
	if (count _muzzles > 0 && {(_muzzles select 0) != "this"}) then {
		_unit selectWeapon (_muzzles select 0);
	};
};

if (isPlayer _unit) then {
	_unit action ["WEAPONONBACK",_unit];
	if ((daytime > 18.25 || daytime < 5.50) && "NVGoggles" in _weapons) then {
		_unit action ["nvGoggles",_unit];
	};
};

if (_backpackType == "" || !isNull _backpack) then {
	hint "Loadout restored!";
	sleep 6;
	hintSilent "";
};
