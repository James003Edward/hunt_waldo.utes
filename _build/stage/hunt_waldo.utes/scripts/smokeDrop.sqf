private ["_vehicle", "_eh"];
_vehicle = _this select 0;

if ((_vehicle getVariable ["smokeDrop_eh", -1]) >= 0) exitWith {};
_vehicle setVariable ["smokeDrop_active", false];

_eh = _vehicle addEventHandler ["IncomingMissile", {
	private ["_vehicle", "_hasSmokeLauncher", "_hasSmokeLauncherVeh", "_hasSmokeLauncherTurret"];
	_vehicle = _this select 0;
	_hasSmokeLauncherVeh = ("SmokeLauncher" in weapons _vehicle);
	_hasSmokeLauncherTurret = ("SmokeLauncher" in (_vehicle weaponsTurret [-1]));
	_hasSmokeLauncher = _hasSmokeLauncherVeh || _hasSmokeLauncherTurret;

	if (!_hasSmokeLauncher) exitWith {};

	if (_vehicle getVariable ["smokeDrop_active", false]) exitWith {};
	_vehicle setVariable ["smokeDrop_active", true];

	[_vehicle] spawn
	{
		private ["_vehicle", "_driver", "_smokeMagTypes", "_beforeSmokeMags", "_afterSmokeMags", "_afterCrewSmokeMags", "_mags", "_turretMags", "_smokeUnit", "_gunner", "_commander", "_shellPos", "_shell"];
		_vehicle = _this select 0;
		_driver = driver _vehicle;
		if (isNull _driver) exitWith {
			_vehicle setVariable ["smokeDrop_active", false];
		};
		_smokeMagTypes = getArray (configFile >> "CfgWeapons" >> "SmokeLauncher" >> "magazines");
		for "_i" from 1 to 2 do
		{
			if (isNull _vehicle || !alive _vehicle) exitWith {};

			_beforeSmokeMags = 0;
			_mags = magazines _vehicle;
			_turretMags = _vehicle magazinesTurret [-1];
			{ if (_x in _smokeMagTypes) then { _beforeSmokeMags = _beforeSmokeMags + 1; }; } forEach _mags;
			{ if (_x in _smokeMagTypes) then { _beforeSmokeMags = _beforeSmokeMags + 1; }; } forEach _turretMags;

			_smokeUnit = objNull;
			_gunner = gunner _vehicle;
			_commander = commander _vehicle;
			if (!isNull _gunner && alive _gunner) then {
				_smokeUnit = _gunner;
			} else {
				if (!isNull _commander && alive _commander) then {
					_smokeUnit = _commander;
				} else {
					if (!isNull _driver && alive _driver) then {
						_smokeUnit = _driver;
					};
				};
			};

			if (!isNull _smokeUnit) then {
				_smokeUnit fire "SmokeLauncher";
				sleep 0.1;
			};

			_afterCrewSmokeMags = 0;
			_mags = magazines _vehicle;
			_turretMags = _vehicle magazinesTurret [-1];
			{ if (_x in _smokeMagTypes) then { _afterCrewSmokeMags = _afterCrewSmokeMags + 1; }; } forEach _mags;
			{ if (_x in _smokeMagTypes) then { _afterCrewSmokeMags = _afterCrewSmokeMags + 1; }; } forEach _turretMags;
			if (_afterCrewSmokeMags >= _beforeSmokeMags) then {
				_vehicle fire "SmokeLauncher";
			};
			sleep 0.6;

			_afterSmokeMags = 0;
			_mags = magazines _vehicle;
			_turretMags = _vehicle magazinesTurret [-1];
			{ if (_x in _smokeMagTypes) then { _afterSmokeMags = _afterSmokeMags + 1; }; } forEach _mags;
			{ if (_x in _smokeMagTypes) then { _afterSmokeMags = _afterSmokeMags + 1; }; } forEach _turretMags;

			if (_afterSmokeMags >= _beforeSmokeMags) then {
				_shellPos = getPosASL _vehicle;
				_shell = "SmokeShell" createVehicle _shellPos;
				_shell setPosASL _shellPos;
			};
			sleep 1.3;
		};
		_vehicle setVariable ["smokeDrop_active", false];
	};
}];

_vehicle setVariable ["smokeDrop_eh", _eh];