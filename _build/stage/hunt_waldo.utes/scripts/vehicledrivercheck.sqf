
_vehicle = _this select 0;

While{getDammage _vehicle < 1} do
{
	WaitUntil{not(isNull driver _vehicle)};
	if(_vehicle isKindOf "Air" && faction (driver _vehicle) != "USMC") then
	{
		_vehicle engineOn false; (driver _vehicle) action ["Eject",_vehicle];
	};
	WaitUntil{isNull driver _vehicle};
};


if(true) exitWith{};