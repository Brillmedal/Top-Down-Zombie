///



if global.blocked =1
	{ //when path can't be made, clear grids around player and 
	with (obj_player) {mp_grid_clear_rectangle(global.enemyGrid,x-7,y-7,x+7,y+7)}	
	with (obj_AI) {mp_grid_clear_cell(global.enemyGrid,x/8,y/8)}; //clear grid if AI is stuck
	if alarm[0] = -1 then alarm[0] = 30
	}



//debug funcions

if keyboard_check_pressed(global.dbugkey) //if spacebar press
	{
		if global.dbug = 1
		then { global.dbug = 0 }
		else { global.dbug = 1 }
	}

if keyboard_check_pressed(global.drawgrid) //toggle draw enemy grid
	{
		if global.draw_enemy_grid
		then { global.draw_enemy_grid = 0 }
		else { global.draw_enemy_grid = 1 }
	}

if keyboard_check_pressed(global.clear_ai) //destroy all AI instances when clear detected
	{ 
		 instance_destroy(obj_AI) 
		 global.ai_count = 0
	}

if keyboard_check_pressed(global.trailkey) //toggle draw enemy trails
	{
		if global.trails = 1
		then { global.trails = 0 }
		else { global.trails = 1 }
	}
	
if !global.aiming //if player is not aiming
	{
		if mouse_check_button_pressed(global.spawnAI) //spawn in AI normally
		{ instance_create_depth(mouse_x,mouse_y,depth,obj_AI) }
	}
else //if aiming
	{
		if mouse_check_button(global.spawnAI) //spawn in AI quickly
		{ instance_create_depth(mouse_x,mouse_y,depth,obj_AI) }
	}