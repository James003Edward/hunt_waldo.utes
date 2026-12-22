///////////// loadOutAir.sqf //////////////
_vehicle = _this select 0;
_vehicleName	= vehicleVarName _vehicle;
		
// helis With pilot armed only
If (typeOf _vehicle in ["MAF_GazelleHOTD","AH6X_EP1","AH6J_EP1","AH6J"]) then 
{
_vehicle addMagazineTurret ["1350Rnd_30mmAP_A10",[-1]];
_vehicle addMagazineTurret ["38Rnd_FFAR",[-1]];
_vehicle addMagazineTurret ["8Rnd_Hellfire",[-1]];
_vehicle addMagazineTurret ["8Rnd_SideWinder_AH64",[-1]];
_vehicle addWeaponTurret ["GAU8",[-1]];
_vehicle addWeaponTurret ["FFARLauncher",[-1]];
_vehicle addWeaponTurret ["HellfireLauncher",[-1]];
_vehicle addWeaponTurret ["SideWinderLaucher_AH64",[-1]];

[_vehicle] execVM "scripts\flareDrop.sqf";
}; 

// helis With copilot armed or gunners only
If (typeOf _vehicle in ["CH_47F_EP1","Mi17_rockets_RU","UH60M_EP1","MH60S","UH1H_TK_EP1","UH1Y","UH1H_TK_GUE_EP1","Ka137_MG_PMC","MAF_NH90_TTH","OFrP_Caracal","OFrP_Caracal_DAOS","OFrP_Puma_CE_Pirate","OFrP_Transall_C160","OFrP_HaWkeye"]) then
{	
_vehicle addMagazineTurret ["8Rnd_Hellfire",[-1]];
_vehicle addMagazineTurret ["8Rnd_SideWinder_AH64",[-1]];
_vehicle addMagazineTurret ["1350Rnd_30mmAP_A10",[0]];
_vehicle addMagazineTurret ["1350Rnd_30mmAP_A10",[1]];
_vehicle addMagazineTurret ["1350Rnd_30mmAP_A10",[2]];
_vehicle addWeaponTurret ["HellfireLauncher",[-1]];
_vehicle addWeaponTurret ["SideWinderLaucher_AH64",[-1]];
_vehicle addWeaponTurret ["GAU8",[0]];
_vehicle addWeaponTurret ["GAU8",[1]];
_vehicle addWeaponTurret ["GAU8",[2]];

[_vehicle] execVM "scripts\flareDrop.sqf";
}; 

// helis With special case only
If (typeOf _vehicle in ["UH1H_TK_GUE_EP1"]) then
{	
_vehicle addMagazineTurret ["1350Rnd_30mmAP_A10",[0]];
_vehicle addWeaponTurret ["GAU8",[0]];

[_vehicle] execVM "scripts\flareDrop.sqf";
}; 
	
// helis With both pilot and copilot armed
If (typeOf _vehicle in ["OFrP_Tiger_HAD_CE","AH1Z","AH64D","AH64D_EP1","Ka52","Ka52Black"]) then
{
_vehicle addMagazineTurret ["8Rnd_Hellfire",[-1]];
_vehicle addMagazineTurret ["8Rnd_SideWinder_AH64",[-1]];
_vehicle addMagazineTurret ["1350Rnd_30mmAP_A10",[0]];
_vehicle addWeaponTurret ["HellfireLauncher",[-1]];
_vehicle addWeaponTurret ["SideWinderLaucher_AH64",[-1]];
_vehicle addWeaponTurret ["GAU8",[0]];

[_vehicle] execVM "scripts\flareDrop.sqf";
}; 

// planes With pilot armed only
If (typeOf _vehicle in ["AV8B","AV8B2","Su25_CDF","Su25_Ins","Su25_TK_EP1","Su39"]) then 
{
_vehicle addMagazineTurret ["1350Rnd_30mmAP_A10",[-1]];
_vehicle addMagazineTurret ["38Rnd_FFAR",[-1]];
_vehicle addMagazineTurret ["8Rnd_Hellfire",[-1]];
_vehicle addMagazineTurret ["8Rnd_SideWinder_AH64",[-1]];
_vehicle addWeaponTurret ["GAU8",[-1]];
_vehicle addWeaponTurret ["FFARLauncher",[-1]];
_vehicle addWeaponTurret ["HellfireLauncher",[-1]];
_vehicle addWeaponTurret ["SideWinderLaucher_AH64",[-1]];

[_vehicle] execVM "scripts\flareDrop.sqf";
}; 

// planes With pilot and co-pilot armed only
If (typeOf _vehicle in ["Su34"]) then 
{
_vehicle addMagazineTurret ["6Rnd_Mk82",[-1]];
_vehicle addMagazineTurret ["1350Rnd_30mmAP_A10",[-1]];
_vehicle addMagazineTurret ["38Rnd_FFAR",[-1]];
_vehicle addMagazineTurret ["8Rnd_Hellfire",[-1]];
_vehicle addMagazineTurret ["8Rnd_SideWinder_AH64",[-1]];
_vehicle addWeaponTurret ["Mk82BombLauncher_6",[-1]];
_vehicle addWeaponTurret ["GAU8",[-1]];
_vehicle addWeaponTurret ["FFARLauncher",[-1]];
_vehicle addWeaponTurret ["HellfireLauncher",[-1]];
_vehicle addWeaponTurret ["SideWinderLaucher_AH64",[-1]];

[_vehicle] execVM "scripts\flareDrop.sqf";
}; 

// LAV vehicles With gunner armed
If (typeOf _vehicle in ["LAV25","LAV25_HQ"]) then
{
_vehicle addMagazineTurret ["SmokeLauncherMag",[-1]];
_vehicle addMagazineTurret ["SmokeLauncherMag",[0]];
_vehicle addMagazineTurret ["1350Rnd_30mmAP_A10",[0]];
_vehicle addWeaponTurret ["SmokeLauncher",[-1]];
_vehicle addWeaponTurret ["SmokeLauncher",[0]];
_vehicle addWeaponTurret ["GAU8",[0]];

[_vehicle] execVM "scripts\smokeDrop.sqf";
}; 

// land vehicles With gunner armed
If (typeOf _vehicle in ["HMMWV_Armored","HMMWV_M2","HMMWV_TOW","HMMWV_MK19","HMMWV_Avenger"]) then
{
_vehicle addMagazineTurret ["SmokeLauncherMag",[-1]];
_vehicle addMagazineTurret ["1350Rnd_30mmAP_A10",[0]];
_vehicle addMagazineTurret ["38Rnd_FFAR",[0]];
_vehicle addWeaponTurret ["SmokeLauncher",[-1]];
_vehicle addWeaponTurret ["GAU8",[0]];
_vehicle addWeaponTurret ["FFARLauncher",[0]];

[_vehicle] execVM "scripts\smokeDrop.sqf";
}; 

// boats With pilot and co-pilot armed only
If (typeOf _vehicle in ["RHIB","RHIB2Turret"]) then 
{
_vehicle addMagazineTurret ["SmokeLauncherMag",[-1]];
_vehicle addMagazineTurret ["1350Rnd_30mmAP_A10",[-1]];
_vehicle addMagazineTurret ["38Rnd_FFAR",[-1]];
_vehicle addMagazineTurret ["8Rnd_Hellfire",[-1]];
_vehicle addMagazineTurret ["8Rnd_SideWinder_AH64",[-1]];

_vehicle addWeaponTurret ["SmokeLauncher", [-1]];
_vehicle addWeaponTurret ["GAU8",[-1]];
_vehicle addWeaponTurret ["FFARLauncher",[-1]];
_vehicle addWeaponTurret ["HellfireLauncher",[-1]];
_vehicle addWeaponTurret ["SideWinderLaucher_AH64",[-1]];

[_vehicle] execVM "scripts\smokeDrop.sqf";
}; 

_vehicle addEventHandler ["Fired", {
    private ["_vehicle","_weapon","_vehicleType","_isLAV","_isRHIB","_useCustomSmoke","_config","_configCount","_count","_velocity","_position","_direction","_angle","_deltaDir","_arc","_bounds","_sizeX","_sizeY","_initDist","_Vdir","_vH","_vV","_pH","_pV","_Hdir","_Gvel","_shellPos","_shell"];

    _vehicle = _this select 0;
    _weapon = _this select 1;
    if (_weapon != "SmokeLauncher") exitWith {};

    _vehicleType = typeOf _vehicle;
    _isLAV = _vehicleType in ["LAV25","LAV25_HQ"];
    _isRHIB = _vehicleType in ["RHIB","RHIB2Turret"];
    _useCustomSmoke = _isLAV or _isRHIB;
    _config = configFile >> "CfgVehicles" >> _vehicleType;
    _configCount = getNumber (_config >> "smokeLauncherGrenadeCount");

    if ((!_useCustomSmoke) and (_configCount > 0)) exitWith {};

    _count = if (_configCount > 0) then {_configCount} else {8};
    if (_count <= 0) then {_count = 8;};
    _velocity = if (_isLAV) then {12} else {14};
    _position = getPosASL _vehicle;
    _direction = direction _vehicle;
    _angle = if (_isLAV) then {140} else {120};

    _deltaDir = _angle / _count;
    _arc = _deltaDir * (_count - 1);

    _bounds = boundingBox _vehicle;
    _sizeX = abs ((_bounds select 1 select 0) - (_bounds select 0 select 0));
    _sizeY = abs ((_bounds select 1 select 1) - (_bounds select 0 select 1));
    _initDist = ((_sizeX max _sizeY) * 0.45) max 1.2;

    _Vdir = if (_isLAV) then {20} else {30};
    _vH = _velocity * cos _Vdir;
    _vV = _velocity * sin _Vdir;
    _pH = _initDist * cos _Vdir;
    _pV = _initDist * sin _Vdir;

    for "_i" from 0 to (_count - 1) do {
        _Hdir = _i * _deltaDir + _direction - _arc/2;
        _Gvel = [_vH * sin _Hdir, _vH * cos _Hdir, _vV];
        _shellPos = [
            (_position select 0) + (_pH * sin _Hdir),
            (_position select 1) + (_pH * cos _Hdir),
            (_position select 2) + _pV
        ];

        _shell = "SmokeShell" createVehicle _shellPos;
        _shell setPosASL _shellPos;
        _shell setVelocity _Gvel;
    };
}];
