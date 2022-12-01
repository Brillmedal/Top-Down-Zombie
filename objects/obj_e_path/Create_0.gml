/// @description Initialize
spd = 1;//set movement speed
sight = 128;//set how far the enemy can see
range = 64;//set how far the enemy can attack from
turnSpd = 7;//set how fast the enemy rotates
shootDelay = 30;//set how long after shooting before the enemy can shoot again
bulletSpd = 6;//set how fast the bullets move
target = obj_player;//set the object the enemy attacks
obstacle = obj_wall;//set the object(s) to avoid (for more than one object use a parent object)
vision = true;//set whether the enemy can follow the target anywhere in range or only within a cone of vision
visionAngle = 35;//set angle for vision cone
losWidth = 4;//distance in pixels from sprite origin of enemy to check for line of sight to target on either side of enemy (helps mitigate bullets hitting the corners of walls, the wider the enemy's bullet the larger the LoSwidth should be)

path = true;
image_speed = 0;
image_index = 2;
sPath = -1;
followed = false;

/*
To assign a path you have created to an obj_e_path enemy you must start the path in the creation code of the enemy:

Double Left Click (in room)
-> Creation Code
followPath = [path index];
path_start(followPath,[speed],path_action_restart,1);
*/