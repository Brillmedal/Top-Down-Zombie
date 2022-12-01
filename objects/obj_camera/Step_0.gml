/// @description Allow camera to follow

global.vx = (x-(global.vw/2)) //set coords to top left corner of camera
global.vy = (y-(global.vh/2)) 
global.avx = (global.vx-10)//offset view -10 pixels
global.avy = (global.vy-10)

chunk_sizex = global.chunk_sizex //set to broadcasted size
chunk_sizey = global.chunk_sizey

//begin chunking system
chunk_x_last = chunk_x //set memory of chunk for later
chunk_x = round((global.vx/chunk_sizex)+0.3) //let the chunk be room size divided by chunk size +0.3 to offset round
if !(chunk_x_last == chunk_x)  //if current chunk does not == same as last chunk
	{
		if (chunk_x_last < chunk_x) { script_execute(scr_chunk_xright) } //check if gone up or down
		if (chunk_x_last > chunk_x) { script_execute(scr_chunk_xleft) } //then run according script
	}
	
chunk_y_last = chunk_y
chunk_y = round(global.vy/chunk_sizey)
if !(chunk_y_last == chunk_y)	//if current chunk does not == same as last chunk
	{
		if (chunk_y_last < chunk_y) { script_execute(scr_chunk_ydown) } //check if gone up or down
		if (chunk_y_last > chunk_y) { script_execute(scr_chunk_yup) } //then run according script
	}


//set obj chunks to reccomended new chunk calculated by scripts above

global.chunk1x_rm = chunk1x*chunk_sizex
global.chunk1y_rm = chunk1y*chunk_sizey
global.chunk2x_rm = chunk2x*chunk_sizex
global.chunk2y_rm = chunk2y*chunk_sizey
global.chunk3x_rm = chunk3x*chunk_sizex
global.chunk3y_rm = chunk3y*chunk_sizey
global.chunk4x_rm = chunk4x*chunk_sizex
global.chunk4y_rm = chunk4y*chunk_sizey
global.chunk5x_rm = chunk5x*chunk_sizex
global.chunk5y_rm = chunk5y*chunk_sizey
global.chunk6x_rm = chunk6x*chunk_sizex
global.chunk6y_rm = chunk6y*chunk_sizey
global.chunk7x_rm = chunk7x*chunk_sizex
global.chunk7y_rm = chunk7y*chunk_sizey
global.chunk8x_rm = chunk8x*chunk_sizex
global.chunk8y_rm = chunk8y*chunk_sizey
global.chunk9x_rm = chunk9x*chunk_sizex
global.chunk9y_rm = chunk9y*chunk_sizey

if global.aiming == 1  //if character is aiming 
{ follow = mouse } //ask camera to follow mouse
else
{ follow = default_follow } //otherwise set to default

var x_xto = (xto - x)/cam_spd;  //create desired direction/distance to move camera in
var y_yto = (yto - y)/cam_spd; //find distance between camera and target, divide by cam speed

if abs(x_xto) >= 0.15 { x += (xto - x)/cam_spd }; //if distance is less more than 0.15 then begin move
if abs(y_yto) >= 0.15 { y += (yto - y)/cam_spd };

if (follow != mouse) //if no mouse then 
{
	if !(cam_spd = spd) { cam_spd -= decay }  //if speed is not correct, decrease value and clamp
	clamp(cam_spd,spd,aim_spd)
	xto = (follow.x) //set target coods back to following object
	yto = (follow.y)
}
else
{ 
	cam_spd = aim_spd //if mouse then divide distance/3 between defualt and mouse.
	xto = default_follow.x - (default_follow.x - mouse_x)/3;  //then set these as target coords
	yto = default_follow.y - (default_follow.y - mouse_y)/3;  //camera will meet 2/3rds way between mouse and obj_
	
	
}

var vm = matrix_build_lookat(x,y,-10,x,y,0,0,1,0); //rebuild camera
camera_set_view_mat(camera,vm); //set cam finally
