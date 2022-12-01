///@param targetargx
///@param targetargy
///@param LOS_width


// will check if there is no collision to coords and return 1 if has sightline
function scr_collisionline(argument0,argument1,argument2)
{
	var targx = argument0 //begin vars from arguements
	var targy = argument1
	var loswid = argument2
	
	
if
	//use 3 lines and check for collisions on any, LOS width will define how far apart they are
	(!collision_line(x,y,targx,targy,obstacle,1,1)) //if cant see target through walls
	&& (!collision_line(x+lengthdir_x(loswid,point_direction(x,y,targx,targy)+90),y+lengthdir_y(loswid,point_direction(x,y,targx,targy)+90),targx+lengthdir_x(loswid,point_direction(x,y,targx,targy)+90),targy+lengthdir_y(loswid,point_direction(x,y,targx,targy)+90),obstacle,0,1))
	&& (!collision_line(x+lengthdir_x(loswid,point_direction(x,y,targx,targy)-90),y+lengthdir_y(loswid,point_direction(x,y,targx,targy)-90),targx+lengthdir_x(loswid,point_direction(x,y,targx,targy)-90),targy+lengthdir_y(loswid,point_direction(x,y,targx,targy)-90),obstacle,0,1))
	then	{ return (1) }	else	{ return (0) } //return 1 if can see target, 0 if not.
}