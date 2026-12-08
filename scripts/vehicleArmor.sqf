private ["_unit","_armor","_recovery","_newDamage","_rhv"];
_unit = _this select 0;
_armor = _this select 1;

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

