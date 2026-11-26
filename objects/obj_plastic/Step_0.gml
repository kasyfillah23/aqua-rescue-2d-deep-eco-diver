event_inherited(); // Menjalankan logika pembeku pause dari parent
if (global.is_paused) exit; // Mencegah kode pergerakan manual di bawahnya berjalan

image_angle += 1;

if (x < -100) {
    instance_destroy(); // Hapus jika sudah lewat layar kiri
}