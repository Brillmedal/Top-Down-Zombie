///@param range			//how far to distribute coods from focus point
///@param tx			//coords in question
///@param ty
///@param change_xy //should script set tx and ty?

function scr_choosexy(argument0,argument1,argument2,argument3)
{

var check = 0 //to allow break of loop

do //complete this loop to adjust point
	{
		tempxx = argument1 + irandom_range(-argument0,argument0) //set coords plus random amount
		tempyy = argument2 + irandom_range(-argument0,argument0)
		check += 1 //count number of loops
		if check > 50 { break } //if more than 50 loops then forget
	}
until //until there is no collision at the point specified
!collision_line(argument1,argument2,tempxx,tempyy,obj_phy_barrier,1,1) && !collision_circle(tempxx,tempyy,14,obstacle,1,1)

if !(check >= 50) && argument3 = true //when finished loop, if check is not over 50, then send out the adapted coords
	{
		tx = tempxx; //set targetx variable to instance target's coords
		ty = tempyy; //set targety variable to instance target's coords}
	}
}