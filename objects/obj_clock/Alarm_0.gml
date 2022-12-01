/// @description Tick minutes

//then at 60, set hour
if !(global.minute == 50) //if minutes does NOT == 50 then add 10 mins
then { global.minute += 10 } else { alarm[1] = 1; } //otherwise trigger alarm to set hour
alarm[0] = global.tick_speed; //tick again

