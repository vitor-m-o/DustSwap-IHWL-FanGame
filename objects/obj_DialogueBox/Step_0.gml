if (dialogue) {
    obj_Chara.control = false;
    
    // 1. CHECAGEM DO "X" MOVIDA PARA FORA: Agora funciona mesmo durante as pausas!
    if (!text_complete && can_type) {
        if (keyboard_check_pressed( ord("X") ) ) {
            text_index = string_length(dialogue_text[current_line]);
            text_complete = true;
            pause_timer = 0; // Zera a pausa para não travar o final do texto
        }
    }

    // Diminui o timer de pausa se ele estiver ativo
    if (pause_timer > 0) {
        pause_timer -= 1;
    }

    // O código de digitação continua dependendo do pause_timer
    if (!text_complete && can_type && pause_timer <= 0) {
        
        // Guarda o índice atual antes de avançar
        var old_index = floor(text_index);
        
        // Avança o texto baseado na velocidade padrão
        text_index += typing_speed; 
        
        var new_index = floor(text_index);

        // Se avançou para um novo caractere, checa se é pontuação
        if (new_index > old_index && new_index <= string_length(dialogue_text[current_line])) {
            var char = string_char_at(dialogue_text[current_line], new_index);
            
            // CORREÇÃO DA SINTAXE: Agora checa cada pontuação corretamente
            if (char == "." || char == "?" || char == "!") {
                pause_timer = 30; // Pausa maior para pontos (aprox. 0.5 segundos a 60fps)
            } else if (char == "," || char == ";" || char == ":") {
                pause_timer = 15; // Pausa menor para vírgulas (aprox. 0.25 segundos)
            }
            
            // Toca o som apenas quando um novo caractere aparece (e se não for espaço)
            if (char != " ") {
                audio_sound_gain(sound_dialogue, 0.5, false);
                audio_play_sound(sound_dialogue, 0.5, false);
            }
        }
    
        if (text_index >= string_length(dialogue_text[current_line])) 
        {
            text_index = string_length(dialogue_text[current_line]);
            text_complete = true;
        }
    }

    if (text_complete && ((keyboard_check_pressed( ord("Z") ) && can_continue) || skip)) 
    {
        if (current_line < array_length(dialogue_text) - 1) {
            current_line += 1;
            text_index = 0;
            text_complete = false;
            pause_timer = 0; // Reseta a pausa para a nova linha
        } 
        else {
            current_line += 1; 
        }
    }
    
    if (current_line == array_length(dialogue_text) ) {
        if (c_l_t == 0)
        {
            last_time_two = current_time + 1500;
            last_time = current_time + 300;
            c_l_t = 1;
        }
        dialogue = false;
        ended_dialogue = true;
    }
}
else
{
    sprite_dialogue = spr_TemmieDialog; // default
    sound_dialogue = snd_noise; // default
    ended_dialogue = false;

    dialogue = false;
    dialogue_text = [
        "Isso é um teste, para ver se funciona. Será que vai?",
    ];
    
    typing_speed = 1; 

    current_line = 0;
    text_index = 0;
    pause_timer = 0; 
    text_complete = false;
    last_animation = 0;
    last_time_two = 0;
    c = 0;
    last_time = 0;
    c_l_t = 0;   
    sound_music = 0.4;

    spr_scale = 2;

    can_continue = true;
    can_type = true;

    text_width = 550; // without dialogue sprite
    text_width = 400; // with dialogue sprite

    x_text = 180;

    skip = false;
}

skip = false;