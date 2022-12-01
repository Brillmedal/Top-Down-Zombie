///@description Calculate bullet 

var xx, yy, dx, dy, instance, first_instance, first_instance2, instance2

//set ref coods

dx = 0;
dy = 0;

//set coords to stretch in direction provided by calling instance
xx = x + lengthdir_x(800, dir);
yy = y + lengthdir_y(800, dir);

//set collision instances
first_instance = collision_line(x, y, xx, yy, obj_AI, true,true); //AI instance
first_instance2= collision_line(x, y, xx, yy, obj_phy_barrier, true, true); //barrier instance


//if AI is closer than wall, or no zombie in line then use wall as example for code
if (distance_to_object(first_instance) > distance_to_object(first_instance2)) || first_instance = noone 
then	{ first_instance = first_instance2 }

//using selected instance if exists
if first_instance != noone
    {
    dx = xx - x; //get relative coords from player, up to the lengthdir of where bullet should end up
    dy = yy - y;
    while (abs(dx) >= 1 || abs(dy) >= 1) //while coords are above 1
        {
	        dx /= 2; //half the value of coords
	        dy /= 2;
		
			//if AI is closer than wall, or no zombie in line then use wall as example for code
	        instance = collision_line(x, y, xx - dx, yy - dy, obj_AI, true, true);
			instance2 = collision_line(x, y, xx - dx, yy - dy, obj_phy_barrier, true, true);
			if (distance_to_object(instance) > distance_to_object(instance2)) || instance = noone
			then	{ instance = instance2 }

	        if (instance != noone) //if there is still actually object at new coords
	            {					//set instance to new discovered one
		            first_instance = instance;
		            xx -= dx;		//shrink coords until they match
		            yy -= dy;
	            }
        }
	with (first_instance) //call on other instance
	
		{	
			if object_index = obj_AI //if instance is zombie
			{
				inst_health -= irandom_range(30,50) //subtract health randomly
				recoil = point_direction(x,y,other.x,other.y) //get recoil direction
				scr_recoil(-800,recoil) //perform recoil
				scr_bloodsplash(recoil) //send blood splash back at recoil direction
				scr_bloodsplash(recoil)
			}
		}
    }
cx = xx - dx; //set final coods based on new length dir minus the unit of subtract
cy = yy - (dy * 2);
//give image scale based on these calcs, then divide by the length of the sprite
image_xscale = point_distance(x, y, cx, cy) / 256; 

