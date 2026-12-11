import re
import subprocess
import threading

from libqtile.widget import TextBox


class DDCBrightness(TextBox):
    defaults = [
        ("bus", None, "I2C bus number; passing it skips slow auto-detection"),
        ("step", 10, "Percent change per click"),
        ("text_format", "󰃟 {}%", "Display format"),
        ("update_interval", 60, "Seconds between re-reads (0 = never)"),
    ]

    def __init__(self, **config):
        super().__init__("󰃟 ?", **config)
        self.add_defaults(DDCBrightness.defaults)
        self._lock = threading.Lock()
        self._cur = None
        self._max = 100
        self.add_callbacks({
            "Button1": lambda: self._spawn(self._change, +self.step),
            "Button3": lambda: self._spawn(self._change, -self.step),
        })

    # --- ddcutil helpers -------------------------------------------------
    def _ddc(self, *args):
        cmd = ["ddcutil", "-t"]
        if self.bus is not None:
            cmd += ["--bus", str(self.bus)]
        cmd += list(args)
        try:
            return subprocess.run(cmd, capture_output=True, text=True, timeout=10).stdout
        except Exception:
            return ""

    def _read(self):
        m = re.search(r"VCP 10 C (\d+) (\d+)", self._ddc("getvcp", "10"))
        if m:
            self._cur, self._max = int(m[1]), int(m[2])

    def _label(self):
        if self._cur is None:
            return "󰃟 ?"
        return self.text_format.format(round(self._cur * 100 / self._max))

    # --- threading / timer -----------------------------------------------
    def _spawn(self, fn, *args):
        threading.Thread(target=fn, args=args, daemon=True).start()

    def timer_setup(self):
        self._tick()

    def _tick(self):
        self._spawn(self._refresh)
        if self.update_interval:
            self.timeout_add(self.update_interval, self._tick)

    def _refresh(self):
        with self._lock:
            self._read()
        self.qtile.call_soon_threadsafe(self.update, self._label())

    def _change(self, percent):
        with self._lock:
            if self._cur is None:
                self._read()
            if self._cur is None:
                return
            new = max(0, min(self._max, self._cur + round(percent * self._max / 100)))
            self._ddc("setvcp", "--noverify", "10", str(new))
            self._cur = new
        self.qtile.call_soon_threadsafe(self.update, self._label())
