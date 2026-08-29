//DEBUG
if (keyboard_check_pressed(vk_pagedown) ) 
{
	room_goto_previous();
}

if (keyboard_check_pressed(vk_numpad7) ) 
{
	room_goto(rm_AttackEditor);
}

if (keyboard_check_pressed(vk_pageup) ) 
{
	room_goto_next();
}

if (keyboard_check_pressed(vk_backspace) ) 
{
	global.Volume = 0;
	audio_master_gain(global.Volume);
}

if (keyboard_check_pressed(vk_f4) ) 
{
	if (inverter)
	{
		window_set_fullscreen(true);
		inverter = false;
	}
	else
	{
		window_set_fullscreen(false);
		inverter = true;
	}
}

if ( (keyboard_check_pressed( vk_subtract ) or keyboard_check_pressed( ord( "-") ) ) and global.Volume > 0)
{
	audio_play_sound(snd_FightSelect, 1, false);
	global.Volume -= 0.1;
	volume_animation = true;
}
else if ( (keyboard_check_pressed( vk_add ) or keyboard_check_pressed( ord( "+") ) ) and global.Volume < 1)
{
	audio_play_sound(snd_FightSelect, 1, false);
	global.Volume += 0.1;
	volume_animation = true;
}

audio_set_master_gain(0, global.Volume);

if !room=room_Menu{
if (fade_alpha > 0) {
    fade_alpha -= 0.02;
}}