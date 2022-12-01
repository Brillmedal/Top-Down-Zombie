/// @description Deactivate
//this may cause issues with AI in future

if (distance_to_object(obj_player) > 2000) then
instance_deactivate_object(self)