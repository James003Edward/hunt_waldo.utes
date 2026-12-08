//////////////////////////////////////////////////////////////////
// weaponpool.sqf
//////////////////////////////////////////////////////////////////
MyWeaponPool=[];
MyMagazinePool=[];
Common_WeaponPool=[["M9",5],["M9SD",5],["M16A4_ACG",2],["DMR",2],["M4SPR",2],["M8_Sharpshooter",2],["m16a4",5],["M16A4_GL",5],["M4A1_RCO_GL",5],["M4A1",5],["M4A1_Aim",5],["G36C",5],["MP5SD",5],["MP5A5",5],["Mk_48",2],["M249",2],["M240",2],["M8_SAW",2],
	["Binocular",5],["NVGoggles",5],["Laserdesignator",3],["JAVELIN",3],["MetisLauncher",3],["M136",5],["SMAW",3]];
Common_MagazinePool=[["15Rnd_9x19_M9",30],["15Rnd_9x19_M9SD",30],["100Rnd_556x45_BetaCMag",30],["5Rnd_762x51_M24",30],["10Rnd_127x99_m107",30],["20Rnd_762x51_DMR",30],
	["200Rnd_556x45_M249",30],["30Rnd_556x45_StanagSD",30],["100Rnd_762x51_M240",30],["30Rnd_556x45_Stanag",30],
	["30Rnd_556x45_G36",30],["30Rnd_9x19_MP5SD",30],["30Rnd_9x19_MP5",30],["Stinger",30],["JAVELIN",30],["AT13",30],["M136",30],
	["Pipebomb",30],["TimeBomb",30],["SmokeShellPurple",30],["SmokeShell",30],["SmokeShellRed",30],["SmokeShellGreen",30],
	["SmokeShellYellow",30],["SmokeShellOrange",30],["Mine",30],["Handgrenade_West",30],["1Rnd_HE_M203",30], ["FlareWhite_M203",30],
	["FlareGreen_M203",30],["FlareRed_M203",30], ["FlareYellow_M203",30], ["1Rnd_Smoke_M203",30], ["1Rnd_SmokeRed_M203",30],
	["1Rnd_SmokeGreen_M203",30],["1Rnd_SmokeYellow_M203",30],["SMAW_HEAA",30],["SMAW_HEDP",30],["8Rnd_B_Beneli_74Slug",30],["8Rnd_B_Beneli_Pellets",30],
	["20Rnd_556x45_Stanag",30],["Laserbatteries",20]];
AT_WeaponPool=[["JAVELIN",5],["MetisLauncher",5],["M136",5],["SMAW",5],["M8_Sharpshooter",5]];
Marksman_WeaponPool=[["M16A4_ACG",5],["DMR",5],["M4SPR",5],["M8_Sharpshooter",5]];
AR_WeaponPool=[["Mk_48",5],["M249",5],["M240",5],["M8_SAW",5]];
Medic_WeaponPool=[["M4A1_AIM_SD_camo",5],["M4A1_HWS_GL_SD_Camo",5],["G36a",5],["m16a4_acg",5]];
Pilot_WeaponPool=[["G36a",5]];
Commander_WeaponPool=[["M16A4_ACG_GL",5],["m8_compact",5],["Laserdesignator",5]];
Sniper_WeaponPool=[["M8_Sharpshooter",5],["M24",5],["M107",5],["M4SPR",5],["M40A3",5],["DMR",5],["Laserdesignator",5]];
Pionier_WeaponPool=[["M4A1_AIM_SD_camo",5],["M4A1_HWS_GL_SD_Camo",5],["G36a",5],["M16A4_ACG",5],["M1014",5]];
SL_WeaponPool=[["Stinger",5],["M4A1_Aim_camo",5],["m8_carbine",5],["m8_carbineGL",5],["m8_compact",5],["Laserdesignator",5]];
