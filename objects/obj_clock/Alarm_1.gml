/// @description Sets hours when called
// if 24 hours then set to zero, and then add 1 day

if !(global.hour == 24) //if hour is NOT at 24, then 
then
    {
        global.hour += 1 //add an hour and reset minutes
        global.minute = 0
    }
else
    {
        global.hour = 0; // otherwise if hour is 24 then reset clock to zero
        global.day += 1; //add one day
    }
    


