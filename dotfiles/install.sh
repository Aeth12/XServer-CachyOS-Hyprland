#!/usr/bin/env bash
set -e

echo "Installing required packages..."
sudo pacman -S --needed waybar ttf-jetbrains-mono-nerd wofi networkmanager power-profiles-daemon libnotify playerctl nemo nemo-fileroller gvfs tumbler ffmpegthumbnailer arc-gtk-theme papirus-icon-theme pavucontrol

echo "Applying Papirus teal folder icons..."
curl -sL https://githubusercontent.com -o /tmp/papirus-folders
chmod +x /tmp/papirus-folders
sudo /tmp/papirus-folders -C teal --theme Papirus-Dark
rm -f /tmp/papirus-folders

echo "Restoring user configs..."
mkdir -p ~/.config
cp -r ./config/* ~/.config/
chmod +x ~/.config/waybar/scripts/*.sh 2>/dev/null || true

echo "Setting GTK dark mode & themes..."
gsettings set org.gnome.desktop.interface gtk-theme "Arc-Dark"
gsettings set org.gnome.desktop.interface icon-theme "Papirus-Dark"
gsettings set org.gnome.desktop.interface color-scheme "prefer-dark"
gsettings set org.gnome.desktop.interface font-name "JetBrainsMono Nerd Font 10"

echo "Restoring ReGreet configs..."
sudo mkdir -p /etc/greetd
sudo cp ./etc/greetd/* /etc/greetd/
sudo chmod 644 /etc/greetd/regreet.toml /etc/greetd/regreet.css

sudo systemctl enable --now power-profiles-daemon
echo "Done! Log out or reboot to enjoy your restored CachyOS rice."
