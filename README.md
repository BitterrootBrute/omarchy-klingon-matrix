# Klingon Matrix

A Matrix-style idle screensaver for [Omarchy](https://omarchy.org/), drawn in Klingon pIqaD. Omarchy still launches it after the idle delay, and any key dismisses it. The phrase file stays in Latin spelling. The screen shows pIqaD glyphs.

The script is MIT. The letters come from [pIqaD qolqoS](https://github.com/dadap/pIqaD-fonts/) by Daniel Dadap, which is SIL OFL 1.1 and is downloaded on first load. See `fonts/README.md`.

## Install

```bash
omarchy plugin add https://github.com/BitterrootBrute/omarchy-klingon-matrix.git --yes
```

That command warns that plugins run unsandboxed, then prints `Enable it later`. Leave it unenabled. This is not a shell bar widget, and `--enable` is not used.

Add this at the end of `~/.config/hypr/hyprland.lua`:

```lua
-- Klingon Matrix screensaver. No-op if the plugin is removed.
local klingon_matrix = (os.getenv("HOME") or "") .. "/.config/omarchy/plugins/io.github.bitterrootbrute.klingon-matrix/hypr/klingon-matrix.lua"
local klingon_file = io.open(klingon_matrix, "r")
if klingon_file then
  klingon_file:close()
  dofile(klingon_matrix)
end
```

Then reload Hyprland:

```bash
hyprctl reload
hyprctl configerrors
```

The next idle screensaver is the Klingon rain. `ttfx` and the screensaver terminal already ship with Omarchy. The first reload also installs pIqaD qolqoS under `~/.local/share/fonts/` when that file is missing.

## Phrases

Edit `~/.config/omarchy/branding/klingon-matrix.txt`. One phrase per block, separated by a blank line, in Latin Klingon spelling (the Okrand transcription). `tlh`, `ch`, `gh`, and `ng` are single pIqaD letters. Case matters: `D`, `H`, `I`, `Q`, and `S` are different letters from `d`, `h`, `i`, `q`, and `s`. An apostrophe is the glottal stop.

If that file is missing or empty, the four bundled phrases are used: `nuqneH`, `Qapla'`, `tlhIngan maH`, and `Heghlu'meH QaQ jajvam`.

## Remove

Delete the loader from `~/.config/hypr/hyprland.lua` (leaving it is also safe; it does nothing once the plugin is gone), reload, then remove the plugin:

```bash
hyprctl reload
omarchy plugin remove io.github.bitterrootbrute.klingon-matrix
```

The idle screensaver goes back to Omarchy's own effects. The font stays in `~/.local/share/fonts/pIqaD-qolqoS/` until you delete that directory.

## Update

```bash
omarchy plugin update io.github.bitterrootbrute.klingon-matrix
hyprctl reload
```
