depth = -y;

if (irandom(70) == 1)
{
    // Escolhe um lugar aleatório na copa da árvore (acima do tronco)
    var _xx = x + irandom_range(-10, 10); 
    var _yy = y - irandom_range(20, sprite_height - 5); // Ajuste baseada na altura da sua árvore

    // Cria 1 partícula naquele ponto
	if (global.leafAlpha != 0)
	{
		part_particles_create(global.P_System, _xx, _yy, global.pt_Leaf, 1);
	}
}