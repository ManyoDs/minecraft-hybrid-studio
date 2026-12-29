"""Check vertical 2K render metadata against the supplied narration."""
import argparse
import json
import subprocess
from fractions import Fraction


def streams(path):
    result = subprocess.check_output([
        "ffprobe", "-v", "error", "-show_streams", "-of", "json", path
    ])
    return json.loads(result)["streams"]


def track(items, kind):
    for item in items:
        if item["codec_type"] == kind and not item.get("disposition", {}).get("attached_pic"):
            return item
    raise ValueError("Track tidak ditemukan: " + kind)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("video")
    parser.add_argument("--vo", required=True)
    parser.add_argument("--fps", required=True, type=Fraction)
    args = parser.parse_args()
    if args.fps <= 0:
        parser.error("FPS harus positif")
    try:
        media = streams(args.video)
        video = track(media, "video")
        audio = track(media, "audio")
        reference = float(track(streams(args.vo), "audio")["duration"])
        fps = Fraction(video["avg_frame_rate"])
        size = video["width"], video["height"]
        duration = float(video["duration"])
        sound = float(audio["duration"])
        tolerance = 1 / float(args.fps) + 0.05  # MP3 padding and AAC priming
        print(f"{size[0]}x{size[1]}, {fps} fps, video {duration:.3f}s, audio {sound:.3f}s, VO {reference:.3f}s")
        issues = []
        if size != (1440, 2560):
            issues.append("Resolusi harus 1440x2560")
        if fps != args.fps:
            issues.append(f"Target {args.fps} fps")
        if max(duration, sound, reference) - min(duration, sound, reference) > tolerance:
            issues.append("Durasi tidak cocok")
        if issues:
            parser.error(", ".join(issues))
    except (OSError, subprocess.CalledProcessError, KeyError, ValueError, ZeroDivisionError) as exc:
        parser.error(str(exc))


if __name__ == "__main__":
    main()
