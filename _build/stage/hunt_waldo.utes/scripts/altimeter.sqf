//////////////////////////////////////////////////////////////////
// Function file for Armed Assault
// Created by: RALPH BELL AMI
//////////////////////////////////////////////////////////////////
_unit = _this select 0;

if (isNil "_unit" || isNull _unit) exitWith {};
if (group _unit != group player) exitWith {};

uisleep 2;

_alt = round ((getPos _unit) select 2);

//["<t size='1.0' color='#FFBF00'>Open the chute BEFORE 300 meters!</t>",0.0,0.1,5,0] spawn BIS_fnc_dynamicText;

uisleep 2;

while {alive _unit && ((getPos _unit) select 2) > 200} do {
	_alt = round ((getPos _unit) select 2);

	["<t size='1.0' color='#FFBF00'>ALTITUDE: " + str _alt + " meters</t>",0.0,0.1,0.3,0,0] spawn BIS_fnc_dynamicText;

	uisleep 0.15;
};

//["<t size='1.0' color='#FFBF00'>" + "   ALTITUDE: " + str _myalt + "                              																																							Open the chute BEFORE 200 meters!" + "</t>",0,0,5,0] spawn bis_fnc_dynamictext; 
//titleText [("ALTITUDE: " + str _myalt + "\n  Open the chute BEFORE 200 meters!"), "PLAIN DOWN", 0.1];

//titleText ["Open the chute BEFORE 200 meters!", "PLAIN DOWN", 0.1];
//["<t size='0.5'>" + "Open the chute BEFORE 200 meters!" + "</t>",0.0,0.1,5,0] spawn bis_fnc_dynamicText;
//["<t size='0.5' color='#FFBF00'>" + "ALTITUDE:  " + str _myalt + " meters" + "</t>",0.0,0.1,5,0] spawn bis_fnc_dynamictext;
//1001 cutText ["Open the chute BEFORE 200 meters!","PLAIN DOWN"];
