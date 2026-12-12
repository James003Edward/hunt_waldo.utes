private ["_pos", "_dir", "_dx", "_dy", "_dz", "_spawnPos", "_ammoCarrierClass", "_box"];

_pos = getPos player;
_dir = getDir player;

// Placement offset relative to player
_dx = 5; // forward/backward
_dy = 0; // left/right
_dz = 0; // vertical

_spawnPos = [
    (_pos select 0) + _dx * sin _dir - _dy * cos _dir,
    (_pos select 1) + _dx * cos _dir + _dy * sin _dir,
    (_pos select 2) + _dz
];
_ammoCarrierClass = "USVehicleBox";

player playMove "AinvPknlMstpSlayWrflDnon_medic";
sleep 3;
waitUntil {animationState player != "AinvPknlMstpSlayWrflDnon_medic"};

if (!isNil "RespTent") then {
    if (!isNull RespTent) then {deleteVehicle RespTent;};
};
if (!isNil "Ammo") then {
    if (!isNull Ammo) then {deleteVehicle Ammo;};
};

RespTent = createVehicle ["USMC_WarfareBFieldhHospital", _spawnPos, [], 0, "CAN_COLLIDE"];
RespTent setDir _dir;
RespTent setVehicleInit "this allowDamage false; this setVectorUp [0,0,1];";
processInitCommands;
RespTent allowDamage false;
RespTent setVectorUp [0,0,1];

CarrierRespawn = false;
publicVariable "CarrierRespawn";
"respawn_west" setMarkerPos (getPos RespTent);
PosRespawn = getPos RespTent;
sleep 1.12;
publicVariable "PosRespawn";
CoinTrigger setPos [0,0,0];
PosCoin = [0,0,0];
publicVariable "PosCoin";

_box = PosRespawn nearestObject "Misc_palletsfoiled";
if (!isNull _box) then {deleteVehicle _box;};

Ammo = _ammoCarrierClass createVehicleLocal (getPos RespTent);
Ammo setPos [(getPos RespTent) select 0, (getPos RespTent) select 1, 0]; // Seems to be necessary
Ammo addAction ["Save Loadout","bon_loadoutpresets\cly_saveloadout.sqf"];
{Ammo addWeaponCargo _x} foreach myWeaponPool;
{Ammo addMagazineCargo _x} foreach myMagazinePool;
Ammo addAction [
    "Get Equipment Preset",
    "bon_loadoutpresets\bon_loadout_presets.sqf",
    [],
    3,
    false,
    true,
    "",
    ""
];
Ammo addAction [
    "Recruit Units",
    "bon_recruit_units\open_dialog.sqf",
    [],
    3,
    false,
    true,
    "",
    ""
];
