///@description Rotate on spot
if (pthEnd == true)
{
    mp_grid_path(global.enemyGrid,path,eId.x,eId.y,xstart,ystart,true);
    path_start(path,spd,path_action_reverse,0);
    pthEnd = false;
}
else
{
    mp_grid_path(global.enemyGrid,path,xstart,ystart,eId.x,eId.y,true);
    path_start(path,spd,path_action_reverse,0);
    pthEnd = true;
}