global.MsSecondsPlayed = current_time - global.tempo_inicio;
global.SecondsPlayed = (global.MsSecondsPlayed div 1000) mod 60;
global.MinutesPlayed = (global.MsSecondsPlayed div 1000) div 60;
