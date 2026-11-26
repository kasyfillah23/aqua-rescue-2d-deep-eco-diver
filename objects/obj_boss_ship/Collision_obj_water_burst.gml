// COLLISION DENGAN obj_water_burst
with (other) instance_destroy(); // Hapus peluru burst

boss_hp -= 5; // Terkena tembakan player, HP berkurang 5
if (boss_hp < 0) boss_hp = 0;

with(obj_diver) {
    add_log("BOSS TERKENA HIT! (-5 HP)", c_yellow);
}

// Cek Kematian Boss
if (boss_hp <= 0) {
    if (instance_exists(obj_spawner)) {
        obj_spawner.level_cleared = true;
    }
    
    var _win_msg = (global.current_level == 5) ? "MID-BOSS DIKALAHKAN!" : "FINAL BOSS TUMBANG! GAME TAMAT!";
    with (obj_diver) add_log(_win_msg, c_lime);
    
    instance_destroy();
}