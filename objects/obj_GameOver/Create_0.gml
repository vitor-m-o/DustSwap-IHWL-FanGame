//audio_play_sound(snd_GameOver, 1, true);
//audio_sound_gain(snd_GameOver, 0.7, 0);

audio_stop_all();
playlist = ["1-save.mp4", "2-save.mp4", "loop-save.mp4"];
video_atual = 0;

last_time = 0;
replay = false;

if (global.defense = 3)
{
	video_open("game-over-reset.mp4");
}
else
{
	video_open(playlist[video_atual]);
}

video_enable_loop(false);
video_set_volume(1);