event_inherited(); // Menjalankan logika pembeku pause dari parent
if (global.is_paused) exit; // Mencegah kode pergerakan manual di bawahnya berjalan

if (x < -100) {
    instance_destroy(); // Hapus jika lewat layar kiri
}