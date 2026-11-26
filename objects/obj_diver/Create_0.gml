image_xscale = 0.7;
image_yscale = 0.7;

is_stunned = false;
is_blind = false; // Diselaraskan (sebelumnya is_blinded)
blind_timer = 0;

log_text = "";
log_timer = 0;
log_color = c_white;

log_list = array_create(0);

function add_log(_text, _color) {
    array_push(log_list, {
        text: _text,
        color: _color,
        timer: 120
    });
}

global.is_paused = false;
diver_saved_image_speed = 1;
bg_saved_speeds = ds_map_create(); // Dibuat sekali di create agar aman

burst_cooldown = 0; // Timer cooldown serangan (dalam frame)
max_cooldown = 30; // 30 frame = 0.5 detik

level_banner_timer = 120; // 120 frame = 2 detik tampilan banner level