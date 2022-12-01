///@param recoilnum
///@param angle

function scr_recoil(argument0,argument1){

var recoil_n = argument0 //amount of recoil to induce (-800 default)
var r_angle = argument1
//reset direction vars

var top_right1 = 0
var top_left1 = 0
var bottom_right1 = 0
var bottom_left1 = 0
var up1 = 0
var down1 = 0
var left1 = 0
var right1 = 0

//global.dist = 0 //reset

if (r_angle < 90) && (r_angle > 0) {top_right1 = 1} else {top_right1 = 0}
if (r_angle < 360) && (r_angle > 270) {bottom_right1 = 1} else {bottom_right1 = 0}
if (r_angle < 270) && (r_angle > 180) {bottom_left1 = 1} else {bottom_left1 = 0}
if (r_angle < 180) && (r_angle > 90) {top_left1 = 1} else {top_left1 = 0}

if top_right1 || top_left1 {up1 = 1} else {up1 = 0}
if bottom_right1 || bottom_left1 {down1 = 1} else {down1 = 0}
if bottom_left1 || top_left1 {left1 = 1} else {left1 = 0}
if bottom_right1 || top_right1 {right1 = 1} else {right1 = 0}

if top_right1 //if between 90 and zero
then 
	{ //RIGHT
		var ii = r_angle/90 //gives value between 0 and 1
		var jj = abs(ii-1) //gives remainder
		var ij = abs(abs(ii-jj)-1) //finds how close to 0.5 the values are (how close to diagonal) 0 is 90 degs and 1 is 45 degs
		var sq_ij = (1 + (ij*0.414)) // find the square of this number in relation to multiplying speed
		var ii = ii*sq_ij //finally allow max speed based on vectors
		var jj = jj*sq_ij 

		physics_apply_impulse(x,y,recoil_n*jj,-recoil_n*ii)
		
	}
	
if bottom_right1 //if between 360 and 270
then 
	{ //RIGHT
		var ii = (r_angle-270)/90 //gives value between 0 and 1
		var jj = abs(ii-1) //gives remainder
		var ij = abs(abs(ii-jj)-1) //finds how close to 0.5 the values are (how close to diagonal) 0 is 90 degs and 1 is 45 degs
		var sq_ij = (1 + (ij*0.414)) // find the square of this number in relation to multiplying speed
		var ii = ii*sq_ij //finally allow max speed based on vectors
		var jj = jj*sq_ij 

		physics_apply_impulse(x,y,recoil_n*ii,recoil_n*jj	)
		//DOWN
	

	}
	

	if bottom_left1 //if between 270 and 180
then 
	{ //DOWN
		var ii = (r_angle-180)/90 //gives value between 0 and 1
		var jj = abs(ii-1) //gives remainder
		var ij = abs(abs(ii-jj)-1) //finds how close to 0.5 the values are (how close to diagonal) 0 is 90 degs and 1 is 45 degs
		var sq_ij = (1 + (ij*0.414)) // find the square of this number in relation to multiplying speed
		var ii = ii*sq_ij //finally allow max speed based on vectors
		var jj = jj*sq_ij 

		
		physics_apply_impulse(x,y,-recoil_n*jj,recoil_n*ii)
	//LEF
		
	}
	
	

	if top_left1 //if between 180 and 90
	then 
	{ //LEFT
		var ii = (r_angle-90)/90 //gives value between 0 and 1
		var jj = abs(ii-1) //gives remainder
		var ij = abs(abs(ii-jj)-1) //finds how close to 0.5 the values are (how close to diagonal) 0 is 90 degs and 1 is 45 degs
		var sq_ij = (1 + (ij*0.414)) // find the square of this number in relation to multiplying speed
		var ii = ii*sq_ij //finally allow max speed based on vectors
		var jj = jj*sq_ij
		physics_apply_impulse(x,y,-recoil_n*ii,-recoil_n*jj) 
		//UP

	}

}