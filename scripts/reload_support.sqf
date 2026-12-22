if(not local player) exitWith{};

_unit = _this select 0;

if(((driver (vehicle _unit)) != player) || typeOf (vehicle _unit) != "UH1Y" || typeOf (vehicle _unit) != "RHIB" || typeOf (vehicle _unit) != "RHIB2Turret" || Support_Loaded >= 1) exitWith{};
if(supportreload_lock) exitWith{};
WaitUntil{(getPos _unit select 2)<2 || not(_unit in list Reloading_boxes)};
if(not(_unit in list Reloading_boxes)) exitWith{};

hintSilent "Loading supplybox...";
_time = time;
WaitUntil{time>_time+10 || (getPos _unit select 2)>2 || not(_unit in list Reloading_boxes)};

if(not(_unit in list Reloading_boxes) || (getPos _unit select 2)>2) exitWith{hintSilent "reload cancelled"};

Support_Loaded=Support_Loaded+1; publicVariable "Support_Loaded";
if(Support_Loaded==1) then {Drop = _unit addAction ["Drop Support", "scripts\drop_support.sqf",[],5,false]; supportreload_lock=true};

hintSilent formatText["%1 supplybox loaded.", Support_Loaded];

if(true) exitWith{};
