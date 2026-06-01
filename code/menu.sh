polybar=/home/kc/.config/polybar
st=/home/kc/.config/st
wallpaper=/home/kc/Pictures/Wallpaper/

list=$(ls .. | grep -vE '^(app|code|run\.sh|\.git)$')

app=$(echo -e "$list" | rofi -dmenu -p "Apperance" -theme /home/kc/Programming/ts/app/config.rasi)

if [ "$app" = "wallpaper" ]; then 
   wall=$(ls "${wallpaper}" | rofi -dmenu -p "Wallpaper" -theme /home/kc/Programming/ts/app/config.rasi)
   echo "${wallpaper}/${wall}" > "$HOME/.cache/current_wallpaper"
   feh --bg-scale ${wallpaper}/${wall}
else 
   list2=$(ls ../$app | grep -vE '^(app|code|run\.sh|\.git)$')
   finalTheme=$(echo -e "$list2" | rofi -dmenu -p "Further" -theme /home/kc/Programming/ts/app/config.rasi)
   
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
