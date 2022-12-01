/// @description AI
#region Set state (patrol or attack)
if (vision == true)
{
	//check cone of sight && lines of sight for target
    if (point_in_triangle(target.x,target.y,x,y,x+lengthdir_x(sight,image_angle-visionAngle),y+lengthdir_y(sight,image_angle-visionAngle),x+lengthdir_x(sight,image_angle+visionAngle),y+lengthdir_y(sight,image_angle+visionAngle))
    && (!collision_line(x,y,target.x,target.y,obstacle,1,1))
	&& (!collision_line(x+lengthdir_x(losWidth,point_direction(x,y,target.x,target.y)+90),y+lengthdir_y(losWidth,point_direction(x,y,target.x,target.y)+90),target.x+lengthdir_x(losWidth,point_direction(x,y,target.x,target.y)+90),target.y+lengthdir_y(losWidth,point_direction(x,y,target.x,target.y)+90),obstacle,0,1))
	&& (!collision_line(x+lengthdir_x(losWidth,point_direction(x,y,target.x,target.y)-90),y+lengthdir_y(losWidth,point_direction(x,y,target.x,target.y)-90),target.x+lengthdir_x(losWidth,point_direction(x,y,target.x,target.y)-90),target.y+lengthdir_y(losWidth,point_direction(x,y,target.x,target.y)-90),obstacle,0,1)))
    {patrol = false;}
    else
    {patrol = true;}
}
else
{
	//check sight circle && lines of sight for target
    if (collision_circle(x,y,sight,target,1,1) && (!collision_line(x,y,target.x,target.y,obstacle,1,1))
	&& (!collision_line(x+lengthdir_x(losWidth,point_direction(x,y,target.x,target.y)+90),y+lengthdir_y(losWidth,point_direction(x,y,target.x,target.y)+90),target.x+lengthdir_x(losWidth,point_direction(x,y,target.x,target.y)+90),target.y+lengthdir_y(losWidth,point_direction(x,y,target.x,target.y)+90),obstacle,0,1))
	&& (!collision_line(x+lengthdir_x(losWidth,point_direction(x,y,target.x,target.y)-90),y+lengthdir_y(losWidth,point_direction(x,y,target.x,target.y)-90),target.x+lengthdir_x(losWidth,point_direction(x,y,target.x,target.y)-90),target.y+lengthdir_y(losWidth,point_direction(x,y,target.x,target.y)-90),obstacle,0,1)))
    {patrol = false;}
    else
    {patrol = true;}
}
#endregion

#region Patrol or attack
if (patrol == true)
{
    if (!path_exists(path))
    {
        if (x > xstart-1 && x < xstart+1 && y > ystart-1 && y < ystart+1)//if at start of patrol route..
        {
            x = xstart;
            y = ystart;
            pthEnd = false;
            //delete path back to patrol route
            if (path_exists(sPath))
            {path_delete(sPath);}
            //start path to flag
            path = path_add();
            mp_grid_path(global.enemyGrid,path,x,y,eId.x,eId.y,true);
            path_start(path,spd,path_action_reverse,0);
            image_angle = direction;
        }
        else if (!path_exists(sPath))//if not on patrol route..
        {
            //start path back to patrol route
            sPath = path_add();
            mp_grid_path(global.enemyGrid,sPath,x,y,xstart,ystart,true);
            path_start(sPath,spd,path_action_stop,0);
        }
    }
}
else
{
	//stop patrolling path
	if (path_exists(path))
    {path_delete(path);}
    if (path_exists(sPath))
    {path_delete(sPath);}
    alarm[2] = -1;
    //attack target
    if (collision_circle(x,y,range,target,1,1))
    {
        //shoot
        image_angle = point_direction(x,y,target.x,target.y);
        if (alarm[1] < 0)
        {
            var _b = instance_create_layer(x,y,"Instances",obj_bullet);
            _b.speed = bulletSpd;
            _b.direction = image_angle;
            _b.image_angle = _b.direction;
            alarm[1] = shootDelay;
        }
    }
    else//move towards target
    {mp_potential_step_object(target.x,target.y,spd,obstacle);}
}

//rotate on spot
if (rotateOnSpot == true)
{
    if (path_exists(path))
    {
        if (image_angle != direction)
        {
            path_end();
            alarm[2] = 2;
        }
    }
}
#endregion

//rotate
scr_gradual_rotate(turnSpd,direction);