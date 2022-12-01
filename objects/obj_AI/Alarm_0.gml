/// @description wall avoid timer
if tx_ty_dist > 40 && phy_speed < avoid_stop_spd //if not super close to player and slowing
	{
		if avoid_walls = 1
		then { avoid_walls = 0 }
		else { avoid_walls = 1 } //toggle avoid walls
		alarm[0] = room_speed*pulse //time between interval pulses
	}