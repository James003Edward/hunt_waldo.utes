player removeaction playerac1;
deletevehicle lavhqtrig;
dhq=false;

nul = [player] execVM "lk\menu\close_menu.sqf";

if (isNil "lavhq1") exitWith {
	dhq = true;
	hint parseText format['<t size=''1.25'' color=''#00FFFF''>Cannot deploy FOB: LAV HQ not found.</t>'];
};

if (isNull lavhq1) exitWith {
	dhq = true;
	hint parseText format['<t size=''1.25'' color=''#00FFFF''>Cannot deploy FOB: LAV HQ not found.</t>'];
};

private ["_spawnPos", "_fobPos", "_dirlav", "_dirplyr", "_isOverWater", "_surfaceNormal", "_surfaceZ", "_existingFobs", "_oldFob", "_cleanupPos", "_fobSpawnResult", "_fobMarkerTarget"];
_spawnPos = lavhq1 modelToWorld [0, -5, 0];
_fobPos = lavhq1 modelToWorld [2, 2, 100];
_dirlav = getDir lavhq1; 
_dirplyr = getDir player;
_isOverWater = (player in list jsrs_sea_1) || (surfaceIsWater _spawnPos);

if (_isOverWater) exitWith {
	dhq = true;
	hint parseText format['<t size=''1.25'' color=''#00FFFF''>Cannot deploy FOB over water. Move to land and try again.</t>'];
};

_surfaceNormal = surfaceNormal [_fobPos select 0, _fobPos select 1, 0];
_surfaceZ = _surfaceNormal select 2;
if (_surfaceZ < 0.9397) exitWith {
	dhq = true;
	hint parseText format['<t size=''1.25'' color=''#00FFFF''>Cannot deploy FOB on steep terrain. Use flatter ground.</t>'];
};

hint parseText format['<t size=''1.25'' color=''#00FFFF''>Building FOB...</t>'];
[] spawn {
	sleep 8;
	if (!hqdp) then {hintSilent ""};
};
if (!(isNil "lavhqMarkerTracker")) then {
	terminate lavhqMarkerTracker;
	lavhqMarkerTracker = nil;
};
if (!(isNil "lavhqMarkerExpiry")) then {
	terminate lavhqMarkerExpiry;
	lavhqMarkerExpiry = nil;
};
if (!(isNil "lavhqLocalMarker")) then {deleteMarkerLocal lavhqLocalMarker};
if (!(isNil "hq1dLocalMarkerExpiry")) then {
	terminate hq1dLocalMarkerExpiry;
	hq1dLocalMarkerExpiry = nil;
};

_existingFobs = nearestObjects [_spawnPos, ["LAV25_HQ_unfolded"], 1000];
if (!(isNil "hq1d")) then {
	if (!(isNull hq1d)) then {
		_existingFobs = _existingFobs + [hq1d];
	};
};

{
	_oldFob = _x;
	if (!isNull _oldFob) then {
		_cleanupPos = getPos _oldFob;
		{deletevehicle _x} foreach (_cleanupPos nearObjects ["Thing", 100]);
		{deletevehicle _x} foreach (_cleanupPos nearObjects ["StaticSEARCHLight", 100]);
		{deletevehicle _x} foreach (_cleanupPos nearObjects ["StaticWeapon", 100]);
		{deletevehicle _x} foreach (_cleanupPos nearObjects ["Static", 100]);
		deletevehicle _oldFob;
	};
} foreach _existingFobs;

if (!(isNil "hq1trig")) then {
	deletevehicle hq1trig;
};

GroupHQG1 = CreateGroup WEST;
g1 = GroupHQG1 createUnit ["USMC_Soldier_AT",(lavhq1 modelToWorld [0, -4, 100]), [], _dirplyr, "NONE"];
g2 = GroupHQG1 createUnit ["USMC_Soldier_AR", (lavhq1 modelToWorld [-1, -3, 100]), [], _dirplyr, "NONE"];
g3 = GroupHQG1 createUnit ["USMC_Soldier_Medic", (lavhq1 modelToWorld [-2, -2, 100]), [], _dirplyr, "NONE"];
g4 = GroupHQG1 createUnit ["USMC_Soldier_LAT", (lavhq1 modelToWorld [-3, -1, 100]), [], _dirplyr, "NONE"];
g5 = GroupHQG1 createUnit ["USMC_SoldierM_Marksman", (lavhq1 modelToWorld [-4, -4, 100]), [], _dirplyr, "NONE"];
g1 = leader GroupHQG1;
wp1 = GroupHQG1 addwaypoint [(lavhq1 modelToWorld [2, 2, 0]), 0];
wp1 setwaypointtype "SAD";
{_x setSkill 1} foreach units GroupHQG1;
GroupHQG1 setformation "DIAMOND";
hq1d = createVehicle ["LAV25_HQ_unfolded", _fobPos, [], _dirlav, "NONE"];
deletevehicle lavhq1;

g1 setPos [(getPos g1) select 0, (getPos g1) select 1, 0];
g2 setPos [(getPos g2) select 0, (getPos g2) select 1, 0];
g3 setPos [(getPos g3) select 0, (getPos g3) select 1, 0];
g4 setPos [(getPos g4) select 0, (getPos g4) select 1, 0];
g5 setPos [(getPos g5) select 0, (getPos g5) select 1, 0];
hq1d setPos [(getPos hq1d) select 0, (getPos hq1d) select 1, 0];

hq1trig = createTrigger ["EmptyDetector", [0,0,0]]; 
hq1trig setTriggerArea [0, 0, 0, false];
hq1trig setTriggerActivation ["NONE", "present", false];
hq1trig setTriggerStatements ["!alive hq1d", "hint parseText format[""<t size='1.25' color='#00FFFF'>LAV has been deployed!</t>""]; nohq=true; hqdp=false; dhq=false; hq1ddone=false; nul = [player] execVM ""lk\menu\close_menu.sqf""; nul = [] execVM ""lk\fob\delete_fob.sqf""", ""];

sleep 3;

_fobSpawnResult = [(hq1d modelToWorld [4, 4, 100]), random 360, "WeaponsStore1_US"] call (compile (preprocessFileLineNumbers "ca\modules\dyno\data\scripts\objectMapper.sqf"));
_fobMarkerTarget = hq1d;
if (typeName _fobSpawnResult == "ARRAY") then {
	fob1 = _fobSpawnResult;
	{
		if (!isNull _x) then {
			_fobMarkerTarget = _x;
			exitWith {};
		};
	} foreach _fobSpawnResult;
} else {
	fob1 = _fobSpawnResult;
	if (!isNull fob1) then {
		_fobMarkerTarget = fob1;
	};
};

fobrespawn = true;

if fobrespawn then {
	"respawn_west" setMarkerPos position hq1d;
	"respawn_west_2" setMarkerPos getPos _fobMarkerTarget;

	coin setPos ((hq1d modelToWorld [0, 0, 0]));

	uavcons=true;
	barcons=true;
	arty=true;
	hqcons=true;
	sm=true;
	uavlh=true;

	hqdp=true;
	hq1ddone=true;
	if (isNil "hq1dLocalMarker") then {hq1dLocalMarker = "lk_fob_local_marker"};
	deleteMarkerLocal hq1dLocalMarker;
	createMarkerLocal [hq1dLocalMarker, getPos hq1d];
	hq1dLocalMarker setMarkerShapeLocal "ICON";
	hq1dLocalMarker setMarkerTypeLocal "mil_dot";
	hq1dLocalMarker setMarkerColorLocal "ColorBlue";
	hq1dLocalMarker setMarkerTextLocal "FOB";
	hq1dLocalMarkerExpiry = [] spawn {
		sleep 20;
		if (!(isNil "hq1dLocalMarker")) then {deleteMarkerLocal hq1dLocalMarker};
		hq1dLocalMarkerExpiry = nil;
	};
	nul = [player] execVM "lk\menu\close_menu.sqf";
	hint parseText format['<t size=''1.25'' color=''#00FFFF''>FOB has been deployed!</t>'];
};
