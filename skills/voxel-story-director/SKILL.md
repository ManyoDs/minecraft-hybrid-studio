---
name: voxel-story-director
description: Sutradarai video cerita voxel vertikal di proyek Minecraft Story, Remotion dan Three.js. Gunakan saat mengubah narasi atau VO menjadi storyboard, memperbaiki gerak jalan, kontak tangan, kamera atau kedipan objek, serta memeriksa render final 2K.
---

# Voxel Story Director

Ikuti tahap yang diminta pengguna. Saat merevisi, mulai dari versi terakhir yang disetujui dan pertahankan bagian yang sudah beres. Skill ini memerlukan proyek animasi untuk merender. Cari komposisi, rig, aset, dan perintah render lokal sebelum mengubah kode. Jika proyek menyediakan skill minecraft-story atau captions, gunakan untuk tahap terkait sesuai instruksi proyek.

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
2. Tampilkan storyboard bergerak dengan VO dan caption. Sebutkan bagian yang diuji, masih sebagian dan tidak relevan beserta alasannya. Ikuti persetujuan pengguna untuk draft atau langsung final.
3. Tempatkan caption pendek sesuai jeda VO, dengan kontras kuat dan ruang aman dari tombol Shorts. Periksa kalimat terpanjang dan bisikan terakhir. Pertahankan pilihan musik dan SFX yang disetujui.
4. Render ulang adegan pada resolusi asli 1440 × 2560 untuk final vertikal 2K. Pertahankan fps dan timing versi yang disetujui kecuali diminta berubah. Bila perlu, bagi render per shot tanpa celah atau duplikasi frame. Gabungkan dengan VO asli dan caption pada resolusi final.
5. Simpan hanya MP4 final di Output 2K/<Judul Video>.mp4 relatif terhadap root proyek. Simpan preview dan berkas kerja di folder proyek terkait. Periksa dengan Python 3 dan ffprobe menggunakan jalur skrip relatif terhadap folder skill.

```sh
python3 scripts/check_final.py "Output 2K/Judul Video.mp4" --vo "projects/slug/audio/josh.mp3" --fps 30
```

Sesuaikan fps dengan target. Skrip memeriksa metadata dan durasi. Tonton juga MP4 akhir untuk mengecek sinkronisasi, caption, kontinuitas, titik kontak serta shot yang direvisi. Laporkan hanya hasil yang sudah diverifikasi.
