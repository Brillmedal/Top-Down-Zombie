/// @description Initialize
spd = 1;//set movement speed
sight = 128;//set how far the enemy can see
range = 64;//set how far the enemy can attack from
turnSpd = 7;//set how fast the enemy rotates
shootDelay = 30;//set how long after shooting before the enemy can shoot again
bulletSpd = 6;//set how fast the bullets move
target = obj_player;//set the object the enemy attacks
obstacle = obj_wall;//set the object(s) to avoid (for more than one object use a parent object)
vision = false;//set whether the enemy can follow the target anywhere in range or only within a cone of vision
visionAngle = 35;//set angle for vision cone
losWidth = 4;//distance in pixels from sprite origin of enemy to check for line of sight to target on either side of enemy (helps mitigate bullets hitting the corners of walls, the wider the enemy's bullet the larger the LoSwidth should be)

patrol = true;
pthEnd = true;
image_speed = 0;
image_index = 1;
alarm[0] = 1;//alarm to start moving towards flag
sPath = -1;

/*
To assign an enemy to a flag for patrolling back and forth,
you must give each enemy and flag a corresponding 'eId' in their creation code:

Double Left Click (in room)
-> Creation Code
eId = #;
rotateOnSpot = false;//true = rotate on spot | false = rotate while moving

NOTE: to have a straight vertical/horizontal path between the enemy and flag, they must be in the middle of a cell-
-rotateOnSpot will not work if the line isn't straight up & down/left & right
*/