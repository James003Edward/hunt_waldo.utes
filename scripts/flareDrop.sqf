private ["_vehicle", "_eh"];
_vehicle = _this select 0;

if ((_vehicle getVariable ["flareDrop_eh", -1]) >= 0) exitWith {};
_vehicle setVariable ["flareDrop_active", false];

_eh = _vehicle addEventHandler ["IncomingMissile", {
	private ["_vehicle", "_hasFlareLauncher", "_hasFlareLauncherVeh", "_hasFlareLauncherTurret"];
	_vehicle = _this select 0;
	_hasFlareLauncherVeh = ("CMFlareLauncher" in weapons _vehicle);
	_hasFlareLauncherTurret = ("CMFlareLauncher" in (_vehicle weaponsTurret [-1]));
	_hasFlareLauncher = _hasFlareLauncherVeh || _hasFlareLauncherTurret;

	if (!_hasFlareLauncher) exitWith {};

	if (_vehicle getVariable ["flareDrop_active", false]) exitWith {};
	_vehicle setVariable ["flareDrop_active", true];

	[_vehicle] spawn
	{
		private ["_vehicle", "_pilot", "_usedPilotFire"];
		_vehicle = _this select 0;
		_pilot = driver _vehicle;
		if (isNull _pilot) exitWith {
			_vehicle setVariable ["flareDrop_active", false];
		};
		for "_i" from 1 to 6 do
		{
			if (isNull _vehicle || !alive _vehicle) exitWith {};

			_usedPilotFire = false;
			if (!isNull _pilot && alive _pilot) then {
				_pilot selectWeapon "CMFlareLauncher";
				if ((currentWeapon _pilot) == "CMFlareLauncher") then {
					_pilot fire "CMFlareLauncher";
					_usedPilotFire = true;
				};
			};

			if (!_usedPilotFire) then {
				_vehicle fire "CMFlareLauncher";
			};
			sleep 1;
		};
		if (!isNull _pilot) then {
			systemChat format ["%1 fired flares from %2",name _pilot,typeOf _vehicle];
		};
		_vehicle setVariable ["flareDrop_active", false];
	};
}];

_vehicle setVariable ["flareDrop_eh", _eh];
