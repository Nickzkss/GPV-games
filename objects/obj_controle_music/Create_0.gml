persistent = true;

// Troque pelo nome da sua música
musica = sou_trilha;

if (instance_number(obj_controle_music) > 1) {
    instance_destroy();
    exit;
}

som_atual = audio_play_sound(musica, 0, true);