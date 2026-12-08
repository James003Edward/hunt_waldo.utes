// radioTriggers.sqf //
_trg1 = createTrigger ["EmptyDetector", [0,0,0]];
_trg1 setTriggerActivation ["Alpha", "PRESENT", true];
_trg1 setTriggerText "MUSIC ON";
_trg1 setTriggerStatements ["this", "
[] call (missionNamespace getVariable ['XFIRE_A2MusicOn', {}]);
", ""];

_trg2 = createTrigger ["EmptyDetector", [0,0,0]];
_trg2 setTriggerActivation ["Bravo", "PRESENT", true];
_trg2 setTriggerText "MUSIC OFF";
_trg2 setTriggerStatements ["this", "
[] call (missionNamespace getVariable ['XFIRE_A2MusicOff', {}]);
", ""];

_trg3 = createTrigger ["EmptyDetector", [0,0,0]];
_trg3 setTriggerActivation ["Charlie", "PRESENT", true];
_trg3 setTriggerText "MUSIC UP";
_trg3 setTriggerStatements ["this", "
[] call (missionNamespace getVariable ['XFIRE_A2VolumeUp', {}]);
", ""];

_trg4 = createTrigger ["EmptyDetector", [0,0,0]];
_trg4 setTriggerActivation ["Delta", "PRESENT", true];
_trg4 setTriggerText "MUSIC DOWN";
_trg4 setTriggerStatements ["this", "
[] call (missionNamespace getVariable ['XFIRE_A2VolumeDown', {}]);
", ""];

_trg5 = createTrigger ["EmptyDetector", [0,0,0]];
_trg5 setTriggerActivation ["Echo", "PRESENT", true];
_trg5 setTriggerText "NEXT";
_trg5 setTriggerStatements ["this", "
[] call (missionNamespace getVariable ['XFIRE_A2RequestSkip', {}]);
", ""];

_trg6 = createTrigger ["EmptyDetector", [0,0,0]];
_trg6 setTriggerActivation ["Foxtrot", "PRESENT", true];
_trg6 setTriggerText "PREVIOUS";
_trg6 setTriggerStatements ["this", "
[] call (missionNamespace getVariable ['XFIRE_A2RequestPrevious', {}]);
", ""];
/* 
_trg7 = createTrigger ["EmptyDetector", [0,0,0]];
_trg7 setTriggerActivation ["Golf", "PRESENT", true];
_trg7 setTriggerText "DISABLE RADIO";
_trg7 setTriggerStatements ["this", "
enableRadio false;
enableSentences false;
{_x disableConversation true} forEach units group player;
hint parseText format['<t size=''1.25'' color=''#FF5500''>Radio Transmissions Disabled!</t>'];
", ""];

__trg8 = createTrigger ["EmptyDetector", [0,0,0]];
__trg8 setTriggerActivation ["Hotel", "PRESENT", true];
__trg8 setTriggerText "ENABLE RADIO";
__trg8 setTriggerStatements ["this", "
enableRadio true;
enableSentences true;
{_x disableConversation false} forEach units group player;
hint parseText format['<t size=''1.25'' color=''#00FFFF''>Radio Transmissions Enabled!</t>'];
", ""];
 */

_trg7 = createTrigger ["EmptyDetector", [0,0,0]];
_trg7 setTriggerActivation ["Golf", "PRESENT", true];
_trg7 setTriggerText "SAVE GAME";
_trg7 setTriggerStatements ["this", "enableSaving true; saveGame;player sideChat 'Save Game On!';
hint parseText format[""<t size='1.25' color='#00FFFF'>Save Game On!</t>""];", ""];

_trg8 = createTrigger ["EmptyDetector", [0,0,0]];
_trg8 setTriggerActivation ["Hotel", "PRESENT", true];
_trg8 setTriggerText "HALO TOGGLE";
_trg8 setTriggerStatements ["this", "_null=[] execVM 'trg_haloSupport.sqf'", ""];

_trg9 = createTrigger ["EmptyDetector", [0,0,0]];
_trg9 setTriggerActivation ["India", "PRESENT", true];
_trg9 setTriggerText "ICON TOGGLE";
_trg9 setTriggerStatements ["this", "_null=[] execVM 'trg_iconsToggle.sqf';", ""];

_trg10 = createTrigger ["EmptyDetector", [0,0,0]];
_trg10 setTriggerActivation ["Juliet", "PRESENT", true];
_trg10 setTriggerText "NEAR ENEMIES";
_trg10 setTriggerStatements ["this", "_null=[] execVM 'trg_nearEnemy.sqf'", ""];

