///@param alpha
///@param shade_alpha
///@param alpha_string //using strings to find variable
///@param alpha_shade_string 
function scr_roof_false(argument0,argument1,argument2,argument3)
{
	
	
var	vis_target = global.darkness //initialise target
var roof_alpha = argument0 - 0.03 //use these to set increment to increase alpha

if (argument0 > 0.04)	//trigger transparency
{
variable_instance_set(id,argument2,roof_alpha) //set alpha of roof to minus alpha until reaches 0.05
}

if (argument0 < 0.05) { variable_instance_set(id,argument2,0) } //if alpha val is under NUM then just set to 0

var actual = variable_instance_get(id,argument2) //pull actual value of roof_alpha
var inc = 0.03 //set increment to adjust alpha

if (global.darkness > actual) //if roof alpha is under global darkness then set target goal to roof, else set to darkness
	{ vis_target = actual }		else	{ vis_target = global.darkness } 

if (abs(vis_target-argument1) >= 0.03) //if the absolute value of shadow alpha is over 0.03 of target then swap to smaller increments
{ inc = 0.03 }	 else	 { inc = 0.01 }

var shadow_alpha = argument1 + inc //set increments to be specific
var shadow__alpha = argument1 - inc 

if (argument1 > vis_target) && (argument0 < 0.1) { variable_instance_set(id,argument3,shadow__alpha) } //if shadow alpha is greater than target, and roof alpha is below 0.1 then decrease shadow value
if (argument1 < vis_target) { variable_instance_set(id,argument3,shadow_alpha) } //if shadow alpha is higher than target, and not higher than nightime darkness increase shadow value		

}