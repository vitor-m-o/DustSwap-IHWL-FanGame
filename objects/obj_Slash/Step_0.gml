if (obj_Fight.waiting_animation_slash && !sound_played)
{
	audio_play_sound(snd_Slash, 1, false, 2);
	sound_played = true;
}
else if (!obj_Fight.waiting_animation_slash)
{
	sound_played = false;
}
