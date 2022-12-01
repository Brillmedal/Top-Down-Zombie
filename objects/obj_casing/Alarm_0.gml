/// @description Destroy and draw

if surface_exists(global.floormask) //if surface is real	
	{
		surface_set_target(global.floormask)
		draw_self() //draw self to surface
		surface_reset_target() //reset target to avoid errors
	}
instance_destroy(self)	//finally destroy self