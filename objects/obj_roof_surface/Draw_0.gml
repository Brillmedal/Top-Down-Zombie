/// @description Draw surface of roofs

if !global.roof_disable //if roofs are not disabled

{
		

	///////ROOF A

	if layer_exists("Roof_A")
	{ //Check is surface exists, create, then run script
		if !surface_exists(global.roof_a_surf)
			{
				global.roof_a_surf = surface_create(global.vw*1.2,global.vh*1.2) //create surface 20% larger than screen
			}
		scr_set_roof_surface("Roof_A",global.roof_a_surf,roof_a_alpha) //run script with set parameters


		if !surface_exists(global.roof_a_s_surf) //check for shadow surface

			{
				global.roof_a_s_surf = surface_create(global.vw*1.2,global.vh*1.2) //create surface
			}
		scr_set_roof_surface("Roof_A_S",global.roof_a_s_surf,roof_a_shadow) //run script with set parameters
	}	
		
		
		
	//////ROOF B
		
	if layer_exists("Roof_B")
	{ //Check is surface exists, create, then run script
		if !surface_exists(global.roof_b_surf)
			{
				global.roof_b_surf = surface_create(global.vw*1.2,global.vh*1.2) //create surface 20% larger than screen
			}
			scr_set_roof_surface("Roof_B",global.roof_b_surf,roof_b_alpha) //run script with set parameters


		if !surface_exists(global.roof_b_s_surf) //check for shadow surface

			{
				global.roof_b_s_surf = surface_create(global.vw*1.2,global.vh*1.2) //create surface
			}
		scr_set_roof_surface("Roof_B_S",global.roof_b_s_surf,roof_b_shadow) //run script with set parameters
	}


		
	//////ROOF C
	if layer_exists("Roof_C")
	{ //Check is surface exists, create, then run script
		if !surface_exists(global.roof_c_surf)
			{
				global.roof_c_surf = surface_create(global.vw*1.2,global.vh*1.2) //create surface 20% larger than screen
			}
		scr_set_roof_surface("Roof_C",global.roof_c_surf,roof_c_alpha) //run script with set parameters


		if !surface_exists(global.roof_c_s_surf) //check for shadow surface

			{
				global.roof_c_s_surf = surface_create(global.vw*1.2,global.vh*1.2) //create surface
			}
		scr_set_roof_surface("Roof_C_S",global.roof_c_s_surf,roof_c_shadow) //run script with set parameters
	}
				

		
	//////ROOF D
	if layer_exists("Roof_D")
	{ //Check is surface exists, create, then run script
		if !surface_exists(global.roof_d_surf)
			{
				global.roof_d_surf = surface_create(global.vw*1.2,global.vh*1.2) //create surface 20% larger than screen
			}
		scr_set_roof_surface("Roof_D",global.roof_d_surf,roof_d_alpha) //run script with set parameters


		if !surface_exists(global.roof_d_s_surf) //check for shadow surface

			{
				global.roof_d_s_surf = surface_create(global.vw*1.2,global.vh*1.2) //create surface
			}
		scr_set_roof_surface("Roof_D_S",global.roof_d_s_surf,roof_d_shadow) //run script with set parameters
	}


		
	//////ROOF E
	if layer_exists("Roof_E")
	{ //Check is surface exists, create, then run script
		if !surface_exists(global.roof_e_surf)
			{
				global.roof_e_surf = surface_create(global.vw*1.2,global.vh*1.2) //create surface 20% larger than screen
			}
		scr_set_roof_surface("Roof_E",global.roof_e_surf,roof_e_alpha) //run script with set parameters


		if !surface_exists(global.roof_e_s_surf) //check for shadow surface

			{
				global.roof_e_s_surf = surface_create(global.vw*1.2,global.vh*1.2) //create surface
			}
		scr_set_roof_surface("Roof_E_S",global.roof_e_s_surf,roof_e_shadow) //run script with set parameters
	}


		
	//////ROOF F
	if layer_exists("Roof_F")
	{ //Check is surface exists, create, then run script
		if !surface_exists(global.roof_f_surf)
			{
				global.roof_f_surf = surface_create(global.vw*1.2,global.vh*1.2) //create surface 20% larger than screen
			}
		scr_set_roof_surface("Roof_F",global.roof_f_surf,roof_f_alpha) //run script with set parameters


		if !surface_exists(global.roof_f_s_surf) //check for shadow surface

			{
				global.roof_f_s_surf = surface_create(global.vw*1.2,global.vh*1.2) //create surface
			}
		scr_set_roof_surface("Roof_F_S",global.roof_f_s_surf,roof_f_shadow) //run script with set parameters
	}


		
	//////ROOF G
	if layer_exists("Roof_G")
	{ //Check is surface exists, create, then run script
		if !surface_exists(global.roof_g_surf)
			{
				global.roof_g_surf = surface_create(global.vw*1.2,global.vh*1.2) //create surface 20% larger than screen
			}
		scr_set_roof_surface("Roof_G",global.roof_g_surf,roof_g_alpha) //run script with set parameters


		if !surface_exists(global.roof_g_s_surf) //check for shadow surface

			{
				global.roof_g_s_surf = surface_create(global.vw*1.2,global.vh*1.2) //create surface
			}
		scr_set_roof_surface("Roof_G_S",global.roof_g_s_surf,roof_g_shadow) //run script with set parameters
	}


		
	//////ROOF H
	if layer_exists("Roof_H")
	{ //Check is surface exists, create, then run script
		if !surface_exists(global.roof_h_surf)
			{
				global.roof_h_surf = surface_create(global.vw*1.2,global.vh*1.2) //create surface 20% larger than screen
			}
		scr_set_roof_surface("Roof_H",global.roof_h_surf,roof_h_alpha) //run script with set parameters


		if !surface_exists(global.roof_h_s_surf) //check for shadow surface

			{
				global.roof_h_s_surf = surface_create(global.vw*1.2,global.vh*1.2) //create surface
			}
		scr_set_roof_surface("Roof_H_S",global.roof_h_s_surf,roof_h_shadow) //run script with set parameters
	}
		
	
}