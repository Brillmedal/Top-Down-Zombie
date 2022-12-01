/// @description create motion

//move coords based on speed given
if !position_meeting(x+h_speed,y,obj_phy_barrier)
	{ x += h_speed }
if !position_meeting(x,y+v_speed,obj_phy_barrier)
	{ y += v_speed }

//if alarm is not triggered then run check to slow

if alarm[0] = -1
	{
	var i = random_range(1.5,2) //set decrease amount to slow randomly
	alarm[0] = 2
	v_speed = 	v_speed/i //divide slow gradually
	h_speed = 	h_speed/i
	}
	
if (v_speed + h_speed) < 1.5 //when speed began to slow
	{
		if surface_exists(global.floormask) //if surface is real
			{
				surface_set_target(global.floormask)
				draw_self() //draw self to surface
				surface_reset_target() //reset target to avoid errors
			}
		image_angle = irandom_range(0,360) //perform turns to make less uniform splats
		if irandom_range(0,10) > 6
			{
				instance_destroy(self)	//40% chance to destroy self, sometimes leaving a spray line
			}
	}