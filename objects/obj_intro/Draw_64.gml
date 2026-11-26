var _gw = display_get_gui_width();
var _gh = display_get_gui_height();
var _cx = _gw / 2;
var _cy = _gh / 2;

// Background gelap elegan
draw_set_color(make_color_rgb(10, 16, 24));
draw_rectangle(0, 0, _gw, _gh, false);

draw_set_halign(fa_center);
draw_set_valign(fa_middle);

var _half = intro_duration / 2;
var _alpha = 0;

if (intro_timer < _half) {
    // Slide 1: Engine Splash
    _alpha = sin((intro_timer / _half) * pi);
    draw_set_alpha(_alpha);
    
    draw_set_color(c_ltgray);
    draw_text(_cx, _cy - 25, "BUILT WITH");
    draw_set_color(c_lime);
    draw_text_transformed(_cx, _cy + 15, "GAMEMAKER STUDIO", 1.8, 1.8, 0);
} else {
    // Slide 2: Studio / Tim Pengembang
    var _t2 = intro_timer - _half;
    _alpha = sin((_t2 / _half) * pi);
    draw_set_alpha(_alpha);
    
    draw_set_color(c_aqua);
    draw_text_transformed(_cx, _cy - 20, "TIDELAB STUDIO", 1.8, 1.8, 0);
    draw_set_color(c_white);
    draw_text(_cx, _cy + 25, "MARINE CONSERVATION PROJECT (SDG 14 & SDG 12)");
}

draw_set_alpha(0.5);
draw_set_color(c_gray);
draw_text(_cx, _gh - 35, "Klik atau tekan SPASI untuk melewati");
draw_set_alpha(1.0);