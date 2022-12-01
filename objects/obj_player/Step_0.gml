
//run scripts for movement
script_execute (scr_acc_up); 
script_execute (scr_acc_down);
script_execute (scr_acc_left);
script_execute (scr_acc_right);
script_execute (scr_friction);
script_execute (scr_feet);

        
//Check if player attempting diagonal
//tally up how many movement keys are being pressed 
global.moving = (keyboard_check(global.up) + keyboard_check(global.down) + keyboard_check(global.left) + keyboard_check(global.right))

//if sprint key and player is not tired, then allow to run
if keyboard_check(global.sprint) && global.tired == 0 then { global.running = 1}  else { global.running = 0; }
if global.running //if player is running
then
    {
		if !(global.moving > 1.1) //as long as player is not trying to run diagonally i.e more than one direction
			{ global.player_speed = global.run_speed; } //then set to max speed
		else
			{ global.player_speed = (global.run_speed)*0.707; } //otherwise only let player run 70% speed to account for diagonal
    }
else //if player is not running 
    {
        if !(global.moving > 1.1) //and not moving diagonally 
			{ global.player_speed = global.walk_speed; } //set to normal walk speed
		else
			{ global.player_speed = (global.walk_speed)*0.707; } //else reduce 70%
    }


//Set phy point direction before player last stopped; using memory set
phy_direction = -point_direction(0, 0, phy_speed_x_last, phy_speed_y_last) 

//Character turn towards
if 	mouse_check_button(global.aim) //when clicking, run mouse looking script, else run walking look script
	{ scr_look_aim() }		else	{ scr_look_move() }


//rotate torch with player
global.player_torch_angle = body_angle  //stores as global so torch can call on value

if instance_exists(global.player_torch_id) //if torch on then update angle and poistion
with(global.player_torch_id) //using ID saved in variable
	{
		image_angle = global.player_torch_angle //set angle
		x = other.x+(other.phy_speed_x)*2	//set it's position with player
		y = other.y+(other.phy_speed_y)*2 //includes taking speed into account for graphical issues
	}
	
if instance_exists(global.player_glow_id)	//using ID saved in variable
with(global.player_glow_id) //call directly to instance
	{
		x = other.x  //update it's position to match player
		y = other.y
	}
	
	
//calculate sound actively


if !global.player_silent //is player silent?

{
		if firing then //if gun is currently firing
			{	//set noise target to equal adjusted speed + gun sound
				player_noise_target = ((phy_speed*global.noise_footstep_multip) + (global.gunloudness*global.gun_noise_multip))*global.noise_multiplier;
				//if running then add sound
				if  phy_speed > (global.walk_speed+0.5) then { player_noise_target += global.noise_running_penalty }
				noise_inc = global.noise_inc; //set noise increment to be more speedy
			} 
		else //if not firing
			{ //let sound return to normal speed
				player_noise_target = (phy_speed*global.noise_footstep_multip)*global.noise_multiplier
				//if running then add sound
				if phy_speed > (global.walk_speed+0.5) then { player_noise_target += global.noise_running_penalty }
				noise_inc = global.noise_dec;
			}
	
		//if noise is above target value, decrease
		if global.player_noise >= player_noise_target 
		then
			{ global.player_noise -= noise_inc }
		else  // else increase
			{ global.player_noise += noise_inc }
		//set max allowable sound radius
		clamp(global.player_noise,0,global.noise_max)
}

if global.player_health < 0 { global.player_dead = 1 }