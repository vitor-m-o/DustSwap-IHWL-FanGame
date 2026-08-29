time = 60 * 60 * 5; //1 second, 1 minute, 5 minutes

cursor_time = 0;
cursor_minutes = 0;
cursor_seconds = 0;

time_minutes = time div 60 div 60;
time_seconds = string_replace_all(string_format( 0 , 2, 0), " ", "0");

str_seconds = "0";
str_minutes = "0";