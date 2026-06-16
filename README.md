# Minori Hanasato

<div align="center">
    <a href="https://discord.gg/AYbJ9MJez7">
        <img alt="The HyDe Project" src="https://img.shields.io/badge/dynamic/json?url=https%3A%2F%2Fdiscordapp.com%2Fapi%2Finvites%2FmT5YqjaJFh%3Fwith_counts%3Dtrue&query=%24.approximate_member_count&suffix=%20members&style=for-the-badge&logo=discord&logoSize=auto&label=The%20HyDe%20Project&labelColor=F5A97F&color=E8946A">
    </a>
    <img alt="Version" src="https://img.shields.io/badge/version-2.0.0-F5A97F?style=for-the-badge&labelColor=4A3728">
    <img alt="HyDE" src="https://img.shields.io/badge/requires-HyDE-F2CDCD?style=for-the-badge&labelColor=4A3728">
</div>

<div align="center">
    <img src="https://raw.githubusercontent.com/prasanthrangan/hyprdots/main/Source/assets/hyde_banner.png">
    <br><br>
</div>

> **IMPORTANT**  
> This is not a standalone theme — it requires [HyDE](https://github.com/Hyde-project/hyde) to be installed.

> A peach-orange idol theme for HyDE, inspired by **Minori Hanasato** from *Project SEKAI Colorful Stage!* and the unit **MORE MORE JUMP!**. Warm creams, soft peaches, and a touch of flower-pin orange come together to create a light, uplifting desktop experience. Let's do our best, Producer! 🌟

---

## Screenshots

![screenshot 1](./screenshots/1.png)
![screenshot 2](./screenshots/2.png)
![screenshot 3](./screenshots/3.png)
![screenshot 4](./screenshots/4.png)

---

## Colour Palette

| Role | Colour | Hex |
|---|---|---|
| Primary | Peach | `#F5A97F` |
| Primary Dark | Peach Dark | `#E8946A` |
| Secondary | Soft Pink | `#F2CDCD` |
| Background | Cream | `#FFF3E3` |
| Text | Warm Brown | `#4A3728` |
| Accent 1 | Flower Pin Orange | `#FF8C42` |
| Accent 2 | Ribbon Red | `#E85D5D` |
| Accent 3 | Haruka Sky | `#89C4E1` |
| Accent 4 | Shizuku Mint | `#A8E6CF` |
| Success | Clover Green | `#7CB518` |
| Warning | Star Gold | `#F3B33D` |

---

## Installation

### HyDE Project

```sh
hydectl theme import --name "Minori-Hanasato" --url https://github.com/jacobsekai/Minori-Hanasato
```

Or interactively:

```sh
hydectl theme import
```

Then choose **Minori-Hanasato** from the list.

### Hyprdots

```sh
Hyde theme import "Minori-Hanasato" https://github.com/jacobsekai/Minori-Hanasato
```

Or interactively:

```sh
Hyde theme import
```

Then choose **Minori-Hanasato** from the list.

### General (works on both)

```sh
~/HyDE/Scripts/themepatcher.sh "Minori-Hanasato" https://github.com/jacobsekai/Minori-Hanasato
```

### Manual

```sh
git clone https://github.com/jacobsekai/Minori-Hanasato
cd Minori-Hanasato
chmod +x setup.sh
./setup.sh
```

---

## Wallpapers

> **Note:** Wallpapers are **not included** in this repo — the art belongs to Colorful Palette / SEGA and can't be redistributed. You need to add them yourself. It's easy though, two options below.

---

### Option 1 — Auto-download script (quickest)

After cloning, run:

```sh
chmod +x get_wallpapers.sh
./get_wallpapers.sh
```

This tries to pull wallpapers from WallpaperCave automatically. If any fail (sites change their links), use Option 2 below.

---

### Option 2 — Manual (most reliable)

1. Go to [Google Images](https://images.google.com), [Zerochan](https://www.zerochan.net/Hanasato+Minori), or [WallpaperCave](https://wallpapercave.com/minori-hanasato-wallpapers) and find images you like.

2. **Right-click the image → "Open image in new tab"** — then copy the URL from the address bar. This gives you a direct `.jpg`/`.png` link.

   > ⚠️ Don't use "Copy image link" from Google's search results page — those are viewer URLs, not direct image files, and won't download correctly.

3. Open `get_wallpapers.sh` and add your links to the array:

   ```sh
   declare -a WALLPAPERS=(
       "https://i.pinimg.com/originals/ab/cd/ef/....jpg"
       "https://pbs.twimg.com/media/....jpg"
       "https://static.zerochan.net/Hanasato.Minori.full.....jpg"
       # add as many as you like
   )
   ```

4. Run the script:

   ```sh
   ./get_wallpapers.sh
   ```

   Or just copy the files directly to:

   ```
   ~/.config/hyde/themes/Minori-Hanasato/wallpapers/
   ```

**Recommended resolution:** 1920×1080 or higher. The wallpapers folder should contain at least 3–5 images for wallbash to cycle through properly.

---

## Components

| Component | File |
|---|---|
| Hyprland colours | `hypr/colors.conf` |
| Waybar | `waybar/style.css` |
| Rofi launcher | `rofi/minori.rasi` |
| Hyprlock | `hyprlock/minori.conf` |
| Wallbash palette | `wallbash/Wall-Ways.dcol` |
| Theme config | `theme.conf` |

---

## Lock Screen Setup

The Minori lock screen uses [Hyprlock](https://github.com/hyprwm/hyprlock). If you installed via `setup.sh` it copies the config automatically — but you still need to point Hyprlock at it and (optionally) set it as your login manager.

---

### Step 1 — Link the config

The config file lives at:
```
~/.config/hyde/themes/Minori-Hanasato/hyprlock/minori.conf
```

Tell Hyprlock to use it by symlinking or copying it to the default location:

```sh
mkdir -p ~/.config/hypr
ln -sf ~/.config/hyde/themes/Minori-Hanasato/hyprlock/minori.conf ~/.config/hypr/hyprlock.conf
```

Or if you prefer a hard copy:

```sh
cp ~/.config/hyde/themes/Minori-Hanasato/hyprlock/minori.conf ~/.config/hypr/hyprlock.conf
```

---

### Step 2 — Test it

Lock your screen manually to make sure it looks right before setting it as your login manager:

```sh
hyprlock
```

---

### Step 3 — Auto-lock on idle (optional)

To have the lock screen appear automatically after inactivity, add this to your `~/.config/hypr/hyprland.conf`:

```ini
exec-once = hypridle
```

And create `~/.config/hypr/hypridle.conf`:

```ini
general {
    lock_cmd = hyprlock
    before_sleep_cmd = hyprlock
    after_sleep_cmd = hyprctl dispatch dpms on
}

listener {
    timeout = 300          # 5 minutes idle → lock
    on-timeout = hyprlock
}

listener {
    timeout = 600          # 10 minutes idle → screen off
    on-timeout = hyprctl dispatch dpms off
    on-resume = hyprctl dispatch dpms on
}
```

---

### Step 4 — Set as login manager (display manager)

If you want Hyprlock / Hyprland to handle login from boot (replacing SDDM or GDM):

**Using SDDM** (most common with HyDE):

HyDE uses SDDM by default. The Minori lock screen is separate from the SDDM login screen — SDDM handles the initial login after boot, Hyprlock handles locking while you're already logged in. To theme SDDM to match Minori, you can install a SDDM theme separately (e.g. [Sugar Candy](https://github.com/Kangie/sddm-sugar-candy)) and set its accent colour to `#F5A97F`.

**Using greetd + tuigreet** (lightweight alternative):

```sh
sudo pacman -S greetd greetd-tuigreet   # Arch
sudo systemctl enable greetd
sudo systemctl disable sddm             # if switching from SDDM
```

Edit `/etc/greetd/config.toml`:

```toml
[terminal]
vt = 1

[default_session]
command = "tuigreet --time --remember --cmd Hyprland"
user = "greeter"
```

> ⚠️ If you switch display managers, make sure Hyprland is in your PATH and greetd is enabled before rebooting.

---

### What the lock screen includes

| Element | Detail |
|---|---|
| Background | Blurred active wallpaper |
| Clock | Live, updates every second |
| Date | Updates every minute |
| Greeting | "Welcome back, Producer! ✨" |
| Input field | Peach border, warm brown bg |
| Wrong password | "Wrong! Try again~" |
| Battery | Live percentage |

---

## Credits

- **Theme author:** [jacobsekai](https://github.com/jacobsekai)
- **Character:** Minori Hanasato — *Project SEKAI Colorful Stage! feat. Hatsune Miku*
- **HyDE:** [Hyde-project/hyde](https://github.com/Hyde-project/hyde)
- **Structure inspired by:** [Frz013/Chisa](https://github.com/Frz013/Chisa)
