/*
* Original by Mr-Murray.
*/


if(not local Server) exitWith{};

WaitUntil{(count list AllUnits) > 0};
_maxcorpses = _this select 0;
_timeuntilhide=40;

_All=[]+(list AllUnits);
_Dead=[];
_Man=[];
_type="Man";
_P = ObjNull;


COUNT_MEN = 
{
	_All=[]+(list AllUnits);
	{
		if (_x isKindOf _type) then {_Man=_Man+[_x]}
	} foreach _All;
};

[] call COUNT_MEN;

While{true} do{	
	{
		if(not alive _x) then{_Dead=_Dead+[_x]}
	} forEach _Man;

	_Man=_Man-_Dead;
	if(count _Dead > _maxcorpses) then{_P = _Dead select 0; _Dead=_Dead-[_P]};
	if(_P isKindOf "Car") then{_timeuntilhide=450} else{_timeuntilhide=40};
	sleep _timeuntilhide;
	(Gravedigger) action ["Hidebody",_P];
	sleep 3;
	deleteVehicle _P;
	if(count _Dead == _maxcorpses && count _Man == 0) then {[] call COUNT_MEN};
};