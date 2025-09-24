

gpu_set_texfilter(false);

velocity = 1;

// Gamepad conection
gamepad_id = -1;

for (var i = 0; i < 12; i += 1;)
{
    if (gamepad_is_connected(i))
    {
        gamepad_id = i;
        gamepad_set_axis_deadzone(gamepad_id, 0.2);

        break;
    }
}

//window_set_fullscreen(true);

// animation
if room=room_fallen 
{
	
	c = 12;
	
	
	}
else
{
	
	c = 0;
	
	
	}
last_time = 0;

control = true;