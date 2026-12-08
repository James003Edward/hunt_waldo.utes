//----------------------------------------------------------------------
// Script for countdown of Nuclear explosion
//
// 
// Example nul = [nukePos,1,true,480,false,true,20] execvm "lk\nuke\nuke_countdown.sqf";
//
// Made by Khalashnikovf
//----------------------------------------------------------------------


private ["_pos","_t","_kT","_s","_m","_h","_earlier","_trig","_Incoming","_fC"];

_pos = _this select 0;															// Position of Nuke Blast
_kT = if (count _this > 1) then {_this select 1} else {1};						// Power of Nuke in kT
_Incoming = if (count _this > 2) then {_this select 2} else {false};			// Will nuke comes from the Sky?
_t = if (count _this > 3) then {_this select 3} else {0};						// Countdown
_fC = if (count _this > 4) then {_this select 4} else {true};						// Fallout					
_playersInvicibility = if (count _this > 5) then {_this select 5} else {false}; // Is player Independet of blast?
prelaunch = if (count _this > 6) then {_this select 6} else {false};			// Random trigger of Countdown?
PreTime = if (count _this > 7) then {_this select 7} else {5};					// Spread of random launch

if (_incoming) then {prelaunch = false;}; // Random prelauch has to be forced to false

_s = 0; _zh = 0;
_m = 0; _zm = 0;
_h = 0; _zs = 0;
_earlier = false;

if (_t < 60) then
	{
	_s = _t;
	};

if (_t >= 60) then
	{
	_m = floor(_t / 60);
	_s = _t - 60*_m;
	if (_m >= 60) then
		{
		_h = floor(_m / 60);
		_m = _m - 60*_h;
		};
	};

if (_h < 10) then {_zh = "0";} else {_zh = "";};
if (_m < 10) then {_zm = "0";} else {_zm = "";};
if (_s < 10) then {_zs = "0";} else {_zs = "";};

if (_t == 0 and _Incoming) then {[_pos,_kT,_playersInvicibility,_fC] spawn IncomingPreLoad;};

if (_t > 0) then
{

if (_s < 16 and _m == 0 and _h == 0 and _Incoming) then {_t = 16; _s = 16;};

hintSilent parseText format ["<t color='#ff3300' size='2.0' shadow='1' shadowColor='#000000' align='center'>%1%2:%3%4:%5%6</t>",_zh,_h,_zm,_m,_zs,_s];

while {_t > 0} do
{
	if (_s == 0) then
	{
		_s = 60;
		_m = _m - 1;
		if (_m <= 0 and _h > 0) then {_m = 59; _h = _h - 1;};
	};

	_s = _s - 1;
	_t = _t - 1;

	if (_h < 10) then {_zh = "0";} else {_zh = "";};
	if (_m < 10) then {_zm = "0";} else {_zm = "";};
	if (_s < 10) then {_zs = "0";} else {_zs = "";};

	sleep 1;
	hintSilent parseText format ["<t color='#ff3300' size='2.0' shadow='1' shadowColor='#000000' align='center'>%1%2:%3%4:%5%6</t>",_zh,_h,_zm,_m,_zs,_s];

	if (_Incoming and _t <= 16 and !_earlier) then
	{
	[_pos,_kT,_playersInvicibility,_fC] spawn IncomingPreLoad;
	_earlier = true;
	};
	
// random launch of Nuke earlier than after countdown	
	_trig = random ceil (PreTime*8);
	if (_t < PreTime and _trig > 0 and _trig < 3 and !_earlier and prelaunch) then
	{
	[_pos,_kT,_playersInvicibility] spawn NukePreLoad;
	_earlier = true; _t = 0;
	};
//---------------------------------------------------	
};

if (prelaunch) then {delay = ceil random (PreTime);};

while { _t < delay} do {
hintSilent parseText format ["<t color='#ff3300' size='2.0' shadow='1' shadowColor='#000000' align='center'>%1%2:%3%4:%5%6</t>",_zh,_h,_zm,_m,_zs,_s];
sleep 0.2;
hintSilent parseText format ["<t color='#ffaa00' size='2.0' shadow='1' shadowColor='#000000' align='center'>%1%2:%3%4:%5%6</t>",_zh,_h,_zm,_m,_zs,_s];
sleep 0.2;
_t = _t + 0.4;
};
};


if (!_earlier and !_Incoming) then {
[_pos,_kT,_playersInvicibility,_fC] spawn NukePreLoad;


};