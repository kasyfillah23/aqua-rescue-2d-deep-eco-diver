var _gui_w = display_get_gui_width();
var _gui_h = display_get_gui_height();
var _mx = device_mouse_x_to_gui(0);
var _my = device_mouse_y_to_gui(0);

// Reset Alignment & Font Awal
draw_set_font(-1);
draw_set_valign(fa_top);

// ==========================================
// 1. TAMPILAN HUD (KIRI & KANAN ATAS)
// ==========================================
draw_set_halign(fa_left);

// --- SAMPAH TERKUMPUL (Baris 1) ---
// Bayangan teks
draw_set_color(c_black);
draw_text(22, 22, "Sampah Terkumpul: " + string(global.game_score));
// Teks utama
draw_set_color(c_white);
draw_text(20, 20, "Sampah Terkumpul: " + string(global.game_score));


// --- OKSIGEN (Baris 2) ---
// Bayangan teks
draw_set_color(c_black);
draw_text(22, 47, "Oksigen: " + string(floor(global.oxygen)) + "%");
// Teks utama
draw_set_color(c_white);
draw_text(20, 45, "Oksigen: " + string(floor(global.oxygen)) + "%");


// --- VISUAL BAR OKSIGEN ---
var _bar_x = 20;
var _bar_y = 70;
var _bar_width = 160;
var _bar_height = 14;
var _ox_percent = clamp(global.oxygen / 100, 0, 1);

// Border/Outline Hitam (agar garis bar terlihat tegas)
draw_set_color(c_black);
draw_rectangle(_bar_x - 2, _bar_y - 2, _bar_x + _bar_width + 2, _bar_y + _bar_height + 2, false);

// Background Bar (Merah - indikator saat oksigen berkurang)
draw_set_color(c_red);
draw_rectangle(_bar_x, _bar_y, _bar_x + _bar_width, _bar_y + _bar_height, false);

// Isi Oksigen (Cyan - sisa oksigen)
draw_set_color(c_aqua);
draw_rectangle(_bar_x, _bar_y, _bar_x + (_bar_width * _ox_percent), _bar_y + _bar_height, false);


// --- HIGH SCORE (Kanan Atas) ---
draw_set_halign(fa_right);
var _hs = variable_global_exists("highscore") ? global.highscore : 0;

// Bayangan teks
draw_set_color(c_black);
draw_text(_gui_w - 18, 22, "High Score: " + string(_hs));
// Teks utama
draw_set_color(c_aqua);
draw_text(_gui_w - 20, 20, "High Score: " + string(_hs));


// ==========================================
// 2. TOMBOL NAVIGASI (TENGAH ATAS)
// ==========================================
var _top_cx = _gui_w / 2;
var _top_cy = 35;
var _btn_size = 36;

// --- TOMBOL PAUSE / PLAY ---
var _p_x = _top_cx - 50;
var _p_y = _top_cy;
var _h_pause = point_in_rectangle(_mx, _my, _p_x - _btn_size/2, _p_y - _btn_size/2, _p_x + _btn_size/2, _p_y + _btn_size/2);

var _spr_pause = global.is_paused ? spr_icon_play : spr_icon_pause;
draw_sprite_ext(_spr_pause, 0, _p_x, _p_y, _h_pause ? 1.15 : 1.0, _h_pause ? 1.15 : 1.0, 0, c_white, 1.0);

if (_h_pause && mouse_check_button_pressed(mb_left)) {
    global.is_paused = !global.is_paused;
}

// --- TOMBOL HOME (MAIN MENU) ---
var _h_x = _top_cx;
var _h_y = _top_cy;
var _h_home = point_in_rectangle(_mx, _my, _h_x - _btn_size/2, _h_y - _btn_size/2, _h_x + _btn_size/2, _h_y + _btn_size/2);

draw_sprite_ext(spr_icon_home, 0, _h_x, _h_y, _h_home ? 1.15 : 1.0, _h_home ? 1.15 : 1.0, 0, c_white, 1.0);

if (_h_home && mouse_check_button_pressed(mb_left)) {
    global.is_paused = false;
    audio_stop_all(); // Matikan BGM gameplay agar tidak menumpuk dengan BGM menu!
    room_goto(rm_menu);
}

// --- TOMBOL EXIT (KELUAR GAME) ---
var _e_x = _top_cx + 50;
var _e_y = _top_cy;
var _h_exit = point_in_rectangle(_mx, _my, _e_x - _btn_size/2, _e_y - _btn_size/2, _e_x + _btn_size/2, _e_y + _btn_size/2);

draw_sprite_ext(spr_icon_exit, 0, _e_x, _e_y, _h_exit ? 1.15 : 1.0, _h_exit ? 1.15 : 1.0, 0, c_white, 1.0);

if (_h_exit && mouse_check_button_pressed(mb_left)) {
    game_end();
}


// ==========================================
// 3. LOG NOTIFIKASI BERTUMPUK (STACK)
// ==========================================
draw_set_halign(fa_center);
draw_set_valign(fa_middle);
var _log_start_y = 130;
var _spacing = 26;

if (variable_instance_exists(id, "log_list")) {
    for (var i = 0; i < array_length(log_list); i++) {
        var _item = log_list[i];
        var _alpha = min(1, _item.timer / 30);
        var _draw_y = _log_start_y - (i * _spacing);
        
        draw_set_alpha(_alpha);
        draw_set_color(c_black);
        draw_text(_top_cx + 1, _draw_y + 1, _item.text);
        draw_set_color(_item.color);
        draw_text(_top_cx, _draw_y, _item.text);
    }
}
draw_set_alpha(1.0);


// ==========================================
// 4. EFEK BLINDNESS (TUMPAHAN MINYAK)
// ==========================================
if (variable_instance_exists(id, "is_blind") && is_blind) {
    draw_set_color(c_black);
    draw_set_alpha(0.80);
    draw_rectangle(0, 0, _gui_w, _gui_h, false);
    
    draw_set_alpha(1.0);
    draw_set_color(c_yellow);
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    draw_text(_top_cx, 100, "TERKENA TUMPAHAN MINYAK! (BLINDNESS)");
}


// ==========================================
// 5. OVERLAY SAAT GAME PAUSE
// ==========================================
if (global.is_paused) {
    draw_set_color(c_black);
    draw_set_alpha(0.5);
    draw_rectangle(0, 0, _gui_w, _gui_h, false);
    draw_set_alpha(1.0);

    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    draw_set_color(c_black);
    draw_text_transformed(_top_cx + 2, _gui_h / 2 + 2, "GAME PAUSED", 2, 2, 0);
    draw_set_color(c_white);
    draw_text_transformed(_top_cx, _gui_h / 2, "GAME PAUSED", 2, 2, 0);
    
    draw_set_color(c_yellow);
    draw_text(_top_cx, _gui_h / 2 + 45, "Tekan 'P' atau Klik Icon Play untuk Lanjut");
}

// Reset alignment ke default
draw_set_halign(fa_left);
draw_set_valign(fa_top);

// 1. Indicator Cooldown Skill (Muncul sepanjang Level 5 & Level 10)
var _is_boss_level = (global.game_mode == "story" && (global.current_level == 5 || global.current_level == 10));
if (_is_boss_level) {
    var _skill_x = 40;
    var _skill_y = _gui_h - 40;
    
    draw_set_halign(fa_left);
    draw_set_valign(fa_middle);
    
    if (burst_cooldown <= 0) {
        draw_set_color(c_aqua);
        draw_text(_skill_x, _skill_y, "[SHIFT] WATER BURST: SIAP!");
    } else {
        draw_set_color(c_orange);
        draw_text(_skill_x, _skill_y, "[SHIFT] RECHARGING...");
    }
}

// OVERLAY LEVEL CLEAR / MISI SELESAI
if (instance_exists(obj_spawner) && obj_spawner.level_cleared) {
    // Dim Background
    draw_set_color(c_black);
    draw_set_alpha(0.7);
    draw_rectangle(0, 0, _gui_w, _gui_h, false);
    draw_set_alpha(1.0);

    // Box Panel
    var _pw = 500, _ph = 300;
    var _px1 = _top_cx - _pw/2, _py1 = _gui_h/2 - _ph/2;
    var _px2 = _top_cx + _pw/2, _py2 = _gui_h/2 + _ph/2;

    draw_set_color(make_color_rgb(20, 28, 38));
    draw_roundrect_ext(_px1, _py1, _px2, _py2, 16, 16, false);
    draw_set_color(c_lime);
    draw_roundrect_ext(_px1, _py1, _px2, _py2, 16, 16, true);

    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    
    // Judul & Info Skor
    draw_set_color(c_lime);
    draw_text_transformed(_top_cx, _py1 + 35, "LEVEL " + string(global.current_level) + " SELESAI!", 1.5, 1.5, 0);
    
    draw_set_color(c_white);
    draw_text(_top_cx, _py1 + 70, "TOTAL SKOR: " + string(global.game_score) + " PTS");

    // Box Eco-Fact
    var _fx1 = _px1 + 25, _fy1 = _py1 + 95;
    var _fx2 = _px2 - 25, _fy2 = _py1 + 190;
    draw_set_color(make_color_rgb(35, 45, 55));
    draw_roundrect_ext(_fx1, _fy1, _fx2, _fy2, 10, 10, false);

    draw_set_color(c_aqua);
    draw_text(_top_cx, _fy1 + 20, "ECO-FACT (SDG 14)");
    draw_set_color(c_ltgray);
    draw_text_ext(_top_cx, _fy1 + 55, obj_spawner.level_fact, 18, (_fx2 - _fx1) - 20);

    // Tombol Lanjut Level / Main Menu
    var _bw = 200, _bh = 44;
    var _bx1 = _top_cx - _bw/2, _by1 = _py2 - 55, _bx2 = _top_cx + _bw/2, _by2 = _by1 + _bh;
    var _hover = point_in_rectangle(_mx, _my, _bx1, _by1, _bx2, _by2);

    draw_set_color(_hover ? make_color_rgb(180, 240, 90) : make_color_rgb(150, 215, 60));
    draw_roundrect_ext(_bx1, _by1, _bx2, _by2, 10, 10, false);
    draw_set_color(c_black);
    
    var _btn_label = (global.current_level < 10) ? "LANJUT LEVEL " + string(global.current_level + 1) : "MENU UTAMA";
    draw_text(_top_cx, (_by1 + _by2)/2, _btn_label);

    // Buka Pause & Pindah Level Saat Klik
	if (_hover && mouse_check_button_pressed(mb_left)) {
	    global.is_paused = false;
	    audio_stop_all(); // Hentikan audio lama agar BGM ter-reset segar di level baru
    
	    if (global.current_level < 10) {
	        global.current_level += 1;
	        room_restart();
	    } else {
	        room_goto(rm_menu);
	    }
	}
}

// ==========================================
// BANNER NOTIFIKASI AWAL LEVEL
// ==========================================
if (level_banner_timer > 0) {
    var _b_alpha = min(1, level_banner_timer / 30); // Fade-out di 0.5 detik terakhir
    
    draw_set_alpha(_b_alpha * 0.7);
    draw_set_color(c_black);
    draw_rectangle(0, _gui_h/2 - 40, _gui_w, _gui_h/2 + 40, false);
    
    draw_set_alpha(_b_alpha);
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    
    var _title_txt = (global.game_mode == "story") ? "LEVEL " + string(global.current_level) : "ENDLESS MODE";
    var _sub_txt = (global.game_mode == "story") ? "TARGET SKOR: " + string(global.level_target_score) + " PTS" : "BERTAHAN HIDUP SEBANYAK MUNGKIN!";
    
    draw_set_color(c_aqua);
    draw_text_transformed(_top_cx, _gui_h/2 - 12, _title_txt, 1.8, 1.8, 0);
    
    draw_set_color(c_yellow);
    draw_text(_top_cx, _gui_h/2 + 18, _sub_txt);
    
    draw_set_alpha(1.0);
}

// =======================
// RENDERING KURSOR UTAMA
// =======================
draw_sprite(spr_cursor, 0, _mx, _my);