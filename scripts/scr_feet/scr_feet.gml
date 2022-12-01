// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function scr_feet()
{
	

global.foot_speed = phy_speed/14  //set speed of animation relative to speed of player

//Manually animate feet
legs_index += global.foot_speed;       //Set frame of sprite to increase at set rate
if legs_index > 8.5 { legs_index = 0.5 }    //Once frame passes value, reset to start


if (global.moving = 0) && (global.aiming = true)  //if player not moving but looking then reset feet
{ legs_index = 1 }


}