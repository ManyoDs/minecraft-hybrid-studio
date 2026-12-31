# Minecraft Hybrid Studio

Skill Codex untuk produksi Shorts vertikal dari ide hingga MP4 final.

| Format | Durasi | Contoh |
| --- | --- | --- |
| Emotional Story | 60–90 detik | Rent a Family |
| Absurd Challenge | 20–30 detik | Which Block Can Stop a Giant Hammer? |
| POV Gameplay Story | 45–75 detik | Minecraft Dad membangun rumah pohon |

[Panduan produksi dan pemeriksaan tiga format](skills/voxel-story-director/references/formats.md)

Contoh prompt yang bisa langsung dipakai

```text
Gunakan $voxel-story-director untuk membuat Emotional Story tentang bekal terakhir dari Ibu.
Gunakan $voxel-story-director untuk membuat Absurd Challenge lima level, satu arena, 25 detik.
Gunakan $voxel-story-director untuk membuat POV Minecraft Dad membangun waterpark untuk anaknya.
```

Preview default 540 × 960. Minta render 2K untuk menghasilkan video 1440 × 2560 pada 60 fps di `Output 2K/<Judul Video>.mp4`. Untuk label yang dirender langsung dalam komposisi, masukkan `-` sebagai pengganti jalur SRT pada render_preview.sh. Gunakan mix lengkap sebagai acuan durasi untuk video dengan beberapa trek.

**Mode default untuk cerita baru adalah Hybrid Minecraft Java + Custom Voxel.**

| Bagian | Cara produksi |
| --- | --- |
| Lingkungan | Blok dan tekstur lokal Minecraft Java untuk tanah, jalan, pohon, bangunan, dan interior |
| Karakter | Rig voxel orisinal dengan ekspresi wajah, gestur, dan animasi jalan seperti Dad’s Old Shoes V3 |
| Properti cerita | Model custom untuk detail seperti sepatu bolong, amplop, dan kotak bekal |

McDemo memeriksa kesiapan engine dan aset. Saat membuat cerita, Codex membangun karakter dan properti khusus lalu mengujinya di lingkungan bertekstur. Lihat [aturan produksi hybrid](skills/voxel-story-director/SKILL.md#mode-hybrid-untuk-cerita-baru).

Untuk akun ManyoDs, jalankan `bash install.sh` dari repo ini agar skill dan backup JAR pribadi terpasang sekaligus. Launcher dan runtime Java tidak dibutuhkan untuk merender dari JAR yang sudah ada. Engine membaca aset lokal dan merender video lewat Remotion. Koneksi internet tetap diperlukan untuk dependensi awal.

[Langkah lengkap untuk JAR portabel, instalasi resmi dan pemilihan versi](skills/voxel-story-director/references/minecraft-java.md)

Jika file hilang atau tidak cocok, proses berhenti. Demo mercusuar hanya berjalan bila kamu secara eksplisit memilih `--voxel`.

## Prasyarat

Siapkan Git, Node.js 24+ dengan npm, Python 3.10+, dan FFmpeg dengan ffprobe. Untuk subtitle SRT di render cerita, FFmpeg harus menyertakan libass. Jika memakai Homebrew, instal hanya komponen yang belum tersedia. Untuk instalasi baru, jalankan perintah berikut.

```sh
brew install git gh node python ffmpeg
```

Pakai Google Chrome lokal atau biarkan Remotion menyiapkan browser saat render pertama. Jika lokasinya khusus, atur `REMOTION_CHROME` ke jalur executable. Perlu internet saat setup. Tidak ada model suara atau akun layanan TTS yang diperlukan untuk demo.

## Instalasi di Mac

Gunakan Terminal dengan Git dan GitHub CLI (`gh`). Karena repo ini privat, akun GitHub yang digunakan harus punya akses. Cek dengan `gh auth status`. Kalau belum masuk, jalankan `gh auth login`.

### 1. Buka repo

Kalau repo sudah ada di Mac, buka foldernya. Contoh untuk CodexProject milik pengelola repo.

```sh
cd "$HOME/Documents/CodexProject/minecraft-story-skills"
```

Untuk instalasi di komputer baru, jalankan dua perintah ini dari folder tempat kamu ingin menyimpan repo.

```sh
gh repo clone ManyoDs/minecraft-hybrid-studio
cd minecraft-hybrid-studio
```

### 2. Instal skill dan pulihkan JAR pribadi

Setelah clone, jalankan perintah ini di folder repo dengan GitHub CLI yang sudah login sebagai pemilik `ManyoDs`.

```sh
bash install.sh
```

Installer memulihkan `26.4.1.jar` (sekitar 41 MB) dari draft release privat `local-client-26.4.1`, mengecek ukuran, SHA-256 dan isi JAR, lalu membuat tautan skill ke Codex. JAR tidak dijalankan. Lokasi default cache adalah `~/.codex/voxel-story-director/minecraft-local/26.4.1.jar`. Jika `CODEX_HOME` diatur, cache mengikuti direktori tersebut.

Instal ulang memakai cache yang valid tanpa mengunduh ulang. Jika cache rusak, pindahkan file yang dilaporkan lalu jalankan ulang. Jika akses gagal, periksa `gh auth status` dan pastikan backup masih berbentuk draft di repo privat. Jangan publikasikan backup. Pertahankan folder repo agar tautan skill tetap aktif.

**Clone saja atau instalasi lewat installer umum Codex tidak menjalankan skrip ini.** Untuk instalasi lama yang memakai tautan ke repo ini, jalankan `git pull --ff-only` lalu `bash install.sh`. Jika skill sudah disalin ke direktori lain, jalankan `python3 -IB scripts/install.py` dari folder skill versi terbaru yang sudah terpasang. Jika ingin memakai JAR sendiri tanpa pemulihan GitHub, gunakan `bash install.sh --local-only`.

### 3. Buat video pertama

Buka ulang Codex. Buat folder kerja terpisah dari repo skill. Setup akan menemukan JAR dari cache installer. Buka folder kerja di Codex dan salin prompt ini.

```text
Gunakan $voxel-story-director. Siapkan engine di folder ini dan render
McDemo dengan JAR lokal. Setelah tes berhasil, buat storyboard
10 detik dengan jalan bertekstur Minecraft Java dan tokoh voxel custom.
Anak itu berlari mengejar bus, berhenti, lalu melambaikan
tangan. Gunakan animasi senyap dulu. Kirim preview MP4.
```

Untuk tes manual setelah skill terpasang, jalankan dari folder kerja tadi.

```sh
skill="${CODEX_HOME:-$HOME/.codex}/skills/voxel-story-director"
bash "$skill/scripts/setup.sh" --check
bash "$skill/scripts/setup.sh"
```

- `--check` memeriksa prasyarat dan keberadaan tiga entri aset dasar dalam JAR tanpa menyiapkan proyek. Gunakan MC_JAR untuk memilih file tertentu.
- Setup mengambil [engine dan template caption dari shorts-studio-skills](https://github.com/fahniazz/shorts-studio-skills/tree/63b9d9f9f1d3b43b1cd6a882bb12efff76cc15ee/engines/minecraft) pada revisi terkunci. Dependensi npm dan lingkungan Python untuk Pillow serta NumPy berada di dalam `voxel-studio`.
- Hasil pertama ada di `voxel-studio/engines/minecraft/out/McDemo.mp4`. Video uji berdurasi 7 detik, 210 frame, 540 × 960, 30 fps, tanpa narasi. Tes berikutnya memakai nama baru. Hasil ini menguji pipeline aset, bukan video cerita final.
- Jika ingin menjalankan tes prosedural tanpa game, gunakan `bash "$skill/scripts/setup.sh" --voxel`. Opsi ini tidak dipilih otomatis.
- Gunakan `voxel-studio/engines/minecraft` sebagai folder utama proyek animasi untuk produksi berikutnya. Simpan karya sendiri secara terpisah atau di branch kerja sendiri karena checkout engine memakai commit terkunci. Jangan unggah aset game atau VO pribadi ke repo skill.

### 4. Render cerita dengan audio dan SRT

Codex perlu membuat komposisi sesuai ceritamu terlebih dahulu. Setelah file tersedia, jalankan dari folder engine dan ganti contoh jalur serta ID berikut.

```sh
skill="${CODEX_HOME:-$HOME/.codex}/skills/voxel-story-director"
bash "$skill/scripts/render_preview.sh" src/index.ts Story \
  projects/slug/audio/vo.wav projects/slug/captions.srt projects/slug/preview.mp4
```

Skrip memakai resolusi komposisi dan mengganti audio bawaan dengan audio yang diberikan. Gunakan mix lengkap bila ada SFX atau musik. Selisih durasi harus kurang dari 0,1 detik. Gunakan nama output baru untuk setiap revisi.

## Contoh produksi

Pilih tahap sesuai kebutuhan. Kalau sudah punya VO, langsung lampirkan audionya pada tahap storyboard.

### Naskah untuk ElevenLabs

```text
Gunakan $voxel-story-director. Buat narasi bahasa Inggris sekitar 75 detik
tentang anak yang diam-diam memperbaiki sepeda ayahnya. Langsung masuk
ke konflik. Sertakan tag emosi dan tulis dalam satu blok siap salin.
```

### Storyboard dengan VO

```text
Gunakan $voxel-story-director dengan VO terlampir. Pertahankan tempo,
pitch, jeda, dan bisikan. Buat storyboard bergerak 9:16 dengan caption
Inggris. Tampilkan lingkungan saat berpindah lokasi. Uji animasi jalan
dan kontak tangan dengan sepeda. Kirim preview sebelum render final.
```

### Revisi gerakan

```text
Gunakan $voxel-story-director. Pada detik 6–9 kaki anak terlihat meluncur.
Periksa telapak terhadap garis trotoar dan rotasi bahunya saat lengan
berayun. Berikan perbandingan slow motion sebelum dan sesudah revisi.
Pertahankan VO dan bagian lain yang sudah disetujui.
```

### Render final

```text
Gunakan $voxel-story-director. Render versi terakhir yang disetujui
ke 1440 × 2560, 60 fps dengan timing, audio, dan caption preview.
Simpan di Output 2K/Dad’s Old Shoes.mp4. Periksa MP4 hasil ekspor.
```

Preview dan berkas kerja tetap berada di `projects/<slug>/`. Simpan video final di `Output 2K/<Judul Video>.mp4` relatif terhadap folder utama proyek animasi.

## Cek hasil render secara mandiri

Siapkan Python 3 dan `ffprobe` dari FFmpeg. Jalankan dari **folder utama proyek animasi**. Contoh berikut memakai nama file dan FPS proyek Dad’s Old Shoes. Sesuaikan ketiganya untuk video lain.

```sh
python3 "${CODEX_HOME:-$HOME/.codex}/skills/voxel-story-director/scripts/check_final.py" \
  "Output 2K/Dad’s Old Shoes.mp4" \
  --vo "projects/shoes/audio/josh.mp3" \
  --fps 60
```

Skrip mengecek resolusi 1440 × 2560, FPS rata-rata, keberadaan audio, dan selisih durasi video, audio final, serta VO asli. Toleransinya satu frame ditambah 50 milidetik. Kode keluar `0` berarti pemeriksaan teknis lolos.

**Tetap tonton MP4 final.** Durasi yang cocok belum menjamin caption sinkron. Periksa satu siklus langkah penuh, genggaman tangan, kedipan permukaan, ekspresi yang mungkin tertutup properti, dan semua adegan yang direvisi.

## Pembaruan dan kendala

- **Update skill** — Dari folder repo ini, jalankan `git pull --ff-only`, lalu buka ulang Codex. Instalasi dengan tautan simbolis tidak perlu disalin ulang.
- **Skill tidak muncul** — Jalankan `ls -l "${CODEX_HOME:-$HOME/.codex}/skills/voxel-story-director/SKILL.md"`. Jika folder repo dipindahkan, periksa kembali tujuan tautannya.
- **Repo tidak ditemukan** — Periksa akun aktif dengan `gh auth status` dan akses dengan `gh repo view ManyoDs/minecraft-hybrid-studio`.
- **Pemeriksaan video gagal** — Pastikan jalur mengarah ke MP4 final, bukan preview. Cocokkan `--fps` dengan komposisi dan `--vo` dengan rekaman yang digunakan.

## Isi repo

- [install.sh](install.sh) memasang skill dan memulihkan backup privat pemilik.

- [SKILL.md](skills/voxel-story-director/SKILL.md) memuat panduan penyutradaraan, animasi, dan pemeriksaan akhir.
- [openai.yaml](skills/voxel-story-director/agents/openai.yaml) mengatur nama tampilan dan contoh prompt.
- [check_final.py](skills/voxel-story-director/scripts/check_final.py) memeriksa metadata video dan audio.

- [setup.sh](skills/voxel-story-director/scripts/setup.sh) menyiapkan engine dan memverifikasi McDemo.
- [local_client.py](skills/voxel-story-director/scripts/local_client.py) memilih JAR lokal dan mengecek kecocokan dengan manifest.
- [render_preview.sh](skills/voxel-story-director/scripts/render_preview.sh) menyatukan render cerita, audio dan SRT.
