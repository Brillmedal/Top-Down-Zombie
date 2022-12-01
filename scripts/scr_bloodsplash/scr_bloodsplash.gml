///@param angle

//create splash towards calling angle
function scr_bloodsplash(argument0)
{
	splash = instance_create_depth(x,y,depth+10,obj_blood)
	with (splash)
	{
		//calculate directionn of splat based on given angle
		xdir = lengthdir_x(5,argument0)
		ydir = lengthdir_y(5,argument0)
		image_angle = irandom_range(0,360)
		image_xscale = random_range(0.3,1)
		image_yscale = random_range(0.3,1)
		//set starting speed of splash to match relative direction
		h_speed = xdir + irandom_range(-3,3) //plus or minus 3 to give random splatter
		v_speed = ydir + irandom_range(-3,3)
	}
}