// regroupControls.sqf //
if (!hasInterface) exitWith {};

if (isNil "regroupAreaActionHandler") then {
    regroupAreaActionHandler = {
        [50] execVM "scripts\joinPlayerArea.sqf";
    };
};

if (isNil "regroupAreaKeyDownHandler") then {
    regroupAreaKeyDownHandler = {
        private ["_dik", "_shift", "_ctrl", "_alt"];
        _dik = _this select 1;
        _shift = _this select 2;
        _ctrl = _this select 3;
        _alt = _this select 4;

        if (_shift && !_ctrl && !_alt && {_dik == 19}) then {
            [50] execVM "scripts\joinPlayerArea.sqf";
            true
        } else {
            false
        };
    };
};

private ["_actionId"];
_actionId = player getVariable ["regroupAreaActionId", -1];

if (_actionId < 0) then {
    _actionId = player addAction [
        "<t color='#00FF00'>Regroup Nearby Allies (50m)</t>",
        "scripts\regroupAreaAction.sqf",
        [50],
        1.5,
        false,
        true,
        "",
        "alive _target"
    ];
    player setVariable ["regroupAreaActionId", _actionId, false];
};

[] spawn {
    disableSerialization;
    waitUntil {!isNull (findDisplay 46)};

    private ["_display", "_storedDisplay", "_storedEh", "_newEh"];
    _display = findDisplay 46;
    _storedDisplay = uiNamespace getVariable ["regroupAreaKeyDisplay", displayNull];
    _storedEh = uiNamespace getVariable ["regroupAreaKeyEh", -1];

    if (!isNull _storedDisplay && {_storedEh >= 0} && {_storedDisplay != _display}) then {
        _storedDisplay displayRemoveEventHandler ["KeyDown", _storedEh];
        _storedEh = -1;
        uiNamespace setVariable ["regroupAreaKeyEh", -1];
    };

    if ((_storedEh < 0) || {_storedDisplay != _display}) then {
        _newEh = _display displayAddEventHandler ["KeyDown", "_this call regroupAreaKeyDownHandler"];

        uiNamespace setVariable ["regroupAreaKeyDisplay", _display];
        uiNamespace setVariable ["regroupAreaKeyEh", _newEh];
    };
};
