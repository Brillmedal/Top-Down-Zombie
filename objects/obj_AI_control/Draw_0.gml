///@description Draw debug

draw_set_color(c_white)

with (obj_player) //to prevent grid being drawn above everything else draw with player

{
if global.draw_enemy_grid {mp_grid_draw(global.enemyGrid)}
}

with (obj_phy_barrier)

{
	if global.dbug
draw_rectangle(x-global.px,y-global.px,x+(64*image_xscale)+global.px,y+(64*image_yscale)+global.px,1)
}