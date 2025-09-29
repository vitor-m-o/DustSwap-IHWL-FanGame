if (dialog) {
	if (!obj_DialogueBox_fight.ended_dialogue)
	{
		obj_DialogueBox_fight.dialogue = true;
		obj_DialogueBox_fight.dialogue_text = 
		[
			"* HoI!!!",
			"* Dis is....",
			"* Da BaTTle Syztem!",
		];
		if (keyboard_check( ord("X") ) ) 
				{
						obj_DialogueBox_fight.typing_speed = 100;
				}
				
				else
				
				{
					obj_DialogueBox_fight.typing_speed = 0.3;
				}

		obj_DialogueBox_fight.sprite_dialogue = asset_get_index(spr_TemFaceBattle);
		obj_DialogueBox_fight.sound_dialogue = asset_get_index(snd_TemVoice);
		}
}