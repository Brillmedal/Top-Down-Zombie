// Script assets have changed for v2.3.0 see
///@param layer_id
///@param surface
///@param alpha
function scr_set_roof_surface(argument0,argument1,argument2){
	
surface_set_target(argument1); ///target surface already created before script call
draw_clear_alpha(c_black,0) //clear surface
gpu_set_blendmode(bm_normal);
	
var lay_id = layer_get_id(argument0); //get layer id to grab for draw
var map_id = layer_tilemap_get_id(lay_id);

var xv = round(global.avx) //store relative xy camera coods as easy variables
var yv = round(global.avy)

		gpu_set_blendmode(bm_normal)
		draw_tilemap(map_id,-xv,-yv); //draw at 0 but subtract the view coords, since it's drawing relative to surface
		gpu_set_blendmode(bm_normal)

	    //draw glow 
    with(obj_player)
        {
            gpu_set_blendmode(bm_subtract); //subtracting colour from surface
			draw_sprite_ext(spr_light,0,x-xv,y-yv,global.player_sight,global.player_sight,0,c_black,1); //draw at size and location specified in character create
			gpu_set_blendmode(bm_normal) //reset blendmode

        }
	
draw_set_alpha(argument2) //set alpha of surface to equal desired
surface_reset_target();
draw_surface(argument1,xv,yv); //draw surface (can access because global)
draw_set_alpha(1) //reset alpha

}