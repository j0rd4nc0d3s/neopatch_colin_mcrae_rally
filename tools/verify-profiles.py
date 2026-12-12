#!/usr/bin/env python3
"""Check that every profile of a game produces the SHA-256 it promises.

For contributors: it re-implements, in Python, what neopatches.ps1 does, so a
profile can be tested on any OS. You need your own copy of each input file.

    python3 tools/verify-profiles.py colin-mcrae-rally-1998 stock=/path/Rally.exe modern=/path/Rally_modern.exe

Nothing is written; the game files are only read.
"""
import hashlib
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent


def read_info(path):
    info = {}
    for line in path.read_text(encoding="utf-8").splitlines():
        t = line.strip()
        if not t or t.startswith("#") or "=" not in t:
            continue
        k, v = t.split("=", 1)
        info.setdefault(k.strip().lower(), []).append(v.strip())
    return info


def read_hunks(path):
    for line in path.read_text(encoding="utf-8").splitlines():
        m = re.fullmatch(r"([0-9A-Fa-f]+),([0-9A-Fa-f]+)", line.strip())
        if m:
            if len(m.group(2)) % 2:
                raise SystemExit(f"{path}: odd number of hex digits in {line!r}")
            yield int(m.group(1), 16), bytes.fromhex(m.group(2))


def main():
    if len(sys.argv) < 3:
        raise SystemExit(__doc__)
    game_dir = ROOT / "games" / sys.argv[1]
    game = read_info(game_dir / "game.txt")
    known = {p[1].strip().lower(): p[0].strip() for p in (l.split("|") for l in game["input"])}
    inputs = {}
    for arg in sys.argv[2:]:
        label, path = arg.split("=", 1)
        data = Path(path).read_bytes()
        sha = hashlib.sha256(data).hexdigest()
        if known.get(sha) != label:
            raise SystemExit(f"{path}: SHA-256 {sha} is not the input labelled {label!r}")
        inputs[label] = data
    bad = 0
    for prof_file in sorted((game_dir / "profiles").glob("*.txt")):
        prof = read_info(prof_file)
        names = [n.strip() for line in prof["patches"] for n in line.split(",") if n.strip()]
        results = {r.split("|")[0].strip(): r.split("|")[1].strip().lower() for r in prof.get("result", [])}
        for label, data in inputs.items():
            out = bytearray(data)
            for n in names:
                for off, new in read_hunks(game_dir / "patches" / f"{n}.patch"):
                    if off + len(new) > len(out):
                        raise SystemExit(f"patch {n} does not fit")
                    out[off:off + len(new)] = new
            got = hashlib.sha256(bytes(out)).hexdigest()
            want = results.get(label)
            ok = want == got
            bad += not ok
            print(f"{'OK  ' if ok else 'FAIL'} {prof_file.stem:12} from {label:7} {got[:16]}")
    raise SystemExit(1 if bad else 0)


if __name__ == "__main__":
    main()
