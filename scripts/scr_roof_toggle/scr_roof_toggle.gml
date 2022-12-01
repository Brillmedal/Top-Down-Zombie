// Script assets have changed for v2.3.0 see
///@param enter
///@param exit
///@param "roof_i" global value in string form

function scr_roof_toggle(argument0,argument1,argument2)
{
	

if argument0 == 1  //if entering then set roof to on
	{
			if argument1 == 0 { variable_global_set(argument2,1) } //toggle roof on/off
	}
else
	{
	if argument1 == 1 { variable_global_set(argument2,0) } 
	}


}