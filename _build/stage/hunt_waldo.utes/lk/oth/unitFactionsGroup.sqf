// unitFactionsGroup.sqf //
private ["_grpLdr", "_factionTypes", "_unit", "_factionType"];

_grpLdr = _this select 0;

_factionTypes = [];
{
    _unit = _x;
    _factionType = faction _unit;
    _factionTypes = _factionTypes + [_factionType];
} forEach units (group _grpLdr);

hint format ["%1", _factionTypes];
copyToClipboard format ["%1", _factionTypes];

//["BIS_BAF","BIS_BAF","BIS_BAF","BIS_BAF","BIS_BAF","BIS_BAF","BIS_BAF","BIS_BAF","BIS_BAF","BIS_BAF"]
//["USMC","USMC","USMC","USMC","USMC","USMC","NST"]
