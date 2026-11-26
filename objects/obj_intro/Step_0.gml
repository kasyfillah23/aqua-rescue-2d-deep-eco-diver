intro_timer++;

// Lewati intro jika selesai atau pemain menekan Spasi/Enter/Klik
if (intro_timer >= intro_duration || keyboard_check_pressed(vk_space) || keyboard_check_pressed(vk_enter) || mouse_check_button_pressed(mb_left)) {
    room_goto(rm_menu);
}