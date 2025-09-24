function scr_bone_attack(){
	// @desc Papyrus bone attack with parameters
	var papyrus_obj = argument[0];    // O objeto que chamou o script
	var bone_speed = argument[1];    // Velocidade do osso
	var attack_duration = argument[2]; // Duração do ataque
	var bone_angle = argument[3]; // Duração do ataque

	// Crie o osso a cada 30 frames
	if (papyrus_obj.attack_timer % 30 == 0) {
	    var bone_instance = instance_create_layer(obj_BulletBoard.border_r, obj_BulletBoard.border_u + 30, "Bullets", obj_Bone);
	    bone_instance.speed = bone_speed; // Defina a velocidade do osso aqui
	}

	// Quando o temporizador do ataque chegar à duração definida
	if (papyrus_obj.attack_timer > attack_duration) {
	    papyrus_obj.current_attack_index++;
	    papyrus_obj.attack_timer = 0;
	}
}