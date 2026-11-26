draw_self();

var _bar_w = 160;
var _bar_h = 18;
var _bx = x - (_bar_w / 2);
var _by = bbox_top - 26;
var _hp_ratio = clamp(boss_hp / max_boss_hp, 0, 1);

draw_set_font(-1);

// 1. Nama Boss di atas bar
draw_set_halign(fa_center);
draw_set_valign(fa_bottom);
var _boss_name = (global.current_level == 10) ? "SCRAP GOLEM" : "KAPAL LIMBAH";

draw_set_color(c_black);
draw_text(x + 1, _by - 4, _boss_name);
draw_set_color(c_yellow);
draw_text(x, _by - 5, _boss_name);

// 2. Bingkai & Background Bar (Gelap kontras agar bagian kosong jelas terlihat)
draw_set_color(c_black);
draw_rectangle(_bx - 2, _by - 2, _bx + _bar_w + 2, _by + _bar_h + 2, false);

draw_set_color(make_color_rgb(25, 30, 40));
draw_rectangle(_bx, _by, _bx + _bar_w, _by + _bar_h, false);

// 3. Isi Bar HP (Hanya digambar jika HP > 0 agar tidak menyisakan garis saat 0)
if (boss_hp > 0) {
    if (_hp_ratio > 0.5) {
        draw_set_color(make_color_rgb(80, 220, 100));  // Hijau (> 50%)
    } else if (_hp_ratio > 0.25) {
        draw_set_color(make_color_rgb(255, 200, 50));  // Kuning (26% - 50%)
    } else {
        draw_set_color(make_color_rgb(255, 65, 65));   // Merah (<= 25%)
    }
    draw_rectangle(_bx, _by, _bx + (_bar_w * _hp_ratio), _by + _bar_h, false);
}

// 4. Angka Pasti HP di Tengah Bar (Contoh: 25 / 30)
draw_set_valign(fa_middle);
var _hp_text = string(max(0, boss_hp)) + " / " + string(max_boss_hp);

draw_set_color(c_black);
draw_text(x + 1, _by + (_bar_h / 2) + 1, _hp_text);
draw_set_color(c_white);
draw_text(x, _by + (_bar_h / 2), _hp_text);

// Reset alignment
draw_set_halign(fa_left);
draw_set_valign(fa_top);