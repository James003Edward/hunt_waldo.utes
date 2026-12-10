disableSerialization;
_display = (_this select 0) select 0;

sliderSetRange [10210,500,10000];
sliderSetPosition [10210,vpos];

while {dialog} do {
	vpos = (sliderPosition 10210);
	setviewdistance vpos;
	ctrlSetText [10202, format["Viewdistance %1m",(round vpos)]];
	if(GrassLayerchanged) then{
		switch GrassLayer do {
			case 0 : {setTerrainGrid 50};
			case 1 : {setTerrainGrid 25};
			case 2 : {setTerrainGrid 12.5};
			case 3 : {setTerrainGrid 6.25};
			case 4 : {setTerrainGrid 3.125};
		};
	GrassLayerChanged = false;
	};
	sleep 0.01;
};