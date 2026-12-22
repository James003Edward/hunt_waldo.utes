/*
	GNT Lookout
	by Gunter Severloh
	Arma 2 conversion

	Description:
	------------
	This script turns the crews of AI vehicles and static weapons into real lookouts.
	Everyone on board watches for enemies, and when they actually see someone they engage them.
	Made for vehicles whose crews normally have a hard time noticing infantry, like patrol
	trucks, technicals, boats, MG nests, static weapons and transport helicopters with
	door gunners. Works whether the vehicle moves with waypoints, or a patrol script like
	UPS, or doesn't move at all.

	Features:
	---------
	- Only the vehicles you name get the lookout behavior, everything else is left alone
	- The whole crew watches: driver, gunners, commander and passengers
	- Passengers with no weapons still spot and tell the rest of the crew
	- Spotting needs a clear line of sight: terrain, rocks, buildings and trees block it
	- Swimmers with their head underwater can't be seen
	- Spotting isn't instant: easier up close, harder far away, crouched, prone or at night
	- When one crew member spots someone, the whole vehicle knows and engages
	- No hunting: the crew is never told where anyone is, they have to see them
	- Crews are put on alert with weapons ready, and fire at will
	- In helicopters only the door gunners go into combat, the pilots keep flying
	- Range set per call, so a helicopter can watch farther than an MG nest
	- Players who are down (captive) are ignored
	- Runs on the server, works in single player, hosted and dedicated

    -------------
	How to setup: 
	-------------
	
	Variable name
	-------------
	Give each vehicle a variable name in the editor, then in init.sqf on server:
		if (isServer) then {
			[[truck1, boat1, mgnest1], 250] execVM "scripts\GNT_Lookout.sqf";
			[[heli1, heli2], 500] execVM "scripts\GNT_Lookout.sqf";
		};
		
	init field with custom range
	----------------------------
	In the init field of a single vehicle or static weapon:
		nul = [this, 250] execVM "scripts\GNT_Lookout.sqf";
		
	Default range
	-------------
	The range left out uses 250m:
		nul = [this] execVM "scripts\GNT_Lookout.sqf";

	Range Reference:
	----------------
	The ideal ranges in meters the crew can spot enemies from.
	   - 250m for trucks, MG nests and static weapons.
	   - 400m to 500m for boats with guns or soldiers with guns.
	   - 400m to 600m for helicopters with door gunners. 

*/

if (!isServer) exitWith {};

GNT_LO_interval = 2;

private ["_vehicles", "_range"];
_vehicles = [];
_range = 250;

if ((count _this) > 0) then {_vehicles = _this select 0;};
if ((count _this) > 1) then {_range = _this select 1;};

if (typeName _vehicles == "OBJECT") then {_vehicles = [_vehicles];};
if (typeName _vehicles != "ARRAY") then {_vehicles = [];};
if ((typeName _range != "SCALAR") || (_range <= 0)) then {_range = 250;};

sleep 5;	// let waypoints or a patrol script start on the vehicles first

{
	[_x, _range] spawn
	{
		private [
			"_veh", "_range", "_isAir", "_crewCount", "_crew", "_night", "_watcher", "_eye",
			"_mySide", "_targets", "_target", "_tEye", "_blocked", "_dist", "_chance",
			"_stance", "_friend", "_unitSide", "_fnc_gunners", "_fnc_shooters"
		];

		_veh = _this select 0;
		_range = _this select 1;
		if (isNull _veh) exitWith {};

		_crewCount = 0;
		{
			if (alive _x) then {_crewCount = _crewCount + 1;};
		} forEach (crew _veh);
		if (_crewCount < 1) exitWith {};

		_isAir = _veh isKindOf "Air";

		// Helicopters: only crew in turret seats, not pilots
		_fnc_gunners =
		{
			private ["_veh", "_out", "_roleInfo", "_roleName"];
			_veh = _this select 0;
			_out = [];

			{
				if ((alive _x) && (_x != driver _veh)) then
				{
					_roleInfo = assignedVehicleRole _x;
					if ((count _roleInfo) > 0) then
					{
						_roleName = _roleInfo select 0;
						if (_roleName == "Turret") then
						{
							_out set [count _out, _x];
						};
					};
				};
			} forEach (crew _veh);

			_out
		};

		// Who gets the order to open fire
		_fnc_shooters =
		{
			private ["_veh", "_out"];
			_veh = _this select 0;
			_out = [];

			{
				if ((alive _x) && (_x != driver _veh) && (_x != commander _veh) && ((primaryWeapon _x) != "")) then
				{
					_out set [count _out, _x];
				};
			} forEach (crew _veh);

			_out
		};

		// Alert, weapons up, fire at will
		if (_isAir) then
		{
			{
				_x setBehaviour "AWARE";
			} forEach ([_veh] call _fnc_gunners);
		}
		else
		{
			{
				(group _x) setBehaviour "AWARE";
				(group _x) setCombatMode "RED";
			} forEach (crew _veh);
		};

		while {alive _veh} do
		{
			_crew = [];
			_crewCount = 0;
			{
				if (alive _x) then
				{
					_crewCount = _crewCount + 1;
					if !(isPlayer _x) then
					{
						_crew set [count _crew, _x];
					};
				};
			} forEach (crew _veh);
			if (_crewCount < 1) exitWith {};

			_night = (daytime < 5.5) || (daytime > 19.5);

			{
				_watcher = _x;
				_eye = eyePos _watcher;
				_mySide = side (group _watcher);

				// enemies close enough, that this crew member doesn't already know well
				_targets = [];
				{
					if (alive _x) then
					{
						if ((_x distance _watcher) <= _range) then
						{
							_unitSide = side (group _x);
							_friend = _mySide getFriend _unitSide;
							if ((_friend < 0.6) && ((_watcher knowsAbout _x) < 1.5)) then
							{
								_targets set [count _targets, _x];
							};
						};
					};
				} forEach allUnits;

				{
					_target = _x;
					_tEye = eyePos _target;

					// head above water, and a clear line of sight
					if ((_tEye select 2) > -0.2) then
					{
						_blocked = lineIntersects [_eye, _tEye, _watcher, _target];
						if (!_blocked) then
						{
							_dist = _watcher distance _target;
							_chance = (1 - (_dist / _range)) * 0.7;
							if (_chance < 0.05) then {_chance = 0.05;};

							_stance = toUpper (unitPos _target);
							if (_stance == "DOWN") then {_chance = _chance * 0.4;};
							if (_stance == "MIDDLE") then {_chance = _chance * 0.7;};
							if (_night) then {_chance = _chance * 0.4;};

							if ((random 1) < _chance) then
							{
								// spotted: the whole vehicle knows where he is
								{
									_x reveal _target;
								} forEach _crew;

								if (_isAir) then
								{
									{_x setBehaviour "COMBAT"} forEach ([_veh] call _fnc_gunners);
								}
								else
								{
									{(group _x) setBehaviour "COMBAT"} forEach _crew;
								};

								// and everyone who can shoot opens fire on him
								{
									_x doTarget _target;
									_x doFire _target;
								} forEach ([_veh] call _fnc_shooters);
							};
						};
					};
				} forEach _targets;
			} forEach _crew;

			sleep GNT_LO_interval;
		};
	};
}
forEach _vehicles;
