// LÓGICA DE BATALHA
if (obj_Soul.control) {
    // Esconda a caixa de diálogo do obj_BattleManager para a tela de batalha
    obj_Fight.image_alpha = 0;
    
    // Continue o ataque se houver mais na sequência
    if (current_attack_index < array_length(attack_sequence)) {
        
        // Obtenha os dados do ataque atual
        var attack_data = attack_sequence[current_attack_index];
        var attack_script = attack_data[0];

        // Use switch para chamar o script correto com os argumentos corretos
        switch(attack_script) {
            case scr_bone_attack:
                var _speed = attack_data[1];
                var duration = attack_data[2];
                // Certifique-se de que seu script scr_bone_attack aceita esses argumentos
                scr_bone_attack(self, _speed, duration);
                break;
            // Adicione outros casos para futuros ataques, como o blaster
            // case scr_papyrus_blaster_attack:
            //    var blasters = attack_data[1];
            //    scr_papyrus_blaster_attack(self, blasters);
            //    break;
        }

        attack_timer++;
    } else {
        // A sequência de ataques acabou, termine o turno do Papyrus
        obj_Fight.player_turn = true;
        obj_Fight.select = true;
        
        // Zere as variáveis para a próxima vez que ele atacar
        obj_Soul.control = false;
        current_attack_index = 0;
        attack_timer = 0;
        
        // Mostre a caixa de diálogo novamente
        obj_Fight.image_alpha = 1;
    }
}

animation_time += 0.1;

if (move_x < 50)
{
	if (current_time > last_time)
	{
		move_x = move_x + 2;
		last_time = current_time + 10;
	}
}

// Swings
//head_swing = sin(animation_time) * 0.5;
var t = sin(animation_time);


if (t > 0) {
    head_swing = t * 2;
	//torso_swing = t * 0.5;
	//arms_swing = t * 0.8;
	//coat_thing_swing = t * 0.3;
} else {
    head_swing = t * 0.8;
	//torso_swing = t * 1.5
	//arms_swing = t * 2;
}


//arm_swing = sin(animation_time) * 10;
detail_swing = sin(animation_time + pi + 0.5) * 5;