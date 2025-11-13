if (dialog){
	if (!obj_DialogueBox_fight.ended_dialogue)
	{
		obj_DialogueBox_fight.dialogue = true;
		obj_DialogueBox_fight.dialogue_text = 
		[
			"HoI!!!",
			"Dis is....",
			"Da BaTTle Syztem!",
			"Try moving!! ",
			"Yu Shuld be able to \nm0ve dAt Heart!",
			"WaT is dat heart?\nDAT is yur sole! \nDa very Culmination \nof yuor being!!",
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
if (obj_DialogueBox_fight.current_line == 4) and (interact_1) {
	obj_Soul.control = true;
	obj_DialogueBox_fight.pause = true;
	alarm[1]=100;
	interact_1=false; //reason for existence: because this is step, it constantly checks if this exists, so it will never continue. thats why you must disable this to continue the dialog as its the way of checking, "hmm, am i really paused? or am i trapped in a forever loop?"
}