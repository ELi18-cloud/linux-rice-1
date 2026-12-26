![eyecandy](Previews/eyecandy.png)
![blank](Previews/blank.png)
![launcher](Previews/launcher.png)


# Stuff I used (you need):
- Fedora Workstation 45
- Swayfx
- Rofi
- adi1090x/rofi
- Swaylock
- SwayOSD
- Waybar
- Dunst
- Alacritty
- Nautilus

# Stuff I Recommend:
- Zen Browser
- Vscodium
- Cmatrix
- Cava
- Sway Things

# Install on Fedora
I only have a tutorial to install on Fedora however the process on other distros should be very similar if not the same.
```
sudo dnf copr enable swayfx/swayfx
sudo dnf install swayfx
sudo dnf install rofi waybar dunst alacritty
dnf copr enable erikreider/swayosd
dnf install swayosd
git clone --depth=1 https://github.com/adi1090x/rofi.git
cd rofi
chmod +x setup.sh
./setup.sh
```

Now copy all of the config folders in except for Rofi. For Rofi you will need to go into the already created directory and replace all the files with the files in my Rofi config. The files aren't automatically executable so it will need to be done manually. 
```
chmod +x .config/rofi/launchers/type-2/launcher.sh
chmod +x .config/rofi/launchers/type-2/powermenu.sh
```
To complete the set up you need to copy the wallpapers folder into your Pictures folder. Restart your computer and choose sway as your session. Ideally nothing is broken and you load into a beautiful desktop.  

# Shortcuts
- Super + b => Opens Zen Browser (installed with flatpak)
- Super + t => Opens Alacritty
- Super + r => Opens Launcher
- Super + f => Opens Nautilus
- Super + shift + f => Fullscreen window
- Super+ q => Close Program
- Super + Shift + E => Opens Power Menu 

Everything else is default to Sway. (If it conflicts with another default I likely just deleted it)
