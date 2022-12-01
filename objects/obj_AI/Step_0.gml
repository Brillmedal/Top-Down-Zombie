/// @description 

//Set phys to be pushed around if scripts not in use
if abs(phy_speed_x) > 0.1 //if speed is above 0.1 then register last speed
{ phy_speed_x_last = phy_speed_x; }
if abs(phy_speed_y) > 0.1
{ phy_speed_y_last = phy_speed_y; }


//Set baseline vars
target_dist = point_distance(x,y,target.x,target.y) //return distance totarget
target_dir = point_direction(x,y,target.x,target.y) //angle to target
tx_ty_dist = point_distance(x,y,tx,ty) //return tx and ty distance
tx_ty_dir = point_direction(x,y,tx,ty) //angle to tx and ty
phy_direction = -point_direction(0, 0, phy_speed_x_last, phy_speed_y_last) //set direction based on last vector
see_plr = scr_collisionline(target.x,target.y,2) //can see player
see_cone = point_in_triangle(target.x,target.y,x,y,x+lengthdir_x(sight,image_angle-vision_angle),y+lengthdir_y(sight,image_angle-vision_angle),x+lengthdir_x(sight,image_angle+vision_angle),y+lengthdir_y(sight,image_angle+vision_angle)) //can player be seen in vision cone
if see_plr && see_cone then { notice_plr = 1 } else { notice_plr = 0 } //if sights player and within vision, then has noticed player else not

//run scripts
scr_feet_ai() //animate feet
scr_friction_ai() //friction script


//Path calcs (Must match however long it takes to travel 8 pixels cell size)
path_delay = floor(8/phy_speed)
path_delay = clamp(path_delay,4,10) //clamp pathing to min and max speed
if horde { path_delay = path_delay*1.5 } //when hoarding, path calcs are less important so lower


//Begin weighing angles on path 
start_x = path_get_point_x(path, 1); //Grab coods of first point on path
start_y = path_get_point_y(path, 1);
dir_1 = point_direction(x, y, start_x, start_y); //angle from instance to first point on path
length =path_get_length(path)

ref1x = path_get_point_x(path, 8); //coords to 8th point
ref1y = path_get_point_y(path, 8);
ref1 = abs(angle_difference(point_direction(x,y,ref1x,ref1y),dir_1)) //difference in angle between point and 1st point
if ref1x == 0 { ref1 = 0 } //if path point returns 0 (does not exist), disable angle var

ref2x = path_get_point_x(path, 12); //coords to 12th point
ref2y = path_get_point_y(path, 12);
ref2 =  abs(angle_difference(point_direction(x,y,ref2x,ref2y),dir_1)) //difference in angle between point and 2nd point
if ref2x == 0 { ref2 = 0 } //if path is shorter than point, disable angle var

ref3x = path_get_point_x(path, 16);
ref3y = path_get_point_y(path, 16);
ref3 =  abs(angle_difference(point_direction(x,y,ref3x,ref3y),dir_1))
if ref3x == 0  { ref3 = 0 }

ref4x = path_get_point_x(path, 20);
ref4y = path_get_point_y(path, 20);
ref4 =  abs(angle_difference(point_direction(x,y,ref4x,ref4y),dir_1))
if ref4x == 0  { ref4 = 0 }

//sum of total angle weight. Change multiples to affect angle priority
ref = ((ref1*4) + (ref2*2) + (ref3*2) + (ref4*2))/10

//Alter speeds
//if close to desired coords
spd_scale = (lerp(0,100,(tx_ty_dist)/100))+20 
spd_scale = clamp(spd_scale+0,0,100)/100
max_speed_set = max_speed_mem*spd_scale
if wander != 1 then { max_speed = max_speed_set } else {max_speed = max_speed_set/2} //if wandering then lower speed


//calculate noise
dist_player = point_distance(x,y,obj_player.x,obj_player.y) 
if dist_player < hearing //if player is within hearing distance
	{//set chances based on distance
		var chance = abs(dist_player-hearing) //invert the value, the closer to the player, the higher the value
		var chance = (chance/(hearing/100)) //let chance become percentage based on instance's hearing
		var n_chance = ((global.player_noise/global.noise_max)*100)//noise chance, check noise as a percentage
		f_chance = chance*(n_chance)/100 //set final chance to correspond to both percentages
		f_chance -= min_sound //subtract minimum sound to set baseline
		f_chance = clamp(f_chance,0,100) //limit to between 0-100
	}
	
if (alarm[6] = -1) //if alarm is finished and sound is greater than value
	{
		if irandom_range(0,300) < (f_chance) //if random number is less than given chances
		then		//activate code
				{
					scr_choosexy(120,target.x,target.y,true)
					idle = 0
					seek = 1
					mp_grid_path(global.enemyGrid,path,x,y,tx,ty,1)
				} 
		alarm[6] = room_speed/10//chech every nth of a second
	}
	
	
//Begin footsteps sound

//First calculate how loud own footsteps should be

if dist_player < global.player_hearing //if zomb is closer than players hearing 

	{
		var vol = abs(dist_player-global.player_hearing) //invert the value, the closer to the player, the higher the value
		var vol = (vol/(hearing/100)) //let chance become percentage based on instance's hearing
		foot_volume = vol/50
	}
	else { foot_volume = 0;} //else set volume to zero and stop playing


if global.mute == false 
	{												//if sound is already playing from create
		if !foot_volume = 0 //if volume is not zero
			{	
				if audio_exists(inst_footsteps)
					{
						audio_sound_gain(inst_footsteps,foot_volume,0)
						audio_sound_pitch(inst_footsteps, ((foot_speed)*8.5))//continue playing sound at desired foot speed
					}											//but divide by 8.5 for effect
				if phy_speed < 0.3  //if going slow
					{
						audio_stop_sound(inst_footsteps) //stop soundfile for memory
					}
				else //if moving above speed
					{
						if !audio_exists(inst_footsteps) //if not already playing
							{ //play sound
								inst_footsteps = audio_play_sound(snd_footsteps_1, 1, 1); //rebegin playing
							}
				
					}
			}
		else //if foot volume is zero
			{ //disable foot audio
				if audio_exists(inst_footsteps) { audio_stop_sound(inst_footsteps) }
			}
	}
	
	
	
	//damage player

if dist_player < 20 && alarm[9] == -1 && see_cone //if closer than 40, within cone, and timed to attack
	{
		alarm[9] = 30 //time between attacks
		with (obj_player) //call from player instance
		var i = choose(snd_blood_2, snd_blood_3) //chose sound to play
		if !global.mute	{audio_play_sound(i,0,0) }  //if not muted play sound
		{
			
			scr_bloodsplash(-other.target_dir) //splash blood from calling instance direction
			global.player_health -= 1
		}
	}

	
	
//turn off wall avoid
//if not close to target and speed is less than 0.1 then trigger alarm after previous one expired
if tx_ty_dist > 40 && phy_speed < avoid_stop_spd && alarm[0] == -1 then { alarm[0] = 2 }

	
//Adjust avoidance behaviour
if !avoid_walls //if avoid walls is turned off
then
	{
		los_width = 1  //make LOS thinner so they can pull for target more easily
		focusx = 0 //remove path adjustment
		focusy = 0
		if alarm[0] == -1 && alarm[1] == -1 then { alarm[1] = room_speed*1 } //if avoid is still off and alarm not in progress then set alarm to return to normal
	}
else 
	{
		los_width = los_max //reset line of sight
	} 



//if can possibly see player 
if notice_plr
	{
		scent += 3 //give full scent to AI
		tx = target.x; //set target coords to match player
		ty = target.y 
	}
		
else //if cannot see player
	{
		scent -= random_range(0,1) //subtract scent that zombie has of player
	}
	
scent = clamp(scent,0,100) //clamp max to 100
if scent <= 5 then {scented = 0} //if lower than N, not scented anymore
if scent >= 90 then {scented = 1} //if higher than N, begin scent.

if scented { seek = 1; idle = 0 } //when scented, enable seeking
 
//If reached target switch back to idle
if tx_ty_dist < 10 {idle = 1} 


if idle then 
	{ 
		var facing = abs(-angle_difference(tx_ty_dir,head_angle)) //check how close AI is to looking directly at target
		
		//Confirm vars that idle is enabled
		ref = 0 //discount angle weight
		i_1 = 0 //for draw event
		i_2 = 0
		i_3 = 0
		i_4 = 0
		seek = 0; //object should stop seeking
		//when moving below speed, and/or nearly facing target but not being pushed by other AI; look towards tx_ty else look towards phy direction
		if (phy_speed < 0.3) || (facing < 20 && !collision_circle(x,y,11,obj_AI,1,1))  then { scr_look_ai(0,0,tx_ty_dir,1.5) } else { scr_look_move_ai() }
		//if random turn timer has elapsed + not seeing player 
		if alarm[7] = -1 && !notice_plr
			{
				alarm[7] = room_speed //rest for n amount
				turn = irandom_range(0,5) //set turn probability
				if turn = 1 then	//if probable, trigger new target coods within radius to inspect
					{ scr_choosexy(150,x,y,false) }
			}
		if abs(tx - tempxx) > 2 then //manually move coords to match desired target.
			{ if tx > tempxx tx -= 1 else tx += 1 }	//if above where it wants to be, subtract else add
		if abs(ty - tempyy) > 2 then //manually move coords to match desired target.
			{ if ty > tempyy ty -= 1 else ty += 1 }	//if above where it wants to be, subtract else add
			
		//if random walk timer has elapsed + not seeing player + wander is not ON
		if alarm[8] = -1 && !notice_plr && wander != 1
			{
				alarm[8] = room_speed //rest for n amount
				wander = irandom_range(0,1) //set walk probability
			}
		//if there is not another AI next to self, and not wandering then allow to actively stand still, OR if player is close whilst AI is idle and not scented
		if (!collision_circle(x,y,11,obj_AI,1,1) && wander != 1) || (target_dist <= 15 && idle && !scented)	then	{ scr_stand() }
		//if bumping player then set coords to player and stop wandering
		if target_dist <= 20 { tx = target.x; ty = target.y; wander = 0; seek = 1; idle = 0}
	}
else //if not idle, disallow wandering
	{
		wander = 0 
	}
	
if wander = 1 //if wandering, far enough from target coords AND AI has mostly turned to face target
	{ //Allow to walk towards coords
		if facing < 20 && tx_ty_dist > 20
			{
				var val = (100/tx_ty_dist)/3 //but first tell AI how far it needs to walk and calculate how quickly to subtract the timer
				if _check >= 100 then { wander = 0 } // if timer is full then wander is false
				_check += val //and add check value for timer
				scr_AI_walk1(tx_ty_dir) 
				_check = clamp(_check,0,100) //clamp value to 100
			}
		else
			{
				scr_stand()
			}
		
	}
	
else { _check = 0 } //else set timer to beginning



if seek == true //if behavour is seeking target point
	{		
		sight = sight_max
		//if AI is within range of target and eyeline then look towards, else use physics direction
		if phy_speed < 0.5 && tx_ty_dist < 200
		&& !(collision_line(x,y,tx,ty,obstacle,1,1))
			{ scr_look_ai(tx,ty,-1,4) }	else	{ scr_look_move_ai() }
			
		//check if collision between instance & path point ahead	
		var i = look_ahead
		var ii = look_ahead-10 //compromise on shorter distance
		var iii = look_ahead-20
		var iiii = look_ahead-30
		var tempx = path_get_point_x(path, i); //Grab coords of point on path
		var tempy = path_get_point_y(path, i);
		if scr_collisionline(tx,ty,los_width) //if NOT collision between instance and target

   		then //if can see target, move directlytowards 
			{
				if scented //if scented then attract to player
					{
						tx = target.x; 
						ty = target.y; 
					}
				see_tg = 1 //inform var target spotted (purely for drawing)
				ref=0 //disregard calculated weight of corner angles	
				scr_avoid_wall(tempx,tempy) //run script to determine wall collisions
				var tx_f = tx+focusx //store to compare below
				var ty_f = ty+focusy
				if (target_dist > 60 && tx_ty_dist > 60) && !collision_circle(tx_f,ty_f,15,obj_phy_barrier,1,1) //if collision is not imminent with wall and
				then { tx = tx+focusx; ty = ty+focusy } //if target is further than 60 pixels then avoid walls	
				scr_AI_walk1(point_direction(x,y,tx,ty))
			}
		else //if cannot see target, move towards first point on path
			{		
				
				if (alarm[2] == -1) //if alarm is finished, calculate path
					{			
						if scented //if AI is hunting from scent
							{	//if player is more than N distance from target destination or wall inbetween
								if (point_distance(tx,ty,target.x,target.y) > 45) || collision_line(tx,ty,target.x,target.y,obj_phy_barrier,1,1) 
									{ tx = target.x; ty = target.y; }  //set coords to player
							}
						alarm[2] = path_delay //reset alarm to desired frequency
						if !mp_grid_path(global.enemyGrid,path,x,y,tx,ty,1) //calculate path using vars; on pre-made grid
							{
								scr_choosexy(40,tx,ty,true) //choose better coords to path						
								check += 1 //start alarm								
								if check >= 2 //if still blocked
									{ global.blocked = 1; } 
								if check >= 50 { idle = 1; check = 0 }
								
							} //if no path availiable then tell variable
						else { check = 0 }
						
							
					}
					
				see_tg = 0 //tell game cant see player (purely for drawing)
				if scr_collisionline(tempx,tempy,los_width)
					{
						i_1 = 1 //enable for drawing
						i_2 = 0
						i_3 = 0
						i_4 = 0
						ref=0 //disregard calculated weight of corner angles	
						scr_avoid_wall(tempx,tempy) //run script to determine wall collisions					
						tempx = tempx+focusx; tempy = tempy+focusy
						scr_AI_walk1(point_direction(x,y,tempx,tempy))
					}
				else
					{
						//check for closer shortcuts
						var tempx = path_get_point_x(path, ii); //Grab coords of point on path
						var tempy = path_get_point_y(path, ii); //if collision and point exists
						if scr_collisionline(tempx,tempy,los_width)
							{
								i_1 = 0
								i_2 = 1//enable for drawing
								i_3 = 0
								i_4 = 0
								ref=0 //disregard calculated weight of corner angles	
								scr_avoid_wall(tempx,tempy) //run script to determine wall collisions
								tempx = tempx+focusx; tempy = tempy+focusy
								scr_AI_walk1(point_direction(x,y,tempx,tempy))
							}
						else
							{
								//check for closer shortcuts
								var tempx = path_get_point_x(path, iii); //Grab coords of point on path
								var tempy = path_get_point_y(path, iii); //if collision and point exists 
								if scr_collisionline(tempx,tempy,los_width)
									{
										i_1 = 0
										i_2 = 0
										i_3 = 1 //
										i_4 = 0
										ref=0 //disregard calculated weight of corner angles
										scr_avoid_wall(tempx,tempy) //run script to determine wall collisions
										tempx = tempx+focusx; tempy = tempy+focusy
										scr_AI_walk1(point_direction(x,y,tempx,tempy))
									}
								else
									{
									//check for closer shortcuts
									var tempx = path_get_point_x(path, iiii); //Grab coords of point on path
									var tempy = path_get_point_y(path, iiii); //if collision and point exists
									if scr_collisionline(tempx,tempy,los_width)
										{
											i_1 = 0
											i_2 = 0
											i_3 = 0
											i_4 = 1
											scr_avoid_wall(tempx,tempy) //run script to determine wall collisions
											tempx = tempx+focusx; tempy = tempy+focusy
											scr_AI_walk1(point_direction(x,y,tempx,tempy))			
										}
									else //else just aim normally 
										{
												i_4 = 0
												scr_avoid_wall(tempx,tempy) //run script to determine wall collisions
												start_x = start_x+focusx; start_y = start_y+focusy
												scr_AI_walk1(point_direction(x,y,start_x,start_y))

										}
									}
								}
					}	
			}
	}
else //if sight is not true
	{ sight = sight_min }
	
	
	
	
///Emit trail particles:
if global.trails
	{
		part_emitter_region(particle_system, particle_emitter, x, x, y, y, ps_shape_rectangle, ps_distr_linear);
	    part_emitter_burst(particle_system, particle_emitter, particle_trails, 1);
	}

//Set shadow params
with (shadow) 
	{
		image_angle = other.image_angle
		image_xscale = other.image_xscale
		image_yscale = other.image_yscale
		legs_index = other.legs_index
		body_angle = other.body_angle
		head_angle = other.head_angle
		x = other.x
		y = other.y
	}


clamp(phy_angular_velocity,-50,50) //clamp physics spin


//when health reaches 0
if inst_health <= 0 
	{
		death_frame -= 1 //change frames to wait before death
		if death_frame >= 0  //when frame == 0 then draw to surface and kill self
			{
				if surface_exists(global.floormask) //if surface is real
					{
						surface_set_target(global.floormask)
						draw_sprite_ext(spr_zombie1, 1, x - 5, y + 5, image_xscale, image_yscale, body_angle, c_black, 0.5);
						draw_sprite_ext(spr_legs, legs_index, x, y, image_xscale*0.9, image_yscale*0.9, head_angle, image_blend, image_alpha); //draw self to surface
						draw_sprite_ext(spr_zombie1, 1, x, y, image_xscale, image_yscale, body_angle, image_blend, image_alpha);
						surface_reset_target() //reset target to avoid errors
					}
				instance_destroy(self)
			}
	}
	
	
