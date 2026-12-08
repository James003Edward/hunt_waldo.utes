WaitUntil{not alive player};
WaitUntil{alive player};

if ( (!isServer) && (player != player) ) then{};
if !(isnull player) then {
nul = [player] execVM "lk\menu\close_menu.sqf";
player addeventhandler ["Killed", {_this execVM "lk\var\player_respawn.sqf"}];
coin setpos (getpos hq1d);
coin setvariable ["BIS_COIN_rules",[player],true];
};