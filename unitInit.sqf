///////////////  unitInit.sqf  //////////////////
_unit 	= _this select 0;
_unitPos	= getPos _unit;

if (isMultiplayer) then {
	
_unit addMPEventHandler ["MPKilled",{_this spawn fnc_spawnPos;}];

fnc_spawnPos = {
		private ["_unit"];
		_unit 	= _this select 0;
		//_killer 	= _this select 1;
		
		waitUntil {alive _unit};
		
		if !(isPlayer _unit) then {
		_unit disableAi "MOVE";
		_unit setPos _unitPos};
		
		if (isPlayer _unit) then {
		group _unit selectLeader _unit};
		_spwndlg = createDialog "Spawndialog";
	};
};

//if (CarrierRespawn=nil) then {

//_spwndlg = createDialog "Spawndialog";

//};

//publicVariable "CarrierRespawn";