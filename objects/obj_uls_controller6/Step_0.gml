/// @description Particle Spawn
	
	//Particles
	if (surf_particles)
	{
		//var cam_id	= view_get_camera(view_current);
		var cam_x	= global.chunk6x_rm
		var cam_y	= global.chunk6y_rm
		var cam_w	= global.chunk_sizex
		var cam_h	= global.chunk_sizey
		
		//part_particles_create(part_sys, cam_x + random(cam_w), cam_y + random(cam_h*0.75), part_dust_light, choose(2,3));
		part_particles_create(part_sys, cam_x + random(cam_w), cam_y + random(cam_h*0.75), part_dust_light, choose(2,3));
	}
	
	