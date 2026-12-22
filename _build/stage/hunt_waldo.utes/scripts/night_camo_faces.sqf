private ["_unit", "_vehicleVarName", "_dayFace", "_nightFace", "_camoIndex"];

if (count _this == 0) exitWith {};

_unit = _this select 0;
if (isNil "_unit" || isNull _unit) exitWith {};
if (!local _unit || !alive _unit || side _unit != west) exitWith {};
if !(daytime >= 19.5 || daytime <= 5.5) exitWith {};

_vehicleVarName = vehicleVarName _unit;
_dayFace = "face01";

switch (_vehicleVarName) do {
	case "Alpha1_1": {_dayFace = "face05";};
	case "Alpha1_2": {_dayFace = "face01";};
	case "Alpha1_3": {_dayFace = "face02";};
	case "Alpha1_4": {_dayFace = "face03";};
	case "Alpha1_5": {_dayFace = "face04";};
	case "Alpha1_6": {_dayFace = "face01";};
	case "Bravo1_1": {_dayFace = "face01";};
	case "Bravo1_2": {_dayFace = "face02";};
	case "Bravo1_3": {_dayFace = "face03";};
	case "Bravo1_4": {_dayFace = "face04";};
	case "Bravo1_5": {_dayFace = "face05";};
	case "Bravo1_6": {_dayFace = "face06";};
	case "Charlie1_1": {_dayFace = "face15";};
	case "Charlie1_2": {_dayFace = "face11";};
	case "Charlie1_3": {_dayFace = "face12";};
	case "Charlie1_4": {_dayFace = "face13";};
	case "Charlie1_5": {_dayFace = "face14";};
	case "Charlie1_6": {_dayFace = "face16";};
	case "Delta1_1": {_dayFace = "face05";};
	case "Delta1_2": {_dayFace = "face01";};
	case "Delta1_3": {_dayFace = "face02";};
	case "Delta1_4": {_dayFace = "face03";};
	case "Delta1_5": {_dayFace = "face04";};
	case "Delta1_6": {_dayFace = "face01";};
	case "Foxtrot1_1": {_dayFace = "face05";};
	case "Foxtrot1_2": {_dayFace = "face01";};
	case "Foxtrot1_3": {_dayFace = "face02";};
	case "Foxtrot1_4": {_dayFace = "face03";};
	case "Foxtrot1_5": {_dayFace = "face04";};
	case "Foxtrot1_6": {_dayFace = "face01";};
	case "Mercer": {_dayFace = "face84";};
	case "Dalton": {_dayFace = "face81";};
	case "Louis": {_dayFace = "face82";};
	case "Maclemar": {_dayFace = "face79";};
	case "Smith": {_dayFace = "face18";};
	case "Harrington": {_dayFace = "face17";};
	case "Sutherland": {_dayFace = "face19";};
	case "Bennett": {_dayFace = "face48";};
	case "Carter": {_dayFace = "face58";};
	case "Mcknight": {_dayFace = "face15";};
	case "Campbell": {_dayFace = "face14";};
	case "Mitchell": {_dayFace = "face11";};
	case "Grady": {_dayFace = "face14";};
	case "McKenna": {_dayFace = "face51";};
	case "Archer": {_dayFace = "face61";};
	case "Walker": {_dayFace = "face55";};
	case "Mason": {_dayFace = "face71";};
	case "Hayes": {_dayFace = "face72";};
	case "Callahan": {_dayFace = "face73";};
	case "Drake": {_dayFace = "face93";};
	case "Pierce": {_dayFace = "face94";};
	case "Graves": {_dayFace = "face95";};
	case "Herrera": {_dayFace = "face96";};
	case "Waldo": {_dayFace = "Face59";};
};

if (_dayFace == "default") then {
	_dayFace = "face01";
};

_camoIndex = floor (random 6) + 1;
_nightFace = format ["%1_camo%2", _dayFace, _camoIndex];
_unit setFace _nightFace;
_unit setVariable ["hw_dayFace", _dayFace];
_unit setVariable ["hw_nightFace", _nightFace];
_unit setVariable ["hw_hasNightFace", true];
