function scr_acc_up() 
{
	
	
	//Accelerate UP
	//if key is pressed, and current speed is under set desired speed, increase by 'acceleleration speed'
	
	if keyboard_check(global.up)
	    then
		    {
				phy_speed_y_last = phy_speed_y	//remember last speed for point direction reference later
				phy_speed_x_last = phy_speed_x			
		        if phy_speed_y > (abs(global.player_speed)*-1)
		        then
		            {
		                phy_speed_y -= global.acc_speed; //increase speed by accelleration speed 
		            }
				else 
					{
						phy_speed_y += global.acc_slow			// subtract decelleration speed		
					}
		    }
	    else  //else subtract til walking 
		    {
		        if !(phy_speed_y > 0)			//if key==false and speed is not less than 0,				
		        then 
					{
						phy_speed_y += global.acc_slow			// subtract decelleration speed									
					}
				else
				phy_speed_y_last = phy_speed_y  //otherwise when not trying to move, reset memory for point direction

		    }
   

}
