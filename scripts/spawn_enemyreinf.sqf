if(not local Server) exitWith{};

_GrpInf = createGroup EAST;
_GrpVod = createGroup EAST;

_pos = getPos (_this select 0);
_x = _pos select 0;
_y = _pos select 1;

sleep (300 + random 300);

while{not Radio2Down} do
{
	_vec = [_GrpVod,_pos,0] call createVodnik;
	_vec setDir getDir (_this select 0);
	[_GrpInf,_pos,50] call createInf;
	{_x moveInCargo _vec} foreach units _GrpInf;

	[_GrpVod,getPos Objective,50] call setGuardWP;
	WaitUntil{((driver _vec) distance (getPos Objective))<50 || (getDammage _vec) == 1};
	{unassignVehicle _x} foreach units _GrpInf;
	[_GrpInf,getPos Objective,50] call setPatrolWP;

	WaitUntil{(count units _GrpInf)==0};
	sleep (300 + random 100);
	if(Radio1Down) then{sleep (300 + random 100)};
};


if(true) exitWith{};