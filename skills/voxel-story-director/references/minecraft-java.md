# Minecraft Java Edition di Mac

Pilih jalur ini jika proyek memerlukan aset game milik pengguna. Demo mercusuar dan animasi dengan geometri orisinal bisa dirender tanpa instalasi game.

1. Unduh [Minecraft Launcher untuk macOS dari situs resmi Minecraft](https://www.minecraft.net/en-us/download). Buka paket unduhan dan ikuti petunjuk instalasi.
2. Jalankan launcher dan masuk sendiri ke akun Microsoft dengan akses Minecraft Java Edition. Jangan kirim sandi atau kode masuk ke chat.
3. Pilih **Minecraft: Java Edition** dan jalankan versi yang ingin dipakai sampai menu utama muncul. Tunggu unduhan selesai, lalu tutup game. Jika proyek mengharuskan versi tertentu, pilih versi tersebut di **Installations**.
4. Buka Finder dan tekan **Shift + Command + G**. Masukkan `~/Library/Application Support/minecraft/versions/`. Periksa folder versi yang dipilih dan file `<versi>.jar` di dalamnya. File JSON saja belum cukup.
5. Jalankan pemeriksaan berikut dari Terminal.

```sh
skill="${CODEX_HOME:-$HOME/.codex}/skills/voxel-story-director"
bash "$skill/scripts/setup.sh" --check
```

Jika launcher menyimpan versi di tempat lain, arahkan `MC_VERSIONS` ke folder **versions** milik instalasi tersebut. Hasil cek hanya menunjukkan kandidat berkas lokal. Kompatibilitas versi perlu diuji terpisah.

## Memakai proyek Minecraft yang sudah siap

Buka folder engine yang berisi `src/index.ts`, `package.json` dan `demo/build_demo.py`. Untuk proyek baru dari setup, foldernya `voxel-studio/engines/minecraft`. Baca [panduan engine untuk penggunaan aset lokal dan McDemo](https://github.com/fahniazz/shorts-studio-skills/tree/63b9d9f9f1d3b43b1cd6a882bb12efff76cc15ee/engines/minecraft#quick-start). Pastikan aset yang diperlukan telah disediakan pengguna dan siap dipakai sebelum mencoba McDemo. Setup skill tidak menyalin aset dari game.

Untuk engine baru dari setup, setelah aset tersedia, aktifkan lingkungan lokal dan tes dari folder engine.

```sh
export PATH="/opt/homebrew/bin:$PATH"
source ../../.voxel-env/bin/activate
python demo/build_demo.py
mkdir -p out
./node_modules/.bin/remotion render src/index.ts McDemo out/demo.mp4
```

McDemo adalah tes terpisah dari demo mercusuar. Jika gagal, laporkan pesan kesalahan dan versi yang dicoba. Jangan unggah JAR, tekstur, folder aset lokal, atau kredensial ke GitHub. Game boleh ditutup saat Remotion merender.
