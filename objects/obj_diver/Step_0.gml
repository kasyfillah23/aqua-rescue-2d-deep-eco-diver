// ==========================================
// 1. INPUT KEYBOARD (TOGGLE PAUSE & EXIT)
// ==========================================
if (keyboard_check_pressed(ord("P"))) {
    global.is_paused = !global.is_paused;
    
    if (global.is_paused) {
        audio_pause_all();
    } else {
        audio_resume_all();
    }
}

if (keyboard_check_pressed(vk_escape)) {
    game_end();
}

// ==========================================
// 2. LOGIKA GAME PAUSE
// ==========================================
if (global.is_paused) {
    if (image_speed != 0) {
        diver_saved_image_speed = image_speed;
        image_speed = 0;
    }

    var _all_layers = layer_get_all();
    for (var i = 0; i < array_length(_all_layers); i++) {
        var _l_id = _all_layers[i];
        var _cur_hspd = layer_get_hspeed(_l_id);
        if (_cur_hspd != 0) {
            ds_map_replace(bg_saved_speeds, _l_id, _cur_hspd);
            layer_hspeed(_l_id, 0);
        }
    }
    
    exit; 
} else {
    if (image_speed == 0) {
        image_speed = (diver_saved_image_speed > 0) ? diver_saved_image_speed : 1;
    }
    
    if (!ds_map_empty(bg_saved_speeds)) {
        var _key = ds_map_find_first(bg_saved_speeds);
        while (!is_undefined(_key)) {
            layer_hspeed(_key, bg_saved_speeds[? _key]);
            _key = ds_map_find_next(bg_saved_speeds, _key);
        }
        ds_map_clear(bg_saved_speeds);
    }
}

// ==========================================
// 3. TIMER BANNER & BLINDNESS & NOTIFIKASI LOG
// ==========================================

if (!global.is_paused && level_banner_timer > 0) {
    level_banner_timer--;
}

if (is_blind) {
    blind_timer--;
    if (blind_timer <= 0) {
        is_blind = false;
    }
}

for (var i = array_length(log_list) - 1; i >= 0; i--) {
    log_list[i].timer--;
    if (log_list[i].timer <= 0) {
        array_delete(log_list, i, 1);
    }
}

// ==========================================
// 4. KONTROL PERGERAKAN PLAYER
// ==========================================
if (!is_stunned) {
    var move_speed = 6;
    var move_x = 0;
    var move_y = 0;

    if (keyboard_check(ord("W")) || keyboard_check(vk_up))    move_y -= 1;
    if (keyboard_check(ord("S")) || keyboard_check(vk_down))  move_y += 1;
    if (keyboard_check(ord("A")) || keyboard_check(vk_left))  move_x -= 1;
    if (keyboard_check(ord("D")) || keyboard_check(vk_right)) move_x += 1;

    x += move_x * move_speed;
    y += move_y * move_speed;

    if (move_y < 0) {
        sprite_index = spr_diver_up;
        image_xscale = 0.7;
    } 
    else if (move_y > 0) {
        sprite_index = spr_diver_down;
        image_xscale = 0.7;
    } 
    else if (move_x < 0) {
        sprite_index = spr_diver_swim;
        image_xscale = -0.7;
    } 
    else if (move_x > 0) {
        sprite_index = spr_diver_swim;
        image_xscale = 0.7;
    } 
    else {
        sprite_index = spr_diver_swim;
        image_xscale = 0.7;
    }
}

// ==========================================
// 5. BATASAN ROOM BOUNDARIES
// ==========================================
x = clamp(x, 64, room_width - 64);
y = clamp(y, 64, room_height - 64);

// Timer Cooldown
if (burst_cooldown > 0) {
    burst_cooldown--;
}

// Serangan Burst (Aktif sejak awal di Level 5 & Level 10)
var _is_boss_level = (global.game_mode == "story" && (global.current_level == 5 || global.current_level == 10));

if (keyboard_check_pressed(vk_shift) && burst_cooldown <= 0 && _is_boss_level) {
    instance_create_layer(x + 40, y, "Instances", obj_water_burst);
    burst_cooldown = max_cooldown; // Reset cooldown 0.5 detik
    audio_play_sound(snd_bubble, 1, false);
}