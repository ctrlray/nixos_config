import glob
import subprocess

from libqtile import widget

def _caps_on():
    # Keyboard LED state from sysfs
    paths = glob.glob("/sys/class/leds/input*::capslock/brightness")
    if paths:
        for p in paths:
            try:
                with open(p) as f:
                    if f.read().strip() != "0":
                        return True
            except OSError:
                pass
            return False
        # Fallback if no LED device is exposed
        try:
            out = subprocess.check_output(["xset", "q"], text=True)
            return "Caps Lock: on" in out
        except Exception:
            return False

def CapsLock(colors):
    def text():
        if not _caps_on():
            return "" # empty text + padding=0 no space in the bar
        return (
            f'<span background="{colors["alert"]}" foreground="{colors["bg"]}"> CAPS LOCK </span>'
            f'<span foreground="{colors["deep"]}">  |  </span>'
            )
    return widget.GenPollText(func=text, update_interval=0.3, padding=0)
