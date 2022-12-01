		function scr_friction() {		
			
			
								
//If key  is not being pressed but speed not 0, slow speed via faux friction
			if (!keyboard_check(global.down) && (phy_speed_y >= 0.01))
			then			
						{
							phy_speed_y -= global.stand_slow; //decrease by friction increment as set in scr_init
						}
						
			if (!keyboard_check(global.up) && (phy_speed_y <= -0.01)) //check all directions for drift movement and begin friction process
			then			
						{
							phy_speed_y += global.stand_slow;
						}
			if (!keyboard_check(global.left) && (phy_speed_x >= 0.01))
			then			
						{
							phy_speed_x -= global.stand_slow;
						}
			if (!keyboard_check(global.right) && (phy_speed_x <= -0.01))
			then			
						{
							phy_speed_x += global.stand_slow;
						}
						
			if abs(phy_speed_x) <= 0.01 then { phy_speed_x = 0 }  //if speed is floating at 0.01 then just set to zero.
			if abs(phy_speed_y) <= 0.01 then { phy_speed_y = 0 }
				
				
				
				
				
}	
				