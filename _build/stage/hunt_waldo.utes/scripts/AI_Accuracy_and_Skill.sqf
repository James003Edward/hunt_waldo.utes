
/*
AI_Accuracy_and_Skill
by Gunter Severloh
=====================================================================
This script lets you control how smart and accurate the AI will be
for each faction side in your mission. You can make BLUFOR, OPFOR and
Independent soldiers easier or harder.

Each side has two settings:
  Difficulty   How well soldiers spot you, react, take cover, work
               as a squad and hold their ground under fire.
			   
  Accuracy     How close their shots land to where they aim, which
               decides how often you actually get hit.

The settings are applied to every AI soldier at mission start and
to any AI that spawns later, so units placed by Zeus,
reinforcements and scripts that spawn units are covered too. Players and
civilians are never changed. It works in singleplayer, multiplayer
and on dedicated servers.

Installation:
1. Move the script: AI_Accuracy_and_Skill.sqf into your mission folder, same location as the mission.sqm
2. Copy/paste the following code into your mission's init.sqf to call the script:
   [] execVM "scripts\AI_Accuracy_and_Skill.sqf";
3. Optional mission parameter preset:
   Set GNT_aiFriendlyPreset and GNT_aiEnemyPreset before starting this script.
   0 = Easy, 1 = Normal, 2 = Hard, 3 = Very Hard.

SUGGESTED VALUES
=====================================================================
Preset        Difficulty    Accuracy    What to expect
---------------------------------------------------------------------
Very Easy        0.1           0.1      Slow, half blind, panics
Easy             0.3           0.2      Slow to react, misses a lot
Normal           0.5           0.3      Fair fight, standard Arma
Hard             0.7           0.5      Alert, punishes mistakes
Very Hard        0.9           0.8      Spots you fast, lethal aim
Maximum          1.0           1.0      Near perfect, very deadly
=====================================================================
These presets are suggestions, not official Arma values, the numbers
set here are not the final numbers the AI would use. The game also
scales them by the AI Skill and AI Precision settings in the
difficulty menu (or the server's difficulty settings in multiplayer).
The same script will feel easier on Recruit and harder on Veteran.
The chart above is based on the default Regular difficulty.

WHAT THE TWO SETTINGS DO
=====================================================================
Difficulty (general skill)
==========================
These control how the soldier thinks and reacts:
  spotDistance   - How far away he can see and recognize you
  spotTime       - How quickly he reacts once he notices you
  courage        - How long he holds his ground before he falls back
                   or runs away under fire
  reloadSpeed    - How fast he reloads and switches weapons
  commanding     - How fast a squad leader passes enemy positions to
                   his men and gives orders
  general        - Overall decision making, such as using cover,
                   moving and choosing targets
  aimingShake    - How steady he holds his weapon
  aimingSpeed    - How fast he turns and brings his weapon onto you

Accuracy (aimingAccuracy)
=========================
Set after the difficulty, so it overrides only this one sub skill.
It controls how close his shots land to where he is aiming. This is
the setting that decides how often you get hit, which is why it is
usually set lower than difficulty.

The difficulty menu's AI Skill slider scales the thinking sub skills.
The AI Precision slider scales aimingAccuracy, aimingShake and
aimingSpeed.


HOW SOLDIERS BEHAVE AT DIFFERENT DIFFICULTY LEVELS
=====================================================================
Low (0.0 to 0.3)
================
They only notice you at short range or when you shoot near them, and
they take several seconds to react. Squads are slow to share where
you are, so one soldier can be fighting you while the rest stand
around. They break and retreat quickly when taking losses and are
slow to reload.

Medium (0.4 to 0.6)
===================
Standard Arma behavior. They spot you at normal combat ranges, react
in a second or two, take cover, return fire and call out your
position to the squad. They hold their ground under fire for a
reasonable time before falling back.

High (0.7 to 1.0)
=================
They spot you from far away, even when you are partly hidden, and
react almost instantly. Squads share your position fast and move to
flank, they rarely retreat, reload quickly and turn onto targets very
fast. Combined with high accuracy they will often hit you before you
see them.


EXTREME VALUES (useful for testing and demonstrations)
=====================================================================
Accuracy 0.0
============
The worst aim a script can give them, at long range most of their
shots miss. At close range they can still hit you, because even poor
aim lands on a nearby target, and bursts of automatic fire make up
for bad aim.

Accuracy 1.0
============
Shots land almost exactly where they aim, at most ranges they will
hit you with nearly every shot once they are on target.

Difficulty 0.0
==============
Slow to notice you at a distance and slow to react, they will still
spot you quickly if you shoot or move close to them, and the squad
still shares your position.

Difficulty 1.0
===============
They notice you at long range, react instantly, never give up and
coordinate as a squad.

Difficulty 1.0 with Accuracy 0.0
================================
A good demonstration of how the two settings differ, they spot you
quickly and react fast, but most of their shots miss.

Difficulty 0.0 with Accuracy 1.0
================================
They are slow to notice you, but once they do start shooting, the
shots are dangerous.
*/

private ["_bluforDifficulty", "_bluforAccuracy", "_opforDifficulty", "_opforAccuracy", "_independentDifficulty", "_independentAccuracy", "_difficulty", "_accuracy", "_friendlyDifficulty", "_friendlyAccuracy", "_enemyDifficulty", "_enemyAccuracy", "_friendlyLevelPreset", "_enemyLevelPreset", "_skillSet"];

_friendlyLevelPreset = 2;
if !(isNil "GNT_aiFriendlyPreset") then {
	_friendlyLevelPreset = GNT_aiFriendlyPreset;
};

switch (_friendlyLevelPreset) do {
	case 0: {
		_difficulty = 0.3;
		_accuracy = 0.2;
	};
	case 1: {
		_difficulty = 0.5;
		_accuracy = 0.3;
	};
	case 2: {
		_difficulty = 0.7;
		_accuracy = 0.5;
	};
	case 3: {
		_difficulty = 0.9;
		_accuracy = 0.8;
	};
	default {
		_difficulty = 0.5;
		_accuracy = 0.3;
	};
};

_friendlyDifficulty = _difficulty;
_friendlyAccuracy = _accuracy;

_enemyLevelPreset = 2;
if !(isNil "GNT_aiEnemyPreset") then {
	_enemyLevelPreset = GNT_aiEnemyPreset;
};

switch (_enemyLevelPreset) do {
	case 0: {
		_difficulty = 0.3;
		_accuracy = 0.2;
	};
	case 1: {
		_difficulty = 0.5;
		_accuracy = 0.3;
	};
	case 2: {
		_difficulty = 0.7;
		_accuracy = 0.5;
	};
	case 3: {
		_difficulty = 0.9;
		_accuracy = 0.8;
	};
	default {
		_difficulty = 0.5;
		_accuracy = 0.3;
	};
};

_enemyDifficulty = _difficulty;
_enemyAccuracy = _accuracy;

_bluforDifficulty = _friendlyDifficulty;
_bluforAccuracy = _friendlyAccuracy;
_opforDifficulty = _enemyDifficulty;
_opforAccuracy = _enemyAccuracy;
_independentDifficulty = _enemyDifficulty;
_independentAccuracy = _enemyAccuracy;
GNT_aiWestDifficulty = _bluforDifficulty;
GNT_aiWestAccuracy = _bluforAccuracy;
GNT_aiEastDifficulty = _opforDifficulty;
GNT_aiEastAccuracy = _opforAccuracy;
GNT_aiResistanceDifficulty = _independentDifficulty;
GNT_aiResistanceAccuracy = _independentAccuracy;

GNT_fnc_collectAIUnits = {
	private ["_unitList", "_groupUnits"];
	_unitList = [];
	{
		_groupUnits = units _x;
		if ((typeName _groupUnits) == "ARRAY") then {
			_unitList = _unitList + _groupUnits;
		};
	} forEach allGroups;
	_unitList
};

GNT_fnc_applyAISkill = {
	private ["_skillSet", "_unitList"];
	_unitList = [] call GNT_fnc_collectAIUnits;
	{
		if (!isPlayer _x && local _x) then {
			_skillSet = _x getVariable "GNT_skillSet";
			if (isNil "_skillSet") then {
				_skillSet = false;
			};

			if (!_skillSet) then {
				switch (side _x) do {
					case west: {
						_x setSkill GNT_aiWestDifficulty;
						_x setSkill ["aimingAccuracy", GNT_aiWestAccuracy];
					};
					case east: {
						_x setSkill GNT_aiEastDifficulty;
						_x setSkill ["aimingAccuracy", GNT_aiEastAccuracy];
					};
					case resistance: {
						_x setSkill GNT_aiResistanceDifficulty;
						_x setSkill ["aimingAccuracy", GNT_aiResistanceAccuracy];
					};
				};
				_x setVariable ["GNT_skillSet", true];
			};
		};
	} forEach _unitList;
};

while {true} do {
	[] call GNT_fnc_applyAISkill;
	sleep 10;
};
