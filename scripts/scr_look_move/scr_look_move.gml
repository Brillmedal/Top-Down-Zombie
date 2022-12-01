function scr_look_move()
{
	
	
global.aiming = 0	//tell game player is not aiming
if global.moving
	{
		var dd,ts;
	//find direction angle from instance to last direction (in degrees), minus because
	//phys is opposite angles
		dd = -angle_difference(-phy_direction,head_angle) //get the head rotation flipped
		if abs(dd) <= 170	//if the number is less than abs(170) (within 20 degrees)
			{
				phy_rotation += min(abs(dd), 10) * sign(dd);    //then set rotation to whatever is smaller,
					//either the whole distance between, or a max of 10; then SIGN it and find out left or right
			}
		else
			{
				if abs(dd) <= 179	//if degrees is under 179 then swap to 0.5 degree per step
					{ phy_rotation += min(abs(dd), 1) * sign(dd) }
			}
		head_angle = (phy_rotation*-1)//set head angle to match reverse of phys rotation since angles go other way
		dd = angle_difference(head_angle,body_angle) // finds out difference between body and head
		ts = abs(dd) / 6;	//divide difference by 6, to give some neck wiggle room either side of actual value
		if abs(dd) < ts { body_angle = head_angle } else { body_angle += (sign(dd) * ts) } //set body angle to plus or minus the divided head angle, unless divided variable is greater than actual;
		//in that case set to match body angle
	}
else //allow physics to dictate spin, begin to set image to last angle destination
	{
		head_angle = (phy_rotation)*-1
		dd = angle_difference(head_angle,body_angle) // finds out difference between body and head
		ts = abs(dd) / 6;//divide difference by 6, to give some neck wiggle room either side of actual value
		if abs(dd) < ts { body_angle = head_angle } else { body_angle += (sign(dd) * ts) } //set body angle to plus or minus the divided head angle, unless divided variable is greater than actual;
	}
	
	
}

