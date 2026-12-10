//////////////////////////////////////////////////////////////////
// [_unit,_armorPercent] execVM "scripts\regen_health.sqf";
private ["_unit","_armor","_recovery","_newDamage","_armorPercent"];
_unit = _this select 0;
_armorPercent = _this select 1;
_armor = _armorPercent/100;

if (_unit == player) then {
	hintSilent parsetext format ["<t size='0.85' color='#00bbff' align='left'>Regen Script Started for: </t><t size='0.85' color='#00bbff' align='left'> %1</t>", name _unit];
};

_unit addEventHandler ["Respawn", {
	private ["_unit", "_corpse", "_armorPercent"];
	_unit = _this select 0;
	_corpse = _this select 1;
	[_unit,_armorPercent] execVM "scripts\regen_health.sqf";
}];

if (isMultiPlayer) then
{
	_unit addMPEventHandler ["MPHit", {
		private ["_unit", "_causedBy", "_damage", "_instigator", "_armor", "_newDamage"];
		_unit = _this select 0;
		_causedBy = _this select 1;
		_damage = _this select 2;
		_instigator = if ((count _this) > 3) then {_this select 3} else {objNull};
		if (!isNull _causedBy) then {
			_unit lookAt _causedBy;
		};
	    damage _unit;
	    scopeName "main";
	    while {((damage _unit) > 0.1)} do {
	        scopeName "loop1";
	        _newDamage = (damage _unit) - _armor;
	        _unit setdamage _newDamage;
	        hintSilent parsetext format ["<t size='0.85' align='left'>Unit Name: </t><t size='0.85' color='#00bbff' align='left'>%1</t><br/><t size='0.85' align='left'>Before Regen: </t><t size='0.85' color='#00bbff' align='left'> %2</t><br/><t size='0.85' align='left'>After Regen: $</t> <t size='0.85' color='#00bbff' align='left'> %3</t>", name _unit, damage _unit, round _newdamage];
	        if ((lifeState _unit == "incapacitated" or !alive _unit or (!(_unit call BIS_fnc_reviveEnabled) and damage _unit >=0.86))) then {breakTo "main"}; // Breaks all scopes and return to "main"
	        if ((damage _unit) < 0.1) then {breakOut  "loop1"}; // Breaks scope named "loop1"
	    };
	}];
};

if (!isMultiPlayer) then
{	
scopeName "main";
 	while {alive _unit} do {
      	scopeName "loop1";
      	damage _unit;
      	while {((damage _unit) > 0.1)} do {
         	scopeName "loop2";
			_newDamage = (damage _unit) - _armor;
			_unit setdamage _newDamage;
			hintSilent parsetext format ["<t size='0.85' align='left'>Unit Name: </t><t size='0.85' color='#00bbff' align='left'>%1</t><br/><t size='0.85' align='left'>Before Regen: </t><t size='0.85' color='#00bbff' align='left'> %2</t><br/><t size='0.85' align='left'>After Regen: $</t> <t size='0.85' color='#00bbff' align='left'> %3</t>", name _unit, damage _unit, round _newdamage];
          	if ((damage _unit) > 0.9) then {breakTo "main"}; // Breaks all scopes and return to "main"
          	if ((damage _unit) < 0.1) then {breakOut  "loop2"}; // Breaks scope named "loop2"
      	sleep  .01; };
  	sleep  1; }; 
};
//scopeName "main";
// while {true} do {
//      scopeName "loop1";
//      while {true} do {
//         scopeName "loop2";
//          if (condition1) then {breakTo "main"}; // Breaks all scopes and return to "main"
//          if (condition2) then {breakOut  "loop2"}; // Breaks scope named "loop2"
//      sleep  1; };
//  sleep  1; }; 
