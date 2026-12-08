scriptname = "openMenu.sqf"; // executed by player action

_dialog = (_this select 3) select 0;

switch _dialog do{
	case "Settings_dlg" : {_dlg = createDialog "SettingsDialog"};
};

if(true) exitWith{};