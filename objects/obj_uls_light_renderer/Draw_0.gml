/// @description Draw

	//Render the surface from light controller
	with(obj_uls_controller1)
	{
		//Render Light Post Processing
		if (surface_exists(surf_final_light))
		{
			//Get Camera
			
			//Render
			gpu_set_blendmode(bm_add);
		
			
			draw_surface_ext( surf_final_light, global.chunk1x_rm, global.chunk1y_rm, 1, 1, 0, -1, final_light_alpha);
			
			if (surface_exists(surf_particles))
			{
			draw_surface_ext( surf_particles, global.chunk1x_rm,  global.chunk1y_rm, 1, 1, 0, -1, final_light_alpha);
			}
	
			gpu_set_blendmode(bm_normal);
		}
	}
		with(obj_uls_controller2)
	{
		//Render Light Post Processing
		if (surface_exists(surf_final_light))
		{
			//Get Camera
			
			//Render
			gpu_set_blendmode(bm_add);
		
			
			draw_surface_ext( surf_final_light, global.chunk2x_rm, global.chunk2y_rm, 1, 1, 0, -1, final_light_alpha);
			
			if (surface_exists(surf_particles))
			{
			draw_surface_ext( surf_particles, global.chunk2x_rm,  global.chunk2y_rm, 1, 1, 0, -1, final_light_alpha);
			}
	
			gpu_set_blendmode(bm_normal);
		}
	}
		with(obj_uls_controller3)
	{
		//Render Light Post Processing
		if (surface_exists(surf_final_light))
		{
			//Get Camera
			
			//Render
			gpu_set_blendmode(bm_add);
		
			
			draw_surface_ext( surf_final_light, global.chunk3x_rm, global.chunk3y_rm, 1, 1, 0, -1, final_light_alpha);
			
			if (surface_exists(surf_particles))
			{
			draw_surface_ext( surf_particles, global.chunk3x_rm,  global.chunk3y_rm, 1, 1, 0, -1, final_light_alpha);
			}
	
			gpu_set_blendmode(bm_normal);
		}
	}
		with(obj_uls_controller4)
	{
		//Render Light Post Processing
		if (surface_exists(surf_final_light))
		{
			//Get Camera
			
			//Render
			gpu_set_blendmode(bm_add);
		
			
			draw_surface_ext( surf_final_light, global.chunk4x_rm, global.chunk4y_rm, 1, 1, 0, -1, final_light_alpha);
			
			if (surface_exists(surf_particles))
			{
			draw_surface_ext( surf_particles, global.chunk4x_rm,  global.chunk4y_rm, 1, 1, 0, -1, final_light_alpha);
			}
	
			gpu_set_blendmode(bm_normal);
		}
	}
		with(obj_uls_controller5)
	{
		//Render Light Post Processing
		if (surface_exists(surf_final_light))
		{
			//Get Camera
			
			//Render
			gpu_set_blendmode(bm_add);
		
			
			draw_surface_ext( surf_final_light, global.chunk5x_rm, global.chunk5y_rm, 1, 1, 0, -1, final_light_alpha);
			
			if (surface_exists(surf_particles))
			{
			draw_surface_ext( surf_particles, global.chunk5x_rm,  global.chunk5y_rm, 1, 1, 0, -1, final_light_alpha);
			}
	
			gpu_set_blendmode(bm_normal);
		}
	}
		with(obj_uls_controller6)
	{
		//Render Light Post Processing
		if (surface_exists(surf_final_light))
		{
			//Get Camera
			
			//Render
			gpu_set_blendmode(bm_add);
		
			
			draw_surface_ext( surf_final_light, global.chunk6x_rm, global.chunk6y_rm, 1, 1, 0, -1, final_light_alpha);
			
			if (surface_exists(surf_particles))
			{
			draw_surface_ext( surf_particles, global.chunk6x_rm,  global.chunk6y_rm, 1, 1, 0, -1, final_light_alpha);
			}
	
			gpu_set_blendmode(bm_normal);
		}
	}
		with(obj_uls_controller7)
	{
		//Render Light Post Processing
		if (surface_exists(surf_final_light))
		{
			//Get Camera
			
			//Render
			gpu_set_blendmode(bm_add);
		
			
			draw_surface_ext( surf_final_light, global.chunk7x_rm, global.chunk7y_rm, 1, 1, 0, -1, final_light_alpha);
			
			if (surface_exists(surf_particles))
			{
			draw_surface_ext( surf_particles, global.chunk7x_rm,  global.chunk7y_rm, 1, 1, 0, -1, final_light_alpha);
			}
	
			gpu_set_blendmode(bm_normal);
		}
	}
		with(obj_uls_controller8)
	{
		//Render Light Post Processing
		if (surface_exists(surf_final_light))
		{
			//Get Camera
			
			//Render
			gpu_set_blendmode(bm_add);
		
			
			draw_surface_ext( surf_final_light, global.chunk8x_rm, global.chunk8y_rm, 1, 1, 0, -1, final_light_alpha);
			
			if (surface_exists(surf_particles))
			{
			draw_surface_ext( surf_particles, global.chunk8x_rm,  global.chunk8y_rm, 1, 1, 0, -1, final_light_alpha);
			}
	
			gpu_set_blendmode(bm_normal);
		}
	}
		with(obj_uls_controller9)
	{
		//Render Light Post Processing
		if (surface_exists(surf_final_light))
		{
			//Get Camera
			
			//Render
			gpu_set_blendmode(bm_add);
		
			
			draw_surface_ext( surf_final_light, global.chunk9x_rm, global.chunk9y_rm, 1, 1, 0, -1, final_light_alpha);
			
			if (surface_exists(surf_particles))
			{
			draw_surface_ext( surf_particles, global.chunk9x_rm,  global.chunk9y_rm, 1, 1, 0, -1, final_light_alpha);
			}
	
			gpu_set_blendmode(bm_normal);
		}
	}