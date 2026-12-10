private ["_vehicle"];
_vehicle = _this select 0;

_vehicle addEventHandler ["Fired",
{
	_this spawn
	{
		private ["_vehicle", "_muzzle"];
		_vehicle = _this select 0;
		_muzzle = _this select 2;
		sleep 0.1;
		if ((_vehicle ammo _muzzle) == 0) then {_vehicle setVehicleAmmo 1;};
	};
}];
