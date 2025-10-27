#!/bin/bash
HYPR="Hyprland"
DIR='/home/stef/Pictures/Backgrounds'
BG=$(find "$DIR" -type f \( -iname "*.jpg" -o -iname "*.png" -o -iname "*.gif" \) | shuf -n 1)
ext="${BG##*.}"
killall dunst
swww img $BG --transition-duration 1.2 --transition-step 255 --transition-type outer --transition-pos 0,0 &&
wal -i $BG --saturate 0.7 -n -b 010101 &&
if [ ["$ext" == "png"] ]
	then
		cp $BG /home/stef/Pictures/wal.png
	else 
	
		magick $BG /home/stef/Pictures/wal.png
fi

killall waybar
echo $XDG_CURRENT_DESKTOP
echo $HYPR
#if [ ["$XDG_CURRENT_DESKTOP" == "$HYPR"] ]
	#then
		waybar -c ~/.config/waybar/hyprland/config.jsonc -s ~/.config/waybar/hyprland/style.css &
	#else
#		waybar -c ~/.config/waybar/labwc/wayfire/config-wayfire -s ~/.config/waybar/labwc/wayfire/style.css  &
#fi
dunst > /dev/null &
pywalfox update
