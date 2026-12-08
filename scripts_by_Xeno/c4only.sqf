//Original by Xeno

_obj = _this select 0;
_alive = true;

_obj addeventhandler ["hit", {_this select 0 setdamage 0}];
_obj addeventhandler ["dammaged", {_this select 0 setdamage 0}];

While{_alive} do
{
	sleep 1.0;
	_bombs = getPos _obj nearObjects ["PipeBomb",10];
	_bomb = if ((count _bombs) > 0) then {_bombs select 0} else {objNull};

	if(not isNull _bomb) then 
	{
		//latk = (_bomb nearObjects ["Man",10]) select 0;
		latk = nearestObject [_bomb, "Man"];
		WaitUntil {not alive latk or isNull _bomb};
		if(isNull _bomb) then 
		{
			_obj removealleventhandlers "hit";
			_obj setDamage 1;
			if(getDammage _obj == 1) then{_alive=false};
		};
		if((not alive latk) and (not isNull _bomb)) then {deletevehicle _bomb; latk = objNull};
	};
};