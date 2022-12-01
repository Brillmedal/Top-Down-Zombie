///@description Trigger reactivate instances

var vx = global.vx //shorten access to variablesfor ease
var vy = global.vy
var vw = global.vw; //global viewport size
var vh = global.vh

//reactivate deactivated instances outside of specified box (from centre of camera)
instance_activate_region(vx-800 , vy-800 , vw+1600 , vh+1600 , true);

alarm[1] = 5; //activate this code block every 3 steps