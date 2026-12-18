var _player = instance_find(obj_player, 0);

if (_player != noone) {

    x = _player.x;
    y = _player.y;
    depth = _player.depth - 1;

    image_xscale = _player.image_xscale;

    encostou = (
        place_meeting(x, y, obj_int)
        || place_meeting(x, y, obj_trans_sp)
        || place_meeting(x, y, obj_trans_sss)
    );

    oq_encostou = instance_place(x, y, obj_int);

    if (encostou && oq_encostou != noone) {

        if (!setou) {
            _oq_encostou = oq_encostou;
            setou = true;
        }

        if (_oq_encostou == oq_encostou) {

            // Objetos sem itens também podem ser desenhados.
            pode_desenho = true;

            // Verifica se o item já foi adquirido.
            if (variable_instance_exists(oq_encostou, "has_iten")) {
                if (oq_encostou.has_iten) {
                    pode_desenho = false;
                }
            }

            if (variable_instance_exists(oq_encostou, "_has_iten")) {
                if (oq_encostou._has_iten) {
                    pode_desenho = false;
                }
            }

        }
        else {

            pode_desenho = false;
            setou = false;
            _oq_encostou = noone;

        }

    }
    else {

        oq_encostou = noone;
        pode_desenho = false;
        setou = false;
        _oq_encostou = noone;

    }

}