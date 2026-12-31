---
name: voxel-story-director
description: Buat Minecraft Hybrid Shorts dengan Remotion dan Three.js. Gunakan untuk Emotional Story, Absurd Challenge bertingkat, POV Gameplay Story, Minecraft Dad, timelapse building, storyboard, audio, caption, revisi animasi dan render 2K.
---

# Voxel Story Director

Ikuti tahap yang diminta pengguna. Saat merevisi, mulai dari versi terakhir yang disetujui dan pertahankan bagian yang sudah beres.

## Pilih format sebelum storyboard

Baca [panduan tiga format](references/formats.md) dan terapkan bagian yang cocok dengan permintaan.

| Format | Durasi | Pemicu |
| --- | --- | --- |
| Minecraft Emotional Story | 60–90 dtk | Narasi, konflik, plot twist |
| Minecraft Absurd Challenge | 20–30 dtk | Versus, tes ketahanan, level, damage |
| Minecraft POV Gameplay Story | 45–75 dtk | First-person, Minecraft Dad, dialog dan building timelapse |

Prioritaskan permintaan spesifik dan versi pilihan pengguna. Terapkan pemeriksaan gerak yang sesuai dengan aksi dalam video.

## Saat diminta membuat video

1. Untuk permintaan ide, naskah atau pemeriksaan saja, jangan instal atau render. Untuk video, cari proyek siap pakai di folder aktif atau `voxel-studio/engines/minecraft`. Prioritaskan komposisi dan perintah lokal untuk revisi.
2. Untuk cerita baru, gunakan **Hybrid Minecraft Java + Custom Voxel** secara default. Terapkan pembagian visual di bawah kecuali pengguna meminta gaya lain. Jika engine sudah siap dengan aset Minecraft lokal, gunakan langsung. Jangan beralih otomatis ke Beacon atau karakter voxel generik. Mode prosedural hanya atas permintaan eksplisit pengguna melalui `--voxel`.
3. Untuk setup baru, baca [panduan Java](references/minecraft-java.md). Jalankan `bash "<skill>/scripts/setup.sh" --check` dari folder kerja. Ganti `<skill>` dengan lokasi skill ini. Untuk instalasi skill atas permintaan pemilik ManyoDs, gunakan `bash install.sh` dari root repo agar backup privat ikut dipulihkan. Setup biasa memakai cache dan tidak mengunduh JAR. Jika belum tersedia, jelaskan opsi installer atau client lokal di `minecraft-local/`. Jika beberapa versi ditemukan, gunakan versi yang diminta atau tanyakan pilihannya. Jangan mengambil JAR dari sumber lain, menjalankan JAR, membagikan aset, atau meminta kredensial.
4. Jalankan `bash "<skill>/scripts/setup.sh"` dari folder yang sama. Ini memasang engine, menyiapkan aset lokal, lalu merender dan memverifikasi McDemo. Jika gagal, laporkan tahap yang gagal. Setelah berhasil, buka folder engine yang dicetak. Gunakan PATH Node 24+ dan aktifkan `source ../../.voxel-env/bin/activate` untuk alat Python. Jangan mengulang setup setiap produksi.
5. Lanjutkan cerita yang diminta. Baca README engine, `demo/build_demo.py` dan `src/Root.tsx`. Buat scene, plan, direction dan voice di jalur cerita tersendiri. Gunakan McShort untuk cerita naratif atau komposisi khusus format dengan ID unik, pertahankan demo dan proyek lain. Sesuaikan durasi dengan timeline dialog dan aksi. Untuk preview 540 × 960 dari komposisi 1080 × 1920 gunakan skala 0.5. Jangan menyerahkan McDemo sebagai pengganti cerita.
6. Jika tersedia mix sepanjang video dan SRT, jalankan dari folder engine dengan jalur sebenarnya.

```sh
bash "<skill>/scripts/render_preview.sh" src/index.ts Story projects/slug/audio/vo.wav projects/slug/captions.srt projects/slug/preview.mp4
```

Perintah ini mematikan audio komposisi dan memakai track eksternal. Jika ada musik atau SFX yang disetujui, berikan mix lengkap. Untuk label yang sudah ada dalam video, ganti argumen SRT dengan `-`. Untuk storyboard senyap, gunakan CLI lokal `./node_modules/.bin/remotion render src/index.ts Story projects/slug/silent.mp4 --muted` untuk storyboard senyap sesuai permintaan. Pertahankan alur persetujuan untuk tahap selanjutnya.

## Mode hybrid untuk cerita baru

- **Dunia** — Buat tata letak orisinal untuk tanah, jalan, vegetasi, bangunan, dan interior. Gunakan blok dan tekstur dari aset Minecraft Java yang disediakan pengguna secara lokal. Isi set lewat pipeline staging engine. Periksa bahwa world.json berisi blok dan tekstur yang dirujuk tersedia. Hindari set kosong dengan latar balok warna polos.
- **Karakter** — Rancang tokoh cerita dengan rig voxel custom, siluet, pakaian, ekspresi dan gestur sendiri. Gunakan pola gerak Dad’s Old Shoes V3 bila tersedia. Pada mesin baru tanpa Shoes.tsx, ikuti bagian Gerak dan kontak. Jangan mendaftarkan tokoh yang sama sekaligus sebagai aktor bawaan dan rig custom.
- **Properti** — Gunakan benda custom bila detailnya berperan dalam cerita, misalnya sepatu robek, amplop bertulisan dan bekal berengsel. Pertahankan skala terhadap blok dan titik kontak dengan tangan.
- **Integrasi** — Tempatkan rig dan properti pada ruang 3D yang sama dengan dunia. Gunakan kamera, pencahayaan, bayangan dan pengujian kedalaman yang sama. Batasi pemanggilan rig ke komposisi cerita terkait agar proyek lama tetap utuh.
- **Uji visual** — McDemo hanya menguji aset dan engine. Sebelum render panjang, periksa cuplikan lebar yang memperlihatkan tekstur dunia dan gerak karakter bersama, lalu cuplikan dekat ekspresi dan interaksi dengan properti. Jika salah satu lapisan belum terlihat, perbaiki dan uji ulang sebelum menyatakan mode hybrid berfungsi.

## Cerita dan audio

- Jika hanya diminta naskah, berikan narasi siap salin dalam satu blok kode. Pisahkan judul dan estimasi durasi. Pilih pembuka yang langsung memperlihatkan konflik. Gunakan format “In this town” hanya bila diminta untuk cerita tersebut.
- Bila VO sudah diberikan, ukur durasi rekaman asli. Pertahankan tempo, pitch, jeda, dan bisikan. Ikuti kata yang benar-benar terdengar. Jangan masukkan tag emosi ke caption.
- Bagi narasi menjadi beat berdasarkan aksi dan reaksi. Tentukan waktu, karakter, ekspresi, properti, posisi kamera, dan titik fokus tiap shot. Simpan naskah, timing dan file kerja di projects/<slug>/.
- Gunakan bahan studi sebagai referensi baca saja. Dalam CodexProject, baca projects/rent/study/study.md bila tersedia. Jangan ubah ClaudeProject. Gunakan karakter dan aset orisinal atau yang disediakan pengguna.

## Penyutradaraan

- Perkenalkan lokasi dengan gambar lebar yang memperlihatkan jalur gerak. Gunakan gambar sedang untuk interaksi, gambar dekat untuk reaksi, dan sisipan untuk petunjuk. Beri waktu untuk membaca label dan melihat perubahan ekspresi. Hindari pergerakan kamera terus-menerus.
- Beri lingkungan latar depan, tengah, belakang, serta aktivitas pendukung yang sesuai cerita. Pertahankan posisi pintu, arah pandang, pencahayaan dan jalur masuk antar-shot. Saat kamera mengikuti tokoh, sisakan penanda lantai agar perpindahan terlihat.
- Atur alis, mulut, kedipan, arah pandang, dan gestur mengikuti VO. Susun antisipasi, aksi, respons lawan main dan gerak lanjutan. Uji pose khusus seperti menyangga, berbaring dan gemetar sebelum render panjang.

## Gerak dan kontak

- Pada lintasan lurus, gerakkan badan menurut jarak tempuh. Hitung fase langkah dari jarak, bukan dari jam terpisah. Bila tersedia, pelajari src/minecraft/Shoes.tsx versi Dad’s Old Shoes V3. Untuk rig yang menghadap −Z, gunakan contoh berikut dengan d dalam satuan dunia, L jarak per langkah, s skala tokoh dan j indeks kaki 0 atau 1.

```js
const u = (d / L + j) % 2
const v = Math.max(0, u - 1)
const localZ = (u - 0.5 - 2 * v * v * (3 - 2 * v)) * L / s
const lift = clearance * Math.sin(Math.PI * v) ** 2
```

Ketika u kurang dari 1, posisi kaki di dunia harus tetap selama badan maju. Untuk belokan, simpan titik tumpu dalam koordinat dunia dan konversikan kembali ke koordinat lokal tiap frame. Pertahankan fase ketika memotong ke sudut baru. Untuk tokoh diam, gunakan pose istirahat.

- Saat bergandengan, gunakan satu lintasan dengan laju maju sama. Sesuaikan panjang langkah tiap tokoh. Gunakan titik genggam bersama dan offset telapak sesuai ukuran tangan.
- Untuk ruas bahu ke siku atau pinggul ke lutut yang mengarah ke bawah sepanjang sumbu Y, gunakan arah acuan lokal (0, −1, 0) saat membentuk quaternion. Hindari arah acuan yang berlawanan dengan arah ruas saat istirahat. Periksa putaran saat lengan melewati posisi vertikal. Untuk pose di atas kepala, pertahankan orientasi lintas frame agar ruas tidak terbalik.
- Kaitkan benda pada tangan hingga dilepas. Saat berpindah induk, pertahankan transformasi dunia. Periksa sebelum, saat dan sesudah kontak. Buat wadah berongga dengan dasar dan dinding. Pastikan tutup dan isinya tidak menutupi ekspresi penting.
- Jika permukaan berkedip saat kamera bergerak, periksa bidang berimpit, bayangan dan clipping. Pisahkan lapisan yang berimpit. Perbaiki model bersama bila penyebabnya ada di rig, lalu uji ulang semua shot terkait.

## Preview dan pengiriman

1. Render uji satu siklus langkah penuh dan kontak paling sulit. Bandingkan frame berurutan dengan patokan lingkungan. Jika ada glitch, cek juga dalam gerak lambat.
2. Tampilkan storyboard bergerak dengan audio dan teks sesuai format. Sebutkan bagian yang diuji, masih sebagian dan tidak relevan beserta alasannya. Ikuti persetujuan pengguna untuk draft atau langsung final.
3. Tempatkan caption pendek sesuai jeda VO, dengan kontras kuat dan ruang aman dari tombol Shorts. Periksa kalimat terpanjang dan bisikan terakhir. Pertahankan pilihan musik dan SFX yang disetujui.
4. Render ulang adegan pada resolusi asli 1440 × 2560 untuk final vertikal 2K. Gunakan 60 fps secara default. Hitung ulang frame agar durasi dan timing tetap sesuai preview. Bila perlu, bagi render per shot tanpa celah atau duplikasi frame. Gabungkan dengan VO asli dan caption pada resolusi final.
5. Simpan hanya MP4 final di Output 2K/<Judul Video>.mp4 relatif terhadap root proyek. Simpan preview dan berkas kerja di folder proyek terkait. Periksa dengan Python 3 dan ffprobe menggunakan jalur skrip relatif terhadap folder skill.

```sh
python3 scripts/check_final.py "Output 2K/Judul Video.mp4" --vo "projects/slug/audio/mix.wav" --fps 60
```

Sesuaikan fps dengan target. Skrip memeriksa metadata dan durasi. Tonton juga MP4 akhir untuk mengecek sinkronisasi, caption, kontinuitas, titik kontak serta shot yang direvisi. Laporkan hanya hasil yang sudah diverifikasi.
