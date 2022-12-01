/// @description Turn roof on/off

	if keyboard_check_pressed(global.roofkey) //toggle roofs
{
	if global.roof_disable 
	then { global.roof_disable = 0 }
	else { global.roof_disable = 1 }
}

//////ROOF A


scr_roof_toggle(enter_a,exit_a,"roof_a") //toggle enter/exit
if (global.roof_a == 1) { scr_roof_true(roof_a_alpha,roof_a_shadow,"roof_a_alpha","roof_a_shadow") } //if roof on then run script
if (global.roof_a == 0) { scr_roof_false(roof_a_alpha,roof_a_shadow,"roof_a_alpha","roof_a_shadow") } //turn off roof


/////ROOF B

scr_roof_toggle(enter_b,exit_b,"roof_b") //toggle enter/exit
if (global.roof_b == 1) { scr_roof_true(roof_b_alpha,roof_b_shadow,"roof_b_alpha","roof_b_shadow") } //if roof on then run script
if (global.roof_b == 0) { scr_roof_false(roof_b_alpha,roof_b_shadow,"roof_b_alpha","roof_b_shadow") } //turn off roof

/////ROOF C

scr_roof_toggle(enter_c,exit_c,"roof_c") //toggle enter/exit
if (global.roof_c == 1) { scr_roof_true(roof_c_alpha,roof_c_shadow,"roof_c_alpha","roof_c_shadow") } //if roof on then run script
if (global.roof_c == 0) { scr_roof_false(roof_c_alpha,roof_c_shadow,"roof_c_alpha","roof_c_shadow") } //turn off roof

/////ROOF D

scr_roof_toggle(enter_d,exit_d,"roof_d") //toggle enter/exit
if (global.roof_d == 1) { scr_roof_true(roof_d_alpha,roof_d_shadow,"roof_d_alpha","roof_d_shadow") } //if roof on then run script
if (global.roof_d == 0) { scr_roof_false(roof_d_alpha,roof_d_shadow,"roof_d_alpha","roof_d_shadow") } //turn off roof

/////ROOF E

scr_roof_toggle(enter_e,exit_e,"roof_e") //toggle enter/exit
if (global.roof_e == 1) { scr_roof_true(roof_e_alpha,roof_e_shadow,"roof_e_alpha","roof_e_shadow") } //if roof on then run script
if (global.roof_e == 0) { scr_roof_false(roof_e_alpha,roof_e_shadow,"roof_e_alpha","roof_e_shadow") } //turn off roof

/////ROOF F

scr_roof_toggle(enter_f,exit_f,"roof_f") //toggle enter/exit
if (global.roof_f == 1) { scr_roof_true(roof_f_alpha,roof_f_shadow,"roof_f_alpha","roof_f_shadow") } //if roof on then run script
if (global.roof_f == 0) { scr_roof_false(roof_f_alpha,roof_f_shadow,"roof_f_alpha","roof_f_shadow") } //turn off roof

/////ROOF G

scr_roof_toggle(enter_g,exit_g,"roof_g") //toggle enter/exit
if (global.roof_g == 1) { scr_roof_true(roof_g_alpha,roof_g_shadow,"roof_g_alpha","roof_g_shadow") } //if roof on then run script
if (global.roof_g == 0) { scr_roof_false(roof_g_alpha,roof_g_shadow,"roof_g_alpha","roof_g_shadow") } //turn off roof

/////ROOF H

scr_roof_toggle(enter_h,exit_h,"roof_h") //toggle enter/exit
if (global.roof_h == 1) { scr_roof_true(roof_h_alpha,roof_h_shadow,"roof_h_alpha","roof_h_shadow") } //if roof on then run script
if (global.roof_h == 0) { scr_roof_false(roof_h_alpha,roof_h_shadow,"roof_h_alpha","roof_h_shadow") } //turn off roof
