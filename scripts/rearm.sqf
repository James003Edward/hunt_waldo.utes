/* ArmA Script 
* provides Vehicle repair, refuel and rearm
* needs: Trigger ( SIDE, PRESENT, repetition, name: Rearmlist, Init: {[_x] exec "rearm.sqs"} foreach thislist )
* Vehicle must enter the trigger area (5,5 is an appropriate size), land, stays in it for at least 3 seconds.
*/

_unit = _this select 0;
WaitUntil{(getPos _unit select 2)<17.9}; 
sleep 3;
if((getPos _unit select 2)>17.9 || not (_unit in list Rearmlist)) exitWith{};

_unit setFuel 1;
_unit VehicleChat "Repairing...";
sleep 5;
_unit setDammage 0;
_unit VehicleChat "Rearming...";
sleep 10;
_unit setVehicleAmmo 1;
_unit VehicleChat "Refueling...";
sleep 5;
_unit setFuel 1;
_unit VehicleChat "Finished.";

if(true) exitWith{};