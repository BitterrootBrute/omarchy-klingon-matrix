# Klingon Matrix

A Matrix-style idle screensaver for [Omarchy](https://omarchy.org/), drawn in Klingon pIqaD. After you go idle, Omarchy opens it on its own. A key brings the desktop back. You keep the phrases in Latin spelling. The screen shows pIqaD.

The script is MIT. The glyphs come from [pIqaD qolqoS](https://github.com/dadap/pIqaD-fonts/) by Daniel Dadap, SIL OFL 1.1, downloaded the first time Hyprland reloads. See `fonts/README.md`.

## Install

Installing the files and loading them are two separate steps. The rain does not start until both are done.

### 1. Add the plugin

```bash
omarchy plugin add https://github.com/BitterrootBrute/omarchy-klingon-matrix.git --yes
```

Omarchy prints a warning that plugins run unsandboxed, clones this repo into `~/.config/omarchy/plugins/io.github.bitterrootbrute.klingon-matrix`, and then prints:

```text
Enable it later with: omarchy plugin enable io.github.bitterrootbrute.klingon-matrix
```

Stop there. Do not run `omarchy plugin enable`. That command is for a shell bar widget, and this plugin has nothing for the bar to draw. Enabling it does not change the screensaver.

### 2. Load it from Hyprland

Open `~/.config/hypr/hyprland.lua`. Paste this at the end of the file, below the existing `require(...)` lines:

```lua
-- Klingon Matrix screensaver. No-op if the plugin is removed.
local klingon_matrix = (os.getenv("HOME") or "") .. "/.config/omarchy/plugins/io.github.bitterrootbrute.klingon-matrix/hypr/klingon-matrix.lua"
local klingon_file = io.open(klingon_matrix, "r")
if klingon_file then
  klingon_file:close()
  dofile(klingon_matrix)
end
```

The block has to run after Omarchy's own Hyprland defaults are loaded, which they are by the time the file reaches that point. If you later remove the plugin, this block finds no file and does nothing.

### 3. Reload Hyprland

```bash
hyprctl reload
hyprctl configerrors
```

`hyprctl configerrors` should print nothing. That reload also downloads pIqaD qolqoS into `~/.local/share/fonts/pIqaD-qolqoS/` when the font is not already there.

### 4. Preview it

```bash
omarchy launch screensaver
```

Press any key to dismiss it. Moving the pointer does not dismiss it.

Use that command to preview. `omarchy screensaver` is a different command: it always runs Omarchy's packaged effects from `/usr/share/omarchy`, so it will keep showing the Omarchy logo.

If `omarchy launch screensaver` returns immediately, the screensaver may be switched off. Turn it on and try again:

```bash
omarchy toggle screensaver
omarchy launch screensaver
```

If the preview is still the Omarchy logo, the loader is not active. Confirm the block is at the end of `hyprland.lua`, run `hyprctl reload` again, and read `hyprctl configerrors`.

Idle uses the same screensaver. The delay is `idle.screensaver` in `~/.config/omarchy/shell.json`, in seconds since input stopped. Omarchy's default is 150. Phrase edits and this delay do not need another Hyprland reload.

## Change the phrases

Create `~/.config/omarchy/branding/klingon-matrix.txt`. One phrase per block, with a blank line between phrases:

```text
nuqneH

Qapla'

tlhIngan maH

Heghlu'meH QaQ jajvam
```

To start from the bundled phrases:

```bash
mkdir -p ~/.config/omarchy/branding
cp ~/.config/omarchy/plugins/io.github.bitterrootbrute.klingon-matrix/phrases/klingon-matrix.txt \
  ~/.config/omarchy/branding/klingon-matrix.txt
```

Write the Okrand Latin spelling. The script turns these letters into one pIqaD glyph each:

```text
a b ch D e gh H I j l m n ng o p q Q r S t tlh u v w y '
```

`tlh`, `ch`, `gh`, and `ng` are matched before the single letters. `D`, `H`, `I`, `Q`, and `S` are capitals on purpose. An apostrophe is the glottal stop. Spaces stay spaces. Any other character, including `d`, `h`, `i`, `s`, and ASCII digits, is left as you typed it. The next launch of the screensaver picks the file up. When this file is missing or empty, the four bundled phrases are used.

The falling rain is the pIqaD alphabet plus the pIqaD digits. After about 22 seconds the phrase gathers in the center, then the rain starts again.

## How it works

Omarchy's idle timer runs `omarchy launch screensaver`. That opens the screensaver terminal and runs the command `omarchy-screensaver`. The loader puts this plugin's `bin` directory first on the `PATH` Hyprland gives new programs, ahead of `/usr/share/omarchy/bin`. The name `omarchy-screensaver` then resolves to `bin/omarchy-screensaver` in this plugin. Omarchy's packaged script is left in place. Nothing under `/usr/share/omarchy` is edited.

Each start reads the phrase file and transliterates it to the ConScript Unicode Registry range U+F8D0–U+F8E9. `ttfx`, which ships with Omarchy, draws the rain. The screensaver terminal has no pIqaD glyphs of its own. `bin/install-font` runs on Hyprland reload and downloads Daniel Dadap's official release zip only when `~/.local/share/fonts/pIqaD-qolqoS/pIqaD-qolqoS.ttf` is missing. The terminal then falls back to that font. A failed download leaves the screensaver running, with boxes where the glyphs should be. Run this once networking is available:

```bash
~/.config/omarchy/plugins/io.github.bitterrootbrute.klingon-matrix/bin/install-font
```

## Update

```bash
omarchy plugin update io.github.bitterrootbrute.klingon-matrix
hyprctl reload
```

The update command shows the diff and asks before it fast-forwards. Reload so Hyprland reads a changed loader. The screensaver script itself is read the next time the screensaver starts.

## Remove

1. Delete the loader block from `~/.config/hypr/hyprland.lua`.
2. Reload:

```bash
hyprctl reload
omarchy plugin remove io.github.bitterrootbrute.klingon-matrix
```

The idle screensaver returns to Omarchy's own effects. The font in `~/.local/share/fonts/pIqaD-qolqoS/` and the phrase file in `~/.config/omarchy/branding/klingon-matrix.txt` stay until you delete them.
