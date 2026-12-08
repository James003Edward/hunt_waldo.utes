hintSilent "HALO SUPPORT\nAVAILABLE";
PAPABEAR = [playerSide, "HQ"];
PAPABEAR sideChat format ["HALO AVAILABLE ON RADIO HOTEL %1", name player];
hint parseText format['<t size=''1.25'' color=''#00FFFF''>HALO AVAILABLE!</t>'];
_null = [] execVM "scripts\haloOperation.sqf";