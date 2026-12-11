#!/usr/bin/env python3
"""Night light helper for Qtile. Usage: nightlight.py [status|toggle|up|down|slider]"""
import subprocess
import sys
import os
from pathlib import Path

MIN, MAX, STEP, DEFAULT = 2000, 6500, 250, 3800   # MAX = night light off
CACHE_DIR = Path.home() / ".cache" / "nightlight"
RUN_DIR = Path(os.environ.get("XDG_RUNTIME_DIR", "/tmp")) / "nightlight"  # cleared on logout/reboot
CURRENT = RUN_DIR / "current"
LAST = CACHE_DIR / "last"


def reset() -> None:
    """Forget the active temperature (call once at login, when X has fresh gamma)."""
    CURRENT.unlink(missing_ok=True)
def read(path: Path, fallback: int) -> int:
    try:
        return int(path.read_text().strip())
    except (FileNotFoundError, ValueError):
        return fallback

def apply(temp: int) -> None:
    temp = max(MIN, min(MAX, temp))
    if temp >= MAX:
        subprocess.run(["gammastep", "-x"], check=False)
    else:
        subprocess.run(["gammastep", "-m", "randr", "-P", "-O", str(temp)], check=False)
    RUN_DIR.mkdir(parents=True, exist_ok=True)
    CURRENT.write_text(str(temp))

def status() -> str:
    cur = read(CURRENT, MAX)
    return "☀ off" if cur >= MAX else f"🌙 {cur}K"


def toggle() -> None:
    cur = read(CURRENT, MAX)
    if cur >= MAX:
        apply(read(LAST, DEFAULT))
    else:
        CACHE_DIR.mkdir(parents=True, exist_ok=True)
        LAST.write_text(str(cur))
        apply(MAX)


def slider() -> None:
    cur = read(CURRENT, MAX)
    proc = subprocess.Popen(
        ["yad", "--scale", "--title=Night light", "--text=Color temperature (K)",
         f"--min-value={MIN}", f"--max-value={MAX}", "--step=100",
         f"--value={cur}", "--print-partial", "--fixed", "--width=350",
         "--button=Close:0"],
        stdout=subprocess.PIPE, text=True,
    )
    for line in proc.stdout:
        try:
            apply(int(float(line.strip())))
        except ValueError:
            pass

def main() -> None:
    cmd = sys.argv[1] if len(sys.argv) > 1 else "status"
    cur = read(CURRENT, MAX)
    if cmd == "status":
        print(status())
    elif cmd == "toggle":
        toggle()
    elif cmd == "up":
        apply(cur + STEP)
    elif cmd == "down":
        apply(cur - STEP)
    elif cmd == "slider":
        slider()


if __name__ == "__main__":
    main()
