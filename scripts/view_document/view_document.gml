function view_document(sprite, idd, idd_max) {

    if (!global.documento_aberto) {

        global.documento_aberto = true;
        global.documento_sprite = sprite;

        global.inte = true;
        global.id = idd;
        global.id_max = idd_max;
        global.escolha = false;

        global.dialogo_id_anterior = -1;
        global.dialogo_letras = 0;
        global.dialogo_timer = 0;

        global.inv_dialogo = true;

    }

    if (!global.inte) {

        global.documento_aberto = false;
        global.documento_sprite = -1;
        global.inv_dialogo = false;

    }

}