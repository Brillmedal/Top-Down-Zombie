/// @description 

//Set phys to be pushed around if scripts not in use
if abs(phy_speed_x) > 0.1 //if speed is above 0.1 then register last speed
{phy_speed_x_last = phy_speed_x;}
if abs(phy_speed_y) > 0.1
{phy_speed_y_last = phy_speed_y;}

target_dist = point_distance(x,y,target.x,target.y) //return distance totarget
target_dir = point_direction(x,y,target.x,target.y) //angle to target
tx_ty_dist = point_distance(x,y,tx,ty) //return tx and ty distance
tx_ty_dir = point_direction(x,y,tx,ty) //angle to tx and ty
phy_direction = -point_direction(0, 0, phy_speed_x_last, phy_speed_y_last) //set direction based on last vector
see_plr = scr_collisionline(target.x,target.y,2) //can see player


//run scripts

scr_feet_ai() //animate feet
scr_friction_ai() //friction script

//Path calcs (Must match however long it takes to travel 8 pixels cell size)
path_delay = floor(8/phy_speed)
path_delay = clamp(path_delay,4,10) //clamp pathing to min and max speed
if horde {path_delay = path_delay*1.5}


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

	
		//tx = target.x; //set targetx variable to instance target's coords
		//ty = target.y; //set targety variable to instance target's coords
	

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
					
					scr_choosexy(120,target.x,target.y)
					idle = 0
					seek = 1
					mp_grid_path(global.enemyGrid,path,x,y,tx,ty,1)
				} 
		alarm[6] = room_speed/10//chech every nth of a second
	}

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

//turn off wall avoid
//if not close to target and speed is less than 0.1 then trigger alarm after previous one expired
if target_dist > 40 && phy_speed < avoid_stop_spd && alarm[0] == -1 then { alarm[0] = 2 }



	
	
//if close to desired coords
test = (lerp(0,100,(tx_ty_dist)/100))+20 //{  stand = 1;  } else { stand = 0;  }
test = clamp(test+0,0,100)/100
max_speed_set = max_speed_mem*test
max_speed = max_speed_set



if (point_in_triangle(target.x,target.y,x,y,x+lengthdir_x(sight,image_angle-vision_angle),y+lengthdir_y(sight,image_angle-vision_angle),x+lengthdir_x(sight,image_angle+vision_angle),y+lengthdir_y(sight,image_angle+vision_angle))
	    && scr_collisionline(target.x,target.y,los_width/2)) //and can see player
			{
				seek = true;  idle = 0; tx = target.x; ty = target.y //alert instance and trigger seek mode, disable waiting
			}

if tx_ty_dist < 10 {idle = 1}
if idle then 
	{
	ref = 0
	i_1 = 0
	i_2 = 0
	i_3 = 0
	i_4 = 0
	 seek = 0; 
	 if !collision_circle(x,y,25,obj_AI_NEW,1,1) && wander != 1	then scr_stand();
	 //scr_look_move_ai()
	}
	
	//random turn scripts
if idle && alarm[7] = -1
	{
		alarm[7] = room_speed
		turn = irandom_range(0,5)
		if turn = 1 then
		scr_choosexy(100,x,y)
	}
	
	//if abs(body_angle mod 360) != turn
if idle 	
	{
		scr_look_ai(0,0,tx_ty_dir,2) 
	}
	else
	{ wander = 0}
	
if idle && alarm[8] = -1
	{
		alarm[8] = room_speed
		
		wander = irandom_range(0,10)
	}

if wander = 1 {max_speed = 0.5; scr_AI_walk1(tx_ty_dir)} //speed is only changed after bump sometimes????
	
	
	
	//if can see player
if !see_plr { scent -= random_range(0,1) } else {scented = 1; scent = 100}
scent = clamp(scent,0,100)
if scent <= 5 then {scented = 0}
if scent >= 90 then {scented = 1}

//if stand == 1 { max_speed_set = 0; scr_stand(); scr_friction(); tx = x; ty = y } else {max_speed_set = max_speed_mem;}
	
if seek == true //if behavour is seeking target point
	{		
			
		if scented { tx = target.x; ty = target.y; }
			
		//Occasional chance to break into sprint
		if alarm[3] = -1 //when alarm not on
		{ alarm[3] = room_speed*3 } //reset alarm for 3 seconds
	
				
				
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
					see_tg = 1 //inform var target spotted
					ref=0 //disregard calculated weight of corner angles	
					scr_avoid_wall(tempx,tempy) //run script to determine wall collisions
					var tx_f = tx+focusx //store to compare below
					var ty_f = ty+focusy
					if (target_dist > 60 && tx_ty_dist > 60) && !collision_circle(tx_f,ty_f,15,obj_phy_barrier,1,1) //if collision is not imminent with wall
					then { tx = tx+focusx; ty = ty+focusy } //if target is further than 60 pixels then avoid walls
				
				scr_AI_walk1(point_direction(x,y,tx,ty))
				//	mp_grid_path(global.enemyGrid,path,x,y,tx,ty,1)
			}
		else //if cannot see target, move towards first point on path
			{		
				
				if alarm[2] == -1 //if alarm is finished, calculate path
					{			
						alarm[2] = path_delay //reset alarm to desired frequency
						if !mp_grid_path(global.enemyGrid,path,x,y,tx,ty,1) //calculate path using vars; on pre-made grid
							{
								scr_choosexy(40,tx,ty) //choose better coords to path						
								check += 1 //start alarm								
								if check >= 2 //if still blocked
									{ global.blocked = 1; } 
								if check >= 50 { idle = 1; check = 0 }
								
							} //if no path availiable then tell variable
						else { check = 0 }
						
							
					}
					
				see_tg = 0 //tell game cant see player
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




///Emit trail particles:
if global.trails
	{
		part_emitter_region(particle_system, particle_emitter, x, x, y, y, ps_shape_rectangle, ps_distr_linear);
	    part_emitter_burst(particle_system, particle_emitter, particle_trails, 1);
	}

clamp(phy_angular_velocity,-50,50) //clamp physics spin