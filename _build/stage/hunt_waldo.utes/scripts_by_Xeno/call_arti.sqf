private ["_oldpos", "_dlg", "_fcDialog", "_pos"];
if (!(missionNamespace getVariable ["ari_available", true])) exitWith {
	PAPABEAR = [side player, "HQ"] sideChat "Artillery not available...";
};

disableSerialization;

ari_type = "";
_oldpos = position AriTarget;
_dlg = createDialog "XD_ArtilleryDialog";
_fcDialog = uiNamespace getVariable "D_ARTI_DISP";

onMapSingleClick "AriTarget setpos _pos;""arti_target"" setMarkerPos _pos;";

waitUntil {ari_type != "" || !dialog || !alive player};

//onMapSingleClick "";
if (!alive player) exitWith {
	if (dialog) then {
		closeDialog 77899;
	};
	AriTarget setpos _oldpos;
	"arti_target" setMarkerPos _oldpos;
};
if (ari_type != "") then {
	player sideChat format ["Crossroad, requesting %1 strike at %2 north, %3 west!", ari_type, position AriTarget select 1, position AriTarget select 0];
	sleep 2;
	PAPABEAR = [side player, "HQ"] sideChat "This is first artillery, roger.";
	sleep 5;
	PAPABEAR = [side player, "HQ"] sideChat format ["First artillery executing %1 strike", ari_type];
	publicVariable "ari_type";
	if (local player) then {
		ari_type execVM "scripts_by_Xeno\x_arifire.sqf";
	};
} else {
	AriTarget setpos _oldpos;
	"arti_target" setMarkerPos _oldpos;
};