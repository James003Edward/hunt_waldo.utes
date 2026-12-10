if(droplock) exitWith{};

_unit = _this select 0;
_startpos = getPos _unit;
_time = time;

if((not Cleared_Airfield) && ((getPos _unit) select 1) > ((getPos BuildBound1) select 1)) exitWith{hintSilent "Too far to deploy."};
if((not Cleared_Kameny) && ((getPos _unit ) select 1) > ((getPos BuildBound2) select 1)) exitWith{hintSilent "Too far to deploy."};

if(Support_Loaded==0) exitWith{hint "Nothing to deploy."};
if((_startpos select 2)>5) exitWith{hint "Too High to deploy."};

droplock=true;
hintSilent "5 seconds. Keep it easy dude.";
WaitUntil{time>_time+5 || ((getPos _unit) distance _startpos)>5 || ((getPos _unit) select 2)>5};
if(((getPos _unit) distance _startpos)>5) exitWith{hintSilent "Too fast. Try again."; droplock=false};
if(((getPos _unit) select 2)>5) exitWith{hintSilent "Too High to deploy."; droplock=false};

_pos = (getPos _unit);

_box = SupportBoxType createVehicle _pos;
Support_Loaded = Support_Loaded-1; publicVariable "Support_Loaded";
if(Support_Loaded==0) then
	{
		PosCoin = (getPos _box);
		publicVariable "PosCoin";
		CoinTrigger setPos PosCoin;
		COIN setPos PosCoin;
	};
hint "DEPLOYED.";
droplock=false;
supportreload_lock=true; publicVariable "supportreload_lock";
if(Support_Loaded<1) then{_unit removeAction Drop};

exit;