x = obj_player.x;
y = obj_player.y;
depth = obj_player.depth - 1;

image_xscale = obj_player.image_xscale;

encostou = place_meeting(obj_player.x, obj_player.y, obj_int) || place_meeting(obj_player.x, obj_player.y, obj_trans_sp) || place_meeting(obj_player.x, obj_player.y, obj_trans_sss);

