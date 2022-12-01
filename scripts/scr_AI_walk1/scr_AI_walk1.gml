///@param walk_direction

function scr_AI_walk1(argument0)
{
	
var newdir = argument0
m_speed = max_speed //temp var for use in this script, set to default speed

//reset direction vars

top_right = 0
top_left = 0
bottom_right = 0
bottom_left = 0
up = 0
down = 0
left = 0
right = 0

m_speed = m_speed*abs(((ref/400)-1)) //change speed to match angle weight

//determine angle of direction
if (newdir < 90) && (newdir > 0) {top_right = 1} else {top_right = 0}
if (newdir < 360) && (newdir > 270) {bottom_right = 1} else {bottom_right = 0}
if (newdir < 270) && (newdir > 180) {bottom_left = 1} else {bottom_left = 0}
if (newdir < 180) && (newdir > 90) {top_left = 1} else {top_left = 0}

//determine general directions
if top_right || top_left {up = 1} else {up = 0}
if bottom_right || bottom_left {down = 1} else {down = 0}
if bottom_left || top_left {left = 1} else {left = 0}
if bottom_right || top_right {right = 1} else {right = 0}


if top_right //if between 90 and zero
then 
	{ //RIGHT
		var ii = newdir/90 //gives value between 0 and 1
		var jj = abs(ii-1) //gives remainder
		var ij = abs(abs(ii-jj)-1) //finds how close to 0.5 the values are (how close to diagonal) 0 is 90 degs and 1 is 45 degs
		var sq_ij = (1 + (ij*0.414)) // find the square of this number in relation to multiplying speed
		m_speed = m_speed*sq_ij //finally allow max speed based on vectors	
		
		if phy_speed_x < m_speed*jj
		{ phy_speed_x += accel*jj }
		
	 //UP
		if phy_speed_y > -m_speed*ii //if speed is over adjusted then, decrease
		{ phy_speed_y -= accel*ii }	
		
	//clamp speed to not jump below zero
		clamp(phy_speed_x,0,m_speed*jj)
		clamp(phy_speed_y,-m_speed*ii,0)
	}
	
if bottom_right //if between 360 and 270
then 
	{ //RIGHT
		var ii = (newdir-270)/90 //gives value between 0 and 1
		var jj = abs(ii-1) //gives remainder
		var ij = abs(abs(ii-jj)-1) //finds how close to 0.5 the values are (how close to diagonal) 0 is 90 degs and 1 is 45 degs
		var sq_ij = (1 + (ij*0.414)) // find the square of this number in relation to multiplying speed
		m_speed = m_speed*sq_ij //finally allow max speed based on vectors

		if phy_speed_x < m_speed*ii
		{ phy_speed_x += accel*ii }
		
		//DOWN
		if phy_speed_y < m_speed*jj
		{ phy_speed_y += accel*jj }	
		
		clamp(phy_speed_x,0,m_speed*ii)
		clamp(phy_speed_y,0,m_speed*jj)

	}
	

	if bottom_left //if between 270 and 180
then 
	{ //DOWN
		var ii = (newdir-180)/90 //gives value between 0 and 1
		var jj = abs(ii-1) //gives remainder
		var ij = abs(abs(ii-jj)-1) //finds how close to 0.5 the values are (how close to diagonal) 0 is 90 degs and 1 is 45 degs
		var sq_ij = (1 + (ij*0.414)) // find the square of this number in relation to multiplying speed
		m_speed = m_speed*sq_ij //finally allow max speed based on vectors

		if phy_speed_y < m_speed*ii
		{ phy_speed_y += accel*ii }
		
		
	//LEFT
		if phy_speed_x > -m_speed*jj
		{ phy_speed_x -= accel*jj }
		
		clamp(phy_speed_y,0,m_speed*ii)
		clamp(phy_speed_x,-m_speed*jj,0)
	}
	
	

	if top_left //if between 180 and 90
	then 
	{ //LEFT
		var ii = (newdir-90)/90 //gives value between 0 and 1
		var jj = abs(ii-1) //gives remainder
		var ij = abs(abs(ii-jj)-1) //finds how close to 0.5 the values are (how close to diagonal) 0 is 90 degs and 1 is 45 degs
		var sq_ij = (1 + (ij*0.414)) // find the square of this number in relation to multiplying speed
		m_speed = m_speed*sq_ij //finally allow max speed based on vectors

		if phy_speed_x > -m_speed*ii
		{ phy_speed_x -= accel*ii }
		
		//UP
		if phy_speed_y > -m_speed*jj
		{ phy_speed_y -= accel*jj }
		
		clamp(phy_speed_x,-m_speed*ii,0)
		clamp(phy_speed_y,-m_speed*jj,0)
	}



//decellerate
if !up 
	{	if !(phy_speed_y > 0)		//if not trying to move up, and speed is not going		
		then									//downwards
			{
				phy_speed_y += global.ai_slow			// move downwards to decellerate							
			}
	}
				
if !down
	{	if !(phy_speed_y < 0)	//if not trying to move down and speed is not going
		then							//upwards
			{
				phy_speed_y -= global.ai_slow	// subtract decelleration speed
			}
	}
if !left
	{	if !(phy_speed_x > 0)			//if key==false and speed is not less than 0,	
		then 
			{
				phy_speed_x += global.ai_slow			// subtract decelleration speed				
			}
	}
if !right
	{	 if !(phy_speed_x < 0)				//if key==false and speed is not less than 0,
		 then 
			{
				phy_speed_x -= global.ai_slow			// subtract decelleration speed					
			}
	}




}

