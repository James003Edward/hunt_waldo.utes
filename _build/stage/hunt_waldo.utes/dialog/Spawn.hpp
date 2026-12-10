
class SpawnDialog {
	idd = 10090;
	movingEnable = false; 
	controlsBackground[] = { SP_BG };
	objects[] = {};
	controls[] = { BasePicture, FOPPicture,/* D_Map,*/ BaseButton, FOPButton};

	class SP_BG : RscBackground {
		idc = 10091; 
		colorBackground[] = { 0, 0, 0, 0.9 };
		colorText[] = { 0, 0, 0, 1 };
	}; 

	class BasePicture : RscPicture {
		idc = 10092;
		x = 0.0; y = 0.2;
		w = 0.4; h = 0.4;
		text = "dialog\images\Base.paa";
	}; 

	class FOPPicture : RscPicture {
		idc = 10093;
		x = 0.6; y = 0.2;
		w = 0.4; h = 0.4;
		text = "dialog\images\FOP.paa";
	}; 
	
	class BaseButton : RscButton {
		idc = 10094;
		x = 0.1;
		y = 0.7;
		w = 0.18;
		h = 0.07;
		text = "Spawn@Base";
		action = "player setPosASL [(getPos Base) select 0,(getPos Base) select 1,15.9]; closeDialog 0;";
	};

	class FOPButton : RscButton {
		idc = 10095;
		x = 0.7;
		y = 0.7;
		w = 0.18;
		h = 0.07;
		text = "Spawn@FOP";
		action = "closeDialog 0;";
	};

	class D_Map : RscMap
	{
		idc = 10096;
		colorBackground[] = { 0.9, 0.9, 0.9, 0.9 };
		x = 0.1;
		y = 0.1;
		w = 0.9;
		h = 0.64;
		default = true;
		showCountourInterval = false;
	};
};