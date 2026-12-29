"""Locate the user's local Java client without executing it."""
import argparse
import hashlib
import json
import os
from pathlib import Path
import sys
import zipfile


def fail(msg):
    sys.exit(msg + "\nPilih satu client lokal milikmu dengan MC_JAR=/lokasi/versi.jar. Lihat references/minecraft-java.md.")


def check(path):
    try:
        with zipfile.ZipFile(path) as jar:
            for name in ("textures/block/stone.png", "models/block/stone.json", "blockstates/stone.json"):
                jar.getinfo("assets/minecraft/" + name)
            return True
    except (KeyError, OSError, zipfile.BadZipFile):
        return False


def cache_dir():
    return Path(os.environ.get("CODEX_HOME") or Path.home() / ".codex") / "voxel-story-director" / "minecraft-local"


def locate():
    if os.getenv("MC_JAR"):
        path = Path(os.environ["MC_JAR"]).expanduser().resolve()
        if not check(path):
            fail(f"JAR tidak dapat dibaca atau aset client tidak lengkap: {path}")
        return path
    roots = ([Path(os.environ["MC_VERSIONS"]).expanduser()] if os.getenv("MC_VERSIONS")
             else [Path.cwd() / "minecraft-local", cache_dir(), Path.home() / "Library/Application Support/minecraft/versions",
                   Path.home() / ".minecraft/versions"])
    for folder in roots:
        jars = sorted({p.resolve() for pattern in ("*.jar", "*/*.jar")
                       for p in folder.glob(pattern) if p.is_file() and check(p)})
        if len(jars) == 1:
            return jars[0]
        if len(jars) > 1:
            fail("Lebih dari satu client ditemukan:\n" + "\n".join(map(str, jars)))
    fail("Minecraft Java belum ditemukan. Setup berhenti sebelum unduhan engine. https://www.minecraft.net/en-us/download")


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--reuse", type=Path)
    args = parser.parse_args()
    path = locate()
    if args.reuse is None:
        print(path)
        return
    data = json.loads(args.reuse.read_text(encoding="utf8"))
    digest = hashlib.sha256()
    with path.open("rb") as client:
        for chunk in iter(lambda: client.read(1048576), b""):
            digest.update(chunk)
    if data.get("jar", {}).get("sha256") != digest.hexdigest():
        fail("Versi aset berbeda. Gunakan folder kerja baru agar proyek sebelumnya tetap utuh.")
    print("Aset lokal cocok dengan JAR.")


if __name__ == "__main__":
    main()
