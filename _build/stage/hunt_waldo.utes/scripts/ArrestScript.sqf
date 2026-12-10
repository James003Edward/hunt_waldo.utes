//////////////////////////////////////////////////////////////////
// Function file for Armed Assault
// Created by: RALPH BELL AMI
//
// null = [this] execVM "scripts\ArrestScript.sqf";
// START of ArrestScript.sqf - Called on the start of the Arrest
//////////////////////////////////////////////////////////////////
_unit = cursorTarget;

[_unit] execVM "scripts\handsUpArrest.sqf";

act99 = _unit addaction ["<t color='#FF0000'>Arrest Chinaman</t>","scripts\arreststart.sqf",[],1,false,true,"","((_target distance _this)<6)"];

["ArrestStart", {
	private ["_gen", "_caller", "_id"];
	_gen = _this select 0;
	_caller = _this select 1;
	_id = _this select 2;
	// REMOVEACTIONS
	_gen removeAction act99;
	_gen removeAction act1;
	_gen removeAction act2;
	_gen removeAction act3;
	_gen removeAction act4;
	//ANIMATION
	[_gen] execVM "scripts\handsBackArrest.sqf";

	//ADDACTIONS
	act1 = _gen addaction ["<t color='#FF0000'>Take Suspect With You</t>","scripts\joinGroupPlayer.sqf",[cursorTarget,player],1,false,true,"",""];
	act2 = _gen addaction ["<t color='#FF0000'>Search Suspect</t>","scripts\search.sqf",[cursorTarget,player],1,false,true,"",""];
	act3 = _gen addaction ["<t color='#FF0000'>Release Suspect</t>","scripts\joinGroupNull.sqf",[cursorTarget,player],1,false,true,"",""];
	act4 = _gen addaction ["<t color='#FF0000'>Disarm Suspect</t>","scripts\surrender.sqf",[cursorTarget,player],1,false,true,"",""];
	ProcessInitCommands;
}] call CBA_fnc_addEventHandler;
