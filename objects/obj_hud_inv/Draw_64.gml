/// @description Draw HUD

draw_set_colour(c_black)
draw_set_alpha(0.5)
draw_rectangle(5,80,90,130,0)
draw_set_colour(c_white)
draw_set_alpha(1)
draw_text(10,90,"TAB to close/")
draw_text(10,105,"open tips")

if global.tab

{

	draw_set_colour(c_black)
	draw_set_alpha(0.5)
	draw_rectangle(5,140,300,660,0)
	draw_set_colour(c_white)
	draw_set_alpha(1)
	draw_text(10,150, "Mash 1 for time change")
	draw_text(10,180, "F for flashlight, R to rapid fire")
	draw_text(10,210, "Shift sprint")
	draw_text(10,240, "Aim and Click to fire")
	draw_text(10,290, "left click to teleport player")
	if global.dbug draw_set_colour(c_grey) else draw_set_colour(c_white)
	draw_text(10,320, "SPACE to toggle debug paths")
	if global.trails draw_set_colour(c_grey) else draw_set_colour(c_white)
	draw_text(10,350, "T to toggle trails")
	draw_set_colour(c_white)
	draw_text(10,380, "Middle click to spawn AI")
	if global.roof_disable draw_set_colour(c_grey) else draw_set_colour(c_white)
	draw_text(10,430,"L to hide roofs")
	draw_set_colour(c_white)
	if global.draw_enemy_grid draw_set_colour(c_grey) else draw_set_colour(c_white)
	draw_text(10,460,"M to draw enemy grids (laggy)")
	draw_set_colour(c_white)
	draw_text(10,500, "ESC to remove AI")
	draw_text(10,530, "AI count: " + string(global.ai_count))
	if global.rapid_fire draw_set_colour(c_grey) else draw_set_colour(c_white)
	draw_text(10,580, "R to rapid fire")
	draw_set_colour(c_white)
	draw_text(10,610, "Aim and Middle click for mega spawn")
	//set alarm to step how often FPS is updated
	if alarm[0] == -1 then { fps_string = fps_real; alarm[0] = 20 }
	draw_text(10, 640, "FPS: " + string(fps_string));
}




/*

//draw background boxes
draw_set_alpha(0.7)
draw_set_color(c_dkgray)
draw_rectangle(__view_get( e__VW.XView, 0 ) + 11, __view_get( e__VW.YView, 0 ) + 46, __view_get( e__VW.XView, 0 ) + 10 + 75, __view_get( e__VW.YView, 0 ) + 60,0)
//draw global.health box
if global.tired = 0 then draw_set_color(c_red) else draw_set_color(c_red)
draw_rectangle(__view_get( e__VW.XView, 0 ) + 11, __view_get( e__VW.YView, 0 ) + 51, __view_get( e__VW.XView, 0 ) + 10 + global.player_health*0.75, __view_get( e__VW.YView, 0 ) + 60,0)
draw_set_color(c_black)
draw_rectangle(__view_get( e__VW.XView, 0 ) + 10, __view_get( e__VW.YView, 0 ) + 50, __view_get( e__VW.XView, 0 ) +10 + 75, __view_get( e__VW.YView, 0 ) + 60,1)
//draw global.stamina box
if global.tired = 0 then draw_set_color(c_blue) else draw_set_color(c_maroon)
draw_rectangle(__view_get( e__VW.XView, 0 ) + 11, __view_get( e__VW.YView, 0 ) + 46, __view_get( e__VW.XView, 0 ) + 10 + global.stamina*0.75, __view_get( e__VW.YView, 0 ) + 50,0)
draw_set_color(c_black)
draw_rectangle(__view_get( e__VW.XView, 0 ) + 10, __view_get( e__VW.YView, 0 ) + 45, __view_get( e__VW.XView, 0 ) +10 + 75, __view_get( e__VW.YView, 0 ) + 50,1)
draw_set_alpha(1)