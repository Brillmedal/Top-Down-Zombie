///@function scr_random_xy();
///@description Get random coordinates
function scr_random_xy() {
	rX = irandom(room_width);
	rY = irandom(room_height);
	var _loopExit = 0;
	while (_loopExit < randomLocationAttempts && (collision_rectangle(rX-12,rY-12,rX+11,rY+11,obj_wall,1,1)))//make sure the location is empty (i.e. 24px box)
	{
	    rX = irandom(room_width);
	    rY = irandom(room_height);
		_loopExit += 1;
	}
	if (_loopExit >= randomLocationAttempts)
	{show_debug_message("couldn't find random location");}


}
