# Kost Life Simulator — Starter Android

Ini adalah **starter project**, belum game final dan belum APK siap pasang.

## Cara membuat APK tanpa komputer pribadi
1. Buat repository baru di GitHub bernama `kost-life-simulator`.
2. Upload seluruh isi folder ZIP ini ke repository (bukan folder luarnya).
3. Buka tab **Actions** dan jalankan workflow **Build Android APK**.
4. Jika proses berhasil, buka hasil workflow dan unduh artifact `KostLife-Android-APK`.
5. Ekstrak artifact untuk mendapatkan `KostLife-debug.apk`.

## Catatan penting
- Workflow memakai GitHub Actions untuk build jarak jauh.
- Untuk export Android yang berhasil, runner perlu memiliki Android SDK/Java dan export templates Godot yang cocok. Jika workflow gagal karena konfigurasi SDK/template atau preset, log Actions akan menunjukkan bagian yang perlu diperbaiki.
- Versi ini baru berisi karakter kapsul placeholder, kamera third-person, lantai dasar, dan kontrol keyboard. Tombol joystick layar sentuh, model karakter manusia, lingkungan kos detail, NPC, misi, audio, dan sistem simpan belum dibuat.
- Visual realistis membutuhkan model 3D, tekstur, animasi, dan optimasi aset tambahan. Jangan menganggap starter ini sudah memiliki kualitas fotorealistis.
- Target awal: Android ARM64 dan renderer Compatibility agar lebih ringan untuk ponsel kelas Vivo Y19.
