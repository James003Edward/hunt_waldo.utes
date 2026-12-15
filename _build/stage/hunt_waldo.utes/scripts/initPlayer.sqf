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
	[true] execVM "briefing.sqf";
};
