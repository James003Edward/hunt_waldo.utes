if (isDedicated) exitWith {};

waitUntil {!isNil {player}};
waitUntil {player == player};

private ["_briefingLoaded"];
_briefingLoaded = player getVariable "hunt_waldo_briefing_loaded";
if (isNil "_briefingLoaded") then {_briefingLoaded = false;};
if (_briefingLoaded) exitWith {};

player setVariable ["hunt_waldo_briefing_loaded", true];

player createDiaryRecord["Diary", ["Miscellaneous",
	"Special thanks to: Xeno for the scripts he wrote and which I was so free to use, Mr-Murray for his gravedigger script and
	Alex.Sworn for his manual.
	"]
];
player createDiaryRecord["Diary", ["Miscellaneous",
	"An extended version for chernarus will follow.
	"]
];
player createDiaryRecord["Diary", ["Miscellaneous",
	"Thanks for Playing, I appreciate bugreports or suggestions. Visit our forum.
	"]
];
player createDiaryRecord["Diary", ["Miscellaneous",
	"In case you edit this mission please change designer name and version number.
	"]
];
player createDiaryRecord["Diary", ["Miscellaneous",
	"Modules used: Weather, Garbage Collector
	"]
];
player createDiaryRecord["Diary", ["Miscellaneous",
	"Mission made by Bon_Inf*, 10th-community.com
	"]
];
player createDiaryRecord["Diary", ["Miscellaneous",""]];

// --------- Mission notes ----------
player createDiaryRecord["Diary", ["Notes",
	"Chopper Spawntime: 30 seconds; HMMWV Spawntime: 5 minutes; LAV Spawntime: 7.5 minutes
	"]
];
player createDiaryRecord["Diary", ["Notes",
	"Choppers can be repaired at the Vehicle Service.
	"]
];
player createDiaryRecord["Diary", ["Notes",
	"Radio towers can be destroyed only by satchel charges.
	"]
];
player createDiaryRecord["Diary", ["Notes",
	"Once the airfield is conquered, both the T90 will be unlocked - DONT SHOOT THEM, they are unmanned.
	"]
];
player createDiaryRecord["Diary", ["Notes",
	"After the LZ and Strelka are cleared, officers, squad leaders, and team leaders can request artillery fire missions all 25 minutes.
	"]
];
player createDiaryRecord["Diary", ["Notes",
	"On the carrier you have access to special weapons (dependent on which class you are playing).
	Request your pilot to bring you to the carrier during the mission, so you can rearm there.
	Once your team has a respawn point your special weapons will be available there, too.
	"]
];
player createDiaryRecord["Diary", ["Notes",
	"Never leave a helicopter but on the carrier. It wont respawn until it is destroyed.
	"]
];
player createDiaryRecord["Diary", ["Notes",
	"The chopper can lift your technicals placed on the carrier. Flying skills are recommended for this mission.
	"]
];
player createDiaryRecord["Diary", ["Notes",
	"Everyone will respawn on the carrier. Since Strelka is cleared the pilot can load a supply box on the carrier,
	drop it wherever it is appropriate. Near the dropped box let a squad leader, team leader, or engineer build your new respawn point.
	"]
];
player createDiaryRecord["Diary", ["Notes",""]];

// --------- Mission help ----------
player createDiaryRecord["Diary", ["Help",
	"Tips:
	- Use your radio menu for mission support options.
	- Officers, squad leaders, and team leaders can call artillery after LZ and Strelka are cleared.
	- Squad leaders, team leaders, and engineers can build respawn points near the dropped supply box.
	- Keep helicopters on the carrier when not in use.
	"]
];
player createDiaryRecord["Diary", ["Help",""]];

// --------- Mission assets ----------
player createDiaryRecord["Diary", ["Assets",
	"Available assets:
	- LHD carrier start and carrier respawn
	- Transport/support helicopters and vehicle service
	- Artillery support for officers, squad leaders, and team leaders after progression objectives
	- Buildable respawn support for squad leaders, team leaders, and engineers
	"]
];
player createDiaryRecord["Diary", ["Assets",""]];



// --------- Mission briefing ----------
player createDiaryRecord["Diary", ["Briefing","Watch the tasks, they will update due to your mission. Read the notes for further information."]];
player createDiaryRecord["Diary", ["Briefing","5. Once you've found Waldo, bring him to the LHD. ALIVE!"]];
player createDiaryRecord["Diary", ["Briefing","4. Make your way to Kameny, and search for Waldo, the commander who is in charge of all of the opposition."]];
player createDiaryRecord["Diary", ["Briefing","3. Conquer the airfield."]];
player createDiaryRecord["Diary", ["Briefing","2. Clear Strelka, destroy its Radar tower."]];
player createDiaryRecord["Diary", ["Briefing","1. Start as USMC from the LHD. Clear the LZ on Utes so you can securely land on the island."]];


if(true) exitWith{};