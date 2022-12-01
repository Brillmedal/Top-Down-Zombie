/// @description shadow

draw_sprite_ext(sprite_index, 1, x - shadow, y + shadow, image_xscale, image_yscale, image_angle, c_black, 0.5);
draw_sprite_ext(sprite_index, 1, x, y, image_xscale, image_yscale, image_angle, image_blend, image_alpha);