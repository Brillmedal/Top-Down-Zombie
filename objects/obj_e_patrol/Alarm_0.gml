///@description Assign flag and calculate path
with (obj_flag)
{
    if (eId == other.eId)
    {other.eId = id;}
}

//rotateonspot image_angle fix
if (x == eId.x && y < eId.y)
{
    direction = 270;
    image_angle = direction;
}
if (x == eId.x && y > eId.y)
{
    direction = 90;
    image_angle = direction;
}
if (y == eId.y && x > eId.x)
{
    direction = 180;
    image_angle = direction;
}

//start path to flag
path = path_add();
mp_grid_path(global.enemyGrid,path,x,y,eId.x,eId.y,true);
path_start(path,spd,path_action_reverse,0);