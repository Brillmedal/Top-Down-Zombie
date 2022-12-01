/// @description Draw
draw_self();

if (global.dbug == true)
{
    //sight
    if (vision == true)
    {
        if (point_in_triangle(target.x,target.y,x,y,x+lengthdir_x(sight,image_angle-visionAngle),y+lengthdir_y(sight,image_angle-visionAngle),x+lengthdir_x(sight,image_angle+visionAngle),y+lengthdir_y(sight,image_angle+visionAngle)))
        {draw_set_color(c_lime);}
        else
        {draw_set_color(c_red);}
        draw_triangle(x,y,x+lengthdir_x(sight,image_angle-visionAngle),y+lengthdir_y(sight,image_angle-visionAngle),x+lengthdir_x(sight,image_angle+visionAngle),y+lengthdir_y(sight,image_angle+visionAngle),1)
    }
    else
    {
        if (collision_circle(x,y,sight,target,1,1))
        {draw_set_color(c_lime);}
        else
        {draw_set_color(c_red);}
        draw_circle(x,y,sight,1);
    }
    
    //line of sight (3 lines)
    if ((!collision_line(x,y,target.x,target.y,obstacle,1,1))
	&& (!collision_line(x+lengthdir_x(losWidth,point_direction(x,y,target.x,target.y)+90),y+lengthdir_y(losWidth,point_direction(x,y,target.x,target.y)+90),target.x+lengthdir_x(losWidth,point_direction(x,y,target.x,target.y)+90),target.y+lengthdir_y(losWidth,point_direction(x,y,target.x,target.y)+90),obstacle,0,1))
	&& (!collision_line(x+lengthdir_x(losWidth,point_direction(x,y,target.x,target.y)-90),y+lengthdir_y(losWidth,point_direction(x,y,target.x,target.y)-90),target.x+lengthdir_x(losWidth,point_direction(x,y,target.x,target.y)-90),target.y+lengthdir_y(losWidth,point_direction(x,y,target.x,target.y)-90),obstacle,0,1)))
    {draw_set_color(c_lime);}
    else
    {draw_set_color(c_red);}
    draw_line(x,y,target.x,target.y);
	draw_line(x+lengthdir_x(losWidth,point_direction(x,y,target.x,target.y)+90),y+lengthdir_y(losWidth,point_direction(x,y,target.x,target.y)+90),target.x+lengthdir_x(losWidth,point_direction(x,y,target.x,target.y)+90),target.y+lengthdir_y(losWidth,point_direction(x,y,target.x,target.y)+90));
	draw_line(x+lengthdir_x(losWidth,point_direction(x,y,target.x,target.y)-90),y+lengthdir_y(losWidth,point_direction(x,y,target.x,target.y)-90),target.x+lengthdir_x(losWidth,point_direction(x,y,target.x,target.y)-90),target.y+lengthdir_y(losWidth,point_direction(x,y,target.x,target.y)-90));

    //range
    if (collision_circle(x,y,range,target,1,1))
    {draw_set_color(c_lime);}
    else
    {draw_set_color(c_red);}
    draw_circle(x,y,range,1);
    
    //path
    if (patrol == true)
    {
        draw_set_color(c_yellow);
        if (path_exists(path))
        {draw_path(path,x,y,1);}
        if (path_exists(sPath))
        {draw_path(sPath,x,y,1);}
    }
}