// by Bon_Inf*

if(not local player) exitWith{};
if((count (units group player) + count bon_recruit_queue) >= bon_max_units_allowed) exitWith {hint "You've reached the max. allowed group size."};


#include "dialog\definitions.sqf"
disableSerialization;


_update_queue = {
	_display = findDisplay BON_RECRUITING_DIALOG;
	_queuelist = _display displayCtrl BON_RECRUITING_QUEUE;
	_queuelist ctrlSetText format["Units queued: %1",count bon_recruit_queue];
};


_display = findDisplay BON_RECRUITING_DIALOG;
_listbox = _display displayCtrl BON_RECRUITING_UNITLIST;
_sel = lbCurSel _listbox; if(_sel < 0) exitWith{};

_unittype = bon_recruit_recruitableunits select _sel;
_typename = lbtext [BON_RECRUITING_UNITLIST,_sel];

_queuepos = 0;
_queuecount = count bon_recruit_queue;
if(_queuecount > 0) then {
	_queuepos = (bon_recruit_queue select (_queuecount - 1)) + 1;
	hint parseText format["<t size='1.0' font='Zeppelin33' color='#ef2525'>%1</t> added to queue.",_typename];
};
bon_recruit_queue = bon_recruit_queue + [_queuepos];

[] call _update_queue;


WaitUntil{_queuepos == bon_recruit_queue select 0};
sleep (1.5 * (_queuepos min 1));
hint parseText format["Processing your <t size='1.0' font='Zeppelin33' color='#ffd800'>%1</t>.",_typename];

sleep 8.5;




/********************* UNIT CREATION ********************/
_unit = group player createUnit [_unittype, [(getPos bon_recruit_barracks select 0) + 20 - random 40,(getPos bon_recruit_barracks select 1) + 20 - random 40,0], [], 0, "FORM"];

_aiFriendlyPreset = 2;
_aiDifficulty = 0.5;
_aiAccuracy = 0.3;
if !(isNil "GNT_aiFriendlyPreset") then {
	_aiFriendlyPreset = GNT_aiFriendlyPreset;
};

switch (_aiFriendlyPreset) do {
	case 0: {
		_aiDifficulty = 0.3;
		_aiAccuracy = 0.2;
	};
	case 1: {
		_aiDifficulty = 0.5;
		_aiAccuracy = 0.3;
	};
	case 2: {
		_aiDifficulty = 0.7;
		_aiAccuracy = 0.5;
	};
	case 3: {
		_aiDifficulty = 0.9;
		_aiAccuracy = 0.8;
	};
	default: {
		_aiDifficulty = 0.5;
		_aiAccuracy = 0.3;
	};
};

_unit setSkill _aiDifficulty;
_unit setSkill ["aimingAccuracy", _aiAccuracy];
_unit setVariable ["GNT_skillSet", true];

switch (typeOf _unit) do
{
		case "USMC_Soldier_Officer"		: {_unit setVehicleInit "this setRank 'COLONEL'; 	this setVehicleVarName 'Mercer'; 	this setIdentity 'Mercer'";		processInitCommands;};
       	case "USMC_Soldier_TL"			: {_unit setVehicleInit "this setRank 'MAJOR'; 		this setVehicleVarName 'Dalton'; 	this setIdentity 'Dalton'";	processInitCommands;};
     	case "USMC_Soldier_SL"			: {_unit setVehicleInit "this setRank 'CAPTAIN'; 		this setVehicleVarName 'Louis'; 	this setIdentity 'Louis'";	processInitCommands;};
       	case "USMC_SoldierS_Spotter"	: {_unit setVehicleInit "this setRank 'LIEUTENANT'; 	this setVehicleVarName 'Maclemar'; 	this setIdentity 'Maclemar'";		processInitCommands;};
       	case "USMC_SoldierS"			: {_unit setVehicleInit "this setRank 'LIEUTENANT'; 	this setVehicleVarName 'Smith'; 	this setIdentity 'Smith'";		processInitCommands;};
       	case "USMC_SoldierS_Sniper"		: {_unit setVehicleInit "this setRank 'LIEUTENANT'; 	this setVehicleVarName 'Harrington'; 	this setIdentity 'Harrington'";	processInitCommands;};
       	case "USMC_SoldierS_SniperH"	: {_unit setVehicleInit "this setRank 'LIEUTENANT'; 	this setVehicleVarName 'Sutherland'; 	this setIdentity 'Sutherland'";		processInitCommands;};
       	case "USMC_Soldier_Pilot"		: {_unit setVehicleInit "this setRank 'CORPORAL'; 	this setVehicleVarName 'Bennett'; 		this setIdentity 'Bennett'";		processInitCommands;};
       	case "USMC_Soldier_Medic"		: {_unit setVehicleInit "this setRank 'CORPORAL'; 	this setVehicleVarName 'Carter'; 	this setIdentity 'Carter'";		processInitCommands;};
       	case "USMC_Soldier_AR"			: {_unit setVehicleInit "this setRank 'CORPORAL'; 	this setVehicleVarName 'Mcknight'; 	this setIdentity 'Mcknight'";		processInitCommands;};
       	case "USMC_SoldierM_Marksman"	: {_unit setVehicleInit "this setRank 'CORPORAL'; 	this setVehicleVarName 'Campbell'; 	this setIdentity 'Campbell'";	processInitCommands;};
       	case "USMC_Soldier_MG"			: {_unit setVehicleInit "this setRank 'CORPORAL'; 	this setVehicleVarName 'Mitchell'; 	this setIdentity 'Mitchell'";		processInitCommands;};
       	case "USMC_Soldier_HAT"			: {_unit setVehicleInit "this setRank 'CORPORAL'; 	this setVehicleVarName 'Grady'; 	this setIdentity 'Grady'";	processInitCommands;};
       	case "USMC_Soldier_AT"			: {_unit setVehicleInit "this setRank 'CORPORAL'; 	this setVehicleVarName 'McKenna'; 	this setIdentity 'McKenna'";		processInitCommands;};
       	case "USMC_Soldier_LAT"			: {_unit setVehicleInit "this setRank 'CORPORAL'; 	this setVehicleVarName 'Archer'; 	this setIdentity 'Archer'";		processInitCommands;};
       	case "USMC_Soldier_AA"			: {_unit setVehicleInit "this setRank 'CORPORAL'; 	this setVehicleVarName 'Walker'; 	this setIdentity 'Walker'";		processInitCommands;};
       	case "USMC_Soldier_GL"			: {_unit setVehicleInit "this setRank 'CORPORAL'; 	this setVehicleVarName 'Mason'; 	this setIdentity 'Mason'";		processInitCommands;};
       	case "USMC_SoldierS_Engineer"	: {_unit setVehicleInit "this setRank 'CORPORAL'; 	this setVehicleVarName 'Hayes'; 	this setIdentity 'Hayes'";		processInitCommands;};
       	case "USMC_Soldier_Crew"		: {_unit setVehicleInit "this setRank 'CORPORAL'; 	this setVehicleVarName 'Callahan'; 	this setIdentity 'Callahan'";	processInitCommands;};
       	case "USMC_Soldier_Light"		: {_unit setVehicleInit "this setRank 'CORPORAL'; 	this setVehicleVarName 'Drake'; 	this setIdentity 'Drake'";		processInitCommands;};
       	case "USMC_Soldier"				: {_unit setVehicleInit "this setRank 'PRIVATE'; 	this setVehicleVarName 'Pierce'; 	this setIdentity 'Pierce'";	processInitCommands;};
       	case "USMC_Soldier2"			: {_unit setVehicleInit "this setRank 'PRIVATE'; 	this setVehicleVarName 'Graves'; 	this setIdentity 'Graves'";	processInitCommands;};
};

 addSwitchableUnit _unit;
[_unit] execVM (BON_RECRUIT_PATH+"init_newunit.sqf");
[_unit] execVM "cly_addweapon\cly_unitweapons.sqf";
[_unit] execVM "Cly_addweapon\cly_unlimited.sqf";
[_unit,20] execVM "scripts\regen_health.sqf";
[_unit] execVM "scripts\markerID.sqf";
/*******************************************************/



/********************* MOVE IN CARGO*********************/
_unit moveInCargo vehicle player;
/*******************************************************/



hint parseText format["Your <t size='1.0' font='Zeppelin33' color='#008aff'>%1</t> %2 has arrived.",_typename,name _unit];
bon_recruit_queue = bon_recruit_queue - [_queuepos];

[] call _update_queue;