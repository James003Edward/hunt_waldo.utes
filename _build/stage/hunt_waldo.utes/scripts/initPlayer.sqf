if(not local player) exitWith{};

private ["_playerType"];

waitUntil {!isNull player};
[true] execVM "briefing.sqf";


While{typeOf player == "USMC_Soldier_Pilot"} do
{
	WaitUntil{not alive player};
	WaitUntil{alive player};
	titleCut [" ", "BLACK IN"]; titleFadeOut 1;
	player setPosASL [(getPos Base) select 0,(getPos Base) select 1,15.9];
	[true] execVM "briefing.sqf";
};

While{CarrierRespawn} do
{
	WaitUntil{not alive player};
	WaitUntil{alive player};
	titleCut [" ", "BLACK IN"]; titleFadeOut 1;
	player setPosASL [(getPos player) select 0, (getPos player) select 1, 15.9];
	_playerType = typeOf player;
	if((_playerType in LeaderSupportRoles) && Cleared_Strelka && Cleared_LZ) then
	{
		arti_action = player addAction ["Call Artillery","scripts_by_Xeno\call_arti.sqf",[],-1,false];
	};
	if(_playerType in RespawnBuildSupportRoles) then
	{
		buildResp = player addAction ["Build Respawnpoint", "scripts\buildrespawn.sqf",[],5,false,true,"","player in list CoinTrigger"];
	};
	[true] execVM "briefing.sqf";
};

While{true} do
{
	WaitUntil{not alive player};
	WaitUntil{alive player};
	_Respdlg = createDialog "SpawnDialog";
	_playerType = typeOf player;
	if((_playerType in LeaderSupportRoles) && Cleared_Strelka && Cleared_LZ) then
	{
		arti_action = player addAction ["Call Artillery","scripts_by_Xeno\call_arti.sqf",[],-1,false];
	};
	if(_playerType in RespawnBuildSupportRoles) then
	{
		buildResp = player addAction ["Build Respawnpoint", "scripts\buildrespawn.sqf",[],5,false,true,"","player in list CoinTrigger"];
	};
	[true] execVM "briefing.sqf";
};


if(true) exitWith{hint "DEBUG: You should never read this."};