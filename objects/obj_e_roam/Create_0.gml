/// @description Initialize
spd = 1;//set movement speed
sight = 128;//set how far the enemy can see
range = 64;//set how far the enemy can attack from
turnSpd = 7;//set how fast the enemy rotates
shootDelay = 30;//set how long after shooting before the enemy can shoot again
bulletSpd = 6;//set how fast the bullets move
direction = irandom(360);
target = obj_player;//set the object the enemy attacks
obstacle = obj_wall;//set the object(s) to avoid (for more than one object use a parent object)
vision = true;//set whether the enemy can follow the target anywhere in range or only within a cone of vision
visionAngle = 35;//set angle for vision cone
randomLocationAttempts = 30;//times to try finding a path to an empty random location before giving up
losWidth = 4;//distance in pixels from sprite origin of enemy to check for line of sight to target on either side of enemy (helps mitigate bullets hitting the corners of walls, the wider the enemy's bullet the larger the LoSwidth should be)

roam = true;
image_speed = 0;
image_index = 0;

//choose random empty location to roam to
scr_random_xy();

//start path to random location
path = path_add();
mp_grid_path(global.enemyGrid,path,x,y,rX,rY,1);
path_start(path,spd,path_action_stop,0);