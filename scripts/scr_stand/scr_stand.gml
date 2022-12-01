function scr_stand(){

//stand still
	if !(phy_speed_y > 0)		//if not trying to move up, and speed is not going		
		then									//downwards
			{
				phy_speed_y += global.ai_slow			// move downwards to decellerate							
			}

				
	if !(phy_speed_y < 0)	//if not trying to move down and speed is not going
		then							//upwards
			{
				phy_speed_y -= global.ai_slow	// subtract decelleration speed
			}

	if !(phy_speed_x > 0)			//if key==false and speed is not less than 0,	
		then 
			{
				phy_speed_x += global.ai_slow			// subtract decelleration speed				
			}

	 if !(phy_speed_x < 0)				//if key==false and speed is not less than 0,
		 then 
			{
				phy_speed_x -= global.ai_slow			// subtract decelleration speed					
			}



//FAUX FRICTION
			if  (phy_speed_y >= 0.01)
			then			
						{
							phy_speed_y -= global.ai_stand_slow; //decrease by friction increment as set in scr_init
						}
						
			if  (phy_speed_y <= -0.01) //check all directions for drift movement and begin friction process
			then			
						{
							phy_speed_y += global.ai_stand_slow;
						}
			if  (phy_speed_x >= 0.01)
			then			
						{
							phy_speed_x -= global.ai_stand_slow;
						}
			if  (phy_speed_x <= -0.01)
			then			
						{
							phy_speed_x += global.ai_stand_slow;
						}
						
			if abs(phy_speed_x) <= 0.01 then { phy_speed_x = 0 }  //if speed is floating at 0.01 then just set to zero.
			if abs(phy_speed_y) <= 0.01 then { phy_speed_y = 0 }



}