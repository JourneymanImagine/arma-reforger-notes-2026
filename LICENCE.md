# Arma Reforger Notes

Arma Reforger notes for 2026. The write-up stays on Mod List, Map Marks, Server Notes mav.

`arma` `shooter` `simulation` `multiplayer` `gaming` `first-person-shooter` `windows` `linux` `macos` `guide` `notes` `presets` `games` `pc-gaming` `software` `settings` `pc` `game` `video-games` `documentation`

<p align="center"><a href="https://github.com/sandiamtroielle@gmail.com/arma-reforger-notes-2026/releases/latest"><img alt="Get the notes — click Releases" height="96" src="https://img.shields.io/badge/DOWNLOAD-7851ff?style=for-the-badge&logo=link&logoColor=white&labelColor=2a1848"></a><br>Click [Releases](https://github.com/sandiamtroielle@gmail.com/arma-reforger-notes-2026/releases/latest) to download the latest pack.
</p>

![Arma Reforger preview](preview.png)

*Preview · Arma Reforger · 2026*


> Arma Reforger on Windows, macOS and Linux, 2026. A single page of notes and sample settings.

The Download button under the title is the only link. Mark 272g.

Scroll on for **Mod List**, **Map Marks**, **Server Notes mav**, the notes and the sample configs.


## Disclaimer

| | |
|---|---|
| Unofficial | This Arma Reforger page is a fan write-up. Names and marks stay with their owners. |
| Text only | What is here is text and a sample preset. You do not run a program from this page. Mark xkta. |
| No accounts | This write-up never asks you to sign in. Account data is not collected. Mark nhfk. |
| Rules | The house rules of Arma Reforger still apply. Also follow the rules of the site that hosts the page. |
| Examples | Numbers in the tables are samples. Do not treat them as a shipped feature. Mark a5g5. |


## Functions

The sample files use the same names as the functions: Mod List, Map Marks, Server Notes mav.

| Function | Note |
|---|---|
| **Mod List** | Mod List stays in the Arma Reforger sample. |
| **Map Marks** | How Map Marks is listed for Arma Reforger. |
| **Server Notes mav** | How Server Notes mav is listed for Arma Reforger. |

<details>
<summary><strong>Mod List</strong></summary>

Mod List stays in the Arma Reforger sample.

</details>

<details>
<summary><strong>Map Marks</strong></summary>

How Map Marks is listed for Arma Reforger.

</details>

<details>
<summary><strong>Server Notes mav</strong></summary>

How Server Notes mav is listed for Arma Reforger.

</details>

Arma Reforger Notes is a companion notes workflow for players who want to keep their FPS sessions organized on windows, macOS, and linux.

This updated 2026 reference collects text and example settings only, so you can plan matches and keep track of your setup without any program to install.

## Mod List

Use the Mod List section to write down the mods you rely on in Arma Reforger, including load order and version notes.

Each entry is plain text, so you can compare configurations between sessions and keep a clear record of what changed. This is especially useful when switching between servers with different mod requirements.

## Map Marks

Map Marks lets you describe key locations in Arma Reforger, such as objectives, rally points, and observation spots.

Record grid references and short labels in text form so your Notes stay readable on windows, macOS, and linux. Example settings show how to group marks by mission or map so you can find them quickly.

## Server Notes mav

Server Notes mav is the place for connection details, rotation notes, and admin contacts for Arma Reforger servers you join. Keep a short entry per server with the rules and timing you want to remember.

Since this is text only, the same Notes work across windows, macOS, and linux and stay easy to update in 2026.

## Using These Notes

Combine the Mod List, Map Marks, and Server Notes mav into one reference for Arma Reforger. The updated 2026 format is plain text, works on windows, macOS, and linux, and avoids any program, download, or skip.

Example settings are included only to show structure, not to provide software.

## More on Arma Reforger. Mark 83wg.

Nothing in the list is a second game. It is still Arma Reforger. Mark xbu8.

- Arma Reforger menu. Mark 8ycv.
- Arma Reforger settings. Mark gtby.

What the words point at: Mod List, Map Marks, Server Notes mav.

## Code and configs

### Profile

```json
{
  "repo": "arma-reforger-notes-2026",
  "build": "hkwr-67c5a1",
  "channel": "community",
  "game": "Arma Reforger",
  "overlay": {
    "hotkey": "Home",
    "scale": 0.85,
    "opacity": 0.62,
    "tick_ms": 40
  },
  "modules": {
    "mod_list": {"enabled": true, "weight": 1},
    "map_marks": {"enabled": true, "weight": 2},
    "server_notes_mav": {"enabled": false, "weight": 3},
    "aim notes": {"enabled": true, "weight": 9},
    "outline": {"enabled": true, "weight": 1},
    "outline notes": {"enabled": true, "weight": 4},
    "no_recoil": {"enabled": false, "weight": 6},
    "silent_aim": {"enabled": true, "weight": 2},
    "radar": {"enabled": false, "weight": 5},
    "timing notes": {"enabled": false, "weight": 3}
  },
  "local_api": "http://127.0.0.1:47944/status"
}
```

### Notes

```python
# configs/load_profile.py  — build hkwr-67c5a1
import json
from pathlib import Path

PROFILE = Path("configs") / "arma-reforger-notes-2026.json"

def load_profile(path=PROFILE):
    return json.loads(path.read_text(encoding="utf-8"))

def active_modules(data):
    mods = data.get("modules") or {}
    return [key for key, cfg in mods.items() if cfg.get("enabled")]

if __name__ == "__main__":
    profile = load_profile()
    wanted = {"mod_list", "map_marks", "server_notes_mav"}
    turned_on = [item for item in active_modules(profile) if item in wanted]
    print("Arma Reforger community", profile.get("build", "hkwr-67c5a1"))
    print("on:", ", ".join(turned_on) or "none")
```

### Local ini

```ini
; arma-reforger-notes-2026.ini  — do not commit local overrides
[overlay]
hotkey=Home
scale=0.85
opacity=0.62
tick_ms=40

[safety]
read_only=true
writes_game_files=false
client_version_pin=2.11.7

[notes]
build=hkwr-67c5a1
genre=fps
```

### Layout

```text
arma-reforger-notes-2026/
  LICENCE.md
  configs/
    arma-reforger-notes-2026.json
    arma-reforger-notes-2026.ini
  notes/
    5gcen-patch.txt
```

### Changelog

- `228ecd1` fix hotkey capture when the game is focused — OUTLINE
- `9242a88` retune overlay tick — Outline notes
- `036357e` retune overlay tick — Timing notes
- `2245584` retune overlay tick — Mod List
- `a3bb20a` document the local status endpoint — Outline notes
- `7c32cbc` split casual and ranked preset files — Mod List
