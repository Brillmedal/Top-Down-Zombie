/// @descr redraw rectangles

with (obj_phy_barrier)

	{
		mp_grid_add_rectangle(global.enemyGrid,x-global.px,y-global.px,x+(64*image_xscale)+global.px,y+(64*image_yscale)+global.px)
	}

global.blocked = 0 //turn off blocked var