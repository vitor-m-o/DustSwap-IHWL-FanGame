var _type = async_load[? "type"];

if (_type == "video_end") {
    video_close();
	
	if (global.defense == 3)
	{
		room_goto(room_FlowerBed);
	}
	else
	{
	    if (video_atual < array_length(playlist) - 1) 
		{
	        video_close();
	        video_atual++; 
	        video_open(playlist[video_atual]);
			
			if (video_atual == 1)
			{
				audio_play_sound(snd_GameOver_loop, 1, true);
			}
        
	        if (video_atual == array_length(playlist) - 1) 
			{
	            video_enable_loop(true); 
	        } else 
			{
	            video_enable_loop(false);
	        }
	    }
	}
}