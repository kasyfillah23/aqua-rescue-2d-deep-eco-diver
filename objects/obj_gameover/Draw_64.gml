var _mx = device_mouse_x_to_gui(0);
var _my = device_mouse_y_to_gui(0);
var _cx = display_get_gui_width() / 2;
var _cy = display_get_gui_height() / 2;

// Panel Utama
var _pw = 560, _ph = 360;
var _px1 = _cx - _pw/2, _py1 = _cy - _ph/2;
var _px2 = _cx + _pw/2, _py2 = _cy + _ph/2;

draw_set_color(make_color_rgb(20, 28, 38));
draw_roundrect_ext(_px1, _py1, _px2, _py2, 20, 20, false);
draw_set_color(c_aqua);
draw_roundrect_ext(_px1, _py1, _px2, _py2, 20, 20, true);

draw_set_halign(fa_center);
draw_set_valign(fa_middle);

// Teks Judul & Skor Akhir Asli
draw_set_color(make_color_rgb(255, 65, 65));
draw_text_transformed(_cx, _py1 + 45, "GAME OVER", 1.8, 1.8, 0);

draw_set_color(c_white);
draw_text_transformed(_cx, _py1 + 90, "TOTAL SCORE: " + string(final_score) + " PTS", 1.3, 1.3, 0);

// BOX ECO-FACT (PERBAIKAN DI SINI)
var _fx1 = _px1 + 35, _fy1 = _py1 + 125;
var _fx2 = _px2 - 35, _fy2 = _py1 + 225;

draw_set_color(make_color_rgb(40, 50, 60));
draw_roundrect_ext(_fx1, _fy1, _fx2, _fy2, 12, 12, false);

draw_set_halign(fa_left);
draw_set_color(c_aqua);
draw_text(_fx1 + 15, _fy1 + 25, "ECO-FACT (SDG 14: Life Below Water)");

// Menggunakan variabel selected_fact dari Create Event agar teksnya acak
draw_set_color(c_ltgray);
draw_text_ext(_fx1 + 15, _fy1 + 60, selected_fact, 18, (_fx2 - _fx1) - 30);

// TOMBOL AKSI
draw_set_halign(fa_center);
var _bw = 200, _bh = 48, _rad = 12;

// PLAY AGAIN
var _b1_x1 = _cx - _bw - 15, _b1_y1 = _py2 - 70;
var _b1_x2 = _cx - 15,      _b1_y2 = _py2 - 70 + _bh;
var _h1 = point_in_rectangle(_mx, _my, _b1_x1, _b1_y1, _b1_x2, _b1_y2);

draw_set_color(_h1 ? make_color_rgb(180, 240, 90) : make_color_rgb(150, 215, 60));
draw_roundrect_ext(_b1_x1, _b1_y1, _b1_x2, _b1_y2, _rad, _rad, false);
draw_set_color(c_black);
draw_text((_b1_x1 + _b1_x2)/2, (_b1_y1 + _b1_y2)/2, "PLAY AGAIN");

if (_h1 && mouse_check_button_pressed(mb_left)) {
    global.game_score = 0; 
    room_goto(Room1);
}

// MAIN MENU
var _b2_x1 = _cx + 15,      _b2_y1 = _py2 - 70;
var _b2_x2 = _cx + 15 + _bw, _b2_y2 = _py2 - 70 + _bh;
var _h2 = point_in_rectangle(_mx, _my, _b2_x1, _b2_y1, _b2_x2, _b2_y2);

draw_set_color(_h2 ? c_white : make_color_rgb(210, 215, 220));
draw_roundrect_ext(_b2_x1, _b2_y1, _b2_x2, _b2_y2, _rad, _rad, false);
draw_set_color(c_black);
draw_text((_b2_x1 + _b2_x2)/2, (_b2_y1 + _b2_y2)/2, "MAIN MENU");

if (_h2 && mouse_check_button_pressed(mb_left)) {
    room_goto(rm_menu);
}