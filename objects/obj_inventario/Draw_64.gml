#region INVENTÁRIO

if (global.inv_aberto) {

    // FUNDO DO INVENTÁRIO
    draw_sprite(spr_invbox, 0, 0, 0);

    var _player = instance_find(obj_player, 0);

    if (_player != noone) {

        // DESENHAR ITENS
        for (var i = 0; i < min(array_length(_player.inventario), 9); i++) {

            var _col = i mod 3;
            var _row = floor(i / 3);

            var _x = inv_inicio_x + _col * (inv_slot + inv_espaco);
            var _y = inv_inicio_y + _row * (inv_slot + inv_espaco);

            var _nome = string_trim(string(_player.inventario[i]));
            var _frame = -1;

            // PROCURAR SPRITE NA TABELA CSV
            if (_nome != "") {

                for (var j = 0; j < array_length(inv_nomes); j++) {

                    if (string_trim(inv_nomes[j]) == _nome) {

                        _frame = inv_sprites[j];
                        break;

                    }

                }

            }

            // DESENHAR ITEM
            if (_frame >= 0) {

                var _largura = sprite_get_width(spr_itens);
                var _altura = sprite_get_height(spr_itens);

                draw_sprite(
                    spr_itens,
                    _frame,
                    _x + (inv_slot / 2) - (_largura / 2) + sprite_get_xoffset(spr_itens),
                    _y + (inv_slot / 2) - (_altura / 2) + sprite_get_yoffset(spr_itens)
                );

            }

            // DESTAQUE DO ITEM SELECIONADO
            if (inv_selecionado == i) {

                draw_set_color(c_yellow);

                draw_rectangle(
                    _x,
                    _y,
                    _x + inv_slot,
                    _y + inv_slot,
                    true
                );

                draw_set_color(c_white);

            }

        }

    }


    // MENUS DE INTERAÇÃO
    if (inv_menu) {

        draw_set_alpha(1);
        draw_set_font(Font1);
        draw_set_color(c_black);

        var _padding = 8;

        // MENU INICIAL
        if (inv_menu_acao == "interagir") {

            var _texto = "Interagir";

            var _w = string_width(_texto);
            var _h = string_height(_texto);

            var _caixa_w = _w + _padding * 2;
            var _caixa_h = _h + _padding * 2;

            // FUNDO BRANCO
            draw_set_color(c_white);

            draw_rectangle(
                inv_menu_x,
                inv_menu_y,
                inv_menu_x + _caixa_w,
                inv_menu_y + _caixa_h,
                false
            );

            // TEXTO PRETO
            draw_set_color(c_black);

            draw_text(
                inv_menu_x + _padding,
                inv_menu_y + _padding,
                _texto
            );

        }


        // MENU DE CONFIRMAÇÃO DA COSTURA
        else if (inv_menu_acao == "costurar_gato") {

            var _titulo = "Costurar Senhor Meia Noite?";
            var _op1 = "Costurar";
            var _op2 = "Cancelar";

            var _largura_titulo = string_width(_titulo);
            var _largura_op1 = string_width(_op1);
            var _largura_op2 = string_width(_op2);

            var _altura_texto = string_height(_titulo);

            // ESPAÇAMENTO ENTRE OPÇÕES
            var _espaco = 25;

            var _largura_opcoes = _largura_op1 + _espaco + _largura_op2;

            // DIMENSÕES DA CAIXA
            var _conteudo_w = max(_largura_titulo, _largura_opcoes);
            var _caixa_w = _conteudo_w + _padding * 2;
            var _caixa_h = _altura_texto * 3 + _padding * 2 + 15;

            // FUNDO BRANCO
            draw_set_color(c_white);

            draw_rectangle(
                inv_menu_x,
                inv_menu_y,
                inv_menu_x + _caixa_w,
                inv_menu_y + _caixa_h,
                false
            );

            // TEXTO PRETO
            draw_set_color(c_black);
            draw_set_halign(fa_center);

            // TÍTULO
            draw_text(
                inv_menu_x + _caixa_w / 2,
                inv_menu_y + _padding,
                _titulo
            );

            // OPÇÕES
            var _centro = inv_menu_x + _caixa_w / 2;

            draw_text(
                _centro - _largura_opcoes / 2 + _largura_op1 / 2,
                inv_menu_y + _padding + _altura_texto * 2,
                _op1
            );

            draw_text(
                _centro + _largura_opcoes / 2 - _largura_op2 / 2,
                inv_menu_y + _padding + _altura_texto * 2,
                _op2
            );

            draw_set_halign(fa_left);

        }

    }

    // RESTAURAR CONFIGURAÇÕES
    draw_set_alpha(1);
    draw_set_color(c_white);
    draw_set_halign(fa_left);

}

#endregion