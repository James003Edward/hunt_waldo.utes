if (player == player) then {

if (supply_account >= 800) then {

supply_account = supply_account - 800;
publicvariable "supply_account";


[["artillery_barrage"], player, [[arty, [1,2,3,4,5,6,7,8,9]]]] call BIS_SOM_addSupportRequestFunc;


hint parseText format['<t size=''1.25'' color=''#00FFFF''>MLRS Artillery available in Communication Menu!</t>'];

}

else {hint parseText format['<t size=''1.25'' color=''#00FFFF''>Not enough Supplies!</t>'];};


} else {hint parseText format['<t size=''1.25'' color=''#00FFFF''>You are not the Commander!</t>'];};