// joinPlayerArea.sqf //
private ["_radius", "_areaUnits", "_joinedCount"];
_radius = if ((count _this) > 0) then {_this select 0} else {50};
_areaUnits = player nearEntities ["Man", _radius];
_joinedCount = 0;

{
    if (
        _x isKindOf "Man" &&
        {alive _x} &&
        {_x != player} &&
        {side _x == side player} &&
        {_x distance player <= _radius} &&
        {group _x != group player}
    ) then {
        [_x] joinSilent (group player);
        _joinedCount = _joinedCount + 1;
    };
} forEach _areaUnits;

if (_joinedCount < 1) then {
    hintSilent parseText format ["<t color='#00FF00' size='1.5'>No Area Units To Join Player!</t>"];
} else {
    hintSilent parseText format ["<t color='#00FF00' size='1.5'>%1 Area Units Joined Player!</t>", _joinedCount];
};

uisleep 6;

hintSilent parseText format ["<t color='#00FF00' size='1.5'>Regroup!</t>"];

uisleep 6;

hintSilent "";
