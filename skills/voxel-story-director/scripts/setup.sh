#!/usr/bin/env bash
# Run from the user's project folder. No global npm or pip installs.
set -euo pipefail
ref=63b9d9f9f1d3b43b1cd6a882bb12efff76cc15ee
url=https://github.com/fahniazz/shorts-studio-skills.git
fail() { echo "$*" >&2; exit 1; }
scripts=$(cd "$(dirname "$0")" && pwd)
mode=java
check=0
for flag in "$@"; do
  case "$flag" in
    --check) check=1 ;;
    --voxel) mode=voxel ;;
    *) fail 'Gunakan bash setup.sh [--check] [--voxel]' ;;
  esac
done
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
[ -z "$missing" ] || fail "Belum tersedia:$missing. Lihat README bagian Prasyarat."
node -e 'process.exit(+process.versions.node.split(".")[0]>=24?0:1)' || fail 'Perlu Node.js 24 atau lebih baru.'
node -v
"$py" --version
if [ "$mode" = java ]; then
  MC_JAR=$("$py" -I "$scripts/local_client.py")
  export MC_JAR
  printf 'Client Minecraft Java: %s\n' "$MC_JAR"
fi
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
if [ "$mode" = java ]; then
  if [ -f mc-assets/manifest.json ]; then
    python -I "$scripts/local_client.py" --reuse mc-assets/manifest.json
  elif [ -e mc-assets ]; then
    fail 'Aset belum lengkap. Coba dari folder kerja baru.'
  else
    python -I tools/mc_extract.py --jar "$MC_JAR"
    python -I "$scripts/local_client.py" --reuse mc-assets/manifest.json
  fi
  python demo/build_demo.py
  mkdir -p out
  output=out/McDemo.mp4
  if [ -e "$output" ]; then output="out/McDemo-$(date +%Y%m%d-%H%M%S)-$$.mp4"; fi
  browser="${REMOTION_CHROME:-/Applications/Google Chrome.app/Contents/MacOS/Google Chrome}"
  args=(--scale=0.5 --concurrency=2 --crf=16)
  if [ -x "$browser" ]; then args+=("--browser-executable=$browser"); fi
  node node_modules/@remotion/cli/remotion-cli.js render src/index.ts McDemo "$output" "${args[@]}"
  ffmpeg -v error -xerror -i "$output" -f null -
  result=$(ffprobe -v error -select_streams v:0 -count_frames -show_entries stream=width,height,nb_read_frames -of json "$output" | python -c 'import json,sys; s=json.load(sys.stdin)["streams"][0];print(s["width"],s["height"],s["nb_read_frames"],sep=",")')
  [ "$result" = '540,960,210' ] || fail "Periksa hasil McDemo: $result"
  printf 'Proyek: %s\nVideo: %s\n' "$engine" "$engine/$output"
  exit 0
fi
output=out/beacon
if [ -e "$output" ]; then output="out/beacon-$(date +%Y%m%d-%H%M%S)-$$"; fi
browser="${REMOTION_CHROME:-/Applications/Google Chrome.app/Contents/MacOS/Google Chrome}"
args=(--output "$output")
if [ -x "$browser" ]; then args+=(--browser "$browser"); fi
python demo/render_test.py "${args[@]}"
test -s "$output/captions_preview.mp4"
printf 'Proyek: %s\nVideo: %s\n' "$engine" "$engine/$output/captions_preview.mp4"
