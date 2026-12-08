nukev=true;
nukehold=true;
onMapSingleClick "";
onMapSingleClick "";

hint "Nuclear Strike has been Canceled";

deletevehicle nukepos;

nul = [player] execVM "lk\menu\close_menu.sqf";
