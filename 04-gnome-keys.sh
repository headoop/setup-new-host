#!/usr/bin/bash

# backup current dconf settings:
if [[ -d $HOME/Dateien/backups ]]; then
  backup_file="$HOME/Dateien/backups/dconf-backup-$(date '+%Y-%m-%d-%H-%M-%S').txt"
else
  backup_file="$HOME/dconf-backup-$(date '+%Y-%m-%d-%H-%M-%S').txt"
fi
if [[ -f "$backup_file" ]]; then
  echo "backup exists"
  exit
else
  echo "make backup $backup_file"
  dconf dump / >"$backup_file"
  echo "backed up to: $backup_file"
fi

if [ -f /etc/os-release ]; then
  ID=$(grep ^ID= /etc/os-release)
  ID=${ID##ID=}
  if [ -z "$ID" ]; then
    echo "ID not found or could not read /etc/os-release"
    echo "Aborting"
    exit 1
  fi
fi

# locale
echo "set locale: de_DE.UTF-8"
gsettings set org.gnome.system.locale region 'de_DE.UTF-8'
# gtk file chooser and nautilus: sort dirs before files
echo "gtk file chooser and nautilus: sort dirs before files"
gsettings set org.gtk.Settings.FileChooser sort-directories-first true
# and for gtk4 (Gnome 42)
echo "and for gtk4 (Gnome 42)"
gsettings set org.gtk.gtk4.Settings.FileChooser sort-directories-first true

# wallpaper
echo "set wallpaper"
gsettings set org.gnome.desktop.background picture-uri "'/usr/share/backgrounds/gnome/ring-l.jxl'"

# nautilus default folder viewer
echo "nautilus default folder viewer: list-view"
gsettings set org.gnome.nautilus.preferences default-folder-viewer 'list-view'
# nautilus show create-link
echo "nautilus show create-link: true"
gsettings set org.gnome.nautilus.preferences show-create-link true
# nautilus show delete-permanently
echo "nautilus show delete-permanently: true"
gsettings set org.gnome.nautilus.preferences show-delete-permanently true
# nautilus: default zoom level
echo "nautilus: default zoom level: large"
gsettings set org.gnome.nautilus.icon-view default-zoom-level 'large'

# close window (default: Alt+F4)
echo "close window: Super+q"
gsettings set org.gnome.desktop.wm.keybindings close "['<Super>q']"

# open Gnome settings with Super+c
echo "open gnome settings: Super+c"
gsettings set org.gnome.settings-daemon.plugins.media-keys control-center "['<Super>c']"
gsettings set org.gnome.settings-daemon.plugins.media-keys control-center-static "['<Super>c']"

# input sources
echo "make capslock a ctrl key"
gsettings set org.gnome.desktop.input-sources xkb-options "['caps:ctrl_modifier']"
echo "input sources: de and us keyboard layout"
gsettings set org.gnome.desktop.input-sources sources "[('xkb', 'de'), ('xkb', 'us')]"

# set volue steps
echo "set volume steps to 2 percent"
gsettings set org.gnome.settings-daemon.plugins.media-keys volume-step 2
# volume down
# gsettings set org.gnome.settings-daemon.plugins.media-keys volume-down-quiet-static "['XF86AudioLowerVolume', '<Alt><Ctrl>XF86AudioLowerVolume']"
# gsettings set org.gnome.settings-daemon.plugins.media-keys volume-down-quiet "['<Alt>XF86AudioLowerVolume', '<Ctrl>XF86AudioLowerVolume']"
# volume up
# gsettings set org.gnome.settings-daemon.plugins.media-keys volume-up-quiet-static ['XF86AudioRaiseVolume', '<Alt><Ctrl>XF86AudioRaiseVolume']
# gsettings set org.gnome.settings-daemon.plugins.media-keys volume-up-static ['<Alt>XF86AudioRaiseVolume', '<Ctrl>XF86AudioRaiseVolume']
# volume mute
# gsettings set org.gnome.settings-daemon.plugins.media-keys volume-mute-quiet-static "['XF86AudioMute']"
# gsettings set org.gnome.settings-daemon.plugins.media-keys volume-mute-static "['<Alt>XF86AudioMute']"

# clock show weekday
echo "clock show weekday: true"
gsettings set org.gnome.desktop.interface clock-show-weekday true

# font aliasing
echo "font aliasing: rgba (only for LCD)"
gsettings set org.gnome.desktop.interface font-antialiasing 'rgba'

# num-lock state
echo "num-lock state: true"
gsettings set org.gnome.desktop.peripherals.keyboard numlock-state true

# privacy
echo "remove old temp-files: true"
gsettings set org.gnome.desktop.privacy remove-old-temp-files true
echo "remove old trash-files: true"
gsettings set org.gnome.desktop.privacy remove-old-trash-files true
# lock screen when screensaver is avtivated
if [ "$(hostnamectl --static)" == jazz ]; then
  echo "screen lock when screen saver (only on jazz): false"
  gsettings set org.gnome.desktop.screensaver lock-enabled false
fi

# pgp keyservers
echo "pgp keyservers: add keyserver.ubuntu.com"
gsettings set org.gnome.crypto.pgp keyservers "['ldap://keyserver.pgp.com', 'hkps://keys.openpgp.org', 'hkps://keyserver.ubuntu.com']"

# Tracker3
echo "tracker: enable stemmer: true"
gsettings set org.freedesktop.Tracker3.FTS enable-stemmer true

# Gnome Weather
echo "Gnome Weather (at top panel): set automatic location: true"
gsettings set org.gnome.shell.weather automatic-location true
echo "Gnome Weather (application)"
gsettings set org.gnome.Weather locations "[<(uint32 2, <('Hamburg', 'EDDH', true, [(0.93607824966852793, 0.17453292519943295)], [(0.93462381444296339, 0.17453292519943295)])>)>]"

# Clocks
echo "Clocks: set some world clocks: London, New York, Los Angeles"
gsettings set org.gnome.clocks world-clocks "[{'location': <(uint32 2, <('Los Angeles', 'KCQT', true, [(0.59370283970450188, -2.0644336110828618)], [(0.59432360095955872, -2.063741622941031)])>)>}, {'location': <(uint32 2, <('New York', 'KNYC', true, [(0.71180344078725644, -1.2909618758762367)], [(0.71059804659265924, -1.2916478949920254)])>)>}, {'location': <(uint32 2, <('London', 'EGWU', true, [(0.89971722940307675, -0.007272211034407213)], [(0.89884456477707964, -0.0020362232784242244)])>)>}]"

# EasyTAG
if gsettings get org.gnome.EasyTAG default-path &>/dev/null; then
  echo "EasyTAG: default path '/home/cs/Musik'"
  gsettings set org.gnome.EasyTAG default-path "b'/home/cs/Musik'"
  echo "EasyTAG: sort mode: ascending-track-number"
  gsettings set org.gnome.EasyTAG sort-mode 'ascending-track-number'
fi

# extensions settings
# search-light
if gsettings --schemadir ~/.local/share/gnome-shell/extensions/search-light@icedman.github.com/schemas/ get org.gnome.shell.extensions.search-light shortcut-search &>/dev/null; then
  echo "extension:search-light"
  echo "switch input-source: Super+k, Shift+Super+k"
  gsettings set org.gnome.desktop.wm.keybindings switch-input-source "['<Super>k']"
  gsettings set org.gnome.desktop.wm.keybindings switch-input-source-backward "['<Shift><Super>k']"
  echo "extension: search-light: Super+Space"
  gsettings --schemadir ~/.local/share/gnome-shell/extensions/search-light@icedman.github.com/schemas/ set org.gnome.shell.extensions.search-light shortcut-search "['<Super>space']"
fi

# pano
if gsettings --schemadir ~/.local/share/gnome-shell/extensions/pano@elhan.io/schemas/ get org.gnome.shell.extensions.pano global-shortcut &>/dev/null; then
  echo "extension: pano"
  # Super+v is used by toggle-message-tray, so change it here
  echo "toggle message-tray: Shift+Super+v"
  gsettings set org.gnome.shell.keybindings toggle-message-tray "['<Shift><Super>v']"
  # and use Super+v to open pano
  echo "pano: open pano: Super+v"
  gsettings --schemadir ~/.local/share/gnome-shell/extensions/pano@elhan.io/schemas/ set org.gnome.shell.extensions.pano global-shortcut "['<Super>v']"
  gsettings --schemadir ~/.local/share/gnome-shell/extensions/pano@elhan.io/schemas/ set org.gnome.shell.extensions.pano history-length 20
  gsettings --schemadir ~/.local/share/gnome-shell/extensions/pano@elhan.io/schemas/ set org.gnome.shell.extensions.pano session-only-mode true
fi

# SWITCH WORKPLACE
#
# for workspace switching and moving apps around, we wanna have 10 fixed workspaces
echo "for workspace switching and moving apps around, we wanna have 10 fixed workspaces"
gsettings set org.gnome.mutter dynamic-workspaces false
gsettings set org.gnome.desktop.wm.preferences num-workspaces 10
# if we use the dash-to-dock extension, we now turn off 'use keybord shortcuts
# to activate apps' under tab 'Behavior':
if gsettings --schemadir ~/.local/share/gnome-shell/extensions/dash-to-dock@micxgx.gmail.com/schemas/ get org.gnome.shell.extensions.dash-to-dock hot-keys &>/dev/null; then
  echo "disable dash-to-dock hot-keys and change some more settings"
  gsettings --schemadir ~/.local/share/gnome-shell/extensions/dash-to-dock@micxgx.gmail.com/schemas/ set org.gnome.shell.extensions.dash-to-dock hot-keys false
  gsettings --schemadir ~/.local/share/gnome-shell/extensions/dash-to-dock@micxgx.gmail.com/schemas/ set org.gnome.shell.extensions.dash-to-dock custom-theme-shrink true
  gsettings --schemadir ~/.local/share/gnome-shell/extensions/dash-to-dock@micxgx.gmail.com/schemas/ set org.gnome.shell.extensions.dash-to-dock show-mounts false
  gsettings --schemadir ~/.local/share/gnome-shell/extensions/dash-to-dock@micxgx.gmail.com/schemas/ set org.gnome.shell.extensions.dash-to-dock show-trash false
fi

# and unset these, too. we'll use them for workspace switching
echo "unset switch-to-application key bindings"
gsettings set org.gnome.shell.keybindings switch-to-application-1 "[]" # Default "['<Super>1']"
gsettings set org.gnome.shell.keybindings switch-to-application-2 "[]" # Default "['<Super>2']"
gsettings set org.gnome.shell.keybindings switch-to-application-3 "[]" # Default "['<Super>3']"
gsettings set org.gnome.shell.keybindings switch-to-application-4 "[]" # Default "['<Super>4']"
gsettings set org.gnome.shell.keybindings switch-to-application-5 "[]" # Default "['<Super>5']"
gsettings set org.gnome.shell.keybindings switch-to-application-6 "[]" # Default "['<Super>6']"
gsettings set org.gnome.shell.keybindings switch-to-application-7 "[]" # Default "['<Super>7']"
gsettings set org.gnome.shell.keybindings switch-to-application-8 "[]" # Default "['<Super>8']"
gsettings set org.gnome.shell.keybindings switch-to-application-9 "[]" # Default "['<Super>9']"
# switch to workspace 1 (default: ['<Super>Home'])
echo "switch-to-workspace: Super+[1-0]"
gsettings set org.gnome.desktop.wm.keybindings switch-to-workspace-1 "['<Super>1']"
# (default: [])
gsettings set org.gnome.desktop.wm.keybindings switch-to-workspace-2 "['<Super>2']"
gsettings set org.gnome.desktop.wm.keybindings switch-to-workspace-3 "['<Super>3']"
gsettings set org.gnome.desktop.wm.keybindings switch-to-workspace-4 "['<Super>4']"
gsettings set org.gnome.desktop.wm.keybindings switch-to-workspace-5 "['<Super>5']"
gsettings set org.gnome.desktop.wm.keybindings switch-to-workspace-6 "['<Super>6']"
gsettings set org.gnome.desktop.wm.keybindings switch-to-workspace-7 "['<Super>7']"
gsettings set org.gnome.desktop.wm.keybindings switch-to-workspace-8 "['<Super>8']"
gsettings set org.gnome.desktop.wm.keybindings switch-to-workspace-9 "['<Super>9']"
gsettings set org.gnome.desktop.wm.keybindings switch-to-workspace-10 "['<Super>0']"
echo "switch-to-workspace-left: Ctrl+Super+left"
# switch to desktop left (default: ['<Super>Page_Up', '<Super><Alt>Left', '<Control><Alt>Left'])
gsettings set org.gnome.desktop.wm.keybindings switch-to-workspace-left "['<Control><Super>Left']"
echo "switch-to-workspace-right: Ctrl+Super+right"
# switch to desktop right (default: ['<Super>Page_Down', '<Super><Alt>Right', '<Control><Alt>Right'])
gsettings set org.gnome.desktop.wm.keybindings switch-to-workspace-right "['<Control><Super>Right']"

# MOVE APPLICATION TO WORKSPACE
#
# unset move-to-monitor-left, need this keys for move-to-workspace-*
echo "unset move-to-monitor-left/right"
gsettings set org.gnome.desktop.wm.keybindings move-to-monitor-left "[]"
gsettings set org.gnome.desktop.wm.keybindings move-to-monitor-right "[]"
# move window to workspace left (default: ['<Super><Shift>Page_Up', '<Super><Shift><Alt>Left', '<Control><Shift><Alt>Left'])
echo "move-to-workspace left/right: Shift+Super+left/right"
gsettings set org.gnome.desktop.wm.keybindings move-to-workspace-left "['<Shift><Super>Left']"
# move window to workspace right (default: ['<Super><Shift>Page_Down', '<Super><Shift><Alt>Right', '<Control><Shift><Alt>Right'])
gsettings set org.gnome.desktop.wm.keybindings move-to-workspace-right "['<Shift><Super>Right']"
# move focussed window to other workspace
echo "move to workspace-<num>: Shift+Super+[1-0]"
gsettings set org.gnome.desktop.wm.keybindings move-to-workspace-1 "['<Shift><Super>1']"
gsettings set org.gnome.desktop.wm.keybindings move-to-workspace-2 "['<Shift><Super>2']"
gsettings set org.gnome.desktop.wm.keybindings move-to-workspace-3 "['<Shift><Super>3']"
gsettings set org.gnome.desktop.wm.keybindings move-to-workspace-4 "['<Shift><Super>4']"
gsettings set org.gnome.desktop.wm.keybindings move-to-workspace-5 "['<Shift><Super>5']"
gsettings set org.gnome.desktop.wm.keybindings move-to-workspace-6 "['<Shift><Super>6']"
gsettings set org.gnome.desktop.wm.keybindings move-to-workspace-7 "['<Shift><Super>7']"
gsettings set org.gnome.desktop.wm.keybindings move-to-workspace-8 "['<Shift><Super>8']"
gsettings set org.gnome.desktop.wm.keybindings move-to-workspace-9 "['<Shift><Super>9']"
gsettings set org.gnome.desktop.wm.keybindings move-to-workspace-10 "['<Shift><Super>0']"

# CUSTOM  KEYBINDINGS
#
# add five folders for custom key bindings
# empty custom keys at first
# TODO:
# strip quotes:
# var1=$(gsettings get  org.gnome.settings-daemon.plugins.media-keys.custom-keybinding:/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom0/ name)
# var1=$(sed -e "s/^'//" -e "s/'$//" <<<"$var1")
echo "empty custom key bindings"
gsettings reset org.gnome.settings-daemon.plugins.media-keys custom-keybindings
for i in 0 1 2 3 4 5 6 7 8 9; do
  gsettings reset org.gnome.settings-daemon.plugins.media-keys.custom-keybinding:/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom"$i"/ name
  gsettings reset org.gnome.settings-daemon.plugins.media-keys.custom-keybinding:/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom"$i"/ command
  gsettings reset org.gnome.settings-daemon.plugins.media-keys.custom-keybinding:/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom"$i"/ binding
done
# then add five folders for custom key bindings
echo "add custom key bindings"
gsettings set org.gnome.settings-daemon.plugins.media-keys custom-keybindings "['/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom0/', '/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom1/', '/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom2/', '/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom3/', '/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom4/', '/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom5/', '/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom6/', '/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom7/', '/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom8/']"

# Keybind 0
# start kitty terminal with Super+Enter
echo "custom keybind kitty: Super+Enter"
gsettings set org.gnome.settings-daemon.plugins.media-keys.custom-keybinding:/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom0/ binding "<Super>Return"
gsettings set org.gnome.settings-daemon.plugins.media-keys.custom-keybinding:/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom0/ command "kitty"
gsettings set org.gnome.settings-daemon.plugins.media-keys.custom-keybinding:/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom0/ name "Terminal"

# Keybind 1
# open firefox with Shift+Super+Enter
echo "custom keybind Firefox: Shift+Super+Enter"
gsettings set org.gnome.settings-daemon.plugins.media-keys.custom-keybinding:/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom1/ binding "<Shift><Super>Return"
gsettings set org.gnome.settings-daemon.plugins.media-keys.custom-keybinding:/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom1/ command "firefox"
# if [ "$ID" == "arch" ]; then
#     echo "custom keybind Google Chrome: Shift+Super+Enter"
#     gsettings set org.gnome.settings-daemon.plugins.media-keys.custom-keybinding:/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom1/ command "google-chrome-stable"
# else
#     # echo "custom keybind Firefox: Shift+Super+Enter"
#     gsettings set org.gnome.settings-daemon.plugins.media-keys.custom-keybinding:/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom1/ command "firefox"
# fi
gsettings set org.gnome.settings-daemon.plugins.media-keys.custom-keybinding:/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom1/ name "Browser"

# Keybind 2
# open thunderbird with Ctrl+Super+Enter
echo "custom keybind thunderbird: Ctrl+Super+Enter"
gsettings set org.gnome.settings-daemon.plugins.media-keys.custom-keybinding:/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom2/ binding "<Control><Super>Return"
gsettings set org.gnome.settings-daemon.plugins.media-keys.custom-keybinding:/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom2/ command "thunderbird"
gsettings set org.gnome.settings-daemon.plugins.media-keys.custom-keybinding:/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom2/ name "Mail"

# Keybind 3
# open nautilus with Super+f
echo "custom keybind nautilus: Super+f"
gsettings set org.gnome.settings-daemon.plugins.media-keys.custom-keybinding:/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom3/ binding "<Super>f"
gsettings set org.gnome.settings-daemon.plugins.media-keys.custom-keybinding:/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom3/ command "nautilus"
gsettings set org.gnome.settings-daemon.plugins.media-keys.custom-keybinding:/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom3/ name "Files"

# Keybind 4
# start music.sh with Super+F9
echo "custom keybind music.sh: Super+F9"
gsettings set org.gnome.settings-daemon.plugins.media-keys.custom-keybinding:/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom4/ binding "<Super>F9"
gsettings set org.gnome.settings-daemon.plugins.media-keys.custom-keybinding:/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom4/ command "/home/cs/.local/bin/music.sh"
gsettings set org.gnome.settings-daemon.plugins.media-keys.custom-keybinding:/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom4/ name "music_sh"

# Keybind 5
echo "custom keybind system suspend: Super+s"
# gsettings set org.gnome.shell.keybindings toggle-overview "[]" # default Super+s
gsettings set org.gnome.settings-daemon.plugins.media-keys.custom-keybinding:/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom5/ binding "<Super><Shift>s"
gsettings set org.gnome.settings-daemon.plugins.media-keys.custom-keybinding:/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom5/ command "systemctl suspend"
gsettings set org.gnome.settings-daemon.plugins.media-keys.custom-keybinding:/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom5/ name "system suspend"

# Keybind 6
echo "custom keybind sound out is speaker: Ctrl+Alt+l"
gsettings set org.gnome.settings-daemon.plugins.media-keys.custom-keybinding:/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom6/ binding "<Control><Alt>l"
gsettings set org.gnome.settings-daemon.plugins.media-keys.custom-keybinding:/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom6/ command "pactl set-default-sink alsa_output.pci-0000_14_00.6.analog-stereo"
gsettings set org.gnome.settings-daemon.plugins.media-keys.custom-keybinding:/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom6/ name "Lautsprecher"

# Keybind 7
echo "custom keybind sound out is headphone: Ctrl+Alt+k"
gsettings set org.gnome.settings-daemon.plugins.media-keys.custom-keybinding:/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom7/ binding "<Control><Alt>k"
gsettings set org.gnome.settings-daemon.plugins.media-keys.custom-keybinding:/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom7/ command "pactl set-default-sink alsa_output.usb-Sennheiser_Sennheiser_PC_8.2_USB_A002900200111439-00.analog-stereo"
gsettings set org.gnome.settings-daemon.plugins.media-keys.custom-keybinding:/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom7/ name "Kopfhörer"

# Keybind 8
echo "custom keybind start Joplin: XF86HomePage"
gsettings set org.gnome.settings-daemon.plugins.media-keys.custom-keybinding:/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom8/ binding "XF86HomePage"
gsettings set org.gnome.settings-daemon.plugins.media-keys.custom-keybinding:/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom8/ command "joplin-desktop"
gsettings set org.gnome.settings-daemon.plugins.media-keys.custom-keybinding:/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom8/ name "Joplin"
