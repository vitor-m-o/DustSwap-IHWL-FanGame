if (instance_place(x, y, obj_Chara)) {
	if (!obj_DialogueBox.ended_dialogue)
	{
		obj_DialogueBox.dialogue = true;
		obj_DialogueBox.dialogue_text = 
		[
			"* HoI!!!",
			"* mY nam iZ.... TeMMieeeee!!!",
			"* Yu must be neW In hEre!!!",
			"* Dont worriez! \n  TeM will sHow you da Wai \n  dOwn HERE!!!"
		];
		if (keyboard_check( ord("X") ) ) 
				{
						obj_DialogueBox.typing_speed = 100;
				}
				
				else
				
				{
					obj_DialogueBox.typing_speed = 0.5;
				}

		obj_DialogueBox.sprite_dialogue = asset_get_index(spr_TemmieDialog);
		obj_DialogueBox.sound_dialogue = asset_get_index(snd_TemVoice);
		}
	else 
	{
		if obj_DialogueBox.ended_dialogue = true{
		audio_pause_all();
		room_goto(room_FightTem);
		}
	}
}