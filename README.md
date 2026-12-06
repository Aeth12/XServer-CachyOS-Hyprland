<div align="center">

# 🍚 CachyOS Hyprland Rice

*A frosted dark-slate & CachyOS emerald desktop rice built around **Hyprland (Lua)**, **Waybar**, **Nemo**, **Wofi**, **Hyprlock**, and **ReGreet**.*

<p align="center">
  <img src="dotfiles/config/waybar/logo.svg" alt="CachyOS Logo" width="54" height="54" />
  &nbsp;&nbsp;&nbsp;
  <img src="dotfiles/hyprland.webp" alt="Hyprland Logo" width="54" height="54" />
</p>

</div>

---

> Built specifically for **Hyprland with Lua**, featuring custom configs for **Waybar**, **Nemo**, **Hyprlock**, **Wofi**, and **ReGreet** with an automated `install.sh` script.

---

## ⚡ Quick Install

> **Heads up:** Back up any existing `~/.config` files before running the installer.

1. **Clone the repository and run `install.sh`:**
   ```bash
   git clone https://github.com
   cd XServer-CachyOS-Hyprland/dotfiles
   chmod +x install.sh
   ./install.sh
   ```

2. **Reboot your system** to apply changes:
   ```bash
   sudo reboot
   ```

---

## 📸 Preview Screenshots

* **Desktop Preview:**
<img width="1920" height="1080" alt="GrimSShot" src="https://github.com/user-attachments/assets/97d5c267-9bc2-4ec0-96db-6bb1ad4138a3" />

* **Terminal Preview:**
<img width="1920" height="1080" alt="GrimSShot" src="https://github.com/user-attachments/assets/bfdaaf2f-9b42-4aea-bdb9-53a8d84bf2a6" />

* **Nemo Preview:**
<img width="1920" height="1080" alt="GrimSShot" src="https://github.com/user-attachments/assets/bf4292bf-8a5e-430f-8a88-645f1a149474" />

* **Hyprlauncher Preview:**
<img width="1920" height="1080" alt="GrimSShot" src="https://github.com/user-attachments/assets/63e4c4c3-b468-4a7b-a9a7-7e6d3dc032cd" />

* **Hyprlock Preview:**
<img width="1720" height="1000" alt="hyprlock-preview-11" src="https://github.com/user-attachments/assets/3510ebe8-15a8-472f-8f0c-f6d94ad42e2e" />

* **Power Mode & Menu:**
<img width="1920" height="1080" alt="GrimSShot" src="https://github.com/user-attachments/assets/82c6e660-e9e0-4bcf-aaaf-e781314f534d" />
<img width="1920" height="1080" alt="GrimSShot" src="https://github.com/user-attachments/assets/d54917ce-8c39-4fe9-b543-2719d6bc1a13" />

---

## ⌨️ Keybindings (`SUPER` = Windows / Command Key)

### 🚀 Apps & Window Management

| Keybind | Action |
| :--- | :--- |
| `SUPER + Q` | Open Terminal (**Alacritty**) |
| `SUPER + E` | Open File Manager (**Nemo**) |
| `SUPER + R` | Open App Launcher (**Hyprlauncher**) |
| `SUPER + B` | Open Browser (**Helium**) |
| `SUPER + G` | Take Screenshot (**Grim**) |
| `SUPER + C` | Close Active Window |
| `SUPER + M` | Exit Hyprland Session |
| `SUPER + V` | Toggle Floating Window |
| `SUPER + P` | Toggle Pseudo-Tiling (`dwindle`) |
| `SUPER + J` | Toggle Split Direction (`dwindle`) |
| `SUPER + Arrow Keys` | Move Focus (`Left` / `Right` / `Up` / `Down`) |

### 🖥️ Workspaces & Mouse Controls

| Keybind | Action |
| :--- | :--- |
| `SUPER + 1..9` | Switch to Workspace `1`–`9` |
| `SUPER + SHIFT + 1..9` | Move Active Window to Workspace `1`–`9` |
| `SUPER + S` | Toggle Scratchpad (`magic` Special Workspace) |
| `SUPER + SHIFT + S` | Move Active Window to Scratchpad (`magic`) |
| `SUPER + Scroll Up / Down` | Cycle Through Workspaces |
| `SUPER + Left Click (Drag)` | Move Window |
| `SUPER + Right Click (Drag)` | Resize Window |

### 🔊 Media & Hardware Keys

| Keybind | Action |
| :--- | :--- |
| `Volume Up / Down` | Adjust Volume (`±5%`, capped at `100%`) |
| `Mute` / `Mic Mute` | Toggle Audio Output / Microphone Mute |
| `Brightness Up / Down` | Adjust Screen Brightness (`±5%`) |
| `Play / Pause` / `Next` / `Prev` | Control Media Playback (`playerctl`) |

---

## 💡 Quick Tutorials

* **Change Wallpaper:** Use **Waypaper**.
* **Change ReGreet Login Wallpaper:** Edit `/etc/greetd/regreet.toml` under the `[background]` path and fit settings.
* **Switch Login Manager:** Disable `greetd` via `systemctl` and enable your preferred alternative, then reboot.
