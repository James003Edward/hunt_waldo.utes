if(not local Server) exitWith{};

_waldo = _this select 0;

removeAllWeapons _waldo;
_waldo setCaptive true;
_waldo allowFleeing 0.0;

_Houses = [[House1,7],[House2,4],[House3,4],[House4,4],[House5,1],[House6,0],[House7,0],[House8,0],[House9,2],[House10,0]];


_House=House1; _Slot=3;

/* setting Waldo to some particular positions makes him die. This is my workaround. */
While{_House == House1 && (round _Slot == 3 || round _Slot == 7)} do
{
	_i = random (count _Houses); _i = (ceil _i) - 1;
	_House = (_Houses select _i) select 0;
	_Slot = random ((_Houses select _i) select 1) + 1;
};

_waldo setPos (_House buildingPos _Slot);


if(true) exitWith{};