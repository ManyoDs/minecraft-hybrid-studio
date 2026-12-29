"""Install this checkout and restore the owner's private, pinned client backup."""
import argparse
import hashlib
import json
import os
from pathlib import Path
import subprocess
import sys
import tempfile

sys.path.insert(0, str(Path(__file__).resolve().parent))
from local_client import cache_dir, check

REPO = "repos/ManyoDs/minecraft-hybrid-studio"
TAG = "local-client-26.4.1"
NAME = "26.4.1.jar"
SIZE = 42629497
SHA = "32a48281531d930e37901a7dda4bfa945f4ad92cbd3bd00308bfcc63a52809a1"
GH = ["gh", "api", "--hostname", "github.com"]


def valid(path):
    if path.is_symlink() or not path.is_file() or path.stat().st_size != SIZE:
        return False
    return hashlib.sha256(path.read_bytes()).hexdigest() == SHA and check(path)


def api(endpoint):
    return json.loads(subprocess.check_output(GH + [endpoint]))


def restore():
    root = cache_dir()
    dest = root / NAME
    if valid(dest):
        print("Cache terverifikasi. Tidak perlu unduh ulang.")
        return
    if dest.exists() or dest.is_symlink():
        sys.exit(f"Cache tidak cocok. Pindahkan file ini sebelum mencoba lagi: {dest}")
    if api("user")["login"].lower() != "manyods" or not api(REPO)["private"]:
        sys.exit("Backup hanya untuk pemilik ManyoDs di repo privat.")
    assets = [a for r in api(REPO + "/releases?per_page=100")
              if r["draft"] and r["tag_name"] == TAG
              for a in r["assets"] if a["name"] == NAME and a["state"] == "uploaded"]
    if len(assets) != 1 or assets[0]["size"] != SIZE:
        sys.exit("Backup privat tidak ditemukan atau ukuran berubah. Periksa draft release.")
    root.mkdir(mode=0o700, parents=True, exist_ok=True)
    with tempfile.TemporaryDirectory(dir=root) as folder:
        tmp = Path(folder) / NAME
        print("Mengunduh backup privat 26.4.1.jar dari GitHub…", flush=True)
        with tmp.open("xb") as out:
            subprocess.run(GH + [REPO + "/releases/assets/" + str(int(assets[0]["id"])),
                                 "-H", "Accept: application/octet-stream"], stdout=out, check=True)
        if not valid(tmp):
            sys.exit("Verifikasi SHA-256 atau isi JAR gagal. Unduhan dibatalkan.")
        tmp.chmod(0o600)
        os.link(tmp, dest)
    print("Backup SHA-256 terverifikasi:", dest)


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--local-only", action="store_true", help="Lewati pemulihan backup.")
    args = parser.parse_args()
    source = Path(__file__).resolve().parents[1]
    target = Path(os.environ.get("CODEX_HOME") or Path.home() / ".codex") / "skills" / source.name
    if not (source / "SKILL.md").is_file():
        sys.exit("SKILL.md tidak ditemukan.")
    exists = target.is_symlink() or target.exists()
    if exists and target.resolve() != source:
        sys.exit(f"Instalasi lain sudah ada di {target}. Tidak ditimpa.")
    if not args.local_only:
        restore()
    if not exists:
        target.parent.mkdir(parents=True, exist_ok=True)
        target.symlink_to(source, target_is_directory=True)
    print("Skill siap:", target)


if __name__ == "__main__":
    try:
        main()
    except subprocess.CalledProcessError:
        sys.exit("Akses GitHub gagal. Periksa gh auth status dan akses draft release.")
    except (OSError, ValueError, KeyError) as error:
        sys.exit(str(error))
