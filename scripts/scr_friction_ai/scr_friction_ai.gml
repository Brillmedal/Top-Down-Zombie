		function scr_friction_ai() {		
								
//If key  is not being pressed but speed not 0, slow speed via faux friction
			if (!down && (phy_speed_y >= 0.01))
			then			
						{
							phy_speed_y -= global.ai_stand_slow; //decrease by friction increment as set in scr_init
						}
						
			if (!up && (phy_speed_y <= -0.01)) //check all directions for drift movement and begin friction process
			then			
						{
							phy_speed_y += global.ai_stand_slow;
						}
			if (!left && (phy_speed_x >= 0.01))
			then			
						{
							phy_speed_x -= global.ai_stand_slow;
						}
			if (!right && (phy_speed_x <= -0.01))
			then			
						{
							phy_speed_x += global.ai_stand_slow;
						}
						
			if abs(phy_speed_x) <= 0.01 then { phy_speed_x = 0 }  //if speed is floating at 0.01 then just set to zero.
			if abs(phy_speed_y) <= 0.01 then { phy_speed_y = 0 }
				
				
				
				
				
}	
				