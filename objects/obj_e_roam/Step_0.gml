/// @description AI
#region Set state (roam or attack)
if (vision == true)
{
	//check cone of sight && lines of sight to target
    if (point_in_triangle(target.x,target.y,x,y,x+lengthdir_x(sight,image_angle-visionAngle),y+lengthdir_y(sight,image_angle-visionAngle),x+lengthdir_x(sight,image_angle+visionAngle),y+lengthdir_y(sight,image_angle+visionAngle))
    && (!collision_line(x,y,target.x,target.y,obstacle,1,1))
	&& (!collision_line(x+lengthdir_x(losWidth,point_direction(x,y,target.x,target.y)+90),y+lengthdir_y(losWidth,point_direction(x,y,target.x,target.y)+90),target.x+lengthdir_x(losWidth,point_direction(x,y,target.x,target.y)+90),target.y+lengthdir_y(losWidth,point_direction(x,y,target.x,target.y)+90),obstacle,0,1))
	&& (!collision_line(x+lengthdir_x(losWidth,point_direction(x,y,target.x,target.y)-90),y+lengthdir_y(losWidth,point_direction(x,y,target.x,target.y)-90),target.x+lengthdir_x(losWidth,point_direction(x,y,target.x,target.y)-90),target.y+lengthdir_y(losWidth,point_direction(x,y,target.x,target.y)-90),obstacle,0,1)))
    {
		roam = false;
		alarm[1] = 30;//roam delay
	}
    else if (alarm[1] < 0)
    {roam = true;}
}
else
{
	//check sight circle && lines of sight to target
    if (collision_circle(x,y,sight,target,1,1) && (!collision_line(x,y,target.x,target.y,obstacle,1,1))
	&& (!collision_line(x+lengthdir_x(losWidth,point_direction(x,y,target.x,target.y)+90),y+lengthdir_y(losWidth,point_direction(x,y,target.x,target.y)+90),target.x+lengthdir_x(losWidth,point_direction(x,y,target.x,target.y)+90),target.y+lengthdir_y(losWidth,point_direction(x,y,target.x,target.y)+90),obstacle,0,1))
	&& (!collision_line(x+lengthdir_x(losWidth,point_direction(x,y,target.x,target.y)-90),y+lengthdir_y(losWidth,point_direction(x,y,target.x,target.y)-90),target.x+lengthdir_x(losWidth,point_direction(x,y,target.x,target.y)-90),target.y+lengthdir_y(losWidth,point_direction(x,y,target.x,target.y)-90),obstacle,0,1)))
    {
		roam = false;
		alarm[1] = 30;//roam delay
	}
    else if (alarm[1] < 0)
    {roam = true;}
}
#endregion

#region Roam or attack
if (roam == true)
{
    //roam around
    if (rX > x-1 && rX < x+1 && rY > y-1 && rY < y+1)
    {
        scr_random_xy();
        mp_grid_path(global.enemyGrid,path,x,y,rX,rY,1);
        path_start(path,spd,path_action_stop,0);
    }
}
else
{
	path_end();//stop roaming path
    //attack target
    if (collision_circle(x,y,range,target,1,1))
    {
        image_angle = point_direction(x,y,target.x,target.y);
        if (alarm[0] < 0)
        {
            var _b = instance_create_layer(x,y,"Instances",obj_bullet);
            _b.speed = bulletSpd;
            _b.direction = image_angle;
            _b.image_angle = _b.direction;
            alarm[0] = shootDelay;
        }
    }
    else//move towards target
    {mp_potential_step_object(target.x,target.y,spd,obstacle);}
    //make sure a new random location will be calculated when the enemy goes back to roam
    rX = x;
    rY = y;
}
#endregion

//rotate
scr_gradual_rotate(turnSpd,direction);