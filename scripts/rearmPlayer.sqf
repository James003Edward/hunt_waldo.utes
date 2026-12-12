/* ArmA Script 
* provides Fired eventhandler to handle ammo
* _null=[] execVM "scripts\rearmPlayer.sqf" )
* 
* unit: Object - Object the event handler is assigned to
* weapon: String - Fired weapon
* muzzle: String - Muzzle that was used
* mode: String - Current mode of the fired weapon
* ammo: String - Ammo used
* magazine: String - magazine name which was used
* projectile: object - Object of the projectile that was shot
*/

private ["_oldEhId", "_newEhId"];
_oldEhId = (vehicle player) getVariable ["rearmPlayer_firedEhId", -1];
if (_oldEhId >= 0) then {
    (vehicle player) removeEventHandler ["Fired", _oldEhId];
};

_newEhId = (vehicle player) addEventHandler ["Fired", {
    private ["_unit", "_weapon", "_muzzle", "_mode", "_ammo", "_magazine", "_projectile", "_projectileClass", "_msg", "_clipboardMsg"];

    _unit = _this select 0;
    _weapon = _this select 1;
    _muzzle = _this select 2;
    _mode = _this select 3;
    _ammo = _this select 4;
    _magazine = _this select 5;
    _projectile = _this select 6;
    _projectileClass = if (isNull _projectile) then {"<null>"} else {typeOf _projectile};
    _weaponState = ((weaponState _unit) select 4);
/* 
    _msg = format [
        "<t size='0.85' align='left'>Unit Name: </t><t size='0.85' color='#00bbff' align='left'>%1</t><br/>" +
        "<t size='0.85' align='left'>Weapon: </t><t size='0.85' color='#00bbff' align='left'>%2</t><br/>" +
        "<t size='0.85' align='left'>Muzzle: </t><t size='0.85' color='#00bbff' align='left'>%3</t><br/>" +
        "<t size='0.85' align='left'>Mode: </t><t size='0.85' color='#00bbff' align='left'>%4</t><br/>" +
        "<t size='0.85' align='left'>Ammo: </t><t size='0.85' color='#00bbff' align='left'>%5</t><br/>" +
        "<t size='0.85' align='left'>Magazine: </t><t size='0.85' color='#00bbff' align='left'>%6</t><br/>" +
        "<t size='0.85' align='left'>Projectile: </t><t size='0.85' color='#00bbff' align='left'>%7</t>",
        name _unit, _weapon, _muzzle, _mode, _ammo, _magazine, _projectileClass
    ];
 */
    if (_weaponState < 1) then {_unit addMagazine _magazine;};
/* 
    hintSilent parseText _msg;
    copyToClipboard format ["Unit Name: %1,Weapon: %2,Muzzle: %3,Mode: %4,Ammo: %5,Magazine: %6,Projectile: %7",name _unit, _weapon, _muzzle, _mode, _ammo, _magazine, _projectileClass];
     */
}];
(vehicle player) setVariable ["rearmPlayer_firedEhId", _newEhId];
player sideChat "Player Ammo Eventhandler Installed";
hint parseText format['<t size=''1.25'' color=''#00FFFF''>Player Ammo Eventhandler ON!</t>'];

//player addEventHandler ["Fired",{(_this select 0); player setAmmo [currentWeapon player, 999]; }];

//    Unit Name: King (Charlie 1-1),Weapon: M4A1_Aim,Muzzle: M4A1_Aim,Mode: Single,Ammo: B_556x45_Ball,Magazine: 30Rnd_556x45_Stanag,Projectile: B_556x45_Ball

//Unit Name: King (Charlie 1-1),Weapon: M4A1_Aim,Muzzle: M4A1_Aim,Mode: Single,Ammo: B_556x45_Ball,Magazine: 30Rnd_556x45_Stanag,Projectile: B_556x45_Ball