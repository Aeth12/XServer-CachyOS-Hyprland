#!/usr/bin/env bash
set -e

echo "Installing required packages..."
sudo pacman -S --needed waybar ttf-jetbrains-mono-nerd wofi networkmanager power-profiles-daemon libnotify playerctl nemo nemo-fileroller gvfs tumbler ffmpegthumbnailer arc-gtk-theme papirus-icon-theme pavucontrol hyprlock python-pillow xdg-desktop-portal xdg-desktop-portal-hyprland xdg-desktop-portal-gtk

echo "Enabling NTP time synchronization..."
sudo timedatectl set-ntp true

echo "Applying Papirus teal folder icons..."
curl -sL https://githubusercontent.com -o /tmp/papirus-folders
chmod +x /tmp/papirus-folders
sudo /tmp/papirus-folders -C teal --theme Papirus-Dark
rm -f /tmp/papirus-folders

echo "Restoring user configs..."
mkdir -p ~/.config
cp -r ./config/* ~/.config/
chmod +x ~/.config/waybar/scripts/*.sh ~/.config/hypr/scripts/*.sh ~/.config/hypr/scripts/*.py 2>/dev/null || true

echo "Setting GTK dark mode & themes..."
gsettings set org.gnome.desktop.interface gtk-theme "Arc-Dark"
gsettings set org.gnome.desktop.interface icon-theme "Papirus-Dark"
gsettings set org.gnome.desktop.interface color-scheme "prefer-dark"
gsettings set org.gnome.desktop.interface font-name "JetBrainsMono Nerd Font 10"

echo "Restoring ReGreet & greeter theme configs..."
sudo mkdir -p /etc/greetd /var/lib/greeter/.config/gtk-4.0
sudo cp -r ./etc/greetd/* /etc/greetd/
sudo cp ~/.config/gtk-4.0/settings.ini /var/lib/greeter/.config/gtk-4.0/settings.ini
sudo chown -R greeter:greeter /var/lib/greeter/.config
sudo chmod 644 /etc/greetd/regreet.toml /etc/greetd/regreet.css /etc/greetd/config.toml /etc/greetd/waybar/config.jsonc /etc/greetd/waybar/style.css 2>/dev/null || true
sudo chmod +x /etc/greetd/start-regreet.sh /etc/greetd/waybar/battery.sh 2>/dev/null || true

echo "Generating initial Hyprlock battery icon..."
python3 ~/.config/hypr/scripts/battery-img.py >/dev/null 2>&1 || true

sudo systemctl enable --now power-profiles-daemon greetd
echo "Done! Reboot to enjoy your restored CachyOS rice."
