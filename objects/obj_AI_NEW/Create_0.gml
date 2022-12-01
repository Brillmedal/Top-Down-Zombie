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

//Movement + stat inits

wander = 0
turn = 0
max_speed_mem = 1.5
max_speed_set2 = max_speed_mem
max_speed_set = max_speed_mem //maximum desired speed
max_speed = max_speed_set //for rewriting
accel = 0.08 //(0.08 default)
phy_speed_x_last = 0 
phy_speed_y_last = 0
phy_direction = 0 //init direction
alerted = 0 //is zomb alerted

//Horde awareness inits

horde = 0 //is centre horde
edge = 0 //is edge of horde
squished = 0 //is pressed to a wall
close = 0 //is close to player
prob = 0 //probability value to check if horde member should stop


//Pathing and sight

sight = 200;//set how far the enemy can see
hearing = 800 //max distance instance can hear player
sensitivity = 0.7 //how sensitive is hearing
vision_angle = 35;//set angle for vision cone
range = 64; //set how far the enemy can attack from
target = obj_player;//set the object the enemy attacks
obstacle = obj_phy_barrier;//set the object(s) to avoid (for more than one object use a parent object)
los_max = 12 //distance in pixels from sprite origin of enemy to check for line of sight to target on either side of enemy (helps mitigate bullets hitting the corners of walls, the wider the enemy's bullet the larger the LoSwidth should be)
los_width = los_max;
look_ahead = 35 //how many base blocks to look ahead 



//Behaviour init

avoid_walls = 1
wait = false;//set whether the enemy can follow the target anywhere in range or only within a cone of vision
seek = false; //should instance path to player as default
global.ai_count += 1 //total AI count, plus one to indicate
min_sound = 3.3 //minimum percentage of sound to be triggered by
idle = 1 //starts idle or not


//Setup path

tx = target.x;
ty = target.y;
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
see_tg = 0 //can instance see target
fxx = 0 //actual wall adjustment coords
fyy = 0


//Avoidance vars

avoid_stop_spd = 0.15
pulse_base = 0.5 //time between interval pulses for avoiding walls
gap = 8 //pixels from centre coords to spot walls
diag = gap*0.7 //pixels for diagonal coords to check
adjust_base = 2
adiag_base = adjust_base*1 //diagonally
obj_self = obj_AI_NEW //what object is considered self
push_m = -35000 //how much to push away other AI (-30000 default amount)
push = push_m


//Init directions/loops

scent = 0
scented = 0
top_right = 0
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
start_x = 0
start_y = 0
recoil = 0
ref1 = 0
ref2 = 0
ref3 = 0
ref4 = 0
newdir = 0
i_1=0 //vars for chosing closest point to run to
i_2=0
i_3=0
i_4=0
pulse = 1 //init for pulsing avoidance
f_chance = 0 //calc chance for spotting target
test = 0
bump = 0
check = 0





///Initialize trails:

particle_system = part_system_create();
particle_emitter = part_emitter_create(particle_system);
particle_trails = part_type_create();
part_type_sprite(particle_trails, spr_player229, false, true, false);
part_type_colour1(particle_trails, c_white);
part_type_alpha2(particle_trails, 1.0, 0.0);
part_type_life(particle_trails, room_speed*100, room_speed*100);
part_type_scale(particle_trails,0.2,0.2)
//part_system_depth(particle_trails,depth) //set particles to be below darkness