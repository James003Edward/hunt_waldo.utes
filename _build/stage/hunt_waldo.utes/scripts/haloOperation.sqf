// haloOperation.sqf //
if (!isNil "trg8") then { deleteVehicle trg8; };
if (isNil "Halo_Check_Group") then { Halo_Check_Group = false; };
Halo_Operation = {

	if (Halo_Check_Group) then {

		Halo_Check_Group = false; publicVariable "Halo_Check_Group"; 
		hintSilent "GROUP HALO\nON";
		PAPABEAR = [playerSide, "HQ"];
		PAPABEAR sideChat format ["GROUP HALO AVAILABLE ON RADIO HOTEL %1", name player];
		hint parseText format['<t size=''1.25'' color=''#00FFFF''>GROUP HALO<br/>AVAILABLE!</t>'];
		uisleep 2; 
		hintSilent ""; 
		execVM "scripts\HaloGroup.sqf";
		trg8 setTriggerText "PLAYER HALO";	
		8 setRadioMsg "PLAYER HALO";

	} else {

		Halo_Check_Group = true; publicVariable "Halo_Check_Group";  
		hintSilent "PLAYER HALO\nON";
		PAPABEAR = [playerSide, "HQ"];
		PAPABEAR sideChat format ["PLAYER HALO AVAILABLE ON RADIO HOTEL %1", name player];
		hint parseText format['<t size=''1.25'' color=''#00FFFF''>PLAYER HALO<br/>AVAILABLE!</t>'];
		uisleep 2; 
		hintSilent "";
		execVM "scripts\HaloPlayer.sqf";
		trg8 setTriggerText "GROUP HALO";
		8 setRadioMsg "GROUP HALO";
	};
};
[] spawn {
	trg8=createTrigger["EmptyDetector",[0,0,0]];
	trg8 setTriggerActivation["Hotel","PRESENT",true];
	trg8 setTriggerStatements["this","0 spawn Halo_Operation;",""];
	trg8 setTriggerText "HALO OPERATION";
	8 setRadioMsg "HALO OPERATION";
};
