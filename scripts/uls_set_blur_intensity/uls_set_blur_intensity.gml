///@description set the blur intensity of the shadows, this option should be in a range of 0 to 10. If set to zero, this will turn off the blur system improving performance.
///@param enable
function uls_set_blur_intensity(argument0) {

	with(obj_uls_controller1)
	{
		//Set 
		blur_effect_intensity = argument0;
	
		//Free
		if (argument0 == 0)
		{
			if (surface_exists(surf_aux_blur))
			{
				surface_free(surf_aux_blur);
			}
		}
	}
		with(obj_uls_controller2)
	{
		//Set 
		blur_effect_intensity = argument0;
	
		//Free
		if (argument0 == 0)
		{
			if (surface_exists(surf_aux_blur))
			{
				surface_free(surf_aux_blur);
			}
		}
	}
		with(obj_uls_controller3)
	{
		//Set 
		blur_effect_intensity = argument0;
	
		//Free
		if (argument0 == 0)
		{
			if (surface_exists(surf_aux_blur))
			{
				surface_free(surf_aux_blur);
			}
		}
	}
		with(obj_uls_controller4)
	{
		//Set 
		blur_effect_intensity = argument0;
	
		//Free
		if (argument0 == 0)
		{
			if (surface_exists(surf_aux_blur))
			{
				surface_free(surf_aux_blur);
			}
		}
	}
		with(obj_uls_controller5)
	{
		//Set 
		blur_effect_intensity = argument0;
	
		//Free
		if (argument0 == 0)
		{
			if (surface_exists(surf_aux_blur))
			{
				surface_free(surf_aux_blur);
			}
		}
	}
		with(obj_uls_controller6)
	{
		//Set 
		blur_effect_intensity = argument0;
	
		//Free
		if (argument0 == 0)
		{
			if (surface_exists(surf_aux_blur))
			{
				surface_free(surf_aux_blur);
			}
		}
	}
		with(obj_uls_controller7)
	{
		//Set 
		blur_effect_intensity = argument0;
	
		//Free
		if (argument0 == 0)
		{
			if (surface_exists(surf_aux_blur))
			{
				surface_free(surf_aux_blur);
			}
		}
	}
		with(obj_uls_controller8)
	{
		//Set 
		blur_effect_intensity = argument0;
	
		//Free
		if (argument0 == 0)
		{
			if (surface_exists(surf_aux_blur))
			{
				surface_free(surf_aux_blur);
			}
		}
	}
		with(obj_uls_controller9)
	{
		//Set 
		blur_effect_intensity = argument0;
	
		//Free
		if (argument0 == 0)
		{
			if (surface_exists(surf_aux_blur))
			{
				surface_free(surf_aux_blur);
			}
		}
	}


}
