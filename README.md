# Hot corners for Omarchy

Mac-style hot corners for [Omarchy](https://omarchy.org). Rest your mouse in a
screen corner for a moment and something happens, just like on macOS.

Out of the box:

| Corner | Opens | Same as |
|---|---|---|
| Top left | The Omarchy menu | Super + Space |
| Top right | The System menu (lock, suspend, restart, shut down) | Super + Escape |
| Bottom left | *(off)* | |
| Bottom right | *(off)* | |

## How it behaves

- **No accidental triggers.** The pointer has to rest in the corner for about
  0.15 seconds, so flicking past doesn't set it off.
- **Once per visit.** Move away and come back to trigger it again. Doing it
  again while a menu is open closes it, like pressing the shortcut twice.
- **Leaves fullscreen apps alone.** Games and fullscreen video won't pop a
  menu. Maximized windows still work.
- **Every monitor** gets its own corners.

It works by placing an invisible 2×2-pixel hotspot in each corner that's in use.
The hotspots never take keyboard focus or reserve any screen space.

## Install

You need Omarchy with shell plugins (Omarchy Quattro or later). Then run:

```sh
omarchy plugin add https://github.com/GITHUB_USER/omarchy-hotcorner.git --enable
```

Omarchy shows a security warning and asks you to confirm, because plugins run
code on your system. This one is two short files (`Service.qml` and
`manifest.json`), so it's quick to read first.

**Turn it off:** `omarchy plugin disable amorey.hotcorner`
**Update:** `omarchy plugin update amorey.hotcorner`
**Remove:** `omarchy plugin remove amorey.hotcorner`

## Choosing what each corner does

At the top of `Service.qml` (in `~/.config/omarchy/plugins/amorey.hotcorner/`
once installed) is a small table, one command per corner. An empty string
leaves that corner off:

```qml
readonly property var actions: ({
  topLeft: "omarchy-menu toggle",             // Omarchy menu, like Super+Space
  topRight: "omarchy-menu toggle system",     // System menu, like Super+Escape
  bottomLeft: "",
  bottomRight: ""
})
```

Any command works. Some ideas:

| Command | Does |
|---|---|
| `omarchy-shell notifications showHistory` | Notification history (the macOS feel) |
| `omarchy system lock` | Lock the screen |
| `omarchy-launch-screensaver` | Start the screensaver |
| `omarchy capture screenshot` | Take a screenshot |
| `omarchy-shell shell toggle <widget-id>` | Open a bar widget's popup, for example `amorey.thermostat` |

`dwellMs`, just below the table, sets how long the pointer has to rest in the
corner (150 ms by default).

After editing, run `omarchy restart shell`. The shell's automatic reload can
keep the old version running.

## License

[MIT](LICENSE)
