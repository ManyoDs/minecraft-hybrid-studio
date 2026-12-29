#!/usr/bin/env bash
# Run from the user's project folder. No global npm or pip installs.
set -euo pipefail
ref=63b9d9f9f1d3b43b1cd6a882bb12efff76cc15ee
url=https://github.com/fahniazz/shorts-studio-skills.git
fail() { echo "$*" >&2; exit 1; }
case "${1:-}" in
  --check) check=1 ;;
  "") check=0 ;;
  *) fail 'Gunakan bash setup.sh [--check]' ;;
esac
for base in /opt/homebrew/bin /usr/local/bin; do
  if ! node -e 'process.exit(+process.versions.node.split(".")[0]>=24?0:1)' 2>/dev/null && [ -x "$base/node" ]; then
    export PATH="$base:$PATH"
  fi
done
missing=""
for bin in git node npm ffmpeg ffprobe; do
  command -v "$bin" >/dev/null || missing="$missing $bin"
done
py=""
for bin in python3 python3.14 python3.13 python3.12 python3.11 python3.10 /opt/homebrew/bin/python3; do
  if "$bin" -c 'import sys,venv;sys.exit(sys.version_info<(3,10))' 2>/dev/null; then py=$(command -v "$bin"); break; fi
done
[ -n "$py" ] || missing="$missing Python>=3.10"
versions="${MC_VERSIONS:-$HOME/Library/Application Support/minecraft/versions}"
if [ ! -d "$versions" ] && [ -d "$HOME/.minecraft/versions" ]; then versions="$HOME/.minecraft/versions"; fi
found=0
for jar in "$versions"/*/*.jar; do
  if [ -s "$jar" ]; then printf 'Kandidat Minecraft Java lokal: %s\n' "$jar"; found=1; fi
done
if [ "$found" = 0 ]; then
  echo 'Minecraft Java opsional untuk demo. Untuk mode game lihat references/minecraft-java.md atau https://www.minecraft.net/en-us/download'
fi
[ -z "$missing" ] || fail "Belum tersedia:$missing. Lihat README bagian Prasyarat."
node -e 'process.exit(+process.versions.node.split(".")[0]>=24?0:1)' || fail 'Perlu Node.js 24 atau lebih baru.'
node -v
"$py" --version
root="$PWD/voxel-studio"
engine="$root/engines/minecraft"
[ "$check" = 0 ] || exit 0
if [ ! -e "$root" ]; then
  git clone --filter=blob:none --sparse --no-checkout "$url" "$root"
  git -C "$root" sparse-checkout set engines/minecraft skills/cartoon-3d-short/templates/scripts skills/minecraft-story skills/captions
  git -C "$root" checkout --detach "$ref"
elif [ ! -d "$root/.git" ] || [ "$(git -C "$root" rev-parse HEAD)" != "$ref" ] || [ "$(git -C "$root" remote get-url origin)" != "$url" ]; then
  fail 'Folder voxel-studio sudah ada dan berbeda. Pilih folder kerja lain. Tidak menimpa proyek.'
fi
cd "$engine"
[ -f demo/render_test.py ] && [ -f ../../skills/cartoon-3d-short/templates/scripts/captions.py ] || fail 'Checkout belum lengkap. Coba di folder kerja baru.'
envdir="$root/.voxel-env"
if [ ! -x "$envdir/bin/python" ]; then "$py" -m venv "$envdir"; fi
export PATH="$envdir/bin:$PATH"
if ! python -c 'import PIL,numpy' 2>/dev/null; then
  python -m pip install --only-binary=:all: Pillow numpy
fi
if [ ! -f node_modules/@remotion/cli/remotion-cli.js ]; then
  npm ci --ignore-scripts --no-audit --no-fund
fi
output=out/beacon
if [ -e "$output" ]; then output="out/beacon-$(date +%Y%m%d-%H%M%S)-$$"; fi
browser="${REMOTION_CHROME:-/Applications/Google Chrome.app/Contents/MacOS/Google Chrome}"
args=(--output "$output")
if [ -x "$browser" ]; then args+=(--browser "$browser"); fi
python demo/render_test.py "${args[@]}"
test -s "$output/captions_preview.mp4"
printf 'Proyek: %s\nVideo: %s\n' "$engine" "$engine/$output/captions_preview.mp4"
