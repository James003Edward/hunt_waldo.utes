

nohq=true;
hqdp=false;
dhq=false;

supply =true;
ammo=true;
para=true;
th=true;
nukev=true;

nul = [player] execVM "lk\menu\close_menu.sqf";
player addeventhandler ["Killed", {_this execVM "lk\var\lkcom_respawn.sqf"}];
hint parseText format['<t size=''1.25'' color=''#00FFFF''>LK COM initialized!</t>'];
