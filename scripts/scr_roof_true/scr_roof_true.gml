///@param alpha
///@param shade_alpha
///@param alpha_string //using strings to find variable
///@param alpha_shade_string 
function scr_roof_true(argument0,argument1,argument2,argument3)
{


//init variables

var inc = 0.03 //init default increments
var	vis_target = global.darkness  //make sure target value is set

if (abs(vis_target-argument0) >= 0.03) //if the absolute value of roof alpha is over 0.03 of target then make increments smaller
	{ inc = 0.03 }		else	 { inc = 0.01 }
var roof_alpha = argument0 + inc //use these to set increment to increase alpha

if (argument0 <= 0.99) ///if alpha is not max then darken roof
	{
		if (argument1 >= global.darkness) then { variable_instance_set(id,argument2,roof_alpha) }  //Check if shade is higher than global darkness, if so then set var to +inc of current value
	}

if (abs(vis_target-argument1) >= 0.03) //if the absolute value of shadow alpha is over 0.03 of target thenmake increments smaller
	{ inc = 0.03 }	else	 { inc = 0.01 }

var shadow_alpha = argument1 + inc //set increments to be specific
var shadow__alpha = argument1 - inc 

if (argument1 > vis_target) { variable_instance_set(id,argument3,shadow__alpha) } //if shade is higher than target, decrease shadow value got by string
if (argument1 < vis_target) { variable_instance_set(id,argument3,shadow_alpha) } 


}