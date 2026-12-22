/*****************************************************************************************************/
/****************************** Global Variables *****************************************************/
/*****************************************************************************************************/

//Ammo = ObjNull;
//WaldoKiller = ObjNull;
PosRespawn = getMarkerPos "respawn_west";
PosCoin = [0,0,0];
CarrierRespawn = true;
Support_Loaded = 0;
SupportBoxType = "Misc_palletsfoiled";
AmmoCarrier = "USVehicleBox";
LeaderSupportRoles = ["USMC_Soldier_Officer", "USMC_Soldier_SL", "USMC_Soldier_TL"];
droplock=false;
supportreload_lock = true;
myMoney = 500;
Radio1Down = false;
Radio2Down = false;
Cleared_LZ=false;
Cleared_Strelka = false;
Cleared_Airfield = false;
Cleared_Kameny = false;
EnemiesSpawned = false;
Objective=Strelka;

halo_check_group=false;publicVariable "halo_check_group";

/*****************************************************************************************************/
/************************ Eventhandlers fired by broadcasted variables *******************************/
/*****************************************************************************************************/

"PosRespawn" addPublicVariableEventHandler 
{
	"respawn_west" setMarkerPos (_this select 1);
	if(not CarrierRespawn) then
	{
		deleteVehicle Ammo;
		Ammo = "USBasicWeaponsBox" createVehicleLocal (_this select 1);
		Ammo setPos [(_this select 1) select 0, (_this select 1) select 1, 0];    //Seems to be neccessary
		{Ammo addWeaponCargo _x}foreach myWeaponPool;
		{Ammo addMagazineCargo _x}foreach myMagazinePool;
	};
};
"PosCoin" addPublicVariableEventHandler {CoinTrigger setPos (_this select 1); COIN setPos (_this select 1)};
"PosCurrentTarget" addPublicVariableEventHandler {"CurrentTarget" setMarkerPos (_this select 1)};
"Radio2Down" addPublicVariableEventHandler {
	if(_this select 1) then{
		obj4 setTaskState "SUCCEEDED";
		"DestroyRadar2" setMarkerColor "ColorGreenAlpha";
	};
};


/*****************************************************************************************************/
/************************ Eventhandlers fired for score keeping **************************************/
/*****************************************************************************************************/

{
	_x addEventHandler [
		"Killed",
		{ [_this select 0, _this select 1] execVM "onKilled.sqf" }
	];
} forEach (if ismultiplayer then { playableunits } else { switchableunits });

/*****************************************************************************************************/
/********************************* Individual Weapon Pools *******************************************/
/*****************************************************************************************************/

/*** Individual Weapon Pools ***/
MyWeaponPool=[];
MyMagazinePool=[];
Common_WeaponPool=[["M9",5],["M9SD",5],["Colt1911",5],["M16A4_ACG",2],["DMR",2],["M4SPR",2],["M8_Sharpshooter",2],["m16a4",5],["M16A4_GL",5],["M4A1_RCO_GL",5],["M4A1",5],["M4A1_Aim",5],["G36C",5],["MP5SD",5],["MP5A5",5],["Mk_48",2],["M249",2],["M240",2],["M8_SAW",2],
	["Binocular",5],["NVGoggles",5],["Laserdesignator",3],["JAVELIN",3],["MetisLauncher",3],["M136",5],["SMAW",3]];
Common_MagazinePool=[["15Rnd_9x19_M9",30],["15Rnd_9x19_M9SD",30],["7Rnd_45ACP_1911",30],["100Rnd_556x45_BetaCMag",30],["5Rnd_762x51_M24",30],["10Rnd_127x99_m107",30],["20Rnd_762x51_DMR",30],
	["200Rnd_556x45_M249",30],["30Rnd_556x45_StanagSD",30],["100Rnd_762x51_M240",30],["30Rnd_556x45_Stanag",30],
	["30Rnd_556x45_G36",30],["30Rnd_9x19_MP5SD",30],["30Rnd_9x19_MP5",30],["Stinger",30],["JAVELIN",30],["AT13",30],["M136",30],
	["Pipebomb",30],["TimeBomb",30],["SmokeShellPurple",30],["SmokeShell",30],["SmokeShellRed",30],["SmokeShellGreen",30],
	["SmokeShellYellow",30],["SmokeShellOrange",30],["Mine",30],["Handgrenade_West",30],["1Rnd_HE_M203",30], ["FlareWhite_M203",30],
	["FlareGreen_M203",30],["FlareRed_M203",30], ["FlareYellow_M203",30], ["1Rnd_Smoke_M203",30], ["1Rnd_SmokeRed_M203",30],
	["1Rnd_SmokeGreen_M203",30],["1Rnd_SmokeYellow_M203",30],["SMAW_HEAA",30],["SMAW_HEDP",30],["8Rnd_B_Beneli_74Slug",30],["8Rnd_B_Beneli_Pellets",30],
	["20Rnd_556x45_Stanag",30],["Laserbatteries",20]];
AT_WeaponPool=[["JAVELIN",5],["MetisLauncher",5],["M136",5],["SMAW",5],["M8_Sharpshooter",5]];
Marksman_WeaponPool=[["M16A4_ACG",5],["DMR",5],["M4SPR",5],["M8_Sharpshooter",5]];
AR_WeaponPool=[["Mk_48",5],["M249",5],["M240",5],["M8_SAW",5]];
Medic_WeaponPool=[["M4A1_AIM_SD_camo",5],["M4A1_HWS_GL_SD_Camo",5],["G36a",5],["m16a4_acg",5]];
Pilot_WeaponPool=[["G36a",5]];
Commander_WeaponPool=[["M16A4_ACG_GL",5],["m8_compact",5],["Laserdesignator",5]];
Sniper_WeaponPool=[["M8_Sharpshooter",5],["M24",5],["M107",5],["M4SPR",5],["M40A3",5],["DMR",5],["Laserdesignator",5]];
Pionier_WeaponPool=[["M4A1_AIM_SD_camo",5],["M4A1_HWS_GL_SD_Camo",5],["G36a",5],["M16A4_ACG",5],["M1014",5]];
SL_WeaponPool=[["Stinger",5],["M4A1_Aim_camo",5],["m8_carbine",5],["m8_carbineGL",5],["m8_compact",5],["Laserdesignator",5]];

/*****************************************************************************************************/
/************************************ Initializing Servertasks ***************************************/
/*****************************************************************************************************/

setGuardWP = compile (preprocessFileLineNumbers "scripts\funcs\func_guardWP.sqf");
setMoveWP = compile (preprocessFileLineNumbers "scripts\funcs\func_moveWP.sqf");
setSapWP = compile (preprocessFileLineNumbers "scripts\funcs\func_sapWP.sqf");
setPatrolWP = compile (preprocessFileLineNumbers "scripts\funcs\func_patrolWP.sqf");
createInf = compile (preprocessFileLineNumbers "scripts\funcs\func_createInf.sqf");
createBmp = compile (preprocessFileLineNumbers "scripts\funcs\func_createBmp.sqf");
createVodnik = compile (preprocessFileLineNumbers "scripts\funcs\func_createVodnik.sqf");
createTank = compile (preprocessFileLineNumbers "scripts\funcs\func_createTank.sqf");
createTunguska = compile (preprocessFileLineNumbers "scripts\funcs\func_createTunguska.sqf");
createBtr = compile (preprocessFileLineNumbers "scripts\funcs\func_createBtr.sqf");

if(local Server) then{
	[ReinfSpawn] execVM "scripts\spawn_enemyreinf.sqf";
	onPlayerConnected "
		publicVariable ""CarrierRespawn"";
		publicVariable ""PosCurrentTarget"";
		publicVariable ""PosCoin"";
		publicVariable ""Radio1Down"";
		publicVariable ""Radio2Down"";
		publicVariable ""Cleared_LZ""; sleep 1;
		publicVariable ""Cleared_Strelka""; sleep 1;
		publicVariable ""Cleared_Airfield""; sleep 1;
		publicVariable ""Cleared_Kameny"";
		sleep 2;
		publicVariable ""PosRespawn"";
		publicVariable ""supportreload_lock"";
		publicVariable ""GNT_aiFriendlyPreset"";
		publicVariable ""GNT_aiEnemyPreset"";
	";
	_startHour = getNumber (missionConfigFile >> "defvalueParam1");
	_aiFriendlyLevel = 2;
	_aiEnemyLevel = 2;
	if !(isNil "paramsArray") then {
		if ((count paramsArray) > 0) then {
			_startHour = paramsArray select 0;
		};
		if ((count paramsArray) > 1) then {
			_aiFriendlyLevel = paramsArray select 1;
		};
		if ((count paramsArray) > 2) then {
			_aiEnemyLevel = paramsArray select 2;
		};
	};
	GNT_aiFriendlyPreset = _aiFriendlyLevel;
	GNT_aiEnemyPreset = _aiEnemyLevel;
	publicVariable "GNT_aiFriendlyPreset";
	publicVariable "GNT_aiEnemyPreset";
	setDate [2009,6,20,_startHour,0];
	[] execVM "scripts\AI_Accuracy_and_Skill.sqf";
	[] execVM "scripts\initServer.sqf";
};

/*****************************************************************************************************/
/*************************************** Start Client Init script ************************************/
/*****************************************************************************************************/

[] execVM "DRN\DynamicWeatherEffects\DynamicWeatherEffects.sqf";
{
	[_x] execVM "scripts\night_camo_faces.sqf";
} forEach (if (isMultiplayer) then {playableUnits} else {switchableUnits});

[MH60] execVM "scripts_by_Xeno\x_helilift.sqf";

/*** Initialize individual Weapon Pool ***/
switch (typeOf player) do{
	case "USMC_Soldier_Officer": {
		MyWeaponPool=Common_WeaponPool+Commander_WeaponPool;
		MyMagazinePool=Common_MagazinePool;
	};
	case "USMC_Soldier_Pilot": {
		MyWeaponPool=Common_WeaponPool+Pilot_WeaponPool;
		MyMagazinePool=Common_MagazinePool;
	};
	case "USMC_Soldier_SL": {
		MyWeaponPool=Common_WeaponPool+SL_WeaponPool;
		MyMagazinePool=Common_MagazinePool;
	};
	case "USMC_Soldier_LAT": {
		MyWeaponPool=Common_WeaponPool+AT_WeaponPool;
		MyMagazinePool=Common_MagazinePool;
	};
	case "USMC_Soldier_AR": {
		MyWeaponPool=Common_WeaponPool+AR_WeaponPool;
		MyMagazinePool=Common_MagazinePool;
	};
	case "USMC_Soldier_Medic": {
		MyWeaponPool=Common_WeaponPool+Medic_WeaponPool;
		MyMagazinePool=Common_MagazinePool;
	};
	case "USMC_SoldierS_Sniper": {
		MyWeaponPool=Common_WeaponPool+Sniper_WeaponPool;
		MyMagazinePool=Common_MagazinePool;
	};	
	case "USMC_SoldierS_Engineer": {
		MyWeaponPool=Common_WeaponPool+Pionier_WeaponPool;
		MyMagazinePool=Common_MagazinePool;
	};	
};

WaitUntil{(count myWeaponPool)>0 && (count myMagazinePool)>0};
AmmoBase = AmmoCarrier createVehicleLocal getPos AmmoCrate;
AmmoBase setPosASL [getPos AmmoCrate select 0, (getPos AmmoCrate select 1) - 5, 15.9];
AmmoBase addEventHandler ["Hit",{_this select 0 setDamage 0}];
AmmoBase addaction ["Save Loadout","bon_loadoutpresets\cly_saveloadout.sqf",[],5,false,true,"",""];
{AmmoBase addWeaponCargo _x}foreach myWeaponPool;
{AmmoBase addMagazineCargo _x}foreach myMagazinePool; 
AmmoBase addAction [
    "Get Equipment Preset",
    "bon_loadoutpresets\bon_loadout_presets.sqf",
    [],
    3,
    false,
    true,
    "",
    ""
];

Backpacks setPosASL [getPos Backpacks select 0, getPos Backpacks select 1, 15.9];

if(not CarrierRespawn) then
{
	{Ammo addWeaponCargo _x}foreach myWeaponPool;
	{Ammo addMagazineCargo _x}foreach myMagazinePool;
};


/*****************************************************************************************************/
/****************************** (Never) ending stuff *************************************************/
/*****************************************************************************************************/

[] execVM "scripts\initarti.sqf";
[] execVM "scripts\initPlayer.sqf";
[] execVM "scripts\menu.sqf";
[] execVM "radioTriggers.sqf";
[] execVM "a2_music.sqf";
[] execVM "bon_loadoutpresets\bon_init_loadoutpresets.sqf";
[] execVM "bon_recruit_units\init.sqf";

onTeamSwitch { [_from, _to] execVM "OnTeamSwitch.sqf" };

onGroupIconClick  { 

	private ["_is3D", "_group", "_wpID", "_RMB", "_posx", "_posy", "_shift", "_ctrl", "_alt"];

	_is3D = _this select 0;
	_group = _this select 1;
	_wpID = _this select 2;
	_RMB = _this select 3;
	_posx = _this select 4;
	_posy = _this select 5;
	_shift = _this select 6;
	_ctrl = _this select 7;
	_alt = _this select 8;

    (vehicle ((units _group) select 0)) cameraEffect ["FixedWithZoom","LEFT TOP"];if (daytime >= 19.5 || daytime <= 5) then {showCinemaBorder false;camUseNVG true} else {showCinemaBorder true;camUseNVG false};
    if (_RMB == 1) then { (vehicle ((units _group) select 0)) cameraEffect ["FixedWithZoom","FRONT TOP"];if (daytime >= 19.5 || daytime <= 5) then {showCinemaBorder false;camUseNVG true} else {showCinemaBorder true;camUseNVG false}; };
    titleText [format ["GROUP: %1\nLEADER GROUP: %2",_group,leader _group],"PLAIN DOWN"];
};

{
    [_x] spawn {
        private ["_unit"];
        _unit = _this select 0;
        //waitUntil {((getPos _unit) select 2) < 1};
		addSwitchableUnit _unit;
		[_unit] execVM "scripts\markerID.sqf";
		[_unit,20] execVM "scripts\regen_health.sqf";
    };
} forEach units Alpha;
{
    [_x] spawn {
        private ["_unit"];
        _unit = _this select 0;
        //waitUntil {((getPos _unit) select 2) < 1};
		addSwitchableUnit _unit;
		[_unit] execVM "scripts\markerID.sqf";
		[_unit,20] execVM "scripts\regen_health.sqf";
    };
} forEach units Bravo;
{
    [_x] spawn {
        private ["_unit"];
        _unit = _this select 0;
        //waitUntil {((getPos _unit) select 2) < 1};
		addSwitchableUnit _unit;
		[_unit] execVM "scripts\markerID.sqf";
		[_unit,20] execVM "scripts\regen_health.sqf";
    };
} forEach units Charlie;
{
    [_x] spawn {
        private ["_unit"];
        _unit = _this select 0;
        //waitUntil {((getPos _unit) select 2) < 1};
		addSwitchableUnit _unit;
		[_unit] execVM "scripts\markerID.sqf";
		[_unit,20] execVM "scripts\regen_health.sqf";
    };
} forEach units Delta;
{
    [_x] spawn {
        private ["_unit"];
        _unit = _this select 0;
        //waitUntil {((getPos _unit) select 2) < 1};
		addSwitchableUnit _unit;
		[_unit] execVM "scripts\markerID.sqf";
		[_unit,20] execVM "scripts\regen_health.sqf";
    };
} forEach units Foxtrot;
[Alpha] execVM "bon_loadoutpresets\bon_group_loadout_presets.sqf";
[Bravo] execVM "bon_loadoutpresets\bon_group_loadout_presets.sqf";
[Charlie] execVM "bon_loadoutpresets\bon_group_loadout_presets.sqf";
[Delta] execVM "bon_loadoutpresets\bon_group_loadout_presets.sqf";
[Foxtrot] execVM "bon_loadoutpresets\bon_group_loadout_presets.sqf";

aiEH = {
	{if (( !isPlayer _x ) and (_x hasWeapon "BINOCULAR" )) then  {_x removeweapon "BINOCULAR"}} forEach (if ismultiplayer then {playableunits} else {switchableunits});

	{if (( !isPlayer _x ) and (_x hasWeapon "BINOCULAR_VECTOR" )) then  {_x removeweapon "BINOCULAR_VECTOR"}} forEach (if ismultiplayer then {playableunits} else {switchableunits});

	{if (( !isPlayer _x ) and (_x hasWeapon "LASERDESIGNATOR" )) then  {_x removeweapon "LASERDESIGNATOR"}} forEach (if ismultiplayer then {playableunits} else {switchableunits});

	{if (( !isPlayer _x ) and (_x hasWeapon "ACE_Rangefinder_OD" )) then  {_x removeweapon "ACE_Rangefinder_OD"}} forEach (if ismultiplayer then {playableunits} else {switchableunits});

	{if (!isPlayer _x) then {_x addEventHandler["Fired",{if(_this select 2=="HandGrenadeMuzzle")then{deleteVehicle(_this select 6);};}];}} forEach units player;

	{if (!isPlayer _x) then {_x addAction ["<t color='#949494'>Dismiss</t>",BON_RECRUIT_PATH+"dismiss.sqf",[],-10,false,true,""];}} forEach (if ismultiplayer then {playableunits} else {switchableunits});
};
call aiEH;

playerEH = {
	{if (isPlayer _x) then {_x addEventHandler["Fired",{if((_this select 1) in ["Put","Throw"])then{(_this select 0) addMagazine (_this select 5)};}];}} forEach units player;

	{if (isPlayer _x) then {_x addEventHandler["Fired",{if((_this select 2=="M203Muzzle") or (_this select 2=="EGLMMuzzle") or (_this select 2=="XM320Muzzle") or (_this select 2=="AK_74Muzzle") or (_this select 2=="GP25Muzzle"))then{(_this select 0) addMagazine (_this select 5);};}];}} forEach units player;

	{if (isPlayer _x) then {_x setUnitRecoilCoefficient 0.25}} forEach units player;

	{if (isPlayer _x) then {if !(_x hasWeapon "ItemRadio") then {_x addWeapon "ItemRadio";};}} forEach units player;

	{if (isPlayer _x) then {if !(_x hasWeapon "ItemGPS") then {_x addWeapon "ItemGPS";};}} forEach units player;

	{if (isPlayer _x) then {_x addAction ["<t color='#00FFFF'>Heal Self</t>","healSelf\healSelf.sqf",[],-99,false,false,"","((_target == _this) and (damage _target) > 0.1)"];}} forEach (if ismultiplayer then {playableunits} else {switchableunits});
};
call playerEH;

//===SinglePlayer_respawn===//																																
if !(isMultiplayer) 		then {	
if !(isPlayer Alpha1_1) 	then {_null = ["SPR_start",Alpha1_1,"SPR_pos",["this setRank 'LIEUTENANT'; this setIdentity 'Alpha1_1'; _nul=[this] execVM 'unitInit.sqf'; _nul=[this] execVM 'cly_addweapon\cly_unitweapons.sqf'; _nul=[this] execVM 'Cly_addweapon\cly_unlimited.sqf'; _nul=[this,20] execVM 'scripts\regen_health.sqf'; _nul=[this] execVM 'scripts\markerID.sqf'; this setCombatMode 'RED';"],"SPR_lives",5,"SPR_timer",10,"SPR_delete",3] execVM "SP_respawn.sqf";};
if !(isPlayer Alpha1_2) 	then {_null = ["SPR_start",Alpha1_2,"SPR_pos",["this setRank 'SERGEANT'; this setIdentity 'Alpha1_2'; _nul=[this] execVM 'unitInit.sqf'; _nul=[this] execVM 'cly_addweapon\cly_unitweapons.sqf'; _nul=[this] execVM 'Cly_addweapon\cly_unlimited.sqf'; _nul=[this,20] execVM 'scripts\regen_health.sqf'; _nul=[this] execVM 'scripts\markerID.sqf'; this setCombatMode 'RED';"],"SPR_lives",5,"SPR_timer",10,"SPR_delete",3] execVM "SP_respawn.sqf";};
if !(isPlayer Alpha1_3) 	then {_null = ["SPR_start",Alpha1_3,"SPR_pos",["this setRank 'CORPORAL'; this setIdentity 'Alpha1_3'; _nul=[this] execVM 'unitInit.sqf'; _nul=[this] execVM 'cly_addweapon\cly_unitweapons.sqf'; _nul=[this] execVM 'Cly_addweapon\cly_unlimited.sqf'; _nul=[this,20] execVM 'scripts\regen_health.sqf'; _nul=[this] execVM 'scripts\markerID.sqf'; this setCombatMode 'RED';"],"SPR_lives",5,"SPR_timer",10,"SPR_delete",3] execVM "SP_respawn.sqf";};
if !(isPlayer Alpha1_4) 	then {_null = ["SPR_start",Alpha1_4,"SPR_pos",["this setRank 'CORPORAL'; this setIdentity 'Alpha1_4'; _nul=[this] execVM 'unitInit.sqf'; _nul=[this] execVM 'cly_addweapon\cly_unitweapons.sqf'; _nul=[this] execVM 'Cly_addweapon\cly_unlimited.sqf'; _nul=[this,20] execVM 'scripts\regen_health.sqf'; _nul=[this] execVM 'scripts\markerID.sqf'; this setCombatMode 'RED';"],"SPR_lives",5,"SPR_timer",10,"SPR_delete",3] execVM "SP_respawn.sqf";};
if !(isPlayer Alpha1_5) 	then {_null = ["SPR_start",Alpha1_5,"SPR_pos",["this setRank 'CORPORAL'; this setIdentity 'Alpha1_5'; _nul=[this] execVM 'unitInit.sqf'; _nul=[this] execVM 'cly_addweapon\cly_unitweapons.sqf'; _nul=[this] execVM 'Cly_addweapon\cly_unlimited.sqf'; _nul=[this,20] execVM 'scripts\regen_health.sqf'; _nul=[this] execVM 'scripts\markerID.sqf'; this setCombatMode 'RED';"],"SPR_lives",5,"SPR_timer",10,"SPR_delete",3] execVM "SP_respawn.sqf";};
if !(isPlayer Alpha1_6) 	then {_null = ["SPR_start",Alpha1_6,"SPR_pos",["this setRank 'CORPORAL'; this setIdentity 'Alpha1_6'; _nul=[this] execVM 'unitInit.sqf'; _nul=[this] execVM 'cly_addweapon\cly_unitweapons.sqf'; _nul=[this] execVM 'Cly_addweapon\cly_unlimited.sqf'; _nul=[this,20] execVM 'scripts\regen_health.sqf'; _nul=[this] execVM 'scripts\markerID.sqf'; this setCombatMode 'RED';"],"SPR_lives",5,"SPR_timer",10,"SPR_delete",3] execVM "SP_respawn.sqf";};
if !(isPlayer Bravo1_1) 	then {_null = ["SPR_start",Bravo1_1,"SPR_pos",["this setRank 'LIEUTENANT'; this setIdentity 'Bravo1_1'; _nul=[this] execVM 'unitInit.sqf'; _nul=[this] execVM 'cly_addweapon\cly_unitweapons.sqf'; _nul=[this] execVM 'Cly_addweapon\cly_unlimited.sqf'; _nul=[this,20] execVM 'scripts\regen_health.sqf'; _nul=[this] execVM 'scripts\markerID.sqf'; this setCombatMode 'RED';"],"SPR_lives",5,"SPR_timer",10,"SPR_delete",3] execVM "SP_respawn.sqf";};
if !(isPlayer Bravo1_2) 	then {_null = ["SPR_start",Bravo1_2,"SPR_pos",["this setRank 'SERGEANT'; this setIdentity 'Bravo1_2'; _nul=[this] execVM 'unitInit.sqf'; _nul=[this] execVM 'cly_addweapon\cly_unitweapons.sqf'; _nul=[this] execVM 'Cly_addweapon\cly_unlimited.sqf'; _nul=[this,20] execVM 'scripts\regen_health.sqf'; _nul=[this] execVM 'scripts\markerID.sqf'; this setCombatMode 'RED';"],"SPR_lives",5,"SPR_timer",10,"SPR_delete",3] execVM "SP_respawn.sqf";};
if !(isPlayer Bravo1_3) 	then {_null = ["SPR_start",Bravo1_3,"SPR_pos",["this setRank 'CORPORAL'; this setIdentity 'Bravo1_3'; _nul=[this] execVM 'unitInit.sqf'; _nul=[this] execVM 'cly_addweapon\cly_unitweapons.sqf'; _nul=[this] execVM 'Cly_addweapon\cly_unlimited.sqf'; _nul=[this,20] execVM 'scripts\regen_health.sqf'; _nul=[this] execVM 'scripts\markerID.sqf'; this setCombatMode 'RED';"],"SPR_lives",5,"SPR_timer",10,"SPR_delete",3] execVM "SP_respawn.sqf";};
if !(isPlayer Bravo1_4) 	then {_null = ["SPR_start",Bravo1_4,"SPR_pos",["this setRank 'CORPORAL'; this setIdentity 'Bravo1_4'; _nul=[this] execVM 'unitInit.sqf'; _nul=[this] execVM 'cly_addweapon\cly_unitweapons.sqf'; _nul=[this] execVM 'Cly_addweapon\cly_unlimited.sqf'; _nul=[this,20] execVM 'scripts\regen_health.sqf'; _nul=[this] execVM 'scripts\markerID.sqf'; this setCombatMode 'RED';"],"SPR_lives",5,"SPR_timer",10,"SPR_delete",3] execVM "SP_respawn.sqf";};
if !(isPlayer Bravo1_5) 	then {_null = ["SPR_start",Bravo1_5,"SPR_pos",["this setRank 'CORPORAL'; this setIdentity 'Bravo1_5'; _nul=[this] execVM 'unitInit.sqf'; _nul=[this] execVM 'cly_addweapon\cly_unitweapons.sqf'; _nul=[this] execVM 'Cly_addweapon\cly_unlimited.sqf'; _nul=[this,20] execVM 'scripts\regen_health.sqf'; _nul=[this] execVM 'scripts\markerID.sqf'; this setCombatMode 'RED';"],"SPR_lives",5,"SPR_timer",10,"SPR_delete",3] execVM "SP_respawn.sqf";};
if !(isPlayer Bravo1_6) 	then {_null = ["SPR_start",Bravo1_6,"SPR_pos",["this setRank 'CORPORAL'; this setIdentity 'Bravo1_6'; _nul=[this] execVM 'unitInit.sqf'; _nul=[this] execVM 'cly_addweapon\cly_unitweapons.sqf'; _nul=[this] execVM 'Cly_addweapon\cly_unlimited.sqf'; _nul=[this,20] execVM 'scripts\regen_health.sqf'; _nul=[this] execVM 'scripts\markerID.sqf'; this setCombatMode 'RED';"],"SPR_lives",5,"SPR_timer",10,"SPR_delete",3] execVM "SP_respawn.sqf";};
if !(isPlayer Charlie1_1) 	then {_null = ["SPR_start",Charlie1_1,"SPR_pos",["this setRank 'LIEUTENANT'; this setIdentity 'Charlie1_1'; _nul=[this] execVM 'unitInit.sqf'; _nul=[this] execVM 'cly_addweapon\cly_unitweapons.sqf'; _nul=[this] execVM 'Cly_addweapon\cly_unlimited.sqf'; _nul=[this,20] execVM 'scripts\regen_health.sqf'; _nul=[this] execVM 'scripts\markerID.sqf'; this setCombatMode 'RED';"],"SPR_lives",5,"SPR_timer",10,"SPR_delete",3] execVM "SP_respawn.sqf";};
if !(isPlayer Charlie1_2) 	then {_null = ["SPR_start",Charlie1_2,"SPR_pos",["this setRank 'SERGEANT'; this setIdentity 'Charlie1_2'; _nul=[this] execVM 'unitInit.sqf'; _nul=[this] execVM 'cly_addweapon\cly_unitweapons.sqf'; _nul=[this] execVM 'Cly_addweapon\cly_unlimited.sqf'; _nul=[this,20] execVM 'scripts\regen_health.sqf'; _nul=[this] execVM 'scripts\markerID.sqf'; this setCombatMode 'RED';"],"SPR_lives",5,"SPR_timer",10,"SPR_delete",3] execVM "SP_respawn.sqf";};
if !(isPlayer Charlie1_3) 	then {_null = ["SPR_start",Charlie1_3,"SPR_pos",["this setRank 'CORPORAL'; this setIdentity 'Charlie1_3'; _nul=[this] execVM 'unitInit.sqf'; _nul=[this] execVM 'cly_addweapon\cly_unitweapons.sqf'; _nul=[this] execVM 'Cly_addweapon\cly_unlimited.sqf'; _nul=[this,20] execVM 'scripts\regen_health.sqf'; _nul=[this] execVM 'scripts\markerID.sqf'; this setCombatMode 'RED';"],"SPR_lives",5,"SPR_timer",10,"SPR_delete",3] execVM "SP_respawn.sqf";};
if !(isPlayer Charlie1_4) 	then {_null = ["SPR_start",Charlie1_4,"SPR_pos",["this setRank 'CORPORAL'; this setIdentity 'Charlie1_4'; _nul=[this] execVM 'unitInit.sqf'; _nul=[this] execVM 'cly_addweapon\cly_unitweapons.sqf'; _nul=[this] execVM 'Cly_addweapon\cly_unlimited.sqf'; _nul=[this,20] execVM 'scripts\regen_health.sqf'; _nul=[this] execVM 'scripts\markerID.sqf'; this setCombatMode 'RED';"],"SPR_lives",5,"SPR_timer",10,"SPR_delete",3] execVM "SP_respawn.sqf";};
if !(isPlayer Charlie1_5) 	then {_null = ["SPR_start",Charlie1_5,"SPR_pos",["this setRank 'CORPORAL'; this setIdentity 'Charlie1_5'; _nul=[this] execVM 'unitInit.sqf'; _nul=[this] execVM 'cly_addweapon\cly_unitweapons.sqf'; _nul=[this] execVM 'Cly_addweapon\cly_unlimited.sqf'; _nul=[this,20] execVM 'scripts\regen_health.sqf'; _nul=[this] execVM 'scripts\markerID.sqf'; this setCombatMode 'RED';"],"SPR_lives",5,"SPR_timer",10,"SPR_delete",3] execVM "SP_respawn.sqf";};
if !(isPlayer Charlie1_6) 	then {_null = ["SPR_start",Charlie1_6,"SPR_pos",["this setRank 'CORPORAL'; this setIdentity 'Charlie1_6'; _nul=[this] execVM 'unitInit.sqf'; _nul=[this] execVM 'cly_addweapon\cly_unitweapons.sqf'; _nul=[this] execVM 'Cly_addweapon\cly_unlimited.sqf'; _nul=[this,20] execVM 'scripts\regen_health.sqf'; _nul=[this] execVM 'scripts\markerID.sqf'; this setCombatMode 'RED';"],"SPR_lives",5,"SPR_timer",10,"SPR_delete",3] execVM "SP_respawn.sqf";};
if !(isPlayer Delta1_1) 	then {_null = ["SPR_start",Delta1_1,"SPR_pos",["this setRank 'LIEUTENANT'; this setIdentity 'Delta1_1'; _nul=[this] execVM 'unitInit.sqf'; _nul=[this] execVM 'cly_addweapon\cly_unitweapons.sqf'; _nul=[this] execVM 'Cly_addweapon\cly_unlimited.sqf'; _nul=[this,20] execVM 'scripts\regen_health.sqf'; _nul=[this] execVM 'scripts\markerID.sqf'; this setCombatMode 'RED';"],"SPR_lives",5,"SPR_timer",10,"SPR_delete",3] execVM "SP_respawn.sqf";};
if !(isPlayer Delta1_2) 	then {_null = ["SPR_start",Delta1_2,"SPR_pos",["this setRank 'SERGEANT'; this setIdentity 'Delta1_2'; _nul=[this] execVM 'unitInit.sqf'; _nul=[this] execVM 'cly_addweapon\cly_unitweapons.sqf'; _nul=[this] execVM 'Cly_addweapon\cly_unlimited.sqf'; _nul=[this,20] execVM 'scripts\regen_health.sqf'; _nul=[this] execVM 'scripts\markerID.sqf'; this setCombatMode 'RED';"],"SPR_lives",5,"SPR_timer",10,"SPR_delete",3] execVM "SP_respawn.sqf";};
if !(isPlayer Delta1_3) 	then {_null = ["SPR_start",Delta1_3,"SPR_pos",["this setRank 'CORPORAL'; this setIdentity 'Delta1_3'; _nul=[this] execVM 'unitInit.sqf'; _nul=[this] execVM 'cly_addweapon\cly_unitweapons.sqf'; _nul=[this] execVM 'Cly_addweapon\cly_unlimited.sqf'; _nul=[this,20] execVM 'scripts\regen_health.sqf'; _nul=[this] execVM 'scripts\markerID.sqf'; this setCombatMode 'RED';"],"SPR_lives",5,"SPR_timer",10,"SPR_delete",3] execVM "SP_respawn.sqf";};
if !(isPlayer Delta1_4) 	then {_null = ["SPR_start",Delta1_4,"SPR_pos",["this setRank 'CORPORAL'; this setIdentity 'Delta1_4'; _nul=[this] execVM 'unitInit.sqf'; _nul=[this] execVM 'cly_addweapon\cly_unitweapons.sqf'; _nul=[this] execVM 'Cly_addweapon\cly_unlimited.sqf'; _nul=[this,20] execVM 'scripts\regen_health.sqf'; _nul=[this] execVM 'scripts\markerID.sqf'; this setCombatMode 'RED';"],"SPR_lives",5,"SPR_timer",10,"SPR_delete",3] execVM "SP_respawn.sqf";};
if !(isPlayer Delta1_5) 	then {_null = ["SPR_start",Delta1_5,"SPR_pos",["this setRank 'CORPORAL'; this setIdentity 'Delta1_5'; _nul=[this] execVM 'unitInit.sqf'; _nul=[this] execVM 'cly_addweapon\cly_unitweapons.sqf'; _nul=[this] execVM 'Cly_addweapon\cly_unlimited.sqf'; _nul=[this,20] execVM 'scripts\regen_health.sqf'; _nul=[this] execVM 'scripts\markerID.sqf'; this setCombatMode 'RED';"],"SPR_lives",5,"SPR_timer",10,"SPR_delete",3] execVM "SP_respawn.sqf";};
if !(isPlayer Delta1_6) 	then {_null = ["SPR_start",Delta1_6,"SPR_pos",["this setRank 'CORPORAL'; this setIdentity 'Delta1_6'; _nul=[this] execVM 'unitInit.sqf'; _nul=[this] execVM 'cly_addweapon\cly_unitweapons.sqf'; _nul=[this] execVM 'Cly_addweapon\cly_unlimited.sqf'; _nul=[this,20] execVM 'scripts\regen_health.sqf'; _nul=[this] execVM 'scripts\markerID.sqf'; this setCombatMode 'RED';"],"SPR_lives",5,"SPR_timer",10,"SPR_delete",3] execVM "SP_respawn.sqf";};
if !(isPlayer Foxtrot1_1) 	then {_null = ["SPR_start",Foxtrot1_1,"SPR_pos",["this setRank 'COLONEL'; this setIdentity 'Foxtrot1_1'; _nul=[this] execVM 'unitInit.sqf'; _nul=[this] execVM 'cly_addweapon\cly_unitweapons.sqf'; _nul=[this] execVM 'Cly_addweapon\cly_unlimited.sqf'; _nul=[this,20] execVM 'scripts\regen_health.sqf'; _nul=[this] execVM 'scripts\markerID.sqf'; this setCombatMode 'RED';"],"SPR_lives",5,"SPR_timer",10,"SPR_delete",3] execVM "SP_respawn.sqf";};
if !(isPlayer Foxtrot1_2) 	then {_null = ["SPR_start",Foxtrot1_2,"SPR_pos",["this setRank 'MAJOR'; this setIdentity 'Foxtrot1_2'; _nul=[this] execVM 'unitInit.sqf'; _nul=[this] execVM 'cly_addweapon\cly_unitweapons.sqf'; _nul=[this] execVM 'Cly_addweapon\cly_unlimited.sqf'; _nul=[this,20] execVM 'scripts\regen_health.sqf'; _nul=[this] execVM 'scripts\markerID.sqf'; this setCombatMode 'RED';"],"SPR_lives",5,"SPR_timer",10,"SPR_delete",3] execVM "SP_respawn.sqf";};
if !(isPlayer Foxtrot1_3) 	then {_null = ["SPR_start",Foxtrot1_3,"SPR_pos",["this setRank 'CAPTAIN'; this setIdentity 'Foxtrot1_3'; _nul=[this] execVM 'unitInit.sqf'; _nul=[this] execVM 'cly_addweapon\cly_unitweapons.sqf'; _nul=[this] execVM 'Cly_addweapon\cly_unlimited.sqf'; _nul=[this,20] execVM 'scripts\regen_health.sqf'; _nul=[this] execVM 'scripts\markerID.sqf'; this setCombatMode 'RED';"],"SPR_lives",5,"SPR_timer",10,"SPR_delete",3] execVM "SP_respawn.sqf";};
if !(isPlayer Foxtrot1_4) 	then {_null = ["SPR_start",Foxtrot1_4,"SPR_pos",["this setRank 'LIEUTENANT'; this setIdentity 'Foxtrot1_4'; _nul=[this] execVM 'unitInit.sqf'; _nul=[this] execVM 'cly_addweapon\cly_unitweapons.sqf'; _nul=[this] execVM 'Cly_addweapon\cly_unlimited.sqf'; _nul=[this,20] execVM 'scripts\regen_health.sqf'; _nul=[this] execVM 'scripts\markerID.sqf'; this setCombatMode 'RED';"],"SPR_lives",5,"SPR_timer",10,"SPR_delete",3] execVM "SP_respawn.sqf";};
};

player action ["WEAPONONBACK", player];

enableSaving true; SaveGame;

[nil,nil,rSPAWN,hintSilent format ["Enjoy the game\n %1",name player]] call RE;

PAPABEAR=[playerSide,"HQ"]; PAPABEAR SideChat format ["Enjoy the game %1",name player];

//if(true) exitWith{enableSaving true; SaveGame;};

