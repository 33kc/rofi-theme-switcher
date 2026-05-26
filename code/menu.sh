#!/bin/bash

polybar=/home/kc/.config/polybar
st=/home/kc/.config/st
wallpaper=/home/kc/Pictures/Wallpaper/

list=$(ls ..)

app=$(echo -e "$list" | rofi -dmenu -p "Apperance" -theme-str '@import "/home/kc/.config/rofi/colors/catppuccin.rasi"')

if [ "$app" = "wallpaper" ]; then 
   wall=$(ls "${wallpaper}" | rofi -dmenu -p "Wallpaper")
   feh --bg-scale ${wallpaper}/${wall}
else 
   list2=$(ls ../$app)
   finalTheme=$(echo -e "$list2" | rofi -dmenu -p "Furthur" -theme-str '@import "/home/kc/.config/rofi/colors/catppuccin.rasi"')
   
   if [ "$app" = "polybar" ]; then 
       cp /home/kc/Programming/ts/polybar/${finalTheme}/colors.ini ${polybar}/configs
       ${polybar}/scripts/launch.sh ; 
   elif [ "$app" = "st" ]; then
       cp /home/kc/Programming/ts/st/${finalTheme}/config.def.h ${st}
       rm ${st}/config.h ${st}/st 
       cd ${st} ; sudo make uninstall clean install
       cd /home/kc
   fi 
fi

