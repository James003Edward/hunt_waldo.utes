if(not local Server) exitWith{};

_Grp1 = createGroup EAST;
_Grp2 = createGroup EAST;
_Grp3 = createGroup EAST;
_Grp4 = createGroup EAST;
_Grp5 = createGroup EAST;
_VOD1 = createGroup EAST;
_VOD2 = createGroup EAST;
_VOD3 = createGroup EAST;
_BMP1 = createGroup EAST;
_BMP2 = createGroup EAST;
_BMP3 = createGroup EAST;
_BMP4 = createGroup EAST;
_BTR1 = createGroup EAST;
_TANK1 = createGroup EAST;
_TANK2 = createGroup EAST;
_TANK3 = createGroup EAST;

_pos = getPos (_this select 0);
_x = _pos select 0;
_y = _pos select 1;

if(_this select 0 == Airfield) then
{

	[_BMP1,_pos,100] call createBmp; [_BMP1,_pos,200] call setPatrolWP;
	[_BMP2,_pos,100] call createBmp; [_BMP2,_pos,200] call setPatrolWP;
	//[_BMP3,_pos,100] call createBmp; [_BMP3,_pos,200] call setPatrolWP;
	[_VOD1,_pos,100] call createVodnik; [_VOD1,_pos,200] call setPatrolWP;
	[_VOD1,_pos,100] call createVodnik; [_VOD1,_pos,200] call setPatrolWP;
	[_TANK1,_pos,100] call createTank; [_TANK1,_pos,200] call setPatrolWP;

	[_Grp1,_pos,100] call createInf; [_Grp1,_pos,200] call setPatrolWP;
	[_Grp2,_pos,100] call createInf; [_Grp2,_pos,200] call setPatrolWP;
	[_Grp3,_pos,100] call createInf; [_Grp3,_pos,200] call setPatrolWP;
	[_Grp4,_pos,100] call createInf; [_Grp4,_pos,200] call setPatrolWP;

	EnemiesSpawned=true; publicVariable "EnemiesSpawned";
};


if(_this select 0 == Kameny) then
{
	[_BMP1,_pos,100] call createBmp; [_BMP1,_pos,200] call setPatrolWP;
	[_BMP2,_pos,100] call createBmp; [_BMP2,_pos,200] call setPatrolWP;
	//[_BMP3,_pos,100] call createBmp; [_BMP3,_pos,200] call setPatrolWP;
	[_BTR1,_pos,100] call createBtr; [_BTR1,_pos,200] call setPatrolWP;
	[_VOD1,_pos,100] call createVodnik; [_VOD1,_pos,200] call setPatrolWP;
	[_VOD1,_pos,100] call createVodnik; [_VOD1,_pos,200] call setPatrolWP;
	[_TANK1,_pos,100] call createTank; [_TANK1,_pos,200] call setPatrolWP;
	[_TANK2,_pos,100] call createTank; [_TANK2,_pos,200] call setPatrolWP;

	[_Grp1,_pos,100] call createInf; [_Grp1,_pos,200] call setPatrolWP;
	[_Grp2,_pos,100] call createInf; [_Grp2,_pos,200] call setPatrolWP;
	[_Grp3,_pos,100] call createInf; [_Grp3,_pos,200] call setPatrolWP;
	[_Grp4,_pos,100] call createInf; [_Grp4,_pos,200] call setPatrolWP;
	[_Grp5,_pos,100] call createInf; [_Grp5,_pos,200] call setPatrolWP;

	EnemiesSpawned=true; publicVariable "EnemiesSpawned";
};

if !(isNil "GNT_fnc_applyAISkill") then {
	[] call GNT_fnc_applyAISkill;
};

if(true) exitWith{};