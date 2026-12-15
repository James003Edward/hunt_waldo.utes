/*
	Single Player Respawn v1.3
	for player and AI.
	
	by Demonized.
	
	Script collects name, custom loadouts, vanilla backpacks with content, and optional respawn markers for player or AI, pluss much more.
	and then respawns unit or player as desired, look below for more info.
	
	1: place a marker named SPR_respawn in editor, this is default respawn point if the optionals is not used.
	
	2: place in unit initline: extra options are described below. this is used when placed directly in unit init line, or replace it with unitname.
	_null = ["SPR_start",this] execVM "SP_respawn.sqf";
	
	3: save this file as SP_respawn.sqf and place in your mission folder.
	
	DONE!
	
	optional:
	* all optionals can be place in after "SPR_start",this in any order or place, as long as its after "SPR_start",this/unitname,place here.
	* they can all be randomly placed, no order needed, exept for the 2 first "SPR_start",this/unitname, they can also be combined in any way.
	* ALL THE OPTIONS HAVE SPR_ IN FRONT OF THEM, TO MAKE SURE THAT THE OPTIONS ARE NOT CONFUSED WITH OPTIONAL MARKER OPTIONS, SEVERAL CAN BE MANUALLY SET BELOW THIS INFO.
		
		* use "SPR_forall" in init line after "SPR_start",this/unitname to run the script for all iunits in group with same parameters.
		_null = ["SPR_start",this,"SPR_forall"] execVM "SP_respawn.sqf";  // all in group will respawn.
		_null = ["SPR_start",this,"SPR_forall","SPR_lives",15] execVM "SP_respawn.sqf";  // all in group will respawn and have 15 lives/respawns total available for unit.
		
		* set amount of lives for this specific unit only, default is not used, 0 is unlimited. add "SPR_lives",x after this where x is amount of lives total.
		_null = ["SPR_start",this,"SPR_lives",15] execVM "SP_respawn.sqf";  // 15 lives/respawns total available for unit.
		
		* set respawn timer for this specific unit only. add "SPR_timer",x after this, where x is respawn time in seconds.
		_null = ["SPR_start",this,"SPR_timer",15] execVM "SP_respawn.sqf";  // 15 seconds until respawns for this unit.
		
		* set delete timer for this specific unit only, 0 is never. add "SPR_delete",x after this, where x is delete time in seconds after death.
		_null = ["SPR_start",this,"SPR_delete",15] execVM "SP_respawn.sqf";  // 15 seconds until delete for this unit after death.
		
		* another marker or multiple random markers to respawn at. add any amount of "markername" after this somewhere, default marker will not be used if this.
		_null = ["SPR_start",this,"west_marker"] execVM "SP_respawn.sqf";
		_null = ["SPR_start",this,"east_marker1","east_marker2"] execVM "SP_respawn.sqf";
		_null = ["SPR_start",this,"someMarker","someothermarker"] execVM "SP_respawn.sqf";
		
		* instead of using markers to respawn at, use position unit is starting the script at and direction set then. add "SPR_pos" after this.
		_null = ["SPR_start",this,"SPR_pos"] execVM "SP_respawn.sqf";
		
		* custom loadouts with respawn. add "SPR_load" after this somewhere.
		_null = ["SPR_start",this,"SPR_load"] execVM "SP_respawn.sqf";
		_null = ["SPR_start",this,"someMarker","SPR_load"] execVM "SP_respawn.sqf";
		_null = ["SPR_start",this,"SPR_load","someMarker","someothermarker"] execVM "SP_respawn.sqf";
		
		* add init for the specific unit. add array with init inside after this as shown below. important, use ""double"" or 'single' inside the outer set of "qoutes"
		_null = ["SPR_start",this,["this allowDamage false"]] execVM "SP_respawn.sqf";
		_null = ["SPR_start",this,["this allowDamage false"],"SPR_load"] execVM "SP_respawn.sqf";
		_null = ["SPR_start",this,["_null = this execVM ""scriptname.sqf"""]] execVM "SP_respawn.sqf";
		_null = ["SPR_start",this,"SPR_load",["_null = this execVM 'scriptname.sqf'"],"somemarker","anothermarker"] execVM "SP_respawn.sqf";
		
		* group respawn. add "SPR_group" after this. Ai will only resapwn once whole group is dead. and group will respawn together at same marker if using random markers.
		_null = ["SPR_start",this,"SPR_group"] execVM "SP_respawn.sqf";
		_null = ["SPR_start",this,"SPR_load","SPR_group"] execVM "SP_respawn.sqf";
		
		* group will resume waypoints from waypoint nr 1 upon respawn. add "SPR_wp" after this same effect as "SPR_group" option, but with restart of the initial waypoints..
		_null = ["SPR_start",this,"SPR_wp"] execVM "SP_respawn.sqf";
		_null = ["SPR_start",this,"vehicle","SPR_wp"] execVM "SP_respawn.sqf";
		
		* group delete, delete units after timer after all units in group is dead. add "SPR_groupdelete" after this.
		_null = ["SPR_start",this,"SPR_groupdelete"] execVM "SP_respawn.sqf";
		_null = ["SPR_start",this,"SPR_load","SPR_groupdelete"] execVM "SP_respawn.sqf";
		
		* player switch to next alive unit in group. add "SPR_switch" after this, once all is dead in group including player, whole group will respawn same as with "SPR_group" option.
		_null = ["SPR_start",this,"SPR_switch"] execVM "SP_respawn.sqf";
		_null = ["SPR_start",this,"SPR_switch","SPR_load"] execVM "SP_respawn.sqf";
		
		* add init for the specific unit. add array with init inside after this as shown below. important, use ""double"" or 'single' inside the outer set of "qoutes"
		_null = ["SPR_start",this,["this allowDamage false"]] execVM "SP_respawn.sqf";
		_null = ["SPR_start",this,["this allowDamage false"],"SPR_load"] execVM "SP_respawn.sqf";
		_null = ["SPR_start",this,["_null = this execVM ""scriptname.sqf"""]] execVM "SP_respawn.sqf";
		_null = ["SPR_start",this,"SPR_wp","vehicle",["_null = this execVM 'scriptname.sqf'"],"somemarker","anothermarker"] execVM "SP_respawn.sqf";
		
		not yet implemented.
		* vehicle respawn. AI or player will respawn with same vehicle and same crew they died in. add "vehicle" after this.
		_null = ["SPR_start",this,"vehicle"] execVM "SP_respawn.sqf";
		_null = ["SPR_start",this,"SPR_group","vehicle"] execVM "SP_respawn.sqf";
				
	save this as SP_respawn.sqf
*/

_timer = 10;  			// timer until respawn, default is 10 seconds.
_lives = 3;  			// total amount of lives / number of respawns a unit has. 0 means unlimited.
_delete = 360;  			// timer until delete of old dead unit, 0 = never.
_deathCam = true;  		// show camera view of dying player only. true/false = on/off == camera/black screen.
_spawnPos = "SPR_respawn";  	// default respawn marker, if not the optional is used.

// these are some options that can be activated by all instead of using the various "optionals" above. true/false = on/off.

_grpDel = false;			// default false, delete dead units after x time when all in units group is dead.
_group = false;			// default false, respawn only when all in units group is dead, collective respawn.
_wp = false;			// default false, same as _group with added start on first waypoint on respawn instead of continuing on last.
_switch = false;			// default false, for player only, if player should teamswitch upon death if there is someone alive in player group.
_unLim = false;			// default false,  unlimited lives/respawns, same as setting _lives to 0.
_alwLead = false;			// default false, for player only, if player always should be team leader when teamswitcing if _switch option is enabled.

// DO NOT EDIT PAST THIS LINE //

if ("SPR_start" in _this) then {
	sleep 0.1;  		// make sure unit is up and running.
	_unit = _this select 1;
	
	// if running line on all units in group.
	if ("SPR_forall" in _this) then {
		_var1 = _this - ["SPR_start",_unit,"SPR_forall"];
		{
			if (_x != _unit) then {
				_var2 = ["SPR_start",_x] + _var1;
				_null = _var2 execVM "SP_respawn.sqf";
			};
		} foreach units group _unit;
	};
	
	// collect info on unit.
	_side = side _unit;
	_grp = group _unit;
	_player = false;
	_onShip = false;
	if (_unit == player) then {_player = true};
	if (_unit in list jsrs_sea_1) then {_onShip = true};
	if ("SPR_lives" in _this) then {
		_sel = _this find "SPR_lives";
		_lives = _this select (_sel + 1);
	};
	if ("SPR_timer" in _this) then {
		_sel = _this find "SPR_timer";
		_timer = _this select (_sel + 1);
	};
	if ("SPR_delete" in _this) then {
		_sel = _this find "SPR_delete";
		_delete = _this select (_sel + 1);
	};
	_startPos = [];
	if ("SPR_pos" in _this) then {_startPos = [(getPos _unit),(getDir _unit)]};
	if (("SPR_pos" in _this) AND _onShip) then {_startPos = [(getPosASL _unit),(getDir _unit)]};
	if ("SPR_groupdelete" in _this) then {_grpDel = true};
	if ("SPR_group" in _this) then {_group = true};
	if ("SPR_wp" in _this) then {_wp = true; _group = true};
	if ("SPR_switch" in _this AND _unit == player) then {_switch = true};
	if (_lives == 0) then {_unLim = true};
	_load = [];
	if ("SPR_load" in _this) then {
		_wep = weapons _unit;
		_mag = magazines _unit;
		_load = [_wep,_mag];
		if (!isNull (unitBackpack _unit)) then {
			_bag = (typeOf (unitBackpack _unit));
			_bagW = getWeaponCargo (unitBackpack _unit);
			_bagM = getMagazineCargo (unitBackpack _unit);
			_load = _load + [_bag,_bagW,_bagM];
		};
	};
	_mark = [];
	_init = [];
	{
		if ((typeName _x) == "ARRAY") then {_init = _x};
		if ((typeName _x) == "STRING" AND !(_x in ["SPR_start","SPR_load","SPR_switch","SPR_groupdelete","SPR_pos","SPR_group","SPR_wp","SPR_lives","SPR_timer","SPR_delete","SPR_forall"])) then {_mark = _mark + [_x]};
	} foreach _this;
	_lead = false;
	if ((leader (group _unit)) == _unit) then {_lead = true};
	
	_unit setVariable ["DMZ_SPR_respawn", [_load,_mark,_lead,_player,_side,_grp,(_lives - 1),_unLim,_switch,_startPos,_group,_wp,_init,_timer,_delete,_alwLead,_onShip], true];
	_unit addEventHandler ["killed", {_null = _this execVM "SP_respawn.sqf";}];
} else {
	_dead = _this select 0;
	_killer = _this select 1;
	_ret = (_dead getVariable ["DMZ_SPR_respawn", ["none"]]);
	if ((count _ret) < 16) exitWith {};
	_type = typeOf _dead;
	_pos = getPos _dead;
	_vName = vehicleVarName _dead;
	_orgV = cameraView;
	
	// if player create a unit imediatly to avoid end menu.
	_fastUnit = {
		// _temp = [_side,_type,_dead,_killer] call _fastUnit;
		if (isNil ("DMZ_SPR_All_Dead_grp")) then {DMZ_SPR_All_Dead_grp = createGroup (_this select 0)};
		_dirTo = getDir (_this select 2);
		_safePos = getPos (_this select 2);
		_temp = DMZ_SPR_All_Dead_grp createUnit [(_this select 1), _safePos, [], 0, "NONE"];		
		if (isNull _temp) exitWith {objNull};
		_temp setDir _dirTo;
		_temp setPos _safePos;
		_temp allowDamage false;
		hideObject _temp;
		addSwitchableUnit _temp;
		selectPlayer _temp;
		
		// delete the new unit after player is in control of team unit with switch.
		_null = [_temp,(_this select 2)] spawn {
			_temp = _this select 0;
			_dead = _this select 1;
			waitUntil {sleep 0.1; isNull _temp OR _temp == player};
			if (isNull _temp) exitWith {};
			_temp setCaptive true;
			_temp setPos (getPos _dead);
			waitUntil {sleep 0.5; isNull _temp OR _temp != player};
			if (isNull _temp) exitWith {};
			_temp enableSimulation false;
			removeSwitchableUnit _temp;
			waitUntil {sleep 1; !(_temp in switchableUnits)};
			deleteVehicle _temp;
			waitUntil {sleep 1; isNull _temp};
			_temp = nil;
		};
		_temp
	};
	
	_load = _ret select 0;
	_mark = _ret select 1;
	_lead = _ret select 2;
	_player = _ret select 3;
	_side = _ret select 4;
	_grp = _ret select 5;
	_lives = _ret select 6;
	_unLim = _ret select 7;
	_switch = _ret select 8;
	_startPos = _ret select 9;
	_group = _ret select 10;
	_wp = _ret select 11;
	_init = _ret select 12;
	_timer = _ret select 13;
	_delete = _ret select 14;
	_alwLead = _ret select 15;
	_onShip = false;
	if ((count _ret) > 16) then {_onShip = _ret select 16};
	
	//variable to set on respawn   [_load,_mark,_lead,_player,_side,_grp,_lives,_unLim,_switch,_startPos,_group,_wp,_init,_timer,_delete,_alwLead,_onShip]
	
	// show timer.
	_showTimer = {
		//_showT = [_timer,_deathCam,_lives] spawn _showTimer;
		_timer = _this select 0;
		_type = "PLAIN";
		if (!(_this select 1)) then {_type = "BLACK FADED"};
		while {_timer != 0} do {
			_text = "";
			if ("ts" in _this) then {
				_text = format["TEAM SWITCH IN %1",_timer];
			} else {
				_text = format["RESPAWN IN %1 \n \n LIVES LEFT IS %2",_timer,((_this select 2)-1)];
			};
			cutText [_text,_type,0];
			_timer = _timer - 1;
			sleep 1;
		};
		if ("ts" in _this) then {
			titlecut ["TEAM SWITCHING NOW","black in",3];
		} else {
			titlecut ["RESPAWNING NOW","black in",3];
		};
	};

	_postRespawnCleanup = {
		_unit = _this select 0;
		if (isNull _unit) exitWith {};
		_unit allowDamage false;
		_unit setDamage 0;
		_unit setCaptive false;
		_unit setUnconscious false;
		_unit switchMove "";
		titleCut ["","BLACK IN",0];
		cutText ["","PLAIN",0];
		resetCamShake;
		{_unit setVariable [_x,0,true]} foreach ["head_hit","body","hands","legs","bloodlossPerSecond","bloodloss"];
		_unit setVariable ["BIS_IS_inAgony",false,true];
		if (!isNil "ace_sys_wounds_enabled") then {
			if (!isNil "ace_sys_wounds_fnc_fullHeal") then {[_unit] call ace_sys_wounds_fnc_fullHeal;};
			if (!isNil "ace_sys_wounds_fnc_heal") then {[_unit] call ace_sys_wounds_fnc_heal;};
			_unit setVariable ["ace_w_bleed", 0, true];
			_unit setVariable ["ace_w_pain", 0, true];
			_unit setVariable ["ace_w_epi", 0, true];
			_unit setVariable ["ace_w_unconscious", false, true];
		};
	};
	
	// create a temp unit for player only.
	if (_player) then {
		_temp = [_side,_type,_dead,_killer] call _fastUnit;
		waitUntil {alive _temp AND _temp == player};
	};
	
	_cameraFunction = {
		//_cam = [_timer,_dead,_unit,_orgV] spawn _cameraFunction;
		_timer = _this select 0;
		_dead = _this select 1;
		_unit = _this select 2;
		_orgV = _this select 3;
		
		if ("group" in _this) then {titlecut ["Waiting for rest of team to die - group spawn activated","PLAIN",5]};
		
		// internal cam movement function.
		_camMove = {
			_cam = _this select 0;
			_cam camSetTarget vehicle (_this select 1);
			_cam camSetRelPos (_this select 2);
			_cam camSetFOV (_this select 3);
			_cam camCommit (_this select 4);
			waituntil {(camCommitted _cam)};
		};
		
		_camTime = _timer/2;
		
		// camera initialisation
		_camera = "camera" camCreate getpos _dead;
		_camera cameraEffect ["internal","back"];
		
		_runLoop = true;
		while {_runLoop} do {
			if ("group" in _this) then {
				{if (alive _x) then {_unit = _x}} foreach units (_this select 4);
			};
			// camera look at player
			_cam = [_camera,_dead,[0.2,0.4,2],0.143,0] spawn _camMove;
			waitUntil {scriptDone _cam};
			
			// camera zooms out over 5 seconds
			_cam = [_camera,_dead,[0,8,3.5],0.7,_camTime] spawn _camMove;
			waitUntil {scriptDone _cam};
			
			// quick fade-in on internal point of view of the next unit
			_camera camSetTarget _unit;
			
			// set camera above new unit.
			_cam = [_camera,_unit,[0,8,3.5],0.7,0] spawn _camMove;
			waitUntil {scriptDone _cam};
			
			// camera zooms in over 5 seconds
			_cam = [_camera,_unit,[0.2,0.4,2],0.7,_camTime] spawn _camMove;
			waitUntil {scriptDone _cam};
			
			if ("group" in _this) then {
				if (player getVariable ["DMZ_SPR_respawn_group", false]) then {_runLoop = false};
			} else {
				_runLoop = false;
			};
		};
		
		// end camera part.
		_unit cameraEffect ["terminate","back"];
		
		// destroy camera.
		camDestroy _camera;
		
		// wait until unit is in player control then switxh camera back to org view (1st / 3rd person) on death.
		if (!("group" in _this)) then {
			_null = [_unit,_orgV] spawn {
				_unit = _this select 0;
				waitUntil {!alive _unit OR player == _unit};
				if (alive _unit) then {
					vehicle player switchCamera (_this select 1);
				};
			};
		};
	};
	
	// show the timer.
	if (_player) then {
		if (_switch AND ({alive _x} count units _grp) != 0) then {
			_showT = [_timer,_deathCam,"ts"] spawn _showTimer;
		} else {
			if (!_group) then {
				_showT = [_timer,_deathCam,_lives] spawn _showTimer;
			};
		};
	};
	
	// join the dead unit to a holder group incase of switch option.
	if (_switch) then {
		if (isNil ("DMZ_SPR_All_Dead_grp")) then {DMZ_SPR_All_Dead_grp = createGroup _side};
		removeSwitchableUnit _dead;
		_null = [_dead,_grp] spawn {
			_dead = _this select 0;
			waitUntil {sleep 1; ({alive _x} count units (_this select 1)) != 0 OR isNull _dead};
			if (!isNull _dead) then {[_dead] joinSilent DMZ_SPR_All_Dead_grp};
		};
	};
	
	// delete the dead unit if selected.
	if (_delete != 0 OR _grpDel) then {
		_null = [_dead,_delete,_grpDel,_grp] spawn {
			if ((_this select 2)) then {
				waitUntil {({alive _x} count units (_this select 3)) == 0};
			};
			sleep (_this select 1);
			deleteVehicle (_this select 0);
		};
	};
	
	_mDir = 0;
	_spawn = [];
	// if default marker is selected.
	if (_spawnPos != "") then {
		if ((markerType _spawnPos) != "") then {
			_spawn = getMarkerPos _spawnPos;
			_mDir = markerDir _spawnPos;
		} else {
			_spawn = _pos;
			_mDir = getDir _dead;
		};
	};
	
	// if random marker/s option is used.
	if ((count _mark) != 0) then {
		_spawnPos = _mark select (floor (random (count _mark)));
		if ((markerType _spawnPos) != "") then {
			_spawn = getMarkerPos _spawnPos;
			_mDir = markerDir _spawnPos;
		};
	};
	
	if ((count _startPos) != 0) then {
		_spawn = _startPos select 0;
		_mDir = _startPos select 1;
	};
	if (!isNil "CarrierRespawn") then {
		if (!CarrierRespawn) then {
			_spawnPos = format ["respawn_%1",playerSide];
			if ((markerType _spawnPos) != "") then {
				_spawn = getMarkerPos _spawnPos;
				_mDir = markerDir _spawnPos;
			};
		};
	};
	if ((count _spawn) == 0) then {
		_spawn = _pos;
		_mDir = getDir _dead;
	};
	
	if (_switch) then {
		_switchedUnit = player;
		_switchedDead = _dead;
		_switchActive = true;
		while {({alive _x} count units _grp) != 0 AND _switchActive} do {
			{
				if (alive _x) then {_switchedUnit = _x};
			} foreach units _grp;
			
			_showT = [_timer,_deathCam,"ts"] spawn _showTimer;
			if (_deathCam) then {
				_cam = [_timer,_switchedDead,_switchedUnit,_orgV] spawn _cameraFunction;
				waitUntil {scriptDone _cam};
				//vehicle player switchCamera _orgV;
			} else {
				sleep _timer;
			};
			
			if (alive _switchedUnit AND (group _switchedUnit) == _grp) then {
				addSwitchableUnit _switchedUnit;
				selectPlayer _switchedUnit;
				waitUntil {_switchedUnit == player};
				
				// if always leader option is selected.
				if (_alwLead) then {
					_null = _switchedUnit spawn {
						_grp = group _this;
						while {alive _this} do {
							waitUntil {sleep 1; !alive _this OR (leader _grp) != player};
							if (alive _this) then {_grp selectLeader _this};
						};
					};
				};
				
				// wait for player to die again before new switch if any available in group.
				waitUntil {!alive _switchedUnit};
				_orgV = cameraView;
				_null = [_switchedUnit,_grp] spawn {
					_unit = _this select 0;
					_grp = _this select 1;
					waitUntil {_unit != player};
					removeSwitchableUnit _unit;
					waitUntil {sleep 1; ({alive _x} count units _grp) != 0 OR isNull _unit};
					if (!isNull _unit) then {
						[_unit] joinSilent DMZ_SPR_All_Dead_grp;
					};
				};
				_temp = [_side,_type,_switchedUnit] call _fastUnit;
				_switchedDead = _switchedUnit;
				waitUntil {_temp == player};
			} else {
				titlecut ["TEAM MEMBER DEAD","PLAIN",3];
			};
			if (({alive _x} count units _grp) == 0) then {
				_switchActive = false;
				player setVariable ["DMZ_SPR_nomore_group", true, true];
				titlecut ["ALL UNITS IN GROUP ARE DEAD","BLACK FADED",3];
				_dead = _switchedUnit;
				if (!_group) then {sleep 3};
				if (_lives == 0 AND !_unLim) then {
					titlecut ["NO MORE LIVES \n \n END GAME","black out",3];
					sleep 3;
					player setDamage 1;
				};
			};
		};
	};
	
	// group option.
	_form = "NONE";
	if (_group OR _wp) then {
		if (_player) then {
			_null = _grp spawn {
				waitUntil {({alive _x} count units _this) == 0};
				player setVariable ["DMZ_SPR_respawn_group", true, true];
			};
			_cam = [_timer,_dead,_dead,_orgV,_grp,"group"] spawn _cameraFunction;
		};
		if (_player) then {
			waitUntil {sleep 1; ({alive _x} count units _grp) == 0 OR (player getVariable ["DMZ_SPR_nomore_group", false])};
		} else {
			waitUntil {sleep 1; ({alive _x} count units _grp) == 0};
		};
		if (_wp AND _lead) then {
			_null = _grp spawn {
				waitUntil {({alive _x} count units _this) != 0};
				_this setCurrentWaypoint [_this, 0];
			};
		};
		if (!_lead) then {
			waitUntil {({alive _x} count units _grp) != 0};
			if ((count _startPos) == 0) then {_form = "FORM"};
		};
	};

	if (!_player) then {sleep _timer};
	if (isNull _grp) then {
		_grp = createGroup _side;
		_lead = true;
	};

	if (player != vehicle player) then {_form = "CAN_COLLIDE"} else {_form = "CARGO"};
	_unit = _grp createUnit [_type, _spawn, [], 0, _form];
	_onCarrierRespawn = true;
	if (!isNil "CarrierRespawn") then {_onCarrierRespawn = CarrierRespawn;};
	if (_onShip && _onCarrierRespawn) then {
		//_unit setPosASL [(getPosASL _unit) select 0, (getPosASL _unit) select 1, ((getPosASL _unit) select 2) + 15.9];
		_unit setPosASL [_spawn select 0, _spawn select 1, 15.9];
		_unit disableAi "MOVE";
		doStop _unit;
	} else {
		_spwnPos = [getMarkerPos (format ["respawn_%1",playerSide]), 40, 180] call BIS_fnc_relPos;
		_unit setPos _spwnPos;
		_unit enableAI "MOVE";
	};
	if (isNull _unit) then {
		_grp = createGroup _side;
		_lead = true;
		_unit = _grp createUnit [_type, _spawn, [], 0, _form];
	};
	if (isNull _unit) exitWith {};
	if (_player) then {
		_unit allowDamage false;
		_unit setDamage 0;
	};
	addSwitchableUnit _unit;
	
	// set init.
	if ((count _init) != 0) then {
		_unit setVehicleInit (_init select 0);
		processInitCommands;
	};
	
	if (_player) then {
		if (_timer != 0) then {
			// show timer.
			_showT = [_timer,_deathCam,_lives] spawn _showTimer;
			
			// if on death camera.
			if (_deathCam) then {_cam = [_timer,_dead,_unit,_orgV] spawn _cameraFunction};
		};
		
		addSwitchableUnit _unit;
		selectPlayer _unit;
		waitUntil {_unit == player};
		[_unit] call _postRespawnCleanup;
		player setVariable ["DMZ_SPR_respawn_group", false, true];
		player setVariable ["DMZ_SPR_nomore_group", false, true];
		vehicle _unit switchCamera _orgV;
		_null = [_unit,_postRespawnCleanup] spawn {
			_unit = _this select 0;
			_cleanup = _this select 1;
			for "_i" from 0 to 7 do {
				sleep 0.4;
				if (isNull _unit) exitWith {};
				[_unit] call _cleanup;
			};
			sleep 0.3;
			if (!isNull _unit) then {
				_unit setDamage 0;
				_unit setCaptive false;
				_unit setUnconscious false;
				_unit allowDamage true;
			};
		};
	};
	
	if (!_switch) then {
		if (isNil ("DMZ_SPR_All_Dead_grp")) then {DMZ_SPR_All_Dead_grp = createGroup _side};
		[_dead] joinSilent DMZ_SPR_All_Dead_grp;
		if (_dead in switchAbleUnits) then {removeSwitchableUnit _dead};
	};
	
	if (_vName != "") then {
		_rName = "DMZ_SPR_Dead_unit";
		_dead SetVehicleVarName _rName;
		_dead Call Compile Format ["%1=_This ; PublicVariable ""%1""",_rName];
		waitUntil {(vehicleVarName _dead) == _rName};
		_unit SetVehicleVarName _vName;
		_unit Call Compile Format ["%1=_This ; PublicVariable ""%1""",_vName];
	};
	
	if (_unLim) then {_lives = 1} else {_lives = _lives - 1};
	if (_lives != 0) then {
		_unit setVariable ["DMZ_SPR_respawn", [_load,_mark,_lead,_player,_side,_grp,_lives,_unLim,_switch,_startPos,_group,_wp,_init,_timer,_delete,_alwLead,_onShip], true];
		_idx = _unit addEventHandler ["killed", {_null = _this execVM "SP_respawn.sqf";}];
	};
	
	_unit setPosASL [_spawn select 0,_spawn select 1,15.9];
	_unit setDir _mDir;
	
	// if custom loadouts.
	if ((count _load) != 0) then {
		_null = [_unit,_load] spawn {
			_unit = _this select 0;
			_load = _this select 1;
			
			waitUntil {alive _unit};
			removeAllWeapons _unit;
			{if (_unit hasWeapon _x) then {_unit removeWeapon _x}} foreach (weapons _unit);
			{_unit addMagazine _x} foreach (_load select 1);
			{_unit addweapon _x} foreach (_load select 0);
			if ((count _load) > 2) then {
				_back = _load select 2;
				_unit addBackpack _back;
				_backPack = unitBackpack _unit;
				_bpWepArr = _load select 3;
				_bpMagArr = _load select 4;
				
				// clear backpack of any content.
				clearMagazineCargo _backPack;
				clearWeaponCargo _backPack;
				
				// add all pre selected items.
				_sel = 0;
				_bpWep = _bpWepArr select 0;
				_wepCnt = _bpWepArr select 1;
				while {_sel != (count _bpWep)} do {
					_wep = _bpWep select _sel;
					_cnt = _wepCnt select _sel;
					_backPack addWeaponCargo [_wep,_cnt];
					_sel = _sel + 1;
				};
				_sel = 0;
				_bpMag = _bpMagArr select 0;
				_magCnt = _bpMagArr select 1;
				while {_sel != (count _bpMag)} do {
					_mag = _bpMag select _sel;
					_cnt = _magCnt select _sel;
					_backPack addMagazineCargo [_mag,_cnt];
					_sel = _sel + 1;
				};
			};
			_unit selectWeapon (primaryWeapon _unit);
		};
	};
	
	//if (player in (units _grp)) then {_grp selectLeader player};
	if (_lead) then {
		_grp selectLeader _unit;
		if (!_player && !(_onShip && _onCarrierRespawn)) then {
			_pos = getPos _unit;
			_unit doMove [(_pos select 0) + 1,(_pos select 1) + 1,0];
		};
	};
	
	// If respawn moved off the carrier, keep AI movement enabled.
	if (!isNil "CarrierRespawn") then {
		if (!CarrierRespawn) then {
			_unit enableAI "MOVE";
		};
	};

	// add here any custom scripts to be run at unit after resapwning, if you dont want to use the init option.
	// _null = _unit execVM "example_custom_script.sqf";
	// _unit addAction ["Switch on generator", "activate_generator.sqs"];
};