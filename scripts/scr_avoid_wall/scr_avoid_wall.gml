///@param tempx
///@param tempy

function scr_avoid_wall(argument0,argument1)
{
	
//check for wall collisions
	
adjust = adjust_base//pixels from centre instance to adjust path
adiag = adiag_base//diagonally
focusx = 0 //reset for script
focusy = 0
bump = 0 //has instance bumped other 

//Horde reset

knock = 0
wall = 0
edge = 0
horde = 0
squished = 0
close = 0
freq = 15 //how often to trigger pushing

var inc = 0.15 //how much to increment live adjustment


		if distance_to_object(obstacle) < 100 //if close to obstacle
			{
				//Check meetings with obstacle
				if place_meeting(x,y-gap,obstacle) {n=1; wall += 1} else {n=0} //if so, let var know which direction
				if place_meeting(x-diag,y-diag,obstacle) {nw=1; wall += 1} else {nw=0}
				if place_meeting(x+diag,y-diag,obstacle) {ne=1; wall += 1} else {ne=0}
				if place_meeting(x-gap,y,obstacle) {w=1; wall += 1} else {w=0}
				if place_meeting(x+gap,y,obstacle) {e=1; wall += 1} else {e=0}
				if place_meeting(x-diag,y+diag,obstacle) {sw=1; wall += 1} else {sw=0}
				if place_meeting(x+diag,y+diag,obstacle) {se=1; wall += 1} else {se=0}
				if place_meeting(x,y+gap,obstacle) {s=1; wall += 1} else {s=0}
			}
		if distance_to_object(obj_self) < 100 //if close to AI then activate
			{
				//Check meetings with other AI
				nAI = instance_place(x,y-gap,obj_self); if nAI {n=1; bump = 1; knock += 1}  //if other detected, allow bump == 1 to perform excessive manouver
				nwAI = instance_place(x-diag,y-diag,obj_self); if nwAI {nw=1; bump = 1; knock += 1}
				neAI = instance_place(x+diag,y-diag,obj_self); if neAI {ne=1; bump = 1; knock += 1} 
				wAI = instance_place(x-gap,y,obj_self); if wAI {w=1; bump = 1; knock += 1}
				eAI = instance_place(x+gap,y,obj_self); if eAI {e=1; bump = 1; knock += 1} 
				swAI = instance_place(x-diag,y+diag,obj_self); if swAI {sw=1; bump = 1; knock += 1} 
				seAI = instance_place(x+diag,y+diag,obj_self); if seAI {se=1; bump = 1; knock += 1} 
				sAI = instance_place(x,y+gap,obj_self); if sAI {s=1; bump = 1; knock += 1} 
				

				
			} 
//horde status
if knock >= 7 && wall <= 1 {horde = 1}

if knock >=1 && wall >= 3
{
	horde = 0
	if phy_speed <= 0.5 {squished = 1;} // else {edge = 1}
}

if knock >=1 && knock <= 6 && wall <=2 {edge = 1}

if squished then
	{
		if alarm[4] = -1 then
			{
				alarm[4] = 40
				prob = irandom(3)
				if prob = 1 {max_speed = 0.3} else {prob = 0; max_speed = max_speed_set}
			}
	}
else {max_speed = max_speed_set; prob = 0}

if (point_distance(x,y,tx,ty) < 50) && !(collision_line(x,y,tx,ty,obstacle,1,1)) {close = 1} 
if point_distance(x,y,tx,ty) > 20 {max_speed = max_speed_set} else {max_speed = max_speed_set/12}


if squished {push = push_m*0.7} else push = push_m;
				if horde || squished
				{

						if nAI {with (nAI) {if edge {p_i = push/1} else {p_i = push} ;if (squished = 1 || edge) && alarm[5] == -1 then {var pdir = point_direction(x,y,other.x,other.y); alarm[5] = freq; scr_push(p_i,pdir)}}}
				
						//var pdir = point_direction(x,y,nwAI.x,nwAI.y)
						if nwAI {with (nwAI) {if edge {p_i = push/1} else {p_i = push} ;if (squished = 1 || edge) && alarm[5] == -1 then {var pdir = point_direction(x,y,other.x,other.y); alarm[5] = freq; scr_push(push,pdir)}}}
				
						//var pdir = point_direction(x,y,neAI.x,neAI.y)
						if neAI {with (neAI) {if edge {p_i = push/1} else {p_i = push} ;if (squished = 1 || edge) && alarm[5] == -1 then {var pdir = point_direction(x,y,other.x,other.y); alarm[5] = freq; scr_push(push,pdir)}}}
				
						//var pdir = point_direction(x,y,wAI.x,wAI.y)
						if wAI {with (wAI) {if edge {p_i = push/1} else {p_i = push} ;if (squished = 1 || edge) && alarm[5] == -1 then {var pdir = point_direction(x,y,other.x,other.y); alarm[5] = freq; scr_push(push,pdir)}}}
				
						//var pdir = point_direction(x,y,eAI.x,eAI.y)
						if eAI {with (eAI) {if edge {p_i = push/1} else {p_i = push} ;if (squished = 1 || edge) && alarm[5] == -1 then {var pdir = point_direction(x,y,other.x,other.y); alarm[5] = freq; scr_push(push,pdir)}}}
				
						//var pdir = point_direction(x,y,swAI.x,swAI.y)
						if swAI {with (sAI) {if edge {p_i = push/1} else {p_i = push} ;if (squished = 1 || edge) && alarm[5] == -1 then {var pdir = point_direction(x,y,other.x,other.y); alarm[5] = freq; scr_push(push,pdir)}}}
				
						//var pdir = point_direction(x,y,seAI.x,seAI.y)
						if seAI {with (seAI) {if edge {p_i = push/1} else {p_i = push} ;if (squished = 1 || edge) && alarm[5] == -1 then {var pdir = point_direction(x,y,other.x,other.y); alarm[5] = freq; scr_push(push,pdir)}}}
				
						//var pdir = point_direction(x,y,sAI.x,sAI.y)
						if sAI {with (sAI) {if edge {p_i = push/1} else {p_i = push} ;if (squished = 1 || edge) && alarm[5] == -1 then {var pdir = point_direction(x,y,other.x,other.y); alarm[5] = freq; scr_push(push,pdir)}}}

				}
				

if seek == 1 && !(tx_ty_dist > 70)
	{
		if nAI {with (nAI) {if idle { tx = other.tx; ty = other.ty; seek = 1 } } }
		if nwAI {with (nwAI) {if idle { tx = other.tx; ty = other.ty; seek = 1 } } }
		if neAI {with (neAI) {if idle { tx = other.tx; ty = other.ty; seek = 1 } } }
		if wAI {with (wAI) {if idle { tx = other.tx; ty = other.ty; seek = 1 } } }
		if eAI {with (eAI) {if idle { tx = other.tx; ty = other.ty; seek = 1 } } }
		if swAI {with (sAI)	 {if idle { tx = other.tx; ty = other.ty; seek = 1 } } }
		if seAI {with (seAI) {if idle { tx = other.tx; ty = other.ty; seek = 1 } } }
		if sAI {with (sAI) {if idle { tx = other.tx; ty = other.ty; seek = 1 } } }
	}
				
			
//if !global.moving 

if avoid_walls //so long as we are avoiding walls 
	{


		if bump 
			{
				adjust = adjust*3.5 //increase course adjustment
				adiag = adjust/2 //diagonally
				pulse = pulse_base*2 //let the intervals be much longer
			}
		else { pulse = pulse_base } //lower intervals again

				if n { focusy += adjust } //adjust focus to suit
				if nw { focusx += adiag; focusy += adiag }
				if ne { focusx -= adiag; focusy += adiag } 
				if e { focusx -= adjust }
				if w { focusx += adjust }
				if s { focusy -= adjust }
				if sw { focusx += adiag; focusy -= adiag }
				if se { focusx -= adiag; focusy -= adiag }
		
				clamp(focusx,-adjust*3,adjust*3) //don't let adjustment go over value
				clamp(focusy,-adjust*3,adjust*3)
	}
else
	{
		focusx = 0 //if walls is off then just send focus back to zero
		focusy = 0
	}



var _tempx = argument0
var _tempy = argument1
var check = 0

while collision_circle(_tempx+focusx,_tempy,2,obj_phy_barrier,1,1)
	{
		check +=1
		if  focusx < 0 then {focusx += 1.5} else {focusx -= 1.5}
		if check < 20 break
	}
	check = 0
while collision_circle(_tempx,_tempy+focusy,2,obj_phy_barrier,1,1)
	{
		check +=1
		if  focusy < 0 then {focusy += 1.5} else {focusy -= 1.5}
		if check < 20 break
	}




if fxx > focusx { fxx -= inc } else { fxx += inc } //if actual focus is greater than desired focus, reduce, else increase
if fyy > focusy { fyy -= inc } else { fyy += inc }








focusx = fxx //send corrected var back out to instance
focusy = fyy 


//if fxx > focusx && !collision_circle(_tempx+fxx,_tempy,	15,obj_phy_barrier,1,1)
//{ fxx -= inc } else {if !collision_circle(_tempx+fxx,_tempy,15,obj_phy_barrier,1,1) fxx += inc } //if actual focus is greater than desired focus, reduce, else increase
//if fyy > focusy && !collision_circle(_tempx,_tempy+fyy,15,obj_phy_barrier,1,1)
//{ fyy -= inc } else {if !collision_circle(_tempx,_tempy+fyy,15,obj_phy_barrier,1,1) fyy += inc }

}