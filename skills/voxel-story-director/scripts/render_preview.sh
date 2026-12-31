#!/usr/bin/env bash
# Run from the engine root. Render a registered composition and attach a supplied audio mix.
set -euo pipefail
[ "$#" = 5 ] || { echo 'Usage: bash render_preview.sh ENTRY ID MIX SRT_OR_DASH OUTPUT.mp4' >&2; exit 2; }
for f in "$1" "$3" node_modules/@remotion/cli/remotion-cli.js; do
  [ -s "$f" ] || { echo "File tidak ditemukan: $f" >&2; exit 1; }
done
[ ! -e "$5" ] || { echo "Output sudah ada: $5" >&2; exit 1; }
if ! node -e 'process.exit(+process.versions.node.split(".")[0]>=24?0:1)' 2>/dev/null; then
  export PATH="/opt/homebrew/bin:/usr/local/bin:$PATH"
fi
node -e 'if(+process.versions.node.split(".")[0]<24)throw Error("Node 24+ required")'
video_args=(-c:v copy)
if [ "$4" != "-" ]; then
  [ -s "$4" ] || { echo "SRT tidak ditemukan: $4" >&2; exit 1; }
  ffmpeg -hide_banner -filters 2>/dev/null | grep ' subtitles ' >/dev/null || { echo 'Perlu FFmpeg dengan libass.' >&2; exit 1; }
fi
mkdir -p out "$(dirname "$5")"
tmp=$(mktemp -d out/story.XXXXXX)
trap 'rm -f "$tmp/line.srt" "$tmp/video.mp4"; rmdir "$tmp" || true' EXIT
if [ "$4" != "-" ]; then
  cp "$4" "$tmp/line.srt"
  video_args=(-vf "subtitles=$tmp/line.srt:force_style='FontName=Arial Black,FontSize=12,Alignment=2,Outline=1,Shadow=1,MarginV=72,Bold=1'" -c:v libx264 -crf 16 -preset fast -pix_fmt yuv420p)
fi
browser="${REMOTION_CHROME:-/Applications/Google Chrome.app/Contents/MacOS/Google Chrome}"
args=(--muted --concurrency=2 --crf=16)
if [ -x "$browser" ]; then args+=("--browser-executable=$browser"); fi
node node_modules/@remotion/cli/remotion-cli.js render "$1" "$2" "$tmp/video.mp4" "${args[@]}"
duration() { ffprobe -v error -select_streams "$1" -show_entries stream=duration -of csv=p=0 "$2"; }
video=$(duration v:0 "$tmp/video.mp4")
audio=$(duration a:0 "$3")
awk -v v="$video" -v a="$audio" 'BEGIN {exit !(v>0 && a>0 && (v-a)^2<0.01)}' || {
  echo "Periksa durasi komposisi ($video) dan audio ($audio)." >&2; exit 1;
}
ffmpeg -v error -n -i "$tmp/video.mp4" -i "$3" -map 0:v:0 -map 1:a:0 \
  "${video_args[@]}" -c:a aac -b:a 224k -movflags +faststart "$5"
ffprobe -v error -show_entries stream=codec_name,width,height,nb_frames,duration "$5"
