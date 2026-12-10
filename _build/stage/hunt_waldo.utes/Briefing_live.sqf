_objective = _this select 0;

if(_objective == "Kameny") then
{
	if(isNil "obj6") then
	{
		obj6 = player createSimpleTask["Bring Waldo to LHD"];
		obj6 setSimpleTaskDescription["Waldo must be hidden in one of the buildings in the town of Kameny. Find him and extract him to our LHD.","4. Find Waldo","find Waldo"];
		obj6 setSimpleTaskDestination (getMarkerPos "ClearKameny");
	};

	if !(isNil "obj5") then {obj5 setTaskState "SUCCEEDED";};
};

if(_objective == "Airfield") then
{
	if(isNil "obj5") then
	{
		obj5 = player createSimpleTask["Clear Kameny"];
		obj5 setSimpleTaskDescription["Clear Kameny of enemy units. As soon as Kameny falls, it should be easy to detect Waldo to bring him to the LHD.","3. Clear Kameny","clear Kameny"];
		obj5 setSimpleTaskDestination (getMarkerPos "ClearKameny");
	};
	
	if(isNil "obj4") then
	{
		obj4 = player createSimpleTask["Destroy Radar"];
		obj4 setSimpleTaskDescription["Destroy the second radar, then enemy reinforcements will take longer to arrive.","3.a (OPTIONAL) Destroy Radar","destroy Radar"];
		obj4 setSimpleTaskDestination (getMarkerPos "DestroyRadar2");
	};
	if(Radio2Down && !(isNil "obj4")) then {obj4 setTaskState "SUCCEEDED";};

	if !(isNil "obj3") then {obj3 setTaskState "SUCCEEDED";};
};

if(_objective == "Strelka") then
{
	if(isNil "obj3") then
	{
		obj3 = player createSimpleTask["Conquer the airfield"];
		obj3 setSimpleTaskDescription["Conquer the airfield.","2. Conquer the airfield","conquer Airfield"];
		obj3 setSimpleTaskDestination (getMarkerPos "ClearAirfield");
	};

	if !(isNil "obj1") then {obj1 setTaskState "SUCCEEDED";};
	if !(isNil "obj2") then {obj2 setTaskState "SUCCEEDED";};
};

if(_objective == "Start") then
{
	if(isNil "obj1") then
	{
		obj1 = player createSimpleTask["Clear LZ"];
		obj1 setSimpleTaskDescription["Clear the LZ so that the pilot can land safely and support the troops with technicals.","0. Clear LZ","clear LZ"];
		obj1 setSimpleTaskDestination (getMarkerPos "ClearLZ");
	};

	if(isNil "obj2") then
	{
		obj2 = player createSimpleTask["Clear Strelka"];
		obj2 setSimpleTaskDescription["Clear Strelka of enemies. Destroy the radar to weak enemy reinforcements.","1. Clear Strelka, destroy radio","clear Strelka"];
		obj2 setSimpleTaskDestination (getMarkerPos "Clear_Strelka");
	};
};

if(true) exitWith{};