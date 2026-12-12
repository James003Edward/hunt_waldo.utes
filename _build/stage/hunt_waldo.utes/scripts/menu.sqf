/////////////////////////////////////////////////////////////////////////////////////////////////
PlayerSupport_Menu = 
[
	["Player Support",False],
	["Reveal Targets",[2],"",-5,[["expression","_null=[] execvm 'scripts\targetsArray.sqf'"]],"1","1"],
	["Military Icons ON",[3],"",-5,[["expression","_null=[] execvm 'scripts\IconsOn.sqf'"]],"1","1"],
	["Military Icons OFF",[4],"",-5,[["expression","_null=[] execvm 'scripts\IconsOff.sqf'"]],"1","1"],
	["Unit Cursor Heal By Player",[5],"",-5,[["expression","_null=[cursortarget,player] execvm 'heal\heal.sqf'"]],"1","1"],
	["Unit Cursor Group Join Player Group",[6],"",-5,[["expression","_null=[cursorTarget,player] execvm 'scripts\joinGrpPlayer.sqf'"]],"1","1"],
	["Units Area 20m Join Player",[7],"",-5,[["expression","_null=[20] execvm 'scripts\joinPlayerArea.sqf'"]],"1","1"],
	["Units Area 100m Join Player",[8],"",-5,[["expression","_null=[100] execvm 'scripts\joinPlayerArea.sqf'"]],"1","1"],
	["Laser Missile Strike",[9],"",-5,[["expression","_null = [player] execVM 'scripts\MissileStrike\missile_airstrike_init.sqf'"]],"1","1"],
	["Artillery Strike",[10],"",-5,[["expression","_null = [] execVM 'scripts\artillery_battery.sqf'"]],"1","1"]
];

LoadoutSupport_Menu =
[
	["Loadout Support",False],
	["Open Loadout Presets",[2],"",-5,[["expression","_null=[] execvm 'bon_loadoutpresets\bon_loadout_presets.sqf'"]],"1","1"],
	["Save Respawn Loadout",[3],"",-5,[["expression","_null=[player] execvm 'bon_loadoutpresets\cly_saveloadout.sqf'"]],"1","1"],
	["Ammo Player",[4],"",-5,[["expression","_null=[player] execVM 'scripts\rearmPlayer.sqf'"]],"1","1"],
	["Ammo Group Units",[5],"",-5,[["expression","{[_x] execVM 'scripts\rearmUnit.sqf'} forEach units player"]],"1","1"],
	["",[6],"",-5,[["expression","_null=[vehicle player] execVM 'scripts\rearm.sqf'"]],"1","1"],
	["",[7],"",-5,[["expression","_null=[] execVM 'lk\var\server_init.sqf'"]],"1","1"],
	["Teleport To Respawn_West",[8],"",-5,[["expression","_null=[] execvm 'scripts\teleport_to_respawn_west.sqf'"]],"1","1"],
	["Teleport To Respawn_West_1",[9],"",-5,[["expression","_null=[] execvm 'scripts\teleport_to_respawn_west_1.sqf'"]],"1","1"],
	["Teleport To Respawn_West_2",[10],"",-5,[["expression","_null=[] execvm 'scripts\teleport_to_respawn_west_2.sqf'"]],"1","1"]
];

[] call BIS_fnc_commsMenuCreate; 

Main_Menu =
[
	["Support Menu",False],
	["Player Support Options",[2],"#USER:PlayerSupport_Menu",-5,[["expression",""]],"1","1"],
	["Loadout Support Options",[3],"#USER:LoadoutSupport_Menu",-5,[["expression",""]],"1","1"]
];

BIS_MENU_GroupCommunication = 
[
	[localize "STR_SOM_COMMUNICATIONS", false],
	["Support Menu",[2],"#USER:Main_Menu",-5,[["expression",""]],"1","1"]
];

hintSilent "MENU SUPPORT\nAVAILABLE";
//[] execVM "scripts\regroupControls.sqf";

//BIS_MENU_GroupCommunication =+ MY_MENU_communication
//showCommandingMenu "#USER:Main_Menu";
//waituntil {!isnil "BIS_MENUS"};
/*
BIS_MENU_GroupCommunication = 
[
	[localize "STR_SOM_COMMUNICATIONS", true],
	["Support Menu",[2],"#USER:Main_Menu",-5,[["expression",""]],"1","1"]
];
*/