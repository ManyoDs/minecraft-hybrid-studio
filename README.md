# Voxel Story Director

Skill Codex untuk membuat video cerita voxel vertikal, dari naskah atau rekaman narasi sampai pemeriksaan MP4 final. Fokusnya pada gerakan karakter, pilihan kamera, interaksi dengan benda, dan sinkronisasi caption.

**Mulai dari folder kosong di Mac.** Skill bisa menyiapkan engine dan merender demo vertikal 6 detik dengan audio dan caption. Setelah itu, Codex dapat membuat komposisi cerita sesuai naskah atau VO. Skrip setup hanya membuat demo awal.

| Kebutuhan | Jalur |
| --- | --- |
| Video voxel dengan karakter dan lingkungan orisinal | Jalankan setup di bawah. Minecraft Java tidak diperlukan. |
| Proyek yang memakai aset Minecraft Java milikmu | Ikuti [instalasi Minecraft Java di Mac](skills/voxel-story-director/references/minecraft-java.md) dan petunjuk engine untuk aset lokal. |
| Proyek yang sudah bisa render | Buka proyek itu di Codex dan langsung gunakan [contoh produksi](#contoh-produksi). |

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

### 3. Buat video pertama

Buka ulang Codex. Pilih folder kerja kosong yang bisa ditulis, terpisah dari repo skill. Salin prompt ini.

```text
Gunakan $voxel-story-director. Siapkan engine di folder ini dan render
demo pertama. Setelah tes berhasil, buat storyboard voxel orisinal
10 detik tentang anak yang berlari mengejar bus, berhenti, lalu melambaikan
tangan. Gunakan animasi senyap dulu. Kirim preview MP4.
```

Untuk tes manual setelah skill terpasang, jalankan dari folder kerja tadi.

```sh
skill="${CODEX_HOME:-$HOME/.codex}/skills/voxel-story-director"
bash "$skill/scripts/setup.sh" --check
bash "$skill/scripts/setup.sh"
```

- `--check` hanya memeriksa prasyarat dan mencari kandidat JAR lokal.
- Setup mengambil [engine dan template caption dari shorts-studio-skills](https://github.com/fahniazz/shorts-studio-skills/tree/63b9d9f9f1d3b43b1cd6a882bb12efff76cc15ee/engines/minecraft) pada revisi terkunci. Dependensi npm dan lingkungan Python untuk Pillow serta NumPy berada di dalam `voxel-studio`.
- Hasil pertama ada di `voxel-studio/engines/minecraft/out/beacon/captions_preview.mp4` dengan 180 frame, 720 × 1280, 30 fps. Tes berikutnya memakai subfolder baru. Setup menolak folder `voxel-studio` dari repo atau revisi lain.
- Gunakan `voxel-studio/engines/minecraft` sebagai folder utama proyek animasi untuk produksi berikutnya. Simpan karya sendiri secara terpisah atau di branch kerja sendiri karena checkout engine memakai commit terkunci. Jangan unggah aset game atau VO pribadi ke repo skill.

### 4. Render cerita dengan audio dan SRT

Codex perlu membuat komposisi sesuai ceritamu terlebih dahulu. Setelah file tersedia, jalankan dari folder engine dan ganti contoh jalur serta ID berikut.

```sh
skill="${CODEX_HOME:-$HOME/.codex}/skills/voxel-story-director"
bash "$skill/scripts/render_preview.sh" src/Story.tsx Story \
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
