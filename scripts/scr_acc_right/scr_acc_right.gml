function scr_acc_right() 
{
	
	
	//Accelerate right
	//if key is pressed, and current speed is under set desired speed, increase by 'acceleleration speed'
	
	if keyboard_check(global.right)
	    then
		    {
				phy_speed_x_last = phy_speed_x	//remember last speed for point direction reference later
				phy_speed_y_last = phy_speed_y
		        if phy_speed_x < (abs(global.player_speed))
		        then
		            {
		                phy_speed_x += global.acc_speed; //increase speed by accelleration speed 
		            } 
				else
					{
						phy_speed_x -= global.acc_slow			// subtract decelleration speed					
					}
		    }
	    else //else subtract til walking 
		    {
		        if !(phy_speed_x < 0)				//if key==false and speed is not less than 0,
		        then 
					{
						phy_speed_x -= global.acc_slow			// subtract decelleration speed					
					}
				else
				phy_speed_x_last = phy_speed_x //otherwise when not trying to move, reset memory for point direction
		    }
   

}
