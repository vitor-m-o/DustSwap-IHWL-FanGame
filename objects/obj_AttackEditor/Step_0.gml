if (keyboard_check(vk_add))
{
	if (cursor_time < 60 * 60 * 5) cursor_time += 10;
}

if (keyboard_check(vk_subtract))
{
	if (cursor_time > 0) cursor_time -= 10;
}