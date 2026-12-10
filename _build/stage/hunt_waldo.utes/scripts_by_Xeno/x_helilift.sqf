// by Xeno

private ["_vehicle","_menu_lift_shown","_nearest","_id","_pos","_npos"];

if ( not local player) exitWith {};
_vehicle = _this select 0;

Vehicle_Attached = false;
Vehicle_Released = false;
_menu_lift_shown = false;
vehicle_attached_list = [];
_nearest = objNull;
_id = -1;

sleep 10;

while{true} do{
WaitUntil{(alive _vehicle) && (alive player) && (driver _vehicle == player)};
while {(alive _vehicle) && (alive player) && (driver _vehicle == player)} do {
	if ((driver _vehicle) == player) then {
		_pos = getPos _vehicle;
		
		if (!Vehicle_Attached && (_pos select 2 > 2.5) && (_pos select 2 < 10)) then {
			_nearest = objNull;
			_nearest = nearestObject [_vehicle, "LandVehicle"];
			sleep 0.1;
			if (!(isNull _nearest) && (typeof _nearest in ["LAV25","HMMWV_M2","HMMWV_Armored","HMMWV_TOW"] || (side driver _nearest == WEST && typeOf _nearest in ["BMP3","GAZ_Vodnik","GAZ_Vodnik_HMG","UAZ_AGS30_RU"]))) then {
				_nearest_pos = getPos _nearest;
				_nx = _nearest_pos select 0;_ny = _nearest_pos select 1;_px = _pos select 0;_py = _pos select 1;
				if ((_px <= _nx + 3 && _px >= _nx - 3) && (_py <= _ny + 3 && _py >= _ny - 3)) then {
					if (!_menu_lift_shown) then {
						_id = _vehicle addAction ["Lift vehicle", "scripts_by_Xeno\x_heli_action.sqf"];
						_menu_lift_shown = true;
					};
				} else {
					_nearest = objNull;
					if (_menu_lift_shown) then {
						_vehicle removeAction _id;
						_menu_lift_shown = false;
					};
				};
			};
		} else {
			if (_menu_lift_shown) then {
				_vehicle removeAction _id;
				_menu_lift_shown = false;
			};
			
			sleep 0.1;
			
			if (isNull _nearest) then {
				Vehicle_Attached = false;
				Vehicle_Released = false;
			} else {
				if (Vehicle_Attached) then {
					_release_id = _vehicle addAction ["Release vehicle", "scripts_by_Xeno\x_heli_release.sqf"];
					(driver _vehicle) sideChat "Vehicle attached to chopper";
					vehicle_attached_list = vehicle_attached_list + [_nearest];
					
					while {!Vehicle_Released && alive _vehicle && alive _nearest && alive player && (driver _vehicle == player)} do {
						sleep 0.03;
						_posi = getPos _vehicle;
						_dir = direction _vehicle;
						_p_z = (_posi select 2) - 11;
						if (_p_z < 0) then {_p_z = 0;};
						_posn = [_posi select 0, _posi select 1, _p_z];
						_nearest setPos _posn;
						_nearest setVelocity (velocity _vehicle);
						_nearest setDir _dir;
					};
					
					_nearest engineOn false;
					
					Vehicle_Attached = false;
					Vehicle_Released = false;
					
					vehicle_attached_list = vehicle_attached_list - [_nearest];
					
					if (!alive _vehicle) then {
						_vehicle removeAction _release_id;
					} else {
						(driver _vehicle) sideChat "Vehicle released";
					};
					
					waitUntil {(getPos _nearest) select 2 < 10};
					
					_npos = getPos _nearest;
					_nearest setPos [_npos select 0, _npos select 1, 0];
					//_nearest setVelocity [0,0,0];
					
					sleep 1.012;
				};
			};
		};
	};
	sleep 0.51;
};

if (!(alive _vehicle) || !(alive player)) then {
	_vehicle removeAction vec_id;
};
};
if (true) exitWith {};