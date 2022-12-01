///@description set if the particle drawing is enabled or not
///@param enable
function uls_set_particle_enable(argument0) {

	with(obj_uls_controller1)
	{
		//Set 
		particle_layer = argument0;
	
		//Drop
		if (particle_layer == false)
		{
			if surface_exists(surf_particles)
			{
				surface_free(surf_particles);
				surf_particles = -1;
			}
		}
	}
		with(obj_uls_controller2)
	{
		//Set 
		particle_layer = argument0;
	
		//Drop
		if (particle_layer == false)
		{
			if surface_exists(surf_particles)
			{
				surface_free(surf_particles);
				surf_particles = -1;
			}
		}
	}

	with(obj_uls_controller3)
	{
		//Set 
		particle_layer = argument0;
	
		//Drop
		if (particle_layer == false)
		{
			if surface_exists(surf_particles)
			{
				surface_free(surf_particles);
				surf_particles = -1;
			}
		}
	}

	with(obj_uls_controller4)
	{
		//Set 
		particle_layer = argument0;
	
		//Drop
		if (particle_layer == false)
		{
			if surface_exists(surf_particles)
			{
				surface_free(surf_particles);
				surf_particles = -1;
			}
		}
	}

	with(obj_uls_controller5)
	{
		//Set 
		particle_layer = argument0;
	
		//Drop
		if (particle_layer == false)
		{
			if surface_exists(surf_particles)
			{
				surface_free(surf_particles);
				surf_particles = -1;
			}
		}
	}

	with(obj_uls_controller6)
	{
		//Set 
		particle_layer = argument0;
	
		//Drop
		if (particle_layer == false)
		{
			if surface_exists(surf_particles)
			{
				surface_free(surf_particles);
				surf_particles = -1;
			}
		}
	}

	with(obj_uls_controller7)
	{
		//Set 
		particle_layer = argument0;
	
		//Drop
		if (particle_layer == false)
		{
			if surface_exists(surf_particles)
			{
				surface_free(surf_particles);
				surf_particles = -1;
			}
		}
	}

	with(obj_uls_controller8)
	{
		//Set 
		particle_layer = argument0;
	
		//Drop
		if (particle_layer == false)
		{
			if surface_exists(surf_particles)
			{
				surface_free(surf_particles);
				surf_particles = -1;
			}
		}
	}

	with(obj_uls_controller9)
	{
		//Set 
		particle_layer = argument0;
	
		//Drop
		if (particle_layer == false)
		{
			if surface_exists(surf_particles)
			{
				surface_free(surf_particles);
				surf_particles = -1;
			}
		}
	}



}
