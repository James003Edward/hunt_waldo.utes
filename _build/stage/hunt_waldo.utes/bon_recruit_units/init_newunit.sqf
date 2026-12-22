_unit = _this select 0;

/*****************************************************************
	following section to run only on server.
	Note: duplicate respective code in the pve in the init.sqf
******************************************************************/
if(isServer) then{
	[_unit] execFSM (BON_RECRUIT_PATH+"unit_lifecycle.fsm");
} else {
	bon_recruit_newunit = _unit;
	publicVariable "bon_recruit_newunit";
};




/*****************************************************************
	Client Stuff
******************************************************************/

_unit addAction ["<t color='#949494'>Dismiss</t>",BON_RECRUIT_PATH+"dismiss.sqf",[],-10,false,true,""];

if (_unit hasWeapon "BINOCULAR" ) then  {_unit removeweapon "BINOCULAR"};

if (_unit hasWeapon "BINOCULAR_VECTOR" ) then  {_unit removeweapon "BINOCULAR_VECTOR"};

if (_unit hasWeapon "LASERDESIGNATOR" ) then  {_unit removeweapon "LASERDESIGNATOR"};

_unit addEventHandler["Fired",{if(_this select 2=="HandGrenadeMuzzle")then{deleteVehicle(_this select 6);};}];

[_unit] execVM "scripts\night_camo_faces.sqf";
