function scr_feet_ai()
{

foot_speed = phy_speed/12  //set speed of animation relative to speed of player

//Manually animate feet
legs_index += foot_speed;       //Set frame of sprite to increase at set rate
if legs_index > 8.5 { legs_index = 0.5 }    //Once frame passes value, reset to start

//Reset feet when stood still
if phy_speed = 0 { legs_index = 0 }
}