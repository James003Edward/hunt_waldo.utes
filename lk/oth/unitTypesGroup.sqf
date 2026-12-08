// unitTypesGroup.sqf //
private ["_grpLdr", "_unitTypes", "_unit", "_unitType"];

_grpLdr = _this select 0;

_unitTypes = [];
{
    _unit = _x;
    _unitType = typeOf _unit;
    _unitTypes = _unitTypes + [_unitType];
} forEach units (group _grpLdr);

hint format ["%1", _unitTypes];
copyToClipboard format ["%1", _unitTypes];

