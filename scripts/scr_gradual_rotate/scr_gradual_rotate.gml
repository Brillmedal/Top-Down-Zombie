///@function scr_gradual_rotate(turnSpd, targAng);
///@description Rotate an object towards an input angle at the input speed
///@param {real} turnSpd The speed the object will rotate towards the target angle
///@param {real} targAng The target angle to rotate towards
function scr_gradual_rotate(argument0, argument1) {
	var _turnSpd = argument0;
	var _targAng = argument1;
	if (_targAng > 360)
	{_targAng -= 360;}
	if (_targAng < 0)
	{_targAng += 360;}

	var _anti = _targAng-image_angle;
	var _clock = image_angle+(360-_targAng);
	if (_anti < 0)
	{_anti += 360;}
	if (_clock > 360)
	{_clock -= 360;}

	if (_anti < _clock)
	{
	    if (_anti < _turnSpd)
	    {image_angle = _targAng;}
	    else
	    {
	        image_angle += _turnSpd;
	        if (image_angle > 360)
	        {image_angle -= 360;}
	    }
	}
	else
	{
	    if (_clock < _turnSpd)
	    {image_angle = _targAng;}
	    else
	    {
	        image_angle -= _turnSpd;
	        if (image_angle < 0)
	        {image_angle += 360;}
	    }
	}


}
