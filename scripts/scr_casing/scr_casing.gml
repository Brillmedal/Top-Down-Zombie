///@param gun_x
///@param gun_y

//create casing
function scr_casing(argument0,argument1)
{
	casing = instance_create_depth(argument0,argument1,depth+10,obj_casing)
	with (casing)
	{
		//calculate direction based on pointing of chacacter
		var i = irandom_range(0,1) //left or right of gun?
		var ix = irandom_range(80,100) //randomise angle slightly
		var iy = irandom_range(80,100) //randomise angle
		if i = 1 then //if decided then flip direction of casing
			{
				ix = -ix;
				iy = -iy;
			}
		xdir = lengthdir_x(10,obj_player.body_angle-ix)
		ydir = lengthdir_y(10,obj_player.body_angle-iy)
		image_angle = irandom_range(0,360)
		image_xscale = 0.7
		image_yscale = 0.7
		//set starting speed of splash to match relative direction
		physics_apply_impulse(x,y,xdir/(irandom_range(15,25)),ydir/(irandom_range(15,25)))
	}
}