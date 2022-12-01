/// @description Draw player

//Draw legs and shadow, set index to chosen number, have legs pointing same way as head
draw_sprite_ext(sprite_index, legs_index, x - 2, y + 2, image_xscale*1.1, image_yscale*1.1, head_angle, c_black, 0.5);
draw_sprite_ext(sprite_index, legs_index, x, y, image_xscale*1.1, image_yscale*1.1, head_angle, image_blend, image_alpha);

//Draw body from index sprite of player, set body angle seperately to lag behind as defined in step
draw_sprite_ext(spr_player_head, 1, x - 5, y + 5, image_xscale, image_yscale, body_angle, c_black, 0.5);
draw_sprite_ext(spr_player_head, 1, x, y, image_xscale, image_yscale, body_angle, image_blend, image_alpha);

if !global.player_dead //if player is not dead, draw head
	{
		//Draw head and shadow, as set by phys code in step event, trying to look in target direction
		draw_sprite_ext(spr_player_head, 0, x - 5, y + 5, image_xscale, image_yscale, head_angle, c_black, 0.3);
		draw_sprite_ext(spr_player_head, 0, x, y, image_xscale, image_yscale, head_angle, image_blend, image_alpha);
	}

if global.dbug
	{
		draw_circle(x,y,global.player_noise*50,1) //draw circle around player representing noise
	}