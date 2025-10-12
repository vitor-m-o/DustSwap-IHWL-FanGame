// Gamepad conection
gamepad_id = -1;
control = false;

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