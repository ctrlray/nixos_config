from collections.abc import Callable

import libqtile.resources
from libqtile import bar, layout, qtile, widget, hook
from libqtile.config import Click, Drag, Group, Key, Match, Output, Screen
from libqtile.lazy import lazy

import os
import subprocess

from ddc_brightness import DDCBrightness
from capslock_indicator import CapsLock
from nightlight import status as nightlight_status, reset as nightlight_reset

NIGHTLIGHT = os.path.expanduser("~/.config/qtile/nightlight.py")

mod = "mod4"
terminal = "kitty"

# Colors: come from the active rice (generated into rice.py by home/wm/qtile.nix).
# The keys keep their old names, only the values change with the rice.
from rice import palette as P  # , cursor_theme, cursor_size

C = {
    "bg": P["bg"],
    "surface": P["surface"],
    "deep": P["deep"],
    "purple": P["accent"],
    "light": P["accent2"],
    "fg": P["text"],
    "alert": P["alert"],  # urgent windows: amber instead of red
    "dim": P["dim"],  # inactive workspaces / unfocused borders
}

keys = [
    Key([mod], "h", lazy.layout.left(), desc="Move focus to left"),
    Key([mod], "l", lazy.layout.right(), desc="Move focus to right"),
    Key([mod], "j", lazy.layout.down(), desc="Move focus down"),
    Key([mod], "k", lazy.layout.up(), desc="Move focus up"),
    Key([mod], "space", lazy.layout.next(), desc="Move window focus to other window"),
    # Move windows between left/right columns or move up/down in current stack.
    # Moving out of range in Columns layout will create new column.
    Key(
        [mod, "shift"], "h", lazy.layout.shuffle_left(), desc="Move window to the left"
    ),
    Key(
        [mod, "shift"],
        "l",
        lazy.layout.shuffle_right(),
        desc="Move window to the right",
    ),
    Key([mod, "shift"], "j", lazy.layout.shuffle_down(), desc="Move window down"),
    Key([mod, "shift"], "k", lazy.layout.shuffle_up(), desc="Move window up"),
    # Grow windows. If current window is on the edge of screen and direction
    # will be to screen edge - window would shrink.
    Key([mod, "control"], "h", lazy.layout.grow_left(), desc="Grow window to the left"),
    Key(
        [mod, "control"], "l", lazy.layout.grow_right(), desc="Grow window to the right"
    ),
    Key([mod, "control"], "j", lazy.layout.grow_down(), desc="Grow window down"),
    Key([mod, "control"], "k", lazy.layout.grow_up(), desc="Grow window up"),
    Key([mod], "n", lazy.layout.normalize(), desc="Reset all window sizes"),
    # Toggle between split and unsplit sides of stack.
    # Split = all windows displayed
    # Unsplit = 1 window displayed, like Max layout, but still with
    # multiple stack panes
    Key(
        [mod, "shift"],
        "Return",
        lazy.layout.toggle_split(),
        desc="Toggle between split and unsplit sides of stack",
    ),
    Key([mod], "Return", lazy.spawn(terminal), desc="Launch terminal"),
    # Toggle between different layouts as defined below
    Key([mod], "Tab", lazy.next_layout(), desc="Toggle between layouts"),
    Key([mod], "q", lazy.window.kill(), desc="Kill focused window"),
    Key([mod], "d", lazy.spawn("rofi -show drun")),
    Key(
        [mod],
        "f",
        lazy.window.toggle_fullscreen(),
        desc="Toggle fullscreen on the focused window",
    ),
    Key(
        [mod],
        "t",
        lazy.window.toggle_floating(),
        desc="Toggle floating on the focused window",
    ),
    Key([mod], "r", lazy.reload_config(), desc="Reload the config"),
    Key([mod, "control"], "q", lazy.shutdown(), desc="Shutdown Qtile"),
    # Set volume using multimedia keys
    Key(
        [],
        "XF86AudioRaiseVolume",
        lazy.spawn("wpctl set-volume -l 1.0 @DEFAULT_AUDIO_SINK@ 10%+"),
    ),
    Key(
        [],
        "XF86AudioLowerVolume",
        lazy.spawn("wpctl set-volume @DEFAULT_AUDIO_SINK@ 10%-"),
    ),
    Key([], "XF86AudioMute", lazy.spawn("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle")),
    # Flameshot screenshot
    Key([], "print", lazy.spawn("flameshot gui")),
    # Clipmenu
    Key([mod], "v", lazy.spawn("env CM_LAUNCHER=rofi clipmenu")),
]

# Add key bindings to switch VTs in Wayland.
# We can't check qtile.core.name in default config as it is loaded before qtile is started
# We therefore defer the check until the key binding is run by using .when(func=...)
for vt in range(1, 8):
    keys.append(
        Key(
            ["control", "mod1"],
            f"f{vt}",
            lazy.core.change_vt(vt).when(func=lambda: qtile.core.name == "wayland"),
            desc=f"Switch to VT{vt}",
        )
    )


groups = [Group(i) for i in "1234567890"]

for i in groups:
    keys.extend(
        [
            # mod + group number = switch to group
            Key(
                [mod],
                i.name,
                lazy.group[i.name].toscreen(),
                desc=f"Switch to group {i.name}",
            ),
            # mod + shift + group number = switch to & move focused window to group
            Key(
                [mod, "shift"],
                i.name,
                lazy.window.togroup(i.name, switch_group=True),
                desc=f"Switch to & move focused window to group {i.name}",
            ),
            # Or, use below if you prefer not to switch to that group.
            # # mod + shift + group number = move focused window to group
            # Key([mod, "shift"], i.name, lazy.window.togroup(i.name),
            #     desc="move focused window to group {}".format(i.name)),
        ]
    )

layouts = [
    layout.Bsp(
        fair=False,  # new windows split the focused one, like autotiling
        border_focus=C["purple"],
        border_focus_stack=C["light"],
        border_normal=C["surface"],
        border_normal_stack=C["surface"],
        border_width=3,
        margin=6,
    ),
    layout.Max(),
]

widget_defaults = dict(
    font="JetBrainsMono Nerd Font Bold",
    fontsize=20,
    foreground=C["fg"],
    background=C["bg"],
)


def sep():
    return widget.TextBox(text="|", foreground=C["deep"], padding=6)


extension_defaults = widget_defaults.copy()

screens = [
    Screen(
        top=bar.Bar(
            [
                widget.GroupBox(
                    fontsize=20,
                    highlight_method="block",
                    this_current_screen_border=C["purple"],
                    block_highlight_text_color=P["onAccent"],
                    active=C["fg"],
                    inactive=C["dim"],
                    urgent_border=C["alert"],
                    rounded=False,
                    padding=10,
                    borderwidth=0,
                    disable_drag=True,
                ),
                sep(),
                widget.WindowName(foreground=C["light"], max_chars=30),
                widget.Spacer(),
                widget.Clock(
                    format=" %A %Y-%m-%d, %H:%M:%S ",
                    foreground=C["fg"],
                    mouse_callbacks={
                        "Button1": lazy.spawn("env GTK_THEME=Adwaita:dark gsimplecal"),
                        "Button3": lazy.spawn(
                            "kitty --class floatcal "
                            "-o remember_window_size=no "
                            "-o initial_window_width=68c -o initial_window_height=34c "
                            "-e bash -c 'cal -y; read -n1'"
                        ),
                    },
                ),
                widget.Spacer(),
                CapsLock(C),
                widget.Systray(),
                sep(),
                widget.GenPollText(
                    func=nightlight_status,
                    update_interval=1,
                    mouse_callbacks={
                        "Button1": lazy.spawn(f"python3 {NIGHTLIGHT} toggle"),
                        "Button3": lazy.spawn(f"python3 {NIGHTLIGHT} slider"),
                        "Button4": lazy.spawn(f"python3 {NIGHTLIGHT} up"),
                        "Button5": lazy.spawn(f"python3 {NIGHTLIGHT} down"),
                    },
                ),
                sep(),
                DDCBrightness(bus=4, step=10, update_interval=999),
                sep(),
                widget.CPU(
                    format=" {load_percent}%",
                    update_interval=3.0,
                    foreground=C["light"],
                ),
                sep(),
                widget.Memory(
                    format=" {MemUsed:.2f}G",
                    measure_mem="G",
                    update_interval=3.0,
                    foreground=C["light"],
                ),
                sep(),
                widget.Volume(
                    fmt=" {}",
                    foreground=C["light"],
                    mouse_callbacks={
                        "Button1": lazy.spawn("pavucontrol"),
                        "Button3": lazy.spawn(
                            "wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"
                        ),
                        "Button4": lazy.spawn(
                            "wpctl set-volume @DEFAULT_SINK@ 5%+ -l 1"
                        ),
                        "Button5": lazy.spawn(
                            "wpctl set-volume @DEFAULT_SINK@ 5%- -l 1"
                        ),
                    },
                ),
                sep(),
                widget.CurrentLayout(foreground=C["purple"], padding=8),
            ],
            size=38,
            margin=[8, 8, 0, 8],
            background=C["bg"],
            border_width=[0, 0, 2, 0],
            border_color=C["purple"],
        ),
    ),
]

# Instead of screens, you can define a function here to specify which Screen
# should correspond to which Output.
fake_screens: list[Screen] | None = None

# Instead of screens or fake screens, you can define a function here that
# returns a list of Screen objects based on the list of Outputs; that way you
# can decide based on e.g. the number of screens, or which ports are plugged
# in exactly what do render in each bar for each screen.
generate_screens: Callable[[list[Output]], list[Screen]] | None = None

# Drag floating layouts.
mouse = [
    Drag(
        [mod],
        "Button1",
        lazy.window.set_position_floating(),
        start=lazy.window.get_position(),
    ),
    Drag(
        [mod], "Button3", lazy.window.set_size_floating(), start=lazy.window.get_size()
    ),
    Click([mod], "Button2", lazy.window.bring_to_front()),
]

dgroups_key_binder = None
dgroups_app_rules = []  # type: list
follow_mouse_focus = True
bring_front_click = False
floats_kept_above = True
cursor_warp = False
floating_layout = layout.Floating(
    float_rules=[
        Match(wm_type="utility"),
        Match(wm_type="notification"),
        Match(wm_type="toolbar"),
        Match(wm_type="splash"),
        Match(wm_type="dialog"),
        Match(wm_class="file_progress"),
        Match(wm_class="confirm"),
        Match(wm_class="dialog"),
        Match(wm_class="download"),
        Match(wm_class="error"),
        Match(wm_class="notification"),
        Match(wm_class="splash"),
        Match(wm_class="toolbar"),
        Match(func=lambda c: c.has_fixed_size()),
        Match(func=lambda c: bool(c.is_transient_for())),
        Match(wm_class="confirmreset"),  # gitk
        Match(wm_class="makebranch"),  # gitk
        Match(wm_class="maketag"),  # gitk
        Match(wm_class="ssh-askpass"),  # ssh-askpass
        Match(title="branchdialog"),  # gitk
        Match(title="pinentry"),  # GPG key password entry
        Match(wm_class="gsimplecal"),
        Match(wm_class="floatcal"),
    ]
)
auto_fullscreen = True
focus_on_window_activation = "smart"
focus_previous_on_window_remove = False
reconfigure_screens = True

# If things like steam games want to auto-minimize themselves when losing
# focus, should we respect this or not?
auto_minimize = True

# When using the Wayland backend, this can be used to configure input devices.
wl_input_rules = None

# xcursor theme (string or None) and size (integer) for Wayland backend.
# On X11 the cursor comes from the session (XCURSOR_THEME / Xresources), not from here.
# wl_xcursor_theme = cursor_theme
# wl_xcursor_size = cursor_size
# in rice.py there is no cursor_*, so qtile gives error

idle_timers = []  # type: list
idle_inhibitors = []  # type: list


@hook.subscribe.startup_once
def autostart():
    nightlight_reset()
    subprocess.Popen(["picom", "-b"])
    subprocess.Popen(["set-wallpaper"])  # ~/Pictures/wallpaper-<rice>.(png|jpg|jpeg)
    subprocess.Popen(["dunst"])
    subprocess.Popen(["openrgb"])


# XXX: Gasp! We're lying here. In fact, nobody really uses or cares about this
# string besides java UI toolkits; you can see several discussions on the
# mailing lists, GitHub issues, and other WM documentation that suggest setting
# this string if your java app doesn't work correctly. We may as well just lie
# and say that we're a working one by default.
#
# We choose LG3D to maximize irony: it is a 3D non-reparenting WM written in
# java that happens to be on java's whitelist.
wmname = "qtile"
