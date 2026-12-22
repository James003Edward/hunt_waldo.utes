if (isDedicated) exitWith {};

waitUntil {!isNull player};

if !(isNil "XFIRE_A2MusicStarted") then {
	if (XFIRE_A2MusicStarted) exitWith {};
};

XFIRE_A2MusicStarted = true;
XFIRE_A2MusicSkipRequested = false;
XFIRE_A2CurrentTrack = "";
XFIRE_A2CurrentTrackName = "";
XFIRE_A2NextTrack = "";
XFIRE_A2NextTrackName = "";
XFIRE_A2PlaybackHistory = [];
XFIRE_A2HistoryIndex = -1;
XFIRE_A2PendingDirection = 0;
XFIRE_A2MusicEnabled = true;
XFIRE_A2MusicVolume = 0.65;

XFIRE_A2ShowMusicInfo = {
	private ["_header", "_primary", "_secondary", "_text"];

	_header = "";
	_primary = "";
	_secondary = "";

	if ((count _this) > 0) then {_header = _this select 0;};
	if ((count _this) > 1) then {_primary = _this select 1;};
	if ((count _this) > 2) then {_secondary = _this select 2;};

	if (_secondary == "") then {
		_text = format [
			"<t align='center' color='#D7E7FF'>%1</t><br/><t align='center' color='#FFFFFF'>%2</t>",
			_header,
			_primary
		];
	} else {
		_text = format [
			"<t align='center' color='#D7E7FF'>%1</t><br/><t align='center' color='#FFFFFF'>%2</t><br/><t align='center' color='#B8C6D9'>%3</t>",
			_header,
			_primary,
			_secondary
		];
	};

	hintSilent parseText _text;
};

XFIRE_A2RequestSkip = {
	private ["_nextClass", "_nextName"];

	XFIRE_A2PendingDirection = 1;
	XFIRE_A2MusicSkipRequested = true;

	_nextClass = XFIRE_A2NextTrack;
	_nextName = XFIRE_A2NextTrackName;
	if (_nextName == "") then {
		_nextName = "Unknown";
	};
	if (_nextClass == "") then {
		_nextClass = "Unknown class";
	};

	[
		"Skipping to next track",
		_nextName,
		format ["Class: %1", _nextClass]
	] call XFIRE_A2ShowMusicInfo;
};

XFIRE_A2RequestPrevious = {
	private ["_history", "_historyIndex", "_previousClass", "_previousTrackData", "_previousName"];

	_history = XFIRE_A2PlaybackHistory;
	_historyIndex = XFIRE_A2HistoryIndex;

	if ((_historyIndex <= 0) || ((count _history) < 2)) exitWith {
		[
			"Previous track unavailable",
			"No earlier song in history"
		] call XFIRE_A2ShowMusicInfo;
	};

	_previousTrackData = _history select (_historyIndex - 1);
	_previousClass = _previousTrackData select 0;
	_previousName = _previousTrackData select 1;
	if (_previousName == "") then {
		_previousName = "Unknown";
	};
	if (_previousClass == "") then {
		_previousClass = "Unknown class";
	};

	XFIRE_A2PendingDirection = -1;
	XFIRE_A2MusicSkipRequested = true;

	[
		"Returning to previous track",
		_previousName,
		format ["Class: %1", _previousClass]
	] call XFIRE_A2ShowMusicInfo;
};

XFIRE_A2ApplyVolume = {
	private ["_volume", "_fadeTime"];

	_volume = XFIRE_A2MusicVolume;
	_fadeTime = 1;

	if ((count _this) > 0) then {_volume = _this select 0;};
	if ((count _this) > 1) then {_fadeTime = _this select 1;};

	if (_volume < 0) then {_volume = 0;};
	if (_volume > 1) then {_volume = 1;};

	XFIRE_A2MusicVolume = _volume;
	_fadeTime fadeMusic _volume;

	_volume
};

XFIRE_A2MusicOn = {
	XFIRE_A2MusicEnabled = true;
	[(XFIRE_A2MusicVolume), 1] call XFIRE_A2ApplyVolume;

	[
		"Music On",
		format ["Volume %1%2", round (XFIRE_A2MusicVolume * 100), "%"]
	] call XFIRE_A2ShowMusicInfo;
};

XFIRE_A2MusicOff = {
	XFIRE_A2MusicEnabled = false;
	XFIRE_A2MusicSkipRequested = true;
	XFIRE_A2PendingDirection = 0;

	[] spawn {
		1 fadeMusic 0;
		sleep 1;
		playMusic "";
	};

	[
		"Music Off",
		"Playback stopped"
	] call XFIRE_A2ShowMusicInfo;
};

XFIRE_A2VolumeUp = {
	private ["_volume"];

	_volume = XFIRE_A2MusicVolume + 0.1;
	_volume = [_volume, 1] call XFIRE_A2ApplyVolume;

	[
		"Music Volume",
		format ["%1%2", round (_volume * 100), "%"]
	] call XFIRE_A2ShowMusicInfo;
};

XFIRE_A2VolumeDown = {
	private ["_volume"];

	_volume = XFIRE_A2MusicVolume - 0.1;
	_volume = [_volume, 1] call XFIRE_A2ApplyVolume;

	[
		"Music Volume",
		format ["%1%2", round (_volume * 100), "%"]
	] call XFIRE_A2ShowMusicInfo;
};

XFIRE_A2Shuffle = {
	private ["_pool", "_result", "_index", "_newPool", "_i"];

	_pool = +(_this select 0);
	_result = [];

	while {(count _pool) > 0} do {
		_index = floor (random (count _pool));
		_result set [count _result, _pool select _index];

		_newPool = [];
		for "_i" from 0 to ((count _pool) - 1) do {
			if (_i != _index) then {
				_newPool set [count _newPool, _pool select _i];
			};
		};

		_pool = _newPool;
	};

	_result
};

[] spawn {
	private [
		"_candidates",
		"_playlist",
		"_queue",
		"_nextQueue",
		"_queueIndex",
		"_x",
		"_history",
		"_historyIndex",
		"_requestedDirection",
		"_track",
		"_trackName",
		"_trackInfo",
		"_trackData",
		"_cfg",
		"_nextTrack",
		"_nextTrackName",
		"_nextTrackInfo",
		"_nextTrackData",
		"_nextCfg",
		"_duration",
		"_gap",
		"_targetVolume",
		"_endTime",
		"_gapEndTime",
		"_skipRequested",
		"_musicEnabled"
	];
/* 
	_candidates = [
		"EP1_Track01",
		"EP1_Track01D",
		"EP1_Track02",
		"EP1_Track03",
		"EP1_Track03D",
		"EP1_Track04",
		"EP1_Track05",
		"EP1_Track06",
		"EP1_Track07",
		"EP1_Track07D",
		"EP1_Track08",
		"EP1_Track09",
		"EP1_Track10",
		"EP1_Track11",
		"EP1_Track12",
		"EP1_Track13",
		"EP1_Track13D1",
		"EP1_Track13D2",
		"EP1_Track13V",
		"EP1_Track14",
		"EP1_Track15"
	];
 */
/*  
	_candidates = [
		"PMC_Track01",
		"PMC_Track02",
		"PMC_Track03",
		"PMC_Track04",
		"PMC_Track05",
		"PMC_Track06"
	];
 */
/* 
 	_candidates = [
		"BAF_Track01",
		"BAF_Track02",
		"BAF_Track03",
		"BAF_Track04",
		"BAF_Track05",
		"BAF_Track06"
	];
 */

 	_candidates = [
		"Track01_Dead_Forest",
		"Track02_Insertion",
		"Track03_First_To_Fight",
		"Track04_Reinforcements",
		"Track05_Warpath",
		"Track06_Abandoned_Battlespace",
		"Track07_Last_Men_Standing",
		"Track08_Harvest_Red",
		"Track09_Movement_To_Contact",
		"Track10_Logistics",
		"Track11_Large_Scale_Assault",
		"Track12_The_Movement",
		"Track13_Sharping_Knives",
		"Track14_Close_Quarter_Combat",
		"Track15_Morning_Sortie",
		"Track16_Valentine",
		"Track17_Marauder_Song",
		"Track18_Ghost_Waltz",
		"Track19_Debriefing",
		"Track20_Badlands",
		"Track21_Rise_Of_The_Fallen",
		"Track22_Chernarussian_Anthem",
		"Track26_Organ_Works",
		"Track27_Killing_Machines",
		"Ambient01_Cold_Wind",
		"Ambient02_Vague_Shapes",
		"Ambient03_Indian_Summer",
		"Ambient04_Electronic_Warfare",
		"Ambient05_Cobalt",
		"Ambient06_Khe_Sanh_Riff",
		"Ambient07_Manhattan",
		"Ambient08_Reforger",
		"Short01_Defcon_Three",
		"ToWar",
		"AllHelllBreaksLoose",
		"Fallout",
		"Defcon",
		"Wasteland",
		"SkyNet",
		"MAD"
	];

	_playlist = [];
	{
		if (isClass (configFile >> "CfgMusic" >> _x)) then {
			_playlist set [count _playlist, _x];
		};
	} forEach _candidates;

	if ((count _playlist) == 0) exitWith {
		diag_log "[XFIRE_A2Music] No matching ArmA 2 / OA / CUP music classes found in CfgMusic.";
		XFIRE_A2MusicStarted = false;
	};

	diag_log format ["[XFIRE_A2Music] Loaded %1 music tracks.", count _playlist];

	_queue = [_playlist] call XFIRE_A2Shuffle;
	_nextQueue = [_playlist] call XFIRE_A2Shuffle;
	_queueIndex = 0;

	sleep 45;
	[(XFIRE_A2MusicVolume), 3] call XFIRE_A2ApplyVolume;

	while {true} do {
		if (isNull player) then {
			sleep 1;
		} else {
			if (!alive player) then {
				XFIRE_A2MusicSkipRequested = false;
				XFIRE_A2PendingDirection = 0;
				sleep 10;
			} else {
				if (!XFIRE_A2MusicEnabled) then {
					sleep 1;
				} else {
					_history = XFIRE_A2PlaybackHistory;
					_historyIndex = XFIRE_A2HistoryIndex;
					_requestedDirection = XFIRE_A2PendingDirection;
					_track = "";
					_trackName = "";

					if ((_requestedDirection < 0) && (_historyIndex > 0)) then {
						_historyIndex = _historyIndex - 1;
						_trackData = _history select _historyIndex;
						_track = _trackData select 0;
						_trackName = _trackData select 1;
					} else {
						if ((_historyIndex >= 0) && (_historyIndex < ((count _history) - 1))) then {
							_historyIndex = _historyIndex + 1;
							_trackData = _history select _historyIndex;
							_track = _trackData select 0;
							_trackName = _trackData select 1;
						} else {
							if (_queueIndex >= (count _queue)) then {
								_queue = _nextQueue;
								_nextQueue = [_playlist] call XFIRE_A2Shuffle;
								_queueIndex = 0;
							};

							_track = _queue select _queueIndex;
							_cfg = configFile >> "CfgMusic" >> _track;
							_trackName = getText (_cfg >> "name");
							if (_trackName == "") then {
								_trackName = _track;
							};

							_queueIndex = _queueIndex + 1;
							_history set [count _history, [_track, _trackName]];
							_historyIndex = (count _history) - 1;
						};
					};

					XFIRE_A2PlaybackHistory = _history;
					XFIRE_A2HistoryIndex = _historyIndex;
					XFIRE_A2PendingDirection = 0;

					_cfg = configFile >> "CfgMusic" >> _track;
					if (_trackName == "") then {
						_trackName = getText (_cfg >> "name");
						if (_trackName == "") then {
							_trackName = _track;
						};
					};

					_nextTrack = "";
					_nextTrackName = "";
					if (_historyIndex < ((count _history) - 1)) then {
						_nextTrackData = _history select (_historyIndex + 1);
						_nextTrack = _nextTrackData select 0;
						_nextTrackName = _nextTrackData select 1;
					} else {
						if (_queueIndex < (count _queue)) then {
							_nextTrack = _queue select _queueIndex;
						} else {
							_nextTrack = _nextQueue select 0;
						};

						_nextCfg = configFile >> "CfgMusic" >> _nextTrack;
						_nextTrackName = getText (_nextCfg >> "name");
						if (_nextTrackName == "") then {
							_nextTrackName = _nextTrack;
						};
					};

					XFIRE_A2CurrentTrack = _track;
					XFIRE_A2CurrentTrackName = _trackName;
					XFIRE_A2NextTrack = _nextTrack;
					XFIRE_A2NextTrackName = _nextTrackName;
					XFIRE_A2MusicSkipRequested = false;
					_trackInfo = format ["Class: %1", _track];
					_nextTrackInfo = format ["Next: %1 (%2)", _nextTrackName, _nextTrack];

					_duration = getNumber (_cfg >> "duration");
					_gap = 20 + random 40;
					_targetVolume = XFIRE_A2MusicVolume;

					2 fadeMusic ((_targetVolume * 0.4) max 0.05);
					sleep 2;
					playMusic _track;
					[_targetVolume, 4] call XFIRE_A2ApplyVolume;

					[
						"Now Playing",
						_trackName,
						format ["%1<br/>%2", _trackInfo, _nextTrackInfo]
					] call XFIRE_A2ShowMusicInfo;

					if (_duration <= 0) then {
						_duration = 180 + random 180;
					};

					_endTime = time + _duration;
					_skipRequested = false;
					_musicEnabled = true;

					waitUntil {
						sleep 1;
						_skipRequested = XFIRE_A2MusicSkipRequested;
						_musicEnabled = XFIRE_A2MusicEnabled;
						_skipRequested || (!_musicEnabled) || (time >= _endTime)
					};

					if (_skipRequested || (!_musicEnabled)) then {
						1 fadeMusic 0;
						sleep 1;
						playMusic "";
						if (_musicEnabled) then {
							[(XFIRE_A2MusicVolume), 4] call XFIRE_A2ApplyVolume;
						};
					} else {
						_gapEndTime = time + _gap;
						waitUntil {
							sleep 1;
							_skipRequested = XFIRE_A2MusicSkipRequested;
							_musicEnabled = XFIRE_A2MusicEnabled;
							_skipRequested || (!_musicEnabled) || (time >= _gapEndTime)
						};

						if (_skipRequested || (!_musicEnabled)) then {
							1 fadeMusic 0;
							sleep 1;
							playMusic "";
							if (_musicEnabled) then {
								[(XFIRE_A2MusicVolume), 4] call XFIRE_A2ApplyVolume;
							};
						};
					};

					XFIRE_A2MusicSkipRequested = false;
				};
			};
		};
	};
};