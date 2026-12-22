#!/usr/bin/env python3
"""Check the files of this repository against MANIFEST.txt.

Usage:  python tools/verify_manifest.py [folder of the repository]

MANIFEST.txt has one line per file: "sha256 | bytes | path". The script reads each
listed file, compares its size and SHA-256, and then lists the files that are present
but not listed (for example the outputs of a local run). It ends with status 0 when
every listed file is present and matches, and with status 1 otherwise.
Python 3, standard library only.
"""
import hashlib
import os
import sys


def sha256_of(path):
    h = hashlib.sha256()
    with open(path, "rb") as f:
        for block in iter(lambda: f.read(1 << 20), b""):
            h.update(block)
    return h.hexdigest()


def main():
    here = os.path.dirname(os.path.abspath(__file__))
    root = os.path.abspath(sys.argv[1]) if len(sys.argv) > 1 else os.path.dirname(here)
    manifest = os.path.join(root, "MANIFEST.txt")
    if not os.path.isfile(manifest):
        print("MANIFEST.txt not found in", root)
        return 1
    listed = {}
    with open(manifest, encoding="utf-8") as f:
        for line in f:
            line = line.strip()
            if not line or line.startswith("#"):
                continue
            digest, size, path = [part.strip() for part in line.split("|", 2)]
            listed[path] = (digest, int(size))
    missing, different = [], []
    for path, (digest, size) in sorted(listed.items()):
        full = os.path.join(root, *path.split("/"))
        if not os.path.isfile(full):
            missing.append(path)
        elif os.path.getsize(full) != size or sha256_of(full) != digest:
            different.append(path)
    unlisted = []
    for folder, dirs, files in os.walk(root):
        dirs[:] = [d for d in dirs if d not in (".git", "__pycache__")]
        for name in files:
            rel = os.path.relpath(os.path.join(folder, name), root).replace(os.sep, "/")
            if rel != "MANIFEST.txt" and rel not in listed:
                unlisted.append(rel)
    print("Files listed in MANIFEST.txt:", len(listed))
    print("Present and identical:", len(listed) - len(missing) - len(different))
    for label, items in (("Missing", missing), ("Different", different),
                         ("Present but not listed", sorted(unlisted))):
        print(label + ":", len(items))
        for item in items:
            print("  " + item)
    return 1 if missing or different else 0


if __name__ == "__main__":
    sys.exit(main())
