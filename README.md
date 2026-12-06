<div align="center">

# 🍚 CachyOS Hyprland Rice

*A frosted dark-slate & CachyOS emerald desktop rice built around **Hyprland (Lua)**, **Waybar**, **Nemo**, **Wofi**, **Hyprlock**, and **ReGreet**.*

<p align="center">
  <img src="dotfiles/config/waybar/logo.svg" alt="CachyOS Logo" width="54" height="54" />
  &nbsp;&nbsp;&nbsp;
  <img src="https://githubusercontent.com" alt="Hyprland Logo" width="54" height="54" />
</p>


</div>

---

> Built specifically for **Hyprland with Lua** (not `hyprlang`), alongside custom configs for **Waybar**, **Nemo**, **Hyprlock**, **Wofi**, and **ReGreet**.  
> Includes an `install.sh` script that sets up every package, icon tint, and config automatically if you're a lazy ahh like me.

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

2. **Reboot your system** to apply the ReGreet login screen, dark-slate GTK theme, and Waybar layout:
   ```bash
   sudo reboot
   ```

---

## 📸 Preview Screenshots

### 🖥️ A Sleek & Minimal Desktop Setup
<img width="1920" height="1080" alt="Desktop Preview" src="https://github.com/user-attachments/assets/ff2e7aaf-aa62-4f15-8918-77f050355b20" />

### 🐚 Default CachyOS Alacritty & Fish, Reimagined
<img width="1920" height="1080" alt="Terminal Preview" src="https://github.com/user-attachments/assets/bfe5b119-0985-4db9-adff-884a7a5c31c7" />

### 📁 Frosted Dark-Slate Nemo File Manager
<img width="1920" height="1080" alt="Nemo Preview" src="https://github.com/user-attachments/assets/0d92b5ca-5640-4e83-88d8-d7c802ab62c5" />

### 🚀 Frosted Slate Hyprlauncher
<img width="1920" height="1080" alt="Hyprlauncher Preview" src="https://github.com/user-attachments/assets/f5be928a-b053-4e2f-88ee-90d8890b33c2" />

### 🔐 Xiaomi HyperOS Clock & Live iOS 27 Battery Hyprlock
<img width="1720" height="1000" alt="Hyprlock Preview" src="https://github.com/user-attachments/assets/47cb6aae-29cd-469c-afa3-8b893abf94f8" />

### ⚡ Minimal Power Mode Switcher, Power Menu & Wi-Fi Popup
<img width="1920" height="1080" alt="Power Mode Switcher" src="https://github.com/user-attachments/assets/ceb68fbe-6ca1-4a1b-9f0e-a076978d4985" />
<img width="1920" height="1080" alt="Power Menu" src="https://github.com/user-attachments/assets/753105a5-2673-49a5-8088-b980b13e617b" />

---

## 💡 Quick Tutorials

### 🖼️ How to Change the Desktop Wallpaper
You can just use **Waypaper** bro 😭😭

### 🔒 How to Change the ReGreet Login Wallpaper
Open `/etc/greetd/regreet.toml` with root privileges (since `/etc/greetd/` is read-only for normal users):
```bash
sudo nano /etc/greetd/regreet.toml
```

Update the `[background]` section with your image path and scaling mode (`"Cover"` or `"Fill"`):
```toml
[background]
path = "/usr/share/wallpapers/cachyos-wallpapers/CachyOS_Moon.jpg"
fit = "Fill"
```

### 🔐 How to Switch to a Different Login Manager
If you ever want to replace `greetd` with another display manager (like `sddm` or `gdm`):
```bash
sudo systemctl disable greetd
sudo systemctl enable your_lm_of_choice
sudo reboot
```
