var _player = instance_find(obj_player, 0);
if (place_meeting(x,y,obj_player) && keyboard_check_pressed(ord("X")) && !global.stun){
	view_document(spr_dument_andr,idd,idd_max);
}