camera = camera_create();

var vm = matrix_build_lookat(x,y,-10,x,y,0,0,1,0); //construct camera view
var pm = matrix_build_projection_ortho(global.vw,global.vh,1,10000);

camera_set_view_mat(camera,vm); //set camera view param
camera_set_proj_mat(camera,pm);

view_camera[0] = camera //begin

default_follow = obj_player  //obj to follow as default
follow = obj_player;  //temp parameters init
mouse = 0 //not following mouse
xto = x; //set view target as camera x/y
yto = y;
cam_spd = 16 //speed camera (higher is slower; 36 default)
aim_spd = 36 //speed camera moves when aiming
spd = 16 //camera speed moves to catch up with player
decay = 0.5 //speed to decay camera speed


global.vx = x //globally broadcast centre of camera
global.vy = y
global.avx = (global.vx-(global.vx-10))//adjust coords to top left instead of centre
global.avy = (global.vy-(global.vx-10))

//chunk vars 
chunk_x = round(global.vx/global.chunk_sizex) //let the chunk be room size divided by chunk size
chunk_y = round(global.vy/global.chunk_sizey) //then round up to find the chunk camera is in.
chunk_x_last = chunk_x //set to remember last chunk for later
chunk_y_last = chunk_y

//Init chunk starting conditions in grid formation

chunk1x = (chunk_x)-1
chunk1y = (chunk_y)-1
chunk2x = (chunk_x)
chunk2y = (chunk_y)-1
chunk3x = (chunk_x)+1
chunk3y = (chunk_y)-1
chunk4x = (chunk_x)-1
chunk4y = (chunk_y)
chunk5x = (chunk_x)
chunk5y = (chunk_y)
chunk6x = (chunk_x)+1
chunk6y = (chunk_y)
chunk7x = (chunk_x)-1
chunk7y = (chunk_y)+1
chunk8x = (chunk_x)
chunk8y = (chunk_y)+1
chunk9x = (chunk_x)+1
chunk9y = (chunk_y)+1

