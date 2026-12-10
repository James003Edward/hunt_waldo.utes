/*
	ACE / Operation Arrowhead map-click artillery support

	Install: this file is started from the radio menu.
	Use: scroll-wheel menu -> choose ammunition -> click a point on the map.

	Tuning is kept in the REN_arty* variables in this section.  The first
	ammunition class present in CfgAmmo is used, allowing ACE ammo configs to
	override or supplement the stock artillery ammunition without edits.
*/

/*
	ArmA 2 treats the addAction script argument as a filename, not as an SQF
	expression.  Action selections therefore re-enter this file with the usual
	[target, caller, actionId, arguments] array and are dispatched here.
*/
if (count _this > 0) exitWith {
	private ["_type"];
	_type = (_this select 3) select 0;
	[_type] spawn REN_fnc_artyRequest;
};

if (!isNil "REN_artyInstalled") exitWith {};
REN_artyInstalled = true;

REN_artyRounds = 6;
REN_artySpread = 50;
REN_artyInterval = 2;
REN_artyCooldown = 15;
REN_artySpawnHeight = 350;
REN_artyIllumHeight = 250;

REN_artyHEAmmo = ["ARTY_Sh_105_HE", "Sh_105_HE", "ARTY_Sh_122_HE"];
REN_artyWPAmmo = ["ARTY_Sh_105_WP", "Sh_105_WP", "ARTY_Sh_122_WP"];
// A directly spawned flare is reliable; spawned artillery illumination shells
// do not consistently deploy their flare payload outside the artillery module.
REN_artyIllumAmmo = ["F_40mm_White", "ARTY_Sh_105_ILLUM", "Sh_105_ILLUM", "ARTY_Sh_122_ILLUM"];
// Artillery smoke shells are inconsistent across ArmA 2 / ACE installations.
// These CfgAmmo classes reliably create persistent smoke when spawned at ground level.
REN_artySmokeAmmo = ["SmokeShell", "ARTY_Sh_105_SMOKE", "Sh_105_SMOKE", "ARTY_Sh_122_SMOKE"];

REN_fnc_artyAmmoClass = {
	private ["_candidates", "_ammo", "_result"];
	_candidates = _this select 0;
	_result = "";
	{
		_ammo = _x;
		if (isClass (configFile >> "CfgAmmo" >> _ammo)) exitWith {
			_result = _ammo;
		};
	} forEach _candidates;
	_result
};

REN_fnc_artyRequest = {
	private ["_type", "_candidates", "_ammo", "_target", "_round", "_angle", "_distance", "_impact", "_shell", "_dropPos", "_isSky"];
	_type = _this select 0;
	_dropPos = screenToWorld [0.5,0.5];
	// `screenToWorld` returns [0,0,0] when the centre of the view does not
	// intersect terrain or an object. This is the reliable sky/no-target case.
	_isSky = ((_dropPos select 0) == 0 && (_dropPos select 1) == 0 && (_dropPos select 2) == 0);

	if (!isNil "REN_artyBusy" && {REN_artyBusy}) exitWith {
		hint "Artillery is already firing.";
	};

	_candidates = [];
	switch (_type) do {
		case "HE": { _candidates = REN_artyHEAmmo; };
		case "WP": { _candidates = REN_artyWPAmmo; };
		case "ILLUM": { _candidates = REN_artyIllumAmmo; };
		case "SMOKE": { _candidates = REN_artySmokeAmmo; };
	};

	REN_artyBusy = true;
	REN_artyClickPos = nil;
	REN_artyAwaitingClick = false;

	if (_isSky) then {

		uisleep 0.25;
		location = false;
		openmap [true,false];
		_null=["<t color='#2cb88e' size='.8'>Map Location</t>",-1,1,4,1,0,789] spawn BIS_fnc_dynamicText;
		hintSilent parseText format ["<t size='1.25' color='#ff0000'>%1 fire mission: click a point on the map.\n%2 rounds, %3 m dispersion</t>", _type, REN_artyRounds, REN_artySpread];

		onMapSingleClick "onMapSingleClick ''; REN_artyClickPos = _pos; REN_artyAwaitingClick = true";

		waitUntil {uisleep 1; (!visiblemap OR REN_artyAwaitingClick)};

		if (!REN_artyAwaitingClick) exitWith {
		REN_artyClickPos = nil;
		hintSilent parseText format ["<t size='1.25' color='#ff0000'>Map location canceled</t>"];
		};
		_target = REN_artyClickPos;
		
	} else {

		_target = _dropPos;

	};

	_ammo = [_candidates] call REN_fnc_artyAmmoClass;

	if (_ammo == "") exitWith {
		REN_artyBusy = false;
		hint format ["No configured %1 artillery ammunition was found.", _type];
	};

	hint format ["%1 fire mission inbound.", _type];
	for "_round" from 1 to REN_artyRounds do {
		_angle = random 360;
		_distance = random REN_artySpread;
		_impact = [
			(_target select 0) + (sin _angle * _distance),
			(_target select 1) + (cos _angle * _distance),
			REN_artySpawnHeight
		];
		if (_type == "SMOKE") then {
			_impact set [2, 0.2];
			_shell = createVehicle [_ammo, _impact, [], 0, "CAN_COLLIDE"];
		} else {
			if (_type == "ILLUM") then {
				_impact set [2, REN_artyIllumHeight];
				_shell = createVehicle [_ammo, _impact, [], 0, "CAN_COLLIDE"];
				_shell setVelocity [0, 0, -4];
			} else {
				_shell = createVehicle [_ammo, _impact, [], 0, "CAN_COLLIDE"];
				_shell setVelocity [0, 0, -110];
			};
		};
		sleep REN_artyInterval;
	};

	sleep REN_artyCooldown;
	REN_artyBusy = false;
	hint "Artillery is ready.";
};

player addAction ["Artillery: HE", "scripts\artillery_battery.sqf", ["HE"], 1, false, true, "", "alive _target"];
player addAction ["Artillery: WP", "scripts\artillery_battery.sqf", ["WP"], 1, false, true, "", "alive _target"];
player addAction ["Artillery: Illumination", "scripts\artillery_battery.sqf", ["ILLUM"], 1, false, true, "", "alive _target"];
player addAction ["Artillery: Smoke", "scripts\artillery_battery.sqf", ["SMOKE"], 1, false, true, "", "alive _target"];

hint "Artillery support available. Use the action menu to select ammunition.";
