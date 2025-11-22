if (keyboard_check_pressed(vk_enter))
{
	audio_stop_all();
	room_goto_previous();
	//room_goto(last_save);
}