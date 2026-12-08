// targetsArray.sqf //
private ["_targetsArray", "_enemyTargets", "_targetTasks", "_enemyCount", "_myNearestEnemy", "_task", "_taskName", "_taskTitle", "_unitName", "_typeName", "_displayName", "_isZombie", "_hostility", "_targetLabel", "_currentTarget", "_targetFaction", "_isBandit", "_vehicleClass"];

_targetsArray = (position vehicle player) nearEntities ["Man", 500];
_enemyTargets = [];

{
  _typeName = toLower (typeOf _x);
  _displayName = toLower (getText (configFile >> "CfgVehicles" >> typeOf _x >> "displayName"));
  _vehicleClass = getText (configFile >> "CfgVehicles" >> typeOf _x >> "vehicleClass");
  _targetFaction = faction _x;
  _isZombie = _targetFaction == "DAYZ_ZED_Faction" OR _vehicleClass == "Zombie" OR _displayName == "zombie";
  _isBandit = _targetFaction == "DAYZ_BANDIT_Faction";
  _hostility = (side player) getFriend (side _x);

  if (alive _x && _x != player && ((_hostility < 0.6) OR _isZombie OR _isBandit)) then {
    _enemyTargets set [count _enemyTargets, _x];
  };
} forEach _targetsArray;
_targetTasks = player getVariable ["tempTargetTasks", []];

{
  player removeSimpleTask _x;
} forEach _targetTasks;

_targetTasks = [];
_enemyCount = count _enemyTargets;
_currentTarget = objNull;

if (_enemyCount > 0) then {

  {
    _unitName = name _x;
    _typeName = toLower (typeOf _x);
    _displayName = toLower (getText (configFile >> "CfgVehicles" >> typeOf _x >> "displayName"));
    _vehicleClass = getText (configFile >> "CfgVehicles" >> typeOf _x >> "vehicleClass");
    _targetFaction = faction _x;
    _isZombie = _targetFaction == "DAYZ_ZED_Faction" OR _vehicleClass == "Zombie" OR _displayName == "zombie";

    if (_unitName == "") then {
      _unitName = getText (configFile >> "CfgVehicles" >> typeOf _x >> "displayName");
    };

    _taskName = format ["target_%1", _forEachIndex];
    _targetLabel = if (_isZombie) then {"Z"} else {"E"};
    _taskTitle = format ["%1%2", _targetLabel, _forEachIndex + 1];

    _task = player createSimpleTask [_taskName];
    _task setSimpleTaskDestination (getPos _x);
    _task setSimpleTaskDescription [
      format ["%1: %2", _taskTitle, _unitName],
      _taskTitle,
      _taskTitle
    ];
    _task setTaskState "CREATED";
    if (_forEachIndex == 0) then {
      player setCurrentTask _task;
      _currentTarget = _x;
    };
    _task setTaskState "ASSIGNED";

    _targetTasks set [count _targetTasks, _task];
  } forEach _enemyTargets;

  player setVariable ["tempTargetTasks", _targetTasks];

  _myNearestEnemy = vehicle player findNearestEnemy vehicle player;

  if (isNull _myNearestEnemy && !(isNull _currentTarget)) then {
    _myNearestEnemy = _currentTarget;
  };

  if !(isNull _myNearestEnemy) then {
    {_x reveal [_myNearestEnemy, 4.0];
     _x setCombatMode "RED";
     _x setBehaviour "COMBAT";
    } forEach (units player);
  };

  titleText [format ["Targets on the map! (%1)", _enemyCount], "PLAIN DOWN"];
  uisleep 60;

  {
    player removeSimpleTask _x;
  } forEach _targetTasks;

  player setVariable ["tempTargetTasks", []];

} else {
  player setVariable ["tempTargetTasks", []];
  titleText ["No targets found!", "PLAIN DOWN"];
};
