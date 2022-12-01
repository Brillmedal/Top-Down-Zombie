
 //Draw legs and shadow, set index to chosen number, have legs pointing same way as head
//draw_sprite_ext(spr_legs, legs_index, x - 2, y + 2, image_xscale*1.1, image_yscale*1.1, head_angle, c_black, 0.5);
draw_sprite_ext(spr_legs, legs_index, x, y, image_xscale*0.9, image_yscale*0.9, head_angle, image_blend, image_alpha);

//Draw body from index sprite of player, set body angle seperately to lag behind as defined in step
//draw_sprite_ext(spr_zombie1, 1, x - 5, y + 5, image_xscale, image_yscale, body_angle, c_black, 0.5);
draw_sprite_ext(spr_zombie1, 1, x, y, image_xscale, image_yscale, body_angle, image_blend, image_alpha);

if inst_health > 0 then //if zombie is not dead
	{
		//Draw head and shadow, as set by phys code in step event, trying to look in target direction
		//draw_sprite_ext(spr_zombie1, 0, x - 5, y + 5, image_xscale, image_yscale, head_angle, c_black, 0.3);
		draw_sprite_ext(spr_zombie1, 0, x, y, image_xscale, image_yscale, head_angle, image_blend, image_alpha);
	}


if global.dbug
{
	draw_set_color(c_white)
	draw_circle(tx,ty,3,0) //draw target focus point
   
    if (idle == true) //show vision cone
	    {
	        if see_cone then //check within sight cone
				{ draw_set_color(c_lime); }
	        else
				{ draw_set_color(c_red); } //then colour if seen
	        draw_triangle(x,y,x+lengthdir_x(sight,image_angle-vision_angle),y+lengthdir_y(sight,image_angle-vision_angle),x+lengthdir_x(sight,image_angle+vision_angle),y+lengthdir_y(sight,image_angle+vision_angle),1)
	    }
   
   

   
  if (seek == true) //if seeking
	   {
	        draw_set_color(c_blue);
	        draw_path(path,x,y,1); //draw path
	   }
	
    //Angle curve lines
	if ref1 && !ref = 0 //only if ref is not zero, draw lines
		draw_line_width(x,y,ref1x,ref1y,1)
	if ref2 && !ref = 0
		draw_line_width(x,y,ref2x,ref2y,1)
	if ref3 && !ref = 0
		draw_line_width(x,y,ref3x,ref3y,1)
	if ref4 && !ref = 0
		draw_line_width(x,y,ref4x,ref4y,1)
	
	if avoid_walls //draw circle focus
		{
			draw_circle_color(x+focusx,y+focusy,3,c_blue,c_blue,0) //draw focus solid filled
		}
	else
		{
			draw_circle_color(x+focusx,y+focusy,3,c_blue,c_red,1)//draw focus outline
		}
			
	
	 //draw look_ahead step circle

	var i = look_ahead
	var ii = look_ahead-10 //compromise on shorter distance
	var iii = look_ahead-20
	var iiii = look_ahead-30
	
	if i_1
		{ //depending on which one, draw a point to represent the new focus point
			draw_circle(path_get_point_x(path,i),path_get_point_y(path,i),5,0)
		}
	if i_2
		{
			draw_circle(path_get_point_x(path,ii),path_get_point_y(path,ii),3,0)
		}
	if i_3
		{
			draw_circle(path_get_point_x(path,iii),path_get_point_y(path,iii),3,0)
		}
	if i_4
		{
			draw_circle(path_get_point_x(path,iiii),path_get_point_y(path,iiii),3,0)
		}
	
	if see_tg then //if target can be seen
		{
			draw_line_width_color(x,y,tx,ty,2,c_blue,c_red) //draw lines to target
			draw_line_width_color(x+lengthdir_x(los_width,point_direction(x,y,tx,ty)+90),y+lengthdir_y(los_width,point_direction(x,y,tx,ty)+90),tx+lengthdir_x(los_width,point_direction(x,y,tx,ty)+90),ty+lengthdir_y(los_width,point_direction(x,y,tx,ty)+90),1,c_blue,c_red)
			draw_line_width_color(x+lengthdir_x(los_width,point_direction(x,y,tx,ty)-90),y+lengthdir_y(los_width,point_direction(x,y,tx,ty)-90),tx+lengthdir_x(los_width,point_direction(x,y,tx,ty)-90),ty+lengthdir_y(los_width,point_direction(x,y,tx,ty)-90),1,c_blue,c_red)
		}

	//collision circles around instance
	if n {draw_set_colour(c_red)} else {draw_set_colour(c_blue)}
		draw_circle(x,y-gap,2,true) //n
	if nw {draw_set_colour(c_red)} else {draw_set_colour(c_blue)}
		draw_circle(x-diag,y-diag,2,true) //nw
	if ne {draw_set_colour(c_red)} else {draw_set_colour(c_blue)}
		draw_circle(x+diag,y-diag,2,true) //ne
	if w {draw_set_colour(c_red)} else {draw_set_colour(c_blue)}
		draw_circle(x-gap,y,2,true) //w
	if e {draw_set_colour(c_red)} else {draw_set_colour(c_blue)}
		draw_circle(x+gap,y,2,true) //e
	if sw {draw_set_colour(c_red)} else {draw_set_colour(c_blue)}
		draw_circle(x-diag,y+diag,2,true) //sw
	if se {draw_set_colour(c_red)} else {draw_set_colour(c_blue)}
		draw_circle(x+diag,y+diag,2,true) //se
	if s {draw_set_colour(c_red)} else {draw_set_colour(c_blue)}
		draw_circle(x,y+gap,2,true) //s

}

/*

// display horde position

if horde = 1 then draw_self()
if squished  = 1 then draw_sprite(spr_player2,1,x,y)
if edge  = 1 then draw_sprite(spr_player,1,x,y)
draw_set_alpha(0.5)
if close = 1 then draw_sprite(spr_enemies,1,x,y)
draw_set_alpha(1)
if squished  = 1 then draw_sprite(spr_player2,1,x,y)
if prob then draw_sprite(spr_flag,1,x,y)
