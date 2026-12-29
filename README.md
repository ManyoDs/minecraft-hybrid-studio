# Voxel Story Director

Skill Codex untuk membuat video cerita voxel vertikal, dari naskah atau rekaman narasi sampai pemeriksaan MP4 final. Fokusnya pada gerakan karakter, pilihan kamera, interaksi dengan benda, dan sinkronisasi caption.

**Repo ini berisi panduan kerja Codex dan skrip pemeriksa video.** Untuk merender animasi, buka proyek yang sudah memiliki engine, komposisi, rig, dan aset, misalnya proyek Minecraft Story berbasis Remotion dan Three.js. Semua itu disimpan terpisah dari repo ini.

## Instalasi di Mac

Gunakan Terminal dengan Git dan GitHub CLI (`gh`). Karena repo ini privat, akun GitHub yang digunakan harus punya akses. Cek dengan `gh auth status`. Kalau belum masuk, jalankan `gh auth login`.

### 1. Buka repo

Kalau repo sudah ada di Mac, buka foldernya. Contoh untuk CodexProject milik pengelola repo.

```sh
cd "$HOME/Documents/CodexProject/minecraft-story-skills"
```

Untuk instalasi di komputer baru, jalankan dua perintah ini dari folder tempat kamu ingin menyimpan repo.

```sh
gh repo clone ManyoDs/minecraft-story-skills
cd minecraft-story-skills
```

### 2. Hubungkan skill ke Codex

Jalankan dari folder repo yang berisi README ini. Tautan simbolis membuat Codex membaca skill langsung dari repo. Pertahankan folder repo di lokasi yang sama.

```sh
skills_dir="${CODEX_HOME:-$HOME/.codex}/skills"
target="$skills_dir/voxel-story-director"
mkdir -p "$skills_dir"
if [ -e "$target" ] || [ -L "$target" ]; then
  echo "Tujuan sudah ada. Periksa lokasinya sebelum mengubah instalasi."
  ls -ld "$target"
elif [ -f "$PWD/skills/voxel-story-director/SKILL.md" ]; then
  ln -s "$PWD/skills/voxel-story-director" "$target"
  test -f "$target/SKILL.md" && echo "Skill siap digunakan."
else
  echo "Buka folder minecraft-story-skills terlebih dahulu."
fi
```

### 3. Coba di Codex

Buka ulang Codex, pilih folder proyek animasi, lalu mulai chat baru. Ketik `$voxel-story-director` atau cari **Voxel Story Director** di daftar skill. Untuk uji awal tanpa render, salin prompt berikut.

```text
Gunakan $voxel-story-director. Cek engine, rig, aset, dan perintah render
di proyek ini. Jelaskan gerakan yang sudah didukung dan yang perlu dibuat.
Jangan ubah file atau mulai render dulu.
```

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
ke 1440 × 2560. Pertahankan fps, audio, dan caption preview.
Simpan di Output 2K/Dad’s Old Shoes.mp4. Periksa MP4 hasil ekspor.
```

Preview dan berkas kerja tetap berada di `projects/<slug>/`. Simpan video final di `Output 2K/<Judul Video>.mp4` relatif terhadap folder utama proyek animasi.

## Cek hasil render secara mandiri

Siapkan Python 3 dan `ffprobe` dari FFmpeg. Jalankan dari **folder utama proyek animasi**. Contoh berikut memakai nama file dan FPS proyek Dad’s Old Shoes. Sesuaikan ketiganya untuk video lain.

```sh
python3 "${CODEX_HOME:-$HOME/.codex}/skills/voxel-story-director/scripts/check_final.py" \
  "Output 2K/Dad’s Old Shoes.mp4" \
  --vo "projects/shoes/audio/josh.mp3" \
  --fps 30
```

Skrip mengecek resolusi 1440 × 2560, FPS rata-rata, keberadaan audio, dan selisih durasi video, audio final, serta VO asli. Toleransinya satu frame ditambah 50 milidetik. Kode keluar `0` berarti pemeriksaan teknis lolos.

**Tetap tonton MP4 final.** Durasi yang cocok belum menjamin caption sinkron. Periksa satu siklus langkah penuh, genggaman tangan, kedipan permukaan, ekspresi yang mungkin tertutup properti, dan semua adegan yang direvisi.

## Pembaruan dan kendala

- **Update skill** — Dari folder repo ini, jalankan `git pull --ff-only`, lalu buka ulang Codex. Instalasi dengan tautan simbolis tidak perlu disalin ulang.
- **Skill tidak muncul** — Jalankan `ls -l "${CODEX_HOME:-$HOME/.codex}/skills/voxel-story-director/SKILL.md"`. Jika folder repo dipindahkan, periksa kembali tujuan tautannya.
- **Repo tidak ditemukan** — Periksa akun aktif dengan `gh auth status` dan akses dengan `gh repo view ManyoDs/minecraft-story-skills`.
- **Pemeriksaan video gagal** — Pastikan jalur mengarah ke MP4 final, bukan preview. Cocokkan `--fps` dengan komposisi dan `--vo` dengan rekaman yang digunakan.

## Isi repo

- [SKILL.md](skills/voxel-story-director/SKILL.md) memuat panduan penyutradaraan, animasi, dan pemeriksaan akhir.
- [openai.yaml](skills/voxel-story-director/agents/openai.yaml) mengatur nama tampilan dan contoh prompt.
- [check_final.py](skills/voxel-story-director/scripts/check_final.py) memeriksa metadata video dan audio.
