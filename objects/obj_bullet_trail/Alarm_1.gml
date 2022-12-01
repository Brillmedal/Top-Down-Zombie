/// @description Lower alpha
alpha-=0.1; //subtract
if alpha<0 { instance_destroy() }; //when alpha is zero, destroy
alarm[1]=2; //else reset alarm

