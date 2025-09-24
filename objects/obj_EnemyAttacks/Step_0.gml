// Este código chamará o script de ataque atual.
// Ele é bem simples, o trabalho pesado está nos scripts.

if (current_attack_index < array_length(attack_list)) {
    // Chama o script correspondente ao ataque atual
    script_execute(attack_list[current_attack_index], self);

    // Incrementa o temporizador do ataque
    attack_timer++;
}
else {
    // Se todos os ataques foram executados, termine o turno do inimigo
    obj_BattleManager.player_turn = true;
    instance_destroy(); // Destrua este objeto
}