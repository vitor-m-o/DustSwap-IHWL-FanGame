
if (room == room_SnowdinEncounter) {
    dialogue = [
        "...",
        "Expecting me?",
        "I don't think so."
    ];
    typing_speed = 0.2;
}

if (room == room_Tem) {
    dialogue = [
        "* HoI!!!",
        "* mY nam iZ.... TeMMieeeee!!!",
        "* Yu must be neW In hEre!!!",
        "* Dont worriez! \n  TeM will sHow you da Wai \n  dOwn HERE!!!"
    ];
    typing_speed = 0.5;
}

current_line = 0;
text_index = 0;
text_complete = false;
last_animation = 0;
c = 0;
last_time = 0;
c_l_t = 0;   
sound_music=0.4


/// \n is a line break
