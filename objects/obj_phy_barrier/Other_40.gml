/// @description Deactivate
//But first check if far from player
//this may cause issues with AI in future

if (distance_to_object(obj_camera) > 2000) then
instance_deactivate_object(self)