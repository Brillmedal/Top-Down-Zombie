/// @description draw shadow

//THIS CODE IS UPDATED VIA CALLING INSTANCE


 //Draw legs and shadow, set index to chosen number, have legs pointing same way as head
draw_sprite_ext(spr_legs, legs_index, x - 2, y + 2, image_xscale*1.1, image_yscale*1.1, head_angle, c_black, 0.5);

//Draw body from index sprite of player, set body angle seperately to lag behind as defined in step
draw_sprite_ext(spr_zombie1, 1, x - 5, y + 5, image_xscale, image_yscale, body_angle, c_black, 0.5);

//Draw head and shadow, as set by phys code in step event, trying to look in target direction
draw_sprite_ext(spr_zombie1, 0, x - 5, y + 5, image_xscale, image_yscale, head_angle, c_black, 0.3);