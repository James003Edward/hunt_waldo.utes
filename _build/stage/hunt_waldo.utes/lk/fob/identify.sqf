
_building = _this select 0;

if (_building iskindOf "USMC_WarfareBUAVterminal" && uavcons) then {hint parseText format['<t size=''1.25'' color=''#00FFFF''>UAV Constructed - you can now use the Predator UAV!</t>']; uavcons = false; uavter = _building; uavlh = true; UAVmod synchronizeObjectsAdd [uavter]; [uavter] exec "lk\uav\uav_menu.sqf";};

if (_building iskindOf "USMC_WarfareBBarracks" && barcons) then {hint parseText format['<t size=''1.25'' color=''#00FFFF''>Barracks Constructed - you can now buy units from barracks!</t>']; barcons = false; barrac = _building; barbuy = true; [barrac] exec "lk\upc\barmenu.sqf";};

if (_building iskindOf "USMC_WarfareBArtilleryRadar" && arty) then {hint parseText format['<t size=''1.25'' color=''#00FFFF''>Artillery Radar Constructed - you can request artillery barrage now!</t>']; arty = false; artcons = _building; builtarty = true; nul = [artcons] execVM "lk\arty\arty2.sqf";};

if (_building iskindOf "HeliH" && sm) then {hint parseText format['<t size=''1.25'' color=''#00FFFF''>Supplies Helipad Constructed - you can recive supplies and money now!</t>']; sm = false; builtsm = true; smh = _building; nul = [smh] execVM "lk\upc\sm.sqf";};
