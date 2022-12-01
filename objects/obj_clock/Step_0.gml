/// @description Continue night variables


if keyboard_check_pressed(global.skip_hour) { alarm[1] = true } //if key is pressed then add time

uls_set_shadow_color(global.darkness,5) //set darkness depending on time

///trigger night time
if (global.dark == 1)
    {
        if (global.darkness < global.dark_alpha) //if current darkness is less than desired target
            {
                global.darkness += 0.01 //increase alpha
            }
    }

///trigger day time
if (global.dark == 0) 
    {
        if (global.darkness > global.dark_alpha_min) //if darkness is over minimum alpha then 
            {
                global.darkness -= 0.01 //subtract alpha
            }
    }
        
        
if (global.dark_override == 0) //check if ignore time cycle
	{
		if (global.hour >= 18) || (global.hour <= 5)	//If above 18:00 and below 5:00
		then
		    {
		        global.dark = 1 //then set dark outside and trigger night, else daytime
		    }
		else    
		    {
		        global.dark = 0
		    }
	}
