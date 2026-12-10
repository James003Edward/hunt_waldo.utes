//player removeaction playerac1;

private ["_spawnPos", "_dir", "_isOverWater", "_surfaceNormal", "_surfaceZ"];

_spawnPos = player modelToWorld [0, -5, 0];
_dir = getDir player + 90;
_isOverWater = (player in list jsrs_sea_1) || (surfaceIsWater _spawnPos);

if (_isOverWater) exitWith {
	hint parseText format['<t size=''1.25'' color=''#00FFFF''>Cannot deploy LAV HQ over water. Move to land and try again.</t>'];
};

_surfaceNormal = surfaceNormal [_spawnPos select 0, _spawnPos select 1, 0];
_surfaceZ = _surfaceNormal select 2;
if (_surfaceZ < 0.9397) exitWith {
	hint parseText format['<t size=''1.25'' color=''#00FFFF''>Cannot deploy LAV HQ on steep terrain. Use flatter ground.</t>'];
};

if (!(isNil "lavhqtrig")) then {
	deleteVehicle lavhqtrig;
};
if (!(isNil "lavhqMarkerTracker")) then {
	terminate lavhqMarkerTracker;
	lavhqMarkerTracker = nil;
};
if (!(isNil "lavhqMarkerExpiry")) then {
	terminate lavhqMarkerExpiry;
	lavhqMarkerExpiry = nil;
};
if (!(isNil "lavhq1")) then {
	if (!(isNull lavhq1)) then {
		deleteVehicle lavhq1;
	};
};

//lavhq1 = "LAV25_HQ" createVehicle _spawnPos;
lavhq1 = createVehicle ["LAV25_HQ", [_spawnPos select 0, _spawnPos select 1, 100], [], 0, "NONE"];
if (isNull lavhq1) exitWith {
	nohq = true;
	dhq = false;
	hint parseText format['<t size=''1.25'' color=''#00FFFF''>Cannot deploy LAV HQ here. Move and try again.</t>'];
};
lavhq1 setDir _dir;
lavhq1 addEventHandler ["Hit",{_this select 0 setDamage 0}];
lavhq1 setPos [_spawnPos select 0, _spawnPos select 1, 0];

lavhqtrig = createTrigger ["EmptyDetector", [0,0,0]]; 
lavhqtrig setTriggerArea [0, 0, 0, false];
lavhqtrig setTriggerActivation ["NONE", "present", false];
lavhqtrig setTriggerStatements ["!alive lavhq1", "hint parseText format['<t size=''1.25'' color=''#00FFFF''>LAV HQ has been destroyed!</t>']; if (!(isNil ""lavhqMarkerTracker"")) then {terminate lavhqMarkerTracker; lavhqMarkerTracker=nil}; if (!(isNil ""lavhqMarkerExpiry"")) then {terminate lavhqMarkerExpiry; lavhqMarkerExpiry=nil}; if (!(isNil ""lavhqLocalMarker"")) then {deleteMarkerLocal lavhqLocalMarker}; nohq=true; hqdp=false; dhq=false; nul = [player] execVM ""lk\menu\close_menu.sqf""", ""];

nohq=false;

dhq=true;
if (isNil "lavhqLocalMarker") then {lavhqLocalMarker = "lk_lavhq_local_marker"};
deleteMarkerLocal lavhqLocalMarker;
createMarkerLocal [lavhqLocalMarker, getPos lavhq1];
lavhqLocalMarker setMarkerShapeLocal "ICON";
lavhqLocalMarker setMarkerTypeLocal "mil_dot";
lavhqLocalMarker setMarkerColorLocal "ColorBlue";
lavhqLocalMarker setMarkerTextLocal "LAV HQ";
lavhqMarkerTracker = [] spawn {
	while {!(isNil "lavhq1") && !(isNull lavhq1) && alive lavhq1} do {
		if (!(isNil "lavhqLocalMarker")) then {
			lavhqLocalMarker setMarkerPosLocal (getPos lavhq1);
		};
		sleep 1;
	};
};
lavhqMarkerExpiry = [] spawn {
	sleep 20;
	if (!(isNil "lavhqMarkerTracker")) then {
		terminate lavhqMarkerTracker;
		lavhqMarkerTracker = nil;
	};
	if (!(isNil "lavhqLocalMarker")) then {deleteMarkerLocal lavhqLocalMarker};
	lavhqMarkerExpiry = nil;
};

//nul = [player] execVM "lk\menu\close_menu.sqf";
hint parseText format['<t size=''1.25'' color=''#00FFFF''>LAV has been deployed!</t>'];
