if (transitioning) {
    var total_frames = sprite_get_number(spr_transition_bubble);
    var transition_duration = total_frames * game_get_speed(gamespeed_fps) / 15;
    var frame = clamp(floor(transition_frame / transition_duration * total_frames), 0, total_frames - 1);

    draw_set_color(c_white);
    draw_set_alpha(1);
    draw_sprite_stretched(spr_transition_bubble, frame, 0, 0, display_get_gui_width(), display_get_gui_height());
    exit;
}

var _mx = device_mouse_x_to_gui(0);
var _my = device_mouse_y_to_gui(0);
var _cx = display_get_gui_width() / 2;
var _cy = display_get_gui_height() / 2;

draw_set_halign(fa_center);
draw_set_valign(fa_middle);

// --- JUDUL UTAMA ---
draw_set_color(c_aqua);
draw_text_transformed(_cx, _cy - 210, "AQUA RESCUE 2D", 2, 2, 0);

draw_set_color(c_navy);
draw_text_transformed(_cx, _cy - 170, "DEEP ECO-DIVER", 1.2, 1.2, 0);

// --- 5 TOMBOL UTAMA ---
var _bw = 260, _bh = 44, _rad = 12, _gap = 56;
var _start_y = _cy - 105;

// 1. PLAY GAME
var _b1_y1 = _start_y;
var _h1 = point_in_rectangle(_mx, _my, _cx - _bw/2, _b1_y1, _cx + _bw/2, _b1_y1 + _bh) && (popup_mode == 0);
draw_set_color(_h1 ? make_color_rgb(180, 240, 90) : make_color_rgb(150, 215, 60));
draw_roundrect_ext(_cx - _bw/2, _b1_y1, _cx + _bw/2, _b1_y1 + _bh, _rad, _rad, false);
draw_set_color(c_black);
draw_text(_cx, _b1_y1 + _bh/2, "PLAY GAME");
if (_h1 && mouse_check_button_pressed(mb_left)) { popup_mode = 3; io_clear(); }

// 2. HIGH SCORES
var _b2_y1 = _start_y + _gap;
var _h2 = point_in_rectangle(_mx, _my, _cx - _bw/2, _b2_y1, _cx + _bw/2, _b2_y1 + _bh) && (popup_mode == 0);
draw_set_color(_h2 ? c_white : make_color_rgb(210, 215, 220));
draw_roundrect_ext(_cx - _bw/2, _b2_y1, _cx + _bw/2, _b2_y1 + _bh, _rad, _rad, false);
draw_set_color(c_black);
draw_text(_cx, _b2_y1 + _bh/2, "HIGH SCORES");
if (_h2 && mouse_check_button_pressed(mb_left)) { popup_mode = 2; io_clear(); }

// 3. HOW TO PLAY
var _b3_y1 = _start_y + (_gap * 2);
var _h3 = point_in_rectangle(_mx, _my, _cx - _bw/2, _b3_y1, _cx + _bw/2, _b3_y1 + _bh) && (popup_mode == 0);
draw_set_color(_h3 ? c_white : make_color_rgb(210, 215, 220));
draw_roundrect_ext(_cx - _bw/2, _b3_y1, _cx + _bw/2, _b3_y1 + _bh, _rad, _rad, false);
draw_set_color(c_black);
draw_text(_cx, _b3_y1 + _bh/2, "HOW TO PLAY");
if (_h3 && mouse_check_button_pressed(mb_left)) { popup_mode = 1; io_clear(); }

// 4. SETTINGS
var _b4_y1 = _start_y + (_gap * 3);
var _h4 = point_in_rectangle(_mx, _my, _cx - _bw/2, _b4_y1, _cx + _bw/2, _b4_y1 + _bh) && (popup_mode == 0);
draw_set_color(_h4 ? c_white : make_color_rgb(210, 215, 220));
draw_roundrect_ext(_cx - _bw/2, _b4_y1, _cx + _bw/2, _b4_y1 + _bh, _rad, _rad, false);
draw_set_color(c_black);
draw_text(_cx, _b4_y1 + _bh/2, "SETTINGS");
if (_h4 && mouse_check_button_pressed(mb_left)) { popup_mode = 5; io_clear(); }

// 5. EXIT
var _b5_y1 = _start_y + (_gap * 4);
var _h5 = point_in_rectangle(_mx, _my, _cx - _bw/2, _b5_y1, _cx + _bw/2, _b5_y1 + _bh) && (popup_mode == 0);
draw_set_color(_h5 ? make_color_rgb(255, 110, 110) : make_color_rgb(230, 80, 80));
draw_roundrect_ext(_cx - _bw/2, _b5_y1, _cx + _bw/2, _b5_y1 + _bh, _rad, _rad, false);
draw_set_color(c_white);
draw_text(_cx, _b5_y1 + _bh/2, "EXIT");
if (_h5 && mouse_check_button_pressed(mb_left)) { game_end(); }

// --- POPUP MODAL ---
if (popup_mode != 0) {
    draw_set_color(c_black);
    draw_set_alpha(0.65);
    draw_rectangle(0, 0, display_get_gui_width(), display_get_gui_height(), false);
    draw_set_alpha(1.0);

    var _pw = 450, _ph = 270;
    if (popup_mode == 4) { _pw = 520; _ph = 320; }
    if (popup_mode == 5) { _pw = 500; _ph = 350; }

    var _px1 = _cx - _pw/2, _py1 = _cy - _ph/2, _px2 = _cx + _pw/2, _py2 = _cy + _ph/2;

    draw_set_color(make_color_rgb(20, 28, 38));
    draw_roundrect_ext(_px1, _py1, _px2, _py2, 16, 16, false);
    draw_set_color(c_aqua);
    draw_roundrect_ext(_px1, _py1, _px2, _py2, 16, 16, true);

    if (popup_mode == 1) {
        draw_set_color(c_aqua);
        draw_text(_cx, _py1 + 35, "CARA BERMAIN");
        draw_set_color(c_white);
        draw_text_ext(_cx, _py1 + 105, "WASD / Panah untuk bergerak.\nBersihkan sampah & hindari bahaya!\nTekan SHIFT di Level 5 & 10 untuk Water Burst!", 20, _pw - 40);
    } else if (popup_mode == 2) {
        draw_set_color(c_yellow);
        draw_text(_cx, _py1 + 40, "REKOR TERTINGGI");
        draw_set_color(c_white);
        draw_text_transformed(_cx, _py1 + 115, string(global.highscore) + " PTS", 1.5, 1.5, 0);
    } else if (popup_mode == 3) {
        draw_set_color(c_aqua);
        draw_text(_cx, _py1 + 35, "PILIH MODE PERMAINAN");

        var _hm1 = point_in_rectangle(_mx, _my, _cx - 180, _cy - 25, _cx + 180, _cy + 17);
        draw_set_color(_hm1 ? make_color_rgb(180, 240, 90) : make_color_rgb(150, 215, 60));
        draw_roundrect_ext(_cx - 180, _cy - 25, _cx + 180, _cy + 17, 10, 10, false);
        draw_set_color(c_black);
        draw_text(_cx, _cy - 4, "STORY MODE (10 LEVEL)");
        if (_hm1 && mouse_check_button_pressed(mb_left)) { popup_mode = 4; io_clear(); }

        var _hm2 = point_in_rectangle(_mx, _my, _cx - 180, _cy + 28, _cx + 180, _cy + 70);
        draw_set_color(_hm2 ? c_white : make_color_rgb(210, 215, 220));
        draw_roundrect_ext(_cx - 180, _cy + 28, _cx + 180, _cy + 70, 10, 10, false);
        draw_set_color(c_black);
        draw_text(_cx, _cy + 49, "ENDLESS MODE");
        if (_hm2 && mouse_check_button_pressed(mb_left)) {
            global.game_score = 0;
            global.game_mode = "endless";
            transitioning = true;
            transition_frame = 0;
            audio_play_sound(snd_transition_bubble, 2, false);
            io_clear();
        }
    } else if (popup_mode == 4) {
        draw_set_color(c_aqua);
        draw_text(_cx, _py1 + 32, "PILIH LEVEL STORY");

        var _btn_w = 80, _btn_h = 44;
        var _sx = _cx - 210, _sy = _py1 + 75;
        for (var i = 1; i <= 10; i++) {
            var _row = (i <= 5) ? 0 : 1;
            var _col = (i - 1) % 5;
            var _lx1 = _sx + (_col * 90), _ly1 = _sy + (_row * 60);
            var _hl = point_in_rectangle(_mx, _my, _lx1, _ly1, _lx1 + _btn_w, _ly1 + _btn_h);

            if (i == 5 || i == 10) draw_set_color(_hl ? make_color_rgb(255, 120, 120) : make_color_rgb(230, 80, 80));
            else draw_set_color(_hl ? make_color_rgb(180, 240, 90) : make_color_rgb(150, 215, 60));

            draw_roundrect_ext(_lx1, _ly1, _lx1 + _btn_w, _ly1 + _btn_h, 10, 10, false);
            draw_set_color(c_black);
            draw_text(_lx1 + _btn_w/2, _ly1 + _btn_h/2, (i == 5 || i == 10) ? "LVL " + string(i) + "\n(BOSS)" : "LVL " + string(i));

            if (_hl && mouse_check_button_pressed(mb_left)) {
                global.game_score = 0;
                global.game_mode = "story";
                global.current_level = i;
                transitioning = true;
                transition_frame = 0;
                audio_play_sound(snd_transition_bubble, 2, false);
                io_clear();
            }
        }
    } else if (popup_mode == 5) {
        // --- POPUP SETTINGS (AUDIO & TAMPILAN LAYAR) ---
        draw_set_color(c_aqua);
        draw_text(_cx, _py1 + 35, "PENGATURAN GAME");

        var _lbl_x = _px1 + 40;
        var _ctrl_cx = _cx + 95;

        // 1. MUSIK (BGM)
        var _r1_y = _py1 + 85;
        draw_set_halign(fa_left);
        draw_set_color(c_white);
        draw_text(_lbl_x, _r1_y, "MUSIK (BGM)");

        draw_set_halign(fa_center);
        var _h_bgm_min = point_in_rectangle(_mx, _my, _ctrl_cx - 75, _r1_y - 15, _ctrl_cx - 43, _r1_y + 15);
        draw_set_color(_h_bgm_min ? c_white : c_gray);
        draw_roundrect_ext(_ctrl_cx - 75, _r1_y - 15, _ctrl_cx - 43, _r1_y + 15, 6, 6, false);
        draw_set_color(c_black);
        draw_text(_ctrl_cx - 59, _r1_y, "-");

        draw_set_color(c_yellow);
        draw_text(_ctrl_cx, _r1_y, string(round(global.vol_bgm * 100)) + "%");

        var _h_bgm_plus = point_in_rectangle(_mx, _my, _ctrl_cx + 43, _r1_y - 15, _ctrl_cx + 75, _r1_y + 15);
        draw_set_color(_h_bgm_plus ? c_white : c_gray);
        draw_roundrect_ext(_ctrl_cx + 43, _r1_y - 15, _ctrl_cx + 75, _r1_y + 15, 6, 6, false);
        draw_set_color(c_black);
        draw_text(_ctrl_cx + 59, _r1_y, "+");

        if ((_h_bgm_min || _h_bgm_plus) && mouse_check_button_pressed(mb_left)) {
            global.vol_bgm = clamp(global.vol_bgm + (_h_bgm_plus ? 0.1 : -0.1), 0, 1);
            audio_sound_gain(snd_bgm_menu, global.vol_bgm, 0);
            audio_sound_gain(snd_bgm_gameplay, global.vol_bgm, 0);
        }

        // 2. EFEK SUARA (SFX)
        var _r2_y = _py1 + 135;
        draw_set_halign(fa_left);
        draw_set_color(c_white);
        draw_text(_lbl_x, _r2_y, "EFEK (SFX)");

        draw_set_halign(fa_center);
        var _h_sfx_min = point_in_rectangle(_mx, _my, _ctrl_cx - 75, _r2_y - 15, _ctrl_cx - 43, _r2_y + 15);
        draw_set_color(_h_sfx_min ? c_white : c_gray);
        draw_roundrect_ext(_ctrl_cx - 75, _r2_y - 15, _ctrl_cx - 43, _r2_y + 15, 6, 6, false);
        draw_set_color(c_black);
        draw_text(_ctrl_cx - 59, _r2_y, "-");

        draw_set_color(c_yellow);
        draw_text(_ctrl_cx, _r2_y, string(round(global.vol_sfx * 100)) + "%");

        var _h_sfx_plus = point_in_rectangle(_mx, _my, _ctrl_cx + 43, _r2_y - 15, _ctrl_cx + 75, _r2_y + 15);
        draw_set_color(_h_sfx_plus ? c_white : c_gray);
        draw_roundrect_ext(_ctrl_cx + 43, _r2_y - 15, _ctrl_cx + 75, _r2_y + 15, 6, 6, false);
        draw_set_color(c_black);
        draw_text(_ctrl_cx + 59, _r2_y, "+");

        if ((_h_sfx_min || _h_sfx_plus) && mouse_check_button_pressed(mb_left)) {
            global.vol_sfx = clamp(global.vol_sfx + (_h_sfx_plus ? 0.1 : -0.1), 0, 1);
            var _sfx_list = [snd_bubble, snd_chemical_drum, snd_disappointed, snd_gameover, snd_ghost_net, snd_oil, snd_plastic, snd_pufferfish, snd_transition_bubble];
            for (var s = 0; s < array_length(_sfx_list); s++) {
                audio_sound_gain(_sfx_list[s], global.vol_sfx, 0);
            }
            audio_play_sound(snd_bubble, 1, false);
        }

        // 3. MODE LAYAR (FULLSCREEN / WINDOWED)
        var _r3_y = _py1 + 185;
        draw_set_halign(fa_left);
        draw_set_color(c_white);
        draw_text(_lbl_x, _r3_y, "MODE LAYAR");

        draw_set_halign(fa_center);
        var _h_mode = point_in_rectangle(_mx, _my, _ctrl_cx - 85, _r3_y - 16, _ctrl_cx + 85, _r3_y + 16);
        draw_set_color(_h_mode ? make_color_rgb(180, 240, 90) : make_color_rgb(150, 215, 60));
        draw_roundrect_ext(_ctrl_cx - 85, _r3_y - 16, _ctrl_cx + 85, _r3_y + 16, 8, 8, false);
        draw_set_color(c_black);
        draw_text(_ctrl_cx, _r3_y, global.is_fullscreen ? "FULLSCREEN" : "WINDOWED");

        if (_h_mode && mouse_check_button_pressed(mb_left)) {
            global.is_fullscreen = !global.is_fullscreen;
            window_set_fullscreen(global.is_fullscreen);
            
            if (global.is_fullscreen) {
                var _fw = display_get_width();
                var _fh = display_get_height();
                surface_resize(application_surface, _fw, _fh);
                display_set_gui_size(_fw, _fh);
            } else {
                var _res = global.res_list[global.res_index];
                window_set_size(_res[0], _res[1]);
                surface_resize(application_surface, _res[0], _res[1]);
                display_set_gui_size(_res[0], _res[1]);
                alarm[0] = 2;
            }
            io_clear();
        }

        // 4. RESOLUSI LAYAR
        var _r4_y = _py1 + 235;
        draw_set_halign(fa_left);
        draw_set_color(c_white);
        draw_text(_lbl_x, _r4_y, "RESOLUSI");

        draw_set_halign(fa_center);
        var _h_res_prev = point_in_rectangle(_mx, _my, _ctrl_cx - 85, _r4_y - 15, _ctrl_cx - 57, _r4_y + 15);
        draw_set_color(_h_res_prev ? c_white : c_gray);
        draw_roundrect_ext(_ctrl_cx - 85, _r4_y - 15, _ctrl_cx - 57, _r4_y + 15, 6, 6, false);
        draw_set_color(c_black);
        draw_text(_ctrl_cx - 71, _r4_y, "<");

        var _cur_res = global.res_list[global.res_index];
        var _res_label = global.is_fullscreen ? "AUTO (FULL)" : string(_cur_res[0]) + "x" + string(_cur_res[1]);
        draw_set_color(global.is_fullscreen ? c_aqua : c_yellow);
        draw_text(_ctrl_cx, _r4_y, _res_label);

        var _h_res_next = point_in_rectangle(_mx, _my, _ctrl_cx + 57, _r4_y - 15, _ctrl_cx + 85, _r4_y + 15);
        draw_set_color(_h_res_next ? c_white : c_gray);
        draw_roundrect_ext(_ctrl_cx + 57, _r4_y - 15, _ctrl_cx + 85, _r4_y + 15, 6, 6, false);
        draw_set_color(c_black);
        draw_text(_ctrl_cx + 71, _r4_y, ">");

        if ((_h_res_prev || _h_res_next) && mouse_check_button_pressed(mb_left)) {
            var _len = array_length(global.res_list);
            global.res_index = (global.res_index + (_h_res_next ? 1 : -1) + _len) % _len;
            
            global.is_fullscreen = false;
            window_set_fullscreen(false);
            var _new_res = global.res_list[global.res_index];
            window_set_size(_new_res[0], _new_res[1]);
            surface_resize(application_surface, _new_res[0], _new_res[1]);
            display_set_gui_size(_new_res[0], _new_res[1]);
            alarm[0] = 2;
            io_clear();
        }
    }

    // Tombol TUTUP
    var _cw = 120, _ch = 36;
    var _hc = point_in_rectangle(_mx, _my, _cx - _cw/2, _py2 - 48, _cx + _cw/2, _py2 - 48 + _ch);
    draw_set_color(_hc ? c_white : c_gray);
    draw_roundrect_ext(_cx - _cw/2, _py2 - 48, _cx + _cw/2, _py2 - 48 + _ch, 10, 10, false);
    draw_set_color(c_black);
    draw_text(_cx, _py2 - 48 + _ch/2, "TUTUP");
    if (_hc && mouse_check_button_pressed(mb_left)) { popup_mode = 0; io_clear(); }
}