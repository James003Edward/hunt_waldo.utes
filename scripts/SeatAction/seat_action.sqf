//////////////////////////////////////////////////////////////////
// Function file for Armed Assault
// Created by:  DieHard - Function file for ArmA 2: Operation Arrowhead
//////////////////////////////////////////////////////////////////
private ["_targets", "_veh", "_nul"];

_targets = if ((count _this) > 0) then
{
	[_this select 0]
}
else
{
	vehicles
};

{
	_veh = _x;

	if (!isnull _veh && !(_veh getVariable ["seat_actions_added", false])) then
	{
		If (typeOf _veh in ["CH_47F_BAF","CH_47F_EP1","MH60S","UH1H_TK_EP1","UH1H_TK_GUE_EP1","UH1Y","UH60M_EP1"]) then //Helis with 10+ seats with gunner
		{
		_nul = _veh addAction ["To Pilot's Seat","scripts\SeatAction\switchseat.sqf",["pilot"],5,false,true,"","driver _target != player"];
		_nul = _veh addAction ["To Observer's Seat","scripts\SeatAction\switchseat.sqf",["observer"],5,false,true,"","(_target turretUnit [2]) != player"];
		_nul = _veh addAction ["To Gunner's Seat","scripts\SeatAction\switchseat.sqf",["gunner"],5,false,true,"","gunner _target != player"];
		_nul = _veh addAction ["To Backseat","scripts\SeatAction\switchseat.sqf",["back"],5,false,true,"","(vehicle player == _target) && {count (assignedVehicleRole player) > 0} && {(assignedVehicleRole player select 0) != ""Cargo""}"];
		};

		If (typeOf _veh in ["Ka60_PMC","Mi17_Civilian","Mi17_medevac_CDF","Mi17_medevac_Ins","Mi17_medevac_RU","UH60M_MEV_EP1"]) then //Helis with 10+ seats no gunner
		{
		_nul = _veh addAction ["To Pilot's Seat","scripts\SeatAction\switchseat.sqf",["pilot"],5,false,true,"","vehicle player == _target and driver _target != player"];
		_nul = _veh addAction ["To Backseat","scripts\SeatAction\switchseat.sqf",["back"],5,false,true,"","driver _target == player"];
		};

		If (typeOf _veh in ["AH6J","AH6J_EP1","AH6X_EP1","GNT_C185","GNT_C185C","GNT_C185F","GNT_C185R","GNT_C185U","MAF_GazelleHOTD"]) then //Helis with 2-4 seats no gunner
		{
		_nul = _veh addAction ["To Pilot's Seat","scripts\SeatAction\switchseat.sqf",["pilot"],5,false,true,"","vehicle player == _target and driver _target != player"];
		_nul = _veh addAction ["To Backseat","scripts\SeatAction\switchseat.sqf",["back"],5,false,true,"","driver _target == player"];
		};

		If (typeOf _veh in ["AH1Z","AH64D","AH64D_EP1","BAF_Apache_AH1_D","Ka52","Ka52Black","Ka137_MG_PMC"]) then //Helis with 2 seats including gunner
		{
		_nul = _veh addAction ["To Pilot's Seat","scripts\SeatAction\switchseat.sqf",["pilot"],5,false,true,"","vehicle player == _target and driver _target != player"];
		_nul = _veh addAction ["To Gunner's Seat","scripts\SeatAction\switchseat.sqf",["gunner"],5,false,true,"","driver _target == player"];
		};

		If (typeOf _veh in ["MH6J_EP1"]) then //Helis with <7 seats no gunner
		{
		_nul = _veh addAction ["To Pilot's Seat","scripts\SeatAction\switchseat.sqf",["pilot"],5,false,true,"","vehicle player == _target and driver _target != player"];
		_nul = _veh addAction ["To Backseat","scripts\SeatAction\switchseat.sqf",["back"],5,false,true,"","driver _target == player"];
		};

		_veh setVariable ["seat_actions_added", true];
	};
} forEach _targets;