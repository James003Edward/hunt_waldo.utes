// example: assign different presets to specific units in player's group
if (isNil "_this" || typeName _this != "ARRAY" || count _this == 0) exitWith {};

_group = _this select 0;
if (typeName _group != "GROUP") exitWith {};
if (_group == grpNull) exitWith {};
waitUntil {time > 0};
sleep 2;

// build presets once (or call a shared builder script)
if (isNil "presets") then {
    presets = [];
    #include "presets\preset_rifleman.sqf"
    #include "presets\preset_grenadier.sqf"
    #include "presets\preset_machinegunner.sqf"
    #include "presets\preset_sniper.sqf"
    #include "presets\preset_antitank_maaws.sqf"
    #include "presets\preset_antitank_rpg.sqf"
    #include "presets\preset_antitank_javelin.sqf"
    #include "presets\preset_antitank_metis.sqf"
};

_getPresetByName = {
    private ["_name","_ret","_i"];
    _name = _this select 0;
    _ret = [];
    for "_i" from 0 to (count presets - 1) do {
        if ((presets select _i) select 0 == _name) exitWith {
            _ret = presets select _i;
        };
    };
    _ret
};

_groupUnits = units _group;
if (count _groupUnits == 0) exitWith {};
_isPlayerGroup = (_group == group player);
_playerEquipHandle = nil;

_orderedUnits = [leader _group] + (_groupUnits - [leader _group]);
_presetByIndex = [
    "Mk17 RCO GL",
    "Mk17 CCO SD",
    "Mk17 CCO SD",
    "Mk17 CCO SD",
    "Mk17 CQC CCO SD",
    "Mk17 RCO GL"
];

_assignments = [];
for "_i" from 0 to ((count _orderedUnits) - 1) do {
    if (_i < count _presetByIndex) then {
        _assignments = _assignments + [[_orderedUnits select _i, _presetByIndex select _i]];
    };
};

{
    _unit = _x select 0;
    _presetName = _x select 1;

    if (not isNull _unit) then {
        _preset = [_presetName] call _getPresetByName;
        if (count _preset > 0) then {
            _handle = [_unit, _preset] execVM "bon_loadoutpresets\bon_equip.sqf";
            if (_unit == player) then {
                _playerEquipHandle = _handle;
            };
        };
    };
} forEach _assignments;

if (_isPlayerGroup) then {
    if !(isNil "_playerEquipHandle") then {
        waitUntil {scriptDone _playerEquipHandle};
    };
	[player] execVM "bon_loadoutpresets\cly_saveloadout.sqf";
};

