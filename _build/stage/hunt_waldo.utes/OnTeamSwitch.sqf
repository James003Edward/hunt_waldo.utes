// OnTeamSwitch.sqf //genie check//
_from = _this select 0;
_to = _this select 1;

_from enableAI "TeamSwitch";

if !(_to hasWeapon "ItemRadio") then {
	_to addWeapon "ItemRadio";
};
if !(_to hasWeapon "ItemGPS") then {
	_to addWeapon "ItemGPS";
};

enableRadio true;

_to addAction ["<t color='#00FFFF'>Heal Self</t>","healSelf\healSelf.sqf",[],-99,false,false,"","((_target == _this) and (damage _target) > 0.1)"];

{[_x,20] execVM "scripts\regen_health.sqf";} forEach units _to;

{[_x] execVM "scripts\markerID.sqf";} forEach units _to;

_to setUnitRecoilCoefficient 0.50;

_to action ["WEAPONONBACK", player];

[true] execVM "briefing.sqf";

_to addRating (missionNamespace getVariable "RatingPlayer");

_to call playerEH;

PAPABEAR=[playerSide,"HQ"]; PAPABEAR SideChat format ["%1 switched to %2",name _from, name _to];

//hintSilent "TeamMember Switched!";
