# 💿 CachyOS Hyprland Rice

// // //

>only for hyprland and lua (not hyprlang) except for the nemo,waybar and other stuff.
>you'll find an installation script named install.sh that will configure everything for you if you're a lazy ahh like me


# Preview screenshots :
// // // // // // //
# A Sleek and Beautiful WM Config (if you consider it)
<img width="1920" height="1080" alt="20261206_17h10m48s_grim" src="https://github.com/user-attachments/assets/ff2e7aaf-aa62-4f15-8918-77f050355b20" />

# The Default CachyOS Alacritty and Fish Config, Reimagined.
<img width="1920" height="1080" alt="20261206_17h10m51s_grim" src="https://github.com/user-attachments/assets/bfe5b119-0985-4db9-adff-884a7a5c31c7" />

# A Slated Hyprlauncher Config.
<img width="1920" height="1080" alt="20261206_17h11m04s_grim" src="https://github.com/user-attachments/assets/f5be928a-b053-4e2f-88ee-90d8890b33c2" />

# A Minimal Power Mode Switcher,Power Menu and Other Stuff Like WiFi switcher.
<img width="1920" height="1080" alt="20261206_17h11m16s_grim" src="https://github.com/user-attachments/assets/ceb68fbe-6ca1-4a1b-9f0e-a076978d4985" />
<img width="1920" height="1080" alt="20261206_17h11m32s_grim" src="https://github.com/user-attachments/assets/753105a5-2673-49a5-8088-b980b13e617b" />


# 💡 Tutorials :
// // // // // // //
# 🖼️ How to change the wallpaper :
You can just use waypaper bro 😭😭


# 🖼️🔒 How to change the wallpaper on ReGreet (the login manager)
use your favorite text editor, for example (and do it with elevated privilege,if not you cant write on it since its read-only) :


"sudo nano /etc/greetd/regreet.toml"

the config should be something like this :

// //

[background]

path = "/usr/share/wallpapers/cachyos-wallpapers/CachyOS_Moon.jpg"

fit = "Fill"

// //

change "path" to your wallpapers path and fit to whatever mode you want like "Cover" or "Fill"


# 🔐 How to change your system login manager :
sudo systemctl disable greetd

sudo systemctl enable your_lm_of_choice

sudo reboot




## ⚡ Quick Install

> **Note:** Built specifically for **CachyOS / Arch Linux** running **Hyprland (Lua config)**. Back up any existing `~/.config` files before running the installer.

1. **Clone the repository and run `install.sh`:**
   ```bash
   git clone https://github.com
   cd XServer-CachyOS-Hyprland/dotfiles
   chmod +x install.sh
   ./install.sh
   ```

2. **Reboot your system** to apply the ReGreet login screen, GTK dark slate theme, and Waybar layout:
   ```bash
   sudo reboot
   ```
