if(not local Server) exitWith{};

WaitUntil{Cleared_Strelka};
supportreload_lock=false; publicVariable "supportreload_lock";
respawn_airfield = [Airfield] execVM "scripts\spawn_enemies.sqf";

WaitUntil{Cleared_Airfield};
Radio2 = "RU_WarfareBAntiAirRadar" createVehicle getPos Radio2_Spawn;
Radio2 setVehicleInit "this setVehicleVarName 'Radio2'; Radio2 = this; [this] execVM 'scripts\initradio.sqf'";
processInitCommands;
Radio2 setDamage 0.5;
_Grp = createGroup EAST;
[_Grp,getPos Radio2,20] call createInf; [_Grp,getPos Radio2,20] call setGuardWP;
supportreload_lock=false; publicVariable "supportreload_lock";
respawn_Kameny = [Kameny] execVM "scripts\spawn_enemies.sqf";

if(true) exitWith{};