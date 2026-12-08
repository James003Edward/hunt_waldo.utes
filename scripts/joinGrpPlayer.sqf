///////////////////////////////////////
// joinGroupPlayer.sqf
///////////////////////////////////////
private ["_target", "_caller", "_id"];
_target = _this select 0;
_caller = _this select 1;

if ((count _this) > 2) then {
	_id = _this select 2;
	_target removeAction _id;
};
	
if (_target iskindof "MAN") then {
		
	{	_x setCaptive false; 

		_x setDamage 0;
		
		_x enableAI "Anim";
		
		_x enableAI "MOVE";
		
		_x setUnitPos "AUTO";
		
		[_x] joinSilent (group _caller);
		
		[_x] execVM "scripts\markerID.sqf";
		 
}} forEach units (group _target);

uisleep 0.25;
player commandChat format["%1 joined forces with %2", vehiclevarname _target, vehiclevarname _caller];	 
