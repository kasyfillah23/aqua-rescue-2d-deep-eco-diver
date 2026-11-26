// Berkurang 1% setiap detik
global.oxygen -= 1;

// Jika oksigen habis, Game Over
if (global.oxygen <= 0) {
    global.oxygen = 0;
    room_goto(rm_gameover);
} else {
    alarm[1] = 60; // Reset timer 1 detik
}