/// @description


//Prepare the sprites + animation control vars

image_speed = 0;
image_index = 1;
head_index = 0;                //Value to display the head sub-image at
legs_index = 0;                //Value to display the legs sub image at
body_angle=image_angle;    //Body image angle
head_angle=image_angle;    //Head image angle
//phy_rotation =  round(random(360)) //set physics angle to random between 360
image_angle = -(phy_rotation) //set first angle to match phys angle
death_frame = 20 //for death checks, make sure things happen correctly
inst_footsteps = 0 //footstep sound creation

//TEMP
tx_ty_dist = 0
tx_ty_dir = 0

//Movement + stat inits

wander = 0
turn = 0
inst_health = irandom_range(80,110) //starting health for instance
max_speed_mem = 1.5
max_speed_set = max_speed_mem //maximum desired speed
max_speed = max_speed_set //for rewriting
accel = 0.08 //(0.08 default)
phy_speed_x_last = 0 
phy_speed_y_last = 0
phy_direction = 0 //init direction
tx = 0
ty = 0
foot_volume = 0


//Horde + awareness inits

horde = 0 //is centre horde
edge = 0 //is edge of horde
squished = 0 //is pressed to a wall by other AI
close = 0 //is close to player
bump = 0 //is AI bumping other AI
prob = 0 //probability value to check if horde member should stop
see_tg = 0 //can instance see target
obj_self = obj_AI //what object is considered self
avoid_stop_spd = 0.15 //how slow should instance be travvel
pulse_base = 0.5 //time between interval pulses for avoiding walls
gap = 8 //pixels from centre coords to spot walls
diag = gap*0.7 //pixels for diagonal coords to check
adjust_base = 2
adiag_base = adjust_base*1 //diagonally
push_m = -35000 //how much to push away other AI (-30000 default amount)
push = push_m
see_cone = 0


//Behaviour inits

avoid_walls = 1 //is avoiding walls
scent = 0 //how much scent does AI of player?
scented = 0 //is zombie scented onto player
seek = false; //should instance path to player as default
global.ai_count += 1 //total AI count, plus one to indicate creation
min_sound = 3.3 //minimum percentage of sound to be triggered by
idle = 1 //starts idle or not
recoil = 0 //init recoil direction
test = 0 //init for test values


//Pathing and sight

sight_min = 400 //how much sight when Idle
sight_max = 800 //how much sight when seeking
sight = sight_min;//set how far the enemy can see
hearing = 800 //max distance instance can hear player
sensitivity = 0.7 //how sensitive is hearing
vision_angle = 35;//set angle for vision cone
range = 64; //set how far the enemy can attack from ///UNNECCESSARY?
target = obj_player;//set the object the enemy attacks
obstacle = obj_phy_barrier;//set the object(s) to avoid (for more than one object use a parent object)
los_max = 12 //distance in pixels from sprite origin of enemy to check for line of sight to target on either side of enemy
los_width = los_max;
look_ahead = 35 //how many base blocks to look ahead 


//Setup path

scr_choosexy(10,x,y,true)
path = path_add(); //begin to create path
mp_grid_path(global.enemyGrid,path,x,y,tx,ty,1); //map initially
path_set_kind(path, 1); //set path as precise
alarm[2] = global.path_delay
path_delay = global.path_delay


//Init path vars

length = 0 //init length of path
ref=0 //for angle weight
focusx = 0 //for avoidance of objects
focusy = 0
fxx = 0 //actual wall adjustment coords
fyy = 0
pulse = 1 //init for pulsing avoidance
f_chance = 0 //calc chance for spotting target


//Init directions/loops


top_right = 0 //init directions for awareness
top_left = 0
bottom_right = 0
bottom_left = 0
up = 0
down = 0
left = 0
right = 0
n = 0
ne = 0
nw = 0
e = 0
w = 0
s = 0
se = 0
sw = 0
ref1 = 0 //Angle weights
ref2 = 0
ref3 = 0
ref4 = 0
newdir = 0
i_1=0 //vars for chosing closest point to run to
i_2=0
i_3=0
i_4=0
check = 0 //init check for counting 
_check = 0
nAI = 0  //if other detected, allow bump == 1 to perform excessive manouver
nwAI = 0
neAI = 0
wAI = 0
eAI = 0
swAI = 0
seAI = 0
sAI = 0


///Initialize trails:

particle_system = part_system_create();
particle_emitter = part_emitter_create(particle_system);
particle_trails = part_type_create();
part_type_sprite(particle_trails, spr_player, false, true, false);
part_type_colour1(particle_trails, c_white);
part_type_alpha2(particle_trails, 1.0, 0.0);
part_type_life(particle_trails, room_speed*100, room_speed*100);
part_type_scale(particle_trails,0.2,0.2)
//part_system_depth(particle_trails,depth) //set particles to be



//Create shadow

shadow = instance_create_layer(x,y,"Instances_shadow",obj_AI_shadow) //create shadow
with (shadow) 
	{
		image_angle = other.image_angle
		image_xscale = other.image_xscale
		image_yscale = other.image_yscale
		legs_index = other.legs_index
		body_angle = other.body_angle
		head_angle = other.head_angle
	}
		
		
//Begin sounds

if global.mute == false && (point_distance(x,y,target.x,target.y) < 200) //if not muted and close enough to player
	{
		inst_footsteps = audio_play_sound(snd_footsteps_1, 1, 1); //"begin" playing of sound at start of room
	}