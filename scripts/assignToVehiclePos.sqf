/*
assignToVehiclePos.sqf

Execute with  _null = [vehicle,group] execVM "scripts\assignToVehiclePos.sqf";
*/
private ["_vehicle","_group"];
_vehicle = _this select 0;
_group = _this select 1;

{_x enableAI "MOVE"} forEach units _group;

If (typeOf _vehicle in ["MH60S","UH60M_EP1"]) then
{
	(leader _group) action ["getInDriver", _vehicle];

	(leader _group) moveInDriver _vehicle;

	((units _group) select 2) action ["getInTurret",_vehicle, [0]];

	((units _group) select 3) action ["getInTurret",_vehicle, [1]];

	{_x setBehaviour "AWARE";} forEach units _group;

	{_x assignAsCargo _vehicle; _x moveInCargo _vehicle; _x setBehaviour "AWARE";} forEach units _group - [(leader _group), ((units _group) select 2), ((units _group) select 3)];
};

If (typeOf _vehicle in ["UH1H_TK_EP1","UH1H_TK_GUE_EP1","UH1Y"]) then
{
	(leader _group) action ["getInDriver", _vehicle];

	(leader _group) moveInDriver _vehicle;

	((units _group) select 2) action ["getInTurret",_vehicle, [0]];

	((units _group) select 3) action ["getInTurret",_vehicle, [1]];

	((units _group) select 1) action ["getInTurret", _vehicle, [2]];

	{_x setBehaviour "AWARE";} forEach units _group;

	{_x action ["getInCargo",_vehicle, _forEachIndex];_x setBehaviour "AWARE";} forEach units _group - [(leader _group), ((units _group) select 1), ((units _group) select 2), ((units _group) select 3)];
};

/*

this addEventHandler ["Fired", {
_unit = _this select 0;
_weapon = _this select 1;
_muzzle = _this select 2;
_mode = _this select 3; 
_ammo = _this select 4;
_magazine = _this select 5; 
_projectile = _this select 6;
}];
this addEventHandler ["Hit", {
private ["_unit","causedBy","_damage"];
_unit = _this select 0;
_causedBy = _this select 1;
_damage = _this select 2;
_unit setDamage 0;
_unit setVehicleAmmo 1;
_unit setFuel 1;
}];
this addEventHandler ["GetIn", {
private ["_vehicle","_position","_unit"];
_vehicle = _this select 0;
_position = _this select 1;
_unit = _this select 2;
_vehicle setDamage 0;
_vehicle setVehicleAmmo 1;
_vehicle setFuel 1;
}];
this addEventHandler ["GetOut", {
private ["_vehicle", "_position", "_unit"];
_vehicle = _this select 0;
_position = _this select 1;
_unit = _this select 2;
_vehicle setDamage 0;
_vehicle setVehicleAmmo 1;
_vehicle setFuel 1;
}];
this addEventHandler ["GetIn", {
private ["_vehicle","_position","_unit"];
_vehicle = _this select 0;
_position = _this select 1;
_unit = _this select 2;
_vehicle setDamage 0;
_vehicle removeMagazineTurret ["750Rnd_M197_AH1",[0]];
_vehicle addMagazineTurret ["750Rnd_M197_AH1",[0]];
_vehicle removeMagazineTurret ["8Rnd_Hellfire",[0]];
_vehicle addMagazineTurret ["8Rnd_Hellfire",[0]];
_vehicle removeMagazineTurret ["2Rnd_Sidewinder_AH1Z",[0]];
_vehicle addMagazineTurret ["2Rnd_Sidewinder_AH1Z",[0]];
_vehicle setVehicleAmmo 1;
_vehicle setFuel 1;
}];
this addEventHandler ["Fired",{[_this select 0,getNumber (configFile/"CfgAmmo"/(_this select 4)/"explosive")] spawn {if (_this select 1==1) then {sleep 0.75};_this select 0 setVehicleAmmo 1}}];

_count = getNumber(configFile >> "CfgMagazines" >> _magazine >> "count");

vehicle magazinesTurret turretPath [-1],[0],[1], etc

vehicle removeMagazineTurret [magazineName, turretPath]

vehicle addMagazineTurret [magazineName, turretPath]

_null=[this] spawn { funcGetTurretsWeapons = {
	private ["_result", "_getAnyMagazines", "_findRecurse", "_class"];
	_result = [];
	_getAnyMagazines = {
		private ["_weapon", "_mags"];
		_weapon = configFile >> "CfgWeapons" >> _this;
		_mags = [];
		{
			_mags = _mags + getArray (
				(if (_x == "this") then { _weapon } else { _weapon >> _x }) >> "magazines"
			)
		} forEach getArray (_weapon >> "muzzles");
		_mags
	};
	_findRecurse = {
		private ["_root", "_class", "_path", "_currentPath"];
		_root = (_this select 0);
		_path = +(_this select 1);
		for "_i" from 0 to count _root -1 do {
			_class = _root select _i;
			if (isClass _class) then {
				_currentPath = _path + [_i];
				{
					_result set [count _result, [_x, _x call _getAnyMagazines, _currentPath, str _class]];
				} forEach getArray (_class >> "weapons");
				_class = _class >> "turrets";
				if (isClass _class) then {
					[_class, _currentPath] call _findRecurse;
				};
			};
		};
	};
	_class = (
		configFile >> "CfgVehicles" >> (
			switch (typeName _this) do {
				case "STRING" : {_this};
				case "OBJECT" : {typeOf _this};
				default {nil}
			}
		) >> "turrets"
	);
	[_class, []] call _findRecurse;
	_result;
};
this addEventHandler ["GetIn","hintSilent format ['%1',(typeOf (_this select 0)) call funcGetTurretsWeapons];copyToClipboard format ['%1',(typeOf (_this select 0)) call funcGetTurretsWeapons];"];

[["M197",["750Rnd_M197_AH1"],[0],"bin\config.bin/CfgVehicles/AH1Z/Turrets/MainTurret"],["HellfireLauncher",["8Rnd_Hellfire"],[0],"bin\config.bin/CfgVehicles/AH1Z/Turrets/MainTurret"],["SidewinderLaucher_AH1Z",["2Rnd_Sidewinder_AH1Z"],[0],"bin\config.bin/CfgVehicles/AH1Z/Turrets/MainTurret"]]

"M197","750Rnd_M197_AH1",[0]
"HellfireLauncher","8Rnd_Hellfire",[0]
"SidewinderLaucher_AH1Z","2Rnd_Sidewinder_AH1Z",[0]

this addEventHandler ["GetIn", {
private ["_vehicle","_position","_unit"];
_vehicle = _this select 0;
_position = _this select 1;
_unit = _this select 2;
_vehicle setDamage 0;
_vehicle removeMagazineTurret ["750Rnd_M197_AH1",[0]];
_vehicle addMagazineTurret ["750Rnd_M197_AH1",[0]];
_vehicle removeMagazineTurret ["8Rnd_Hellfire",[0]];
_vehicle addMagazineTurret ["8Rnd_Hellfire",[0]];
_vehicle removeMagazineTurret ["2Rnd_Sidewinder_AH1Z",[0]];
_vehicle addMagazineTurret ["2Rnd_Sidewinder_AH1Z",[0]];
_vehicle setFuel 1;
}];
*/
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