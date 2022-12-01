//Initialise GLOBAL variables
scr_init_globals();

//Prepare the player sprites
phy_rotation =  round(random(360)) //set physics angle to random between 360
image_angle = -(phy_rotation) //set first angle to match phys angle
image_speed=0

//Movement + stat inits
global.running = 0;      //Not running at start
global.player_speed = global.walk_speed;         //Set starting walk speed
global.stamina = global.max_stamina //reset stamina
global.tired = 0		//is player exhausted?
global.aiming = 0
global.moving = 0 //player not moving
global.foot_speed = 1 //init for footsteps sound 
global.player_noise = 0 //begin sound at 0
alarm[1] = 5; // alarm for reactivating objects
phy_speed_x_last = 0 //init coord memory
phy_speed_y_last = 0



//Set torch vars
torch = 0 //torch off intitially
global.player_torch_id = noone //set global id so ID can be accessed elsewhere. Make sure it's cleared first
global.player_torch_angle = 0 
global.player_glow_id = noone 


with(instance_create_depth(x,y,depth-10,obj_glow)) //create light glow on player
	{
		global.player_glow_id = id //store ID of obj
		uls_set_light_range(global.player_glow_id, global.player_glow_range) //set params of light
		uls_set_light_alpha(global.player_glow_id, global.player_glow_alpha)
	}


//Animation control vars

head_index = 0;                //Value to display the head sub-image at
legs_index = 0;                //Value to display the legs sub image at
body_angle=image_angle;    //Body image angle
head_angle=image_angle;    //Head image angle

//Misc Inits

c_shoot = 1 //init player gun, can shoot	
firing = 0 //tell game not currently firing
global.player_dead = 0