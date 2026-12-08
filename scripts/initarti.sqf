WaitUntil{Cleared_LZ && Cleared_Strelka};

{
	_x setPos [(getPos ARISPAWN select 0) + 20 - (random 40), (getPos ARISPAWN select 1) + 20 - (random 40), 0];
}foreach [Kan1,Kan2,Kan3,Kan4];

if(local player && (typeOf player) in LeaderSupportRoles) then
{
	arti_action = player addAction ["Call Artillery","scripts_by_Xeno\call_arti.sqf",[],-1,false];
};

if(true) exitWith{};