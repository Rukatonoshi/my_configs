## Basic xdg variables
export XDG_RUNTIME_DIR=/run/user/1000/
export XDG_CURRENT_DESKTOP=generic

## This makes gtk portal usable with korgwm
systemctl --user import-environment DISPLAY XAUTHORITY
systemctl --user restart xdg-desktop-portal-gtk

## Tell Java that our WM is non reparenting
# reference: src/java.desktop/unix/classes/sun/awt/X11/XWM.java
export _JAVA_AWT_WM_NONREPARENTING=1

## Some startup commands
flameshot &
xrdb -merge $HOME/.Xresources
xset dpms 0 0 0
xset s off
xsetroot -cursor_name left_ptr
export NO_AT_BRIDGE=1
setxkbmap -layout us,ru -option grp:win_space_toggle,compose:ralt

# Touchpad click as 'tap'
xinput set-prop "SYNA3602:00 0911:5288 Touchpad" "libinput Tapping Enabled" 1

# Default scroll
xinput set-prop "SYNA3602:00 0911:5288 Touchpad" "libinput Natural Scrolling Enabled" 1

## Set background image
feh --bg-fill $HOME/Pictures/sekio_art.jpg

# Start conky
conky &
mattermost-desktop &
pulseaudio --start &

## Execute korgwm(1)
#exec korgwm

export KORGWM_DEBUG=7
export KORGWM_DEBUG_API=1
export KORGWM_DEBUG_PORT=12
if korgwm 2>> /tmp/korgwm.log
then
    echo "korgwm successfully exited"
fi
