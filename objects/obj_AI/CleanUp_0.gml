/// @description Delete path
path_delete(path); //to prevent memory leaks
instance_destroy(shadow) //delete personal shadow
if audio_exists(inst_footsteps) //if sound exists
	{
		audio_stop_sound(inst_footsteps) //stop footsteps
	}
global.ai_count -= 1