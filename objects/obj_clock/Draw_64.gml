
///@description Manage time draw

time_draw = string(global.minute)
if global.minute == 0 then time_draw = ("0" + string(global.minute))
//draw stats

draw_set_colour(c_black)
draw_set_alpha(0.5)
draw_rectangle(5,5,80,50,0)
draw_set_colour(c_white)
draw_set_alpha(1)
if global.dark = 1 {draw_set_color(c_red)} else draw_set_color(c_white);
draw_text(10, 10,("Time: "+string(global.hour)+":"+string(time_draw)));
draw_set_color(c_white);
draw_text(10, 25,("Alpha: "+string(global.darkness)));