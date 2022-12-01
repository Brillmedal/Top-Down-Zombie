///@param target.x
///@param target.y
///@param angle (-1 = NULL)
///@param turn_spd
function scr_look_ai(argument0,argument1,argument2,argument3)
{
		var dd,ts;
		dd = (point_direction(x,y,argument0,argument1)); //find angle from instance coords to target
		if argument2 >= 0 then {dd = argument2} //if var is not -1 then use this angle instead, others will be overwritten
		dd = -angle_difference(dd,head_angle) //find difference between var and current instance angle
		
	if abs(dd) <= 170	//if the number is greater than abs(170) (within 10 degrees)
		{
			phy_rotation += min(abs(dd), argument3) * sign(dd);  //then set rotation to whatever is smaller,
			//either the whole distance between, or a max of 10; then SIGN it and find out left or right
		}
	else
		{
			if abs(dd) <= 179 //if degrees is within 179 then swap to 0.5 degree per step
				{ phy_rotation += min(abs(dd), 0.5) * sign(dd) }
		}
	head_angle = phy_rotation*-1 //set head angle to match reverse of phys rotation since angles go other way
	dd = angle_difference(head_angle,body_angle) 	// finds out difference between body and head
	ts = abs(dd) / 10;	//divide difference by 10, to give some neck wiggle room either side of actual value
	if abs(dd) < ts { body_angle = head_angle } else { body_angle += sign(dd) * ts } 
	//set body angle to plus or minus the divided head angle, unless divided variable is greater than actual;
	//in that case set to match body angle
	
}