function scr_init_globals() 
{
	
	draw_set_font(fnt_html5);
	
	//Camera vars
	
	global.vx = round(obj_camera.y) //broadcast position of camera centre
	global.vy = round(obj_camera.y)
	global.vw = 800 //viewport size (800 default)
	global.vh = 450 //450 defualt
	global.chunk_sizex = 500 //sizes of chunks (default 500)
	global.chunk_sizey = 300 //300 default
	
	//Debug vars
	
	global.dbug = 0
	global.mute = 0 //sound or not
	global.roof_disable = 0 //are roofs turned off
	global.draw_enemy_grid = 0 //draw grid or not
	global.tab = 1 //should tab be open
	global.trails = 0 //enemy trails on or off
	global.player_silent = 0 //does player not emit sound
	global.rapid_fire = 0
	
	
	//Debug keys
	
	global.skip_hour = ord("1"); //skip time along 
	global.clear_ai = vk_escape; //destroy all AI
	global.drawgrid = ord("M"); //draw enemy grid
	global.trailkey = ord("T"); //enemy trails
	global.tabkey = vk_tab; //button to open close tab
	global.dbugkey = vk_space; //toggle debug
	global.roofkey = ord("L"); //toggle roofs
	global.spawnAI = mb_middle;
	global.RF_key = ord("R"); //toggle rapid 
	
	//Time vars

	global.minute = 0
	global.hour = 10 //default time
	global.day = 1 //default day
	global.tick_speed = room_speed*2 //speed to tick 10 minutes
	
	//Nighttime Vars
	
	uls_set_general_light_intensity(0.7) //set light intensity
	global.dark_alpha = 0.99 //max darkness (alpha) for nighttime (0.99)
	global.dark_alpha_min = 0.1 // 0.1 default minimum
	global.dark = 0 //variable determines if daytime or nighttime
	global.dark_override = 0 //MUST be on to override day/night cycle
	global.darkness = 0.1; //starting darkness

	//Key checks
	global.up = ord("W");
	global.down = ord("S");
	global.left = ord("A");
	global.right = ord("D");
	global.sprint = vk_shift;
	global.shoot = mb_left
	global.aim = mb_right

	//Accelerate/speed set

	global.acc_speed = 0.13		//how fast to accelerate player
	global.acc_slow = 0.2		//how fast to slow deceleration
	global.run_speed = 3		//allowable speed 
 	global.walk_speed = 1.5
	global.stand_slow = 0.01	//Speed to replicate friction
	
	//Sound backend
	global.noise_dec = 0.3 //ammoun to decrease sound by
	global.noise_inc = 1 //amount to increase sound 
	global.noise_max = 16 //max clamped sound

	//Player stats

	global.max_stamina = 10000 //maximum avaliable (100 standard)
	global.max_health = 100
	global.stamina_recovery = 0.2 //amount to recover by per tick default 0.2
	global.stamina_loss = 0 //(0.3 standard)
	global.player_health = 100 //current health 
	global.noise_multiplier = 1 //how much sound does player produce (1 Default) 
	global.noise_footstep_multip = 0.3 //multiplier for nosise made by footsteps
	global.noise_running_penalty = 3 //how many units of sound to add if sprinting
	global.player_hearing = 400 //radius of hearing footsteps
	
	//Gun stats
	
	global.bps = 4 //how many bullets per second can be fired
	global.bps_min = 4 //min 
	global.bps_max = room_speed/2 //max
	global.accuracy = 6 //how many degrees to deviate bullet direction (6 default)
	global.gunlength = 20 //how long is gun, where to spwan muzzle from, default is 20
	global.player_recoil = -400 //how much gun recoils player, -400 is default
	global.gunloudness = 12 //how loud is gun 6 default
	global.gun_noise_multip = 1.2 //multiplier for gun noise

	//Player sight
	
	global.player_glow_range = 130 //range of player light glow (default 130)
	global.player_glow_alpha = 0.15 //alpha of glow (default 0.15)
	global.player_sight = 1 //size of player transparency glow (scale size of sprite)
	
	//AI Vars
	
	global.ai_slow = global.acc_slow //how fast AI decellerated
	global.ai_stand_slow = global.stand_slow //AI favux friction speed
	global.path_delay = 6 //default how often to recalculate pathing (minimum every 6 steps for 1.5)
	global.px = 6 //how many pixels around border for pathfinding barriers (6 default)
	
	
}