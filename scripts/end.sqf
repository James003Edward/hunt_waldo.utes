scriptname = "end.sqf"; // executed by Trigger


//Kamera erzeugen

_object = _this select 0;

_x = getPos _object select 0;
_y = getPos _object select 1;

_camera = "camera" camCreate [_x,_y,25];
_camera camSetTarget _object;
_camera camSetPos [0,0,0];
_camera camSetFOV 0.700;
_camera camCommit 0;
WaitUntil{camCommitted _camera};

_camera cameraEffect ["internal","back"];
showcinemaborder false;

// im FOLGENDEN:
// _dx legt fest, wie weit vor oder hinter dem Object;
// _dy legt fest, wie weit links oder rechts vom Object;
// _dz legt die Höhe ausgehend vom Object fest



//**************
//FOLLOWOBJECT
//**************
if(not alive _object) then{
		if !(isNil "obj6") then {
			tskhnt = [objNull, objNull, obj6, "FAILED"] execVM "CA\Modules\MP\data\scriptCommands\taskHint.sqf";
			obj6 setTaskState "FAILED";
		};
		playMusic "Lose";
		cutText [format["Waldo has been killed by %1. You failed.", name WaldoKiller], "BLACK OUT",15];
		WaldoKilled = true;
}
	else{
		if !(isNil "obj6") then {
			tskhnt = [objNull, objNull, obj6, "SUCCEEDED"] execVM "CA\Modules\MP\data\scriptCommands\taskHint.sqf";
			obj6 setTaskState "SUCCEEDED";
		};
		playMusic "Win";
		cutText ["Congratulations. Mission accomplished.", "BLACK OUT",15];
};

_dx = 5;
_dy = 5;
_dz = 20;
_x = getPos _object select 0;
_y = getPos _object select 1;

_camera camSetPos [_x + _dx*sin(getDir _object) - _dy*cos(getDir _object), _y + _dx*cos(getDir _object) + _dy*sin(getDir _object), (getpos _object select 2)+_dz];
_camera camSetTarget _object;
_camera camSetFOV 0.900;
_camera camCommit 0;
WaitUntil{camCommitted _camera};
_dx = 50; _dy = 50; _dz = 35;
_camera camSetPos [_x + _dx*sin(getDir _object) - _dy*cos(getDir _object), _y + _dx*cos(getDir _object) + _dy*sin(getDir _object), (getpos _object select 2)+_dz];
_camera camSetTarget _object;
_camera camSetFOV 0.900;
_camera camCommit 15;
WaitUntil{camCommitted _camera};

player cameraEffect ["terminate","back"];
camDestroy _camera;
_trgObj = createTrigger ["EmptyDetector", position Server];
_trgObj setTriggerActivation["ANY", "PRESENT", false];
_trgObj setTriggerArea[25000,25000,0,true];
_trgObj setTriggerType "END1";

if(true) exitWith{};