///@description Initialize grid/s

//randomize GameMaker's seed for random functions to be actually random
randomize();

//initialize grid
var _cellSize = 8;//width and height of cells to split the room into to create a grid
global.enemyGrid = mp_grid_create(0,0,room_height/_cellSize,room_width/_cellSize,_cellSize,_cellSize);

with (obj_phy_barrier)
	{	//create rectangle grids around barrier
		mp_grid_add_rectangle(global.enemyGrid,x-global.px,y-global.px,x+(64*image_xscale)+global.px,y+(64*image_yscale)+global.px)
	}


//init stats
global.blocked = 0
global.ai_count = 0
player_cellx = 0
player_celly = 0
player_cx_last = 0
player_cy_last = 0