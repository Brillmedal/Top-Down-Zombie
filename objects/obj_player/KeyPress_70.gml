///@description Toggle torch

    if !torch = 1 then //when pressed, if torch is off then turn on
	
	    {
			torch = 1;
			with(instance_create_depth(x,y,depth,obj_torch_cone)) //create torch instance on player
				{
					global.player_torch_id = id //store ID for access
					image_angle = global.player_torch_angle //set to same angle as player
					image_alpha = 0.5 //torch alpha
					if !global.mute { audio_play_sound(snd_flashlight,0,0) } //play torch toggle

				}
		}
	else 
		{
			torch = 0 //otherwise turn off and destroy instance
			instance_destroy(global.player_torch_id)
			if !global.mute { audio_play_sound(snd_flashlight,0,0) } //play torch toggle

		}
    
    

