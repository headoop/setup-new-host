#!/usr/bin/bash

# Installs a list of gnome extensions, defined in the
# array 'extensions'.
# It uses gnome-extensions-cli tool. Using pipx is the preferred
# way to install gnome-extensions-cli. This script installs
# pipx, if not found.

# comment out unneeded extensions:
declare -a extensions
# 307
extensions+=("dash-to-dock@micxgx.gmail.com")
# 5550
# extensions+=("dynamic-calendar-and-clocks-icons@fcusr.github.com")
# 3956
extensions+=("gnome-fuzzy-app-search@gnome-shell-extensions.Czarlie.gitlab.com")
# 744
extensions+=("Hide_Activities@shay.shayel.org")
# 4099
extensions+=("no-overview@fthx")
# 750
# extensions+=("openweather-extension@jenslody.de")
# 5278
# extensions+=("pano@elhan.io")
# 5489
extensions+=("search-light@icedman.github.com")
# 2890
# extensions+=("trayIconsReloaded@selfmade.pl")
# 5660
extensions+=("weatherornot@somepaulo.github.io")
# 615
extensions+=("appindicatorsupport@rgcjonas.gmail.com")
# 4928
extensions+=("mprisLabel@moon-0xff.github.com")
# 3843
extensions+=("just-perfection-desktop@just-perfection")
# 5090
extensions+=("space-bar@luchrioh")
# 4548
extensions+=("tactile@lundal.io")

if [ -z ${XDG_SESSION_DESKTOP+x} ] || [ -z ${XDG_CURRENT_DESKTOP+x} ]; then
  echo "XDG_SESSION_DESKTOP or XDG_CURRENT_DESKTOP are unset or empty"
  echo "no desktop running?"
  echo "Aborting!"
  exit 1
elif
  [ "$XDG_SESSION_DESKTOP" == "gnome" ] && [ "$XDG_CURRENT_DESKTOP" == "GNOME" ]
then
  echo "this is a modern gnome desktop"
  echo "continuing..."
else
  echo "this is not a modern gnome desktop"
  echo "Aborting!"
  exit 1
fi

if [ -f /etc/os-release ]; then
  source /etc/os-release
else
  echo "Oops, /etc/os-release not found"
  echo "Aborting"
  exit 1
fi

# install pipx if not found
if ! type -P pipx &>/dev/null; then
  case "$ID" in
  debian)
    if [ "$VERSION_ID" -gt 11 ]; then
      sudo apt install pipx
    else
      echo "only debian 12 or newer has pipx package"
      exit 1
    fi
    ;;
  ubuntu)
    sudo apt install pipx
    ;;
  fedora)
    sudo dnf install pipx
    ;;
  arch)
    sudo pacman -S python-pipx
    ;;
  esac
fi

# install gnome-extensions-cli tool
pipx install gnome-extensions-cli --system-site-packages

# some extensions need extra packages installed
case "$ID" in
debian)
  if [ "$VERSION_ID" -gt 11 ]; then
    if [[ ${extensions[*]} =~ pano@elhan.io ]]; then
      sudo apt install gir1.2-gda-5.0 gir1.2-gsound-1.0
    fi
  else
    echo "this script only support debian 12 or newer"
    exit 1
  fi
  ;;
ubuntu)
  if [[ ${extensions[*]} =~ pano@elhan.io ]]; then
    sudo apt install gir1.2-gda-5.0 gir1.2-gsound-1.0
  fi
  ;;
fedora)
  if [[ ${extensions[*]} =~ pano@elhan.io ]]; then
    sudo dnf install libgda libgda-sqlite
  fi
  ;;
arch)
  if [[ ${extensions[*]} =~ pano@elhan.io ]]; then
    sudo pacman -S libgda6
  fi
  ;;
esac

# finally install the extensions
for extension in "${extensions[@]}"; do
  "$HOME"/.local/bin/gnome-extensions-cli install "$extension"
done

# if we use the dash-to-dock extension, we now turn off 'use keybord shortcuts
# to activate apps' under tab 'Behavior':
if gsettings --schemadir ~/.local/share/gnome-shell/extensions/dash-to-dock@micxgx.gmail.com/schemas/ get org.gnome.shell.extensions.dash-to-dock hot-keys; then
  gsettings --schemadir ~/.local/share/gnome-shell/extensions/dash-to-dock@micxgx.gmail.com/schemas/ set org.gnome.shell.extensions.dash-to-dock hot-keys false
fi

# set favorite apps (for gnome panel or also dash-to-dock!)
if gsettings get org.gnome.shell favorite-apps; then
  gsettings set org.gnome.shell favorite-apps "['firefox.desktop', 'kitty.desktop', 'org.gnome.Nautilus.desktop', 'org.gnome.clocks.desktop', 'org.mozilla.Thunderbird.desktop', 'joplin.desktop', 'chromium.desktop']"
fi
# set animation speed (just-Perfection)
if gsettings --schemadir ~/.local/share/gnome-shell/extensions/just-perfection-desktop@just-perfection/schemas/ get org.gnome.shell.extensions.just-perfection animation; then
  gsettings --schemadir ~/.local/share/gnome-shell/extensions/just-perfection-desktop@just-perfection/schemas/ set org.gnome.shell.extensions.just-perfection animation 2
fi
# space-bar extension
if gsettings --schemadir ~/.local/share/gnome-shell/extensions/space-bar@luchrioh/schemas/ get org.gnome.shell.extensions.space-bar.appearance active-workspace-border-radius; then
  gsettings --schemadir ~/.local/share/gnome-shell/extensions/space-bar@luchrioh/schemas/ set org.gnome.shell.extensions.space-bar.appearance active-workspace-border-radius 4
fi
