///@description Stop spin

//limit player's spin via physics
clamp(phy_angular_velocity,-100,100)

//Check at end of step?
if c_shoot //if can to shoot
	{
		if mouse_check_button(global.shoot) && global.aiming //when aiming and firing
			{
				c_shoot = 0 //disable shooting for a time
				if !global.mute { audio_play_sound(snd_gunshoot_pistol, 0, false); } //play gunshot
				firing = 1 //tell game gun is firing for sound var
				alarm[0] = room_speed/global.bps //trigger firing allowed based on bullets per second, 
				alarm[2] = room_speed/4 //trigger to lower sound back down
				//Set the random angle for bullet deviation based on player's accuracy
				//subtracting to make sure minus values are included
				var dif = body_angle + global.accuracy/2 - random(global.accuracy);
		        var xx = x + lengthdir_x(global.gunlength, dif);  //get the x/y position to create the bullet
		        var yy = y + lengthdir_y(global.gunlength, dif); //offset it from centre of player
				scr_recoil(global.player_recoil,point_direction(x,y,xx,yy)) //recoil from direction of bullet
				instance_create_depth(xx, yy, depth,obj_flash);  //Create the muzzle flash
				//recyclce vars to not be greater than 20 regardless of muzzle flash
				var xx = x + lengthdir_x(min(global.gunlength,20), dif);
		        var yy = y + lengthdir_y(min(global.gunlength,20), dif);
				//spwan bullet 20 pixels from player to prevent bullets spawning infront of zombies
				scr_casing(xx,yy)
				with (instance_create_depth( xx,yy,depth,obj_bullet_trail ))
					{
						dir = dif //set direction to equal offset angle
					}
			}
	}