//////////////////////////////////////////////////////////////////
private ["_veh","_units","_u","_skipCommander","_turretSeats","_seatAssigned","_vehClass","_vehicleProfiles","_classList","_turretPath"];
_veh = _this select 0;
_units = groupSelectedUnits player;
if ((count _units) == 0) then {_units = units (group player);};

_vehClass = typeOf _veh;
_skipCommander = false;
_turretSeats = [[0],[1],[2],[3],[4],[5],[0,1],[0,2],[1,1],[1,2]];

// [classnames, turret seat order, skipCommander]
_vehicleProfiles = [
    [["UH1Y","UH1H_TK_EP1","UH1H_TK_GUE_EP1"], [[0],[1],[2]], true],
    [["MH60S","UH60M_EP1","CH_47F_BAF","CH_47F_EP1"], [[0],[1],[2]], false],
    [["Mi171Sh_CZ_EP1","Mi171Sh_rockets_CZ_EP1","Mi17_rockets_RU","MAF_NH90_TTH","OFrP_Caracal","OFrP_Caracal_DAOS","OFrP_Puma_CE_Pirate"], [[0],[1],[2]], false],
    [["AH1Z","AH64D","AH64D_EP1","BAF_Apache_AH1_D","Ka52","Ka52Black","Ka137_MG_PMC","OFrP_Tiger_HAD_CE"], [[0]], true],
    [["Ka60_PMC","Mi17_Civilian","Mi17_medevac_CDF","Mi17_medevac_Ins","Mi17_medevac_RU","UH60M_MEV_EP1","AH6J","AH6J_EP1","AH6X_EP1","MH6J_EP1","GNT_C185","GNT_C185C","GNT_C185F","GNT_C185R","GNT_C185U","MAF_GazelleHOTD","OFrP_Transall_C160","OFrP_Hawkeye","AV8B","AV8B2","Su25_CDF","Su25_Ins","Su25_TK_EP1","Su39","Su34"], [], true]
];

{
    _classList = _x select 0;
    if (_vehClass in _classList) exitWith {
        _turretSeats = _x select 1;
        _skipCommander = _x select 2;
    };
} forEach _vehicleProfiles;

{
    _u = _x;
    if (alive _u && vehicle _u == _u) then {
        if ((_veh emptyPositions "Driver") > 0) then {
            _u moveInDriver _veh;
        } else {
            _seatAssigned = false;
            {
                _turretPath = _x;
                if (isNull (_veh turretUnit _turretPath) && !(_u in _veh)) then {
                    _u moveInTurret [_veh, _turretPath];
                    if (_u in _veh) then {
                        _seatAssigned = true;
                    };
                };
                if (_seatAssigned) exitWith {};
            } forEach _turretSeats;

            if (!_seatAssigned) then {
                if (!_skipCommander && (_veh emptyPositions "Commander") > 0) then {
                    _u moveInCommander _veh;
                } else {
                    if ((_veh emptyPositions "Cargo") > 0) then {
                        _u moveInCargo _veh;
                    };
                };
            };
        };
    };
} forEach _units;

hintSilent parseText format["<t size='1' font='Zeppelin33' color='#FFFF00'>Assigned Vehicle Role: %1</t>", assignedVehicleRole player];

