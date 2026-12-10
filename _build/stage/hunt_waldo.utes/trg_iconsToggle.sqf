if (groupIconsVisible select 0 or groupIconsVisible select 1) then {
	setGroupIconsVisible [false,false];
	player sideChat "Military Icons OFF";
	hint parseText format['<t size=''1.25'' color=''#FF5500''>Military Icons Off!</t>'];
} else {
	setGroupIconsVisible [true,true];
	player sideChat "Military Icons ON";
	hint parseText format['<t size=''1.25'' color=''#00FFFF''>Military Icons On!</t>'];
};