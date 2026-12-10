// by Xeno

class XC_RscText
{
	type = CT_STATIC;
	idc = -1;
	style = ST_LEFT;
  
	x = 0.0;
	y = 0.0;
	w = 0.3;
	h = 0.03;
	sizeEx = 0.023;
  
	colorBackground[] = {0.5, 0.5, 0.5, 0.75};
	colorText[] = { 0, 0, 0, 1 };
	font = FontM;
  
	text = "";
};

// ####
class XD_ArtilleryDialog
{
	idd = 77899;
	movingEnable = true;
	controlsBackground[] = {XD_BackGround};
	onLoad = " ari_type=''";
	// ####
	objects[] = {};
  
	controls[] = 
	{
 		XD_CancelButton,
		XD_ArtiMapText,
		XD_Map,
		XD_SmokeButton,
		XD_FlareButton,
		XD_HEButton,
		XD_DPICMButton,
	};
	
	class XD_BackGround : RscPicture
	{
		x = 0.065; y = 0.05;
		w = 1.07; h = 0.85;
		text = "\ca\ui\data\ui_background_video_ca.paa";
	};
  
	// #### 
	class XD_CancelButton : RscGUIShortcutButton
	{
		x = 0.68; 
		y = 0.80; 
		w = 0.2; 
		h = 0.05; 
		text = "Cancel"; 
		action = " ari_type=''; closeDialog 0;";
	};
	class XD_SmokeButton : RscGUIShortcutButton
	{
		idc = 11004;
		color[] = { 0.3, 0.28, 1, 1 };
		x = 0.68; 
		y = 0.50; 
		w = 0.2; 
		h = 0.05; 
		text = "Fire Smoke"; 
		action = "ari_type = ""smoke""; closeDialog 0;";
	};
	class XD_FlareButton : XD_SmokeButton
	{
		idc = 11003;
		color[] = { 0, 1, 0, 1 };
		y = 0.40;  
		text = "Fire Flare"; 
		action = "ari_type = ""flare""; closeDialog 0;";
	};
	class XD_HEButton : XD_SmokeButton
	{
		idc = 11002;
		color[] = { 1, 1, 1, 1 };
		y = 0.20; 
		text = "Fire HE"; 
		action = "ari_type = ""he""; closeDialog 0;";
	};
	class XD_DPICMButton : XD_SmokeButton
	{
		idc = 11005;
		color[] = { 1, 0, 0, 1 }; 
		y = 0.30;
		text = "Fire DPICM"; 
		action = "ari_type = ""dpicm""; closeDialog 0;";
	};
	class XD_ArtiMapText : XC_RscText
	{
		x = 0.12;
		y = 0.12;
		w = 0.3;
		h = 0.1;
		colorBackground[] = {1, 1, 1, 0.0};
		colorText[] = { 1, 1, 1, 1 };
		text = "Select artillery target by map click:";
	};
	class XD_Map : RscMap
	{
		colorBackground[] = { 0.9, 0.9, 0.9, 0.9 };
		x = 0.12;
		y = 0.2;
		w = 0.52;
		h = 0.64;
		default = true;
		showCountourInterval = false;
	};
};
