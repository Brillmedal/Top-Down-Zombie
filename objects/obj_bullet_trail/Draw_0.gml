/// @description Draw sprite
{
	gpu_set_blendmode(bm_add); //draw sprite at set length, rotation and alpha
	draw_sprite_ext(sprite_index,image_index,x,y,image_xscale,1,dir,c_yellow,alpha);
	gpu_set_blendmode(bm_normal); 
}