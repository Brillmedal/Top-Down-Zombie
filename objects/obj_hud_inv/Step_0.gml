/// @description Sort HUD + sounds

//Change footsteps speed relative to feet movement

if global.mute == false
	{												//sound is already playing from start of room
		if audio_exists(player_footsteps)
			{
				audio_sound_pitch(player_footsteps, ((global.foot_speed)*8.5))//continue playing sound at desired foot speed
			}											//but divide by 8.5 for effect
	}



//Calculate stamina

//Becomes global.tired when global.stamina = 0 and running is no longer possible.
//clamp global.stamina between 0-100
if global.stamina <= 0 then global.tired = 1; //if stamina is 0 then trigger tired
if global.stamina > 30 then global.tired = 0; //when above 30, tired to false and running is possible
if keyboard_check(global.sprint) && global.tired = 0 //if sprinting and not tired
then
    { global.stamina -= global.stamina_loss; } //then subtract stamina by amunt
else
    { global.stamina += global.stamina_recovery; } //else recover stamina
global.stamina = clamp(global.stamina, 0, global.max_stamina); //don't let stamina go under 0 or over max


//toggle view tab
if keyboard_check_pressed(global.tabkey) 
	{
		if global.tab
		then { global.tab = 0 }
		else { global.tab = 1 }
	}
	
//toggle rapid fire
if keyboard_check_pressed(global.RF_key)
	{
		if global.rapid_fire
		then { global.rapid_fire = 0 }
		else { global.rapid_fire = 1 }
	}
	
if global.rapid_fire then //if rapid firing mode
	{ global.bps = global.bps_max } //bullets, FAST
else 
	{ global.bps = global.bps_min } //bullets slow.