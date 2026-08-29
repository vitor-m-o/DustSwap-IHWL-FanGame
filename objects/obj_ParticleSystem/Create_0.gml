depth = -9;

// Creation of global systems (Fundo e Frente)
global.P_System = part_system_create();
part_system_depth(global.P_System, 100); // Sistema de trás (atrás do Sans)

global.P_System_Front = part_system_create(); // <-- É ESTA LINHA QUE FALTAVA!
part_system_depth(global.P_System_Front, -16000); // Sistema da frente (cobre a tela)

// ... resto do seu código (Leave system, pt_Rain, etc)

// Leave system
global.pt_Leaf = part_type_create();
part_type_sprite(global.pt_Leaf, spr_Leaf, false, false, true); // pixel or sprite
part_type_size(global.pt_Leaf, 0.7, 1, 0, 0);  
//part_type_color3(global.pt_Leaf, c_lime, c_green, c_olive);
part_type_speed(global.pt_Leaf, 0.5, 0.8, 0, 0);
part_type_direction(global.pt_Leaf, 240, 300, 0, 2);
part_type_life(global.pt_Leaf, 20, 50);
part_type_orientation(global.pt_Leaf, -30, 30, 0, 0, 0);
part_type_alpha3(global.pt_Leaf, 1, 0.5, 0);
part_type_gravity(global.pt_Leaf, 0.002, 270);

// Normal Rain system (Overworld)
global.pt_Rain = part_type_create();
part_type_shape(global.pt_Rain, pt_shape_line); 
part_type_size(global.pt_Rain, 0.1, 0.1, 0, 0);
part_type_color1(global.pt_Rain, c_ltgray);
part_type_alpha2(global.pt_Rain, 0.15, 0.05); 
part_type_speed(global.pt_Rain, 5, 7, 0, 0); 
part_type_direction(global.pt_Rain, 280, 280, 0, 0); 
part_type_life(global.pt_Rain, 60, 60); 
part_type_orientation(global.pt_Rain, 0, 0, 0, 0, 1);

// ==========================================
// CHUVA DA BATALHA (Tamanho ideal e corte preciso)
// ==========================================
global.pt_Rain_Battle = part_type_create();
part_type_shape(global.pt_Rain_Battle, pt_shape_line); 

// Mantém um tamanho bom e visível
part_type_size(global.pt_Rain_Battle, 0.20, 0.30, 0, 0); 
part_type_color1(global.pt_Rain_Battle, c_ltgray); 
part_type_alpha2(global.pt_Rain_Battle, 0.4, 0.1); 

// Velocidade moderada (nem devagar, nem bizarra)
part_type_speed(global.pt_Rain_Battle, 14, 16, 0, 0); 
part_type_direction(global.pt_Rain_Battle, 280, 280, 0, 0); 

// TEMPO DE VIDA RECALCULADO (Ajuste fino)
// Se com 22 ela ainda estiver passando da caixa, baixe para 18 ou 19.
part_type_life(global.pt_Rain_Battle, 20, 60); 

part_type_orientation(global.pt_Rain_Battle, 0, 0, 0, 0, 1);
// O SEGREDO DO CORTE: 
// Se a gota cai a uma velocidade média de 10, e precisa percorrer 240 pixels (até a caixa),
// o tempo de vida dela deve ser em torno de 24 frames. Ajuste esses números para cortar a chuva onde quiser!

// ==========================================
// RESPINGO CLÁSSICO DE PIXEL (Restaurado para o Overworld e Batalha)
// ==========================================
global.pt_Splash = part_type_create();
part_type_shape(global.pt_Splash, pt_shape_pixel); 
part_type_size(global.pt_Splash, 1, 1, 0, 0); 
part_type_color1(global.pt_Splash, c_ltgray); 
part_type_alpha2(global.pt_Splash, 0.4, 0.0); 
part_type_speed(global.pt_Splash, 1, 2, 0, 0); 
part_type_direction(global.pt_Splash, 45, 135, 0, 0); 
part_type_gravity(global.pt_Splash, 0.2, 270); 
part_type_life(global.pt_Splash, 8, 15);

battle = false;

battle = false;
cinematic_storm = false; // Controle da tempestade cinematográfica