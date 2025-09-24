// Se o osso sair da tela, destrua-o para não sobrecarregar o jogo
if (x < obj_BulletBoard.border_l or !obj_Soul.control) {
    instance_destroy();
}