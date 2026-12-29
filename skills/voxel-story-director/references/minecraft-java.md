# Minecraft Java Edition di Mac

## Pemulihan saat instalasi

Dari folder repo, jalankan `bash install.sh` sebagai pemilik ManyoDs yang login lewat GitHub CLI. Installer mengambil backup JAR pribadi dari draft release privat dan memverifikasi SHA-256. Setelah itu, langsung jalankan setup dari folder kerja. Langkah penyalinan manual di bawah hanya untuk instalasi tanpa pemulihan.

## Alternatif dengan JAR portabel

Untuk visual saja, gunakan satu file client Java Edition milikmu. Pertahankan nama aslinya, misalnya `26.4.1.jar`. Salin secara pribadi ke subfolder `minecraft-local` di folder kerja pilihanmu. Simpan folder itu di luar repo skill. Tidak perlu menyalin launcher, data akun, dunia permainan atau file suara. Setup tidak menjalankan JAR, tidak mengunduh game dan tidak mengambil SFX.

Dari folder kerja yang berisi `minecraft-local/`, sesudah [instalasi skill](../../../README.md), jalankan:

```sh
skill="${CODEX_HOME:-$HOME/.codex}/skills/voxel-story-director"
bash "$skill/scripts/setup.sh" --check
bash "$skill/scripts/setup.sh"
```

**Urutan pencarian**

1. Jika `MC_JAR` diisi, hanya file itu yang digunakan. Contoh untuk kedua perintah di atas, jalankan lebih dulu `export MC_JAR="$HOME/Documents/Minecraft/26.4.1.jar"` dengan jalur sebenarnya.
2. Jika `MC_VERSIONS` diisi, hanya direktori tersebut dan subfolder langsungnya diperiksa.
3. Tanpa pengaturan khusus, periksa `./minecraft-local/`, lalu cache installer `${CODEX_HOME:-$HOME/.codex}/voxel-story-director/minecraft-local/`, kemudian `~/Library/Application Support/minecraft/versions/`, kemudian `~/.minecraft/versions/`. Jika ada beberapa client valid pada satu lokasi, pilih satu dengan `MC_JAR`.

Setup memakai engine terkunci di `voxel-studio/engines/minecraft`. Aset tetap lokal di `mc-assets/` dan `public/mc-preview/`. Jangan commit atau bagikan berkas tersebut. Manifest yang cocok dipakai ulang. Gunakan folder kerja baru untuk berpindah versi. Video tes ada di `out/McDemo.mp4` relatif terhadap engine. Tes tidak mengubah proyek cerita yang sudah dibuat, tetapi membangun ulang staging demo.

## Belum punya file client di Mac

1. Unduh [Minecraft Launcher untuk macOS dari situs resmi Minecraft](https://www.minecraft.net/en-us/download). Buka paket unduhan dan ikuti petunjuk instalasi.
2. Jalankan launcher dan masuk sendiri ke akun Microsoft dengan akses Minecraft Java Edition. Jangan kirim sandi atau kode masuk ke chat.
3. Pilih **Minecraft: Java Edition** dan jalankan versi yang ingin dipakai sampai menu utama muncul. Tunggu unduhan selesai, lalu tutup game. Jika proyek mengharuskan versi tertentu, pilih versi tersebut di **Installations**.
4. Buka Finder dan tekan **Shift + Command + G**. Masukkan `~/Library/Application Support/minecraft/versions/`. Periksa folder versi yang dipilih dan file `<versi>.jar` di dalamnya. File JSON saja belum cukup.
5. Kembali ke folder kerja dan jalankan dua perintah setup di atas. Game boleh ditutup sebelum tes.

## Jika tes gagal

- File server, installer Java, atau JAR mod tidak mencukupi. Gunakan client tepercaya milikmu. Pemeriksaan entri aset bukan verifikasi keaslian file.
- Jika pemeriksaan awal berhasil tetapi staging gagal, cek versi yang didukung [engine](https://github.com/fahniazz/shorts-studio-skills/tree/63b9d9f9f1d3b43b1cd6a882bb12efff76cc15ee/engines/minecraft). Sertakan pesan kesalahan dan nomor versi saat meminta bantuan.
- Gunakan folder baru jika unduhan atau ekstraksi terputus. Jangan hapus aset proyek yang sudah ada untuk memaksa setup.
