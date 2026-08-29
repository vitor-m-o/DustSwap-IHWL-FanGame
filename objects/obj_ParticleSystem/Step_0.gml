var _cam_x = camera_get_view_x(view_camera[0]);
var _cam_y = camera_get_view_y(view_camera[0]);
var _cam_w = camera_get_view_width(view_camera[0]);
var _cam_h = camera_get_view_height(view_camera[0]);

if (global.RainIntensity > 0)
{
	var _qt = global.RainIntensity * 20; 
	
	if (battle == true) 
	{
	    var _y_inicio_chao = _cam_y + 120; 
	    var _y_topo_caixa = _cam_y + 240;  
    
	    // AUMENTANDO A QUANTIDADE SÓ AQUI
	    var _qt_batalha = _qt * 1.8; // Quase o dobro de chuva! (Ajuste esse número como preferir)
    
	    // Usando a nova quantidade para dividir entre frente e trás
	    var _qt_tras = _qt_batalha * 0.7;
	    var _qt_frente = _qt_batalha * 0.3;
    
	   // Chuva no Fundo
	    repeat(_qt_tras)
	    {
	        var _xx = _cam_x + random(_cam_w + 100) - 100;
	        // MUDOU AQUI: _cam_y - 80
	        part_particles_create(global.P_System, _xx, _cam_y - 80, global.pt_Rain_Battle, 1);
	    }
    
	    // Chuva na Frente
	    repeat(_qt_frente)
	    {
	        var _xx = _cam_x + random(_cam_w + 100) - 100;
	        // MUDOU AQUI: _cam_y - 80
	        part_particles_create(global.P_System_Front, _xx, _cam_y - 80, global.pt_Rain_Battle, 1);
	    }
	} 
	else 
	{
	    // ==========================================
	    // CÓDIGO DO OVERWORLD INTÁCTO
	    // ==========================================
	    part_system_depth(global.P_System, -16000); 
	    
	    repeat(_qt)
	    {
	        var _xx = _cam_x + random(_cam_w + 100) - 50;
	        part_particles_create(global.P_System, _xx, _cam_y - 10, global.pt_Rain, 1);
	    }
	    
	    if (random(100) < 35) 
	    {
	        var _xx = 190 + irandom(room_width - 440);
	        var _yy = irandom(room_height);
	        part_particles_create(global.P_System, _xx, _yy, global.pt_Splash, 1);
	    }
	}
}