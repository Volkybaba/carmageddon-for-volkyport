#!/bin/bash
# Carmageddon 1 - Dethrace v0.11.0 (shim SDL3) + gptokeyb
# Kol SDL oyun kolu olarak taninmadigi icin gptokeyb ile klavye+fare olur.
# Surus ok tuslarinda (CARMA/DATA/KEYMAP_0.TXT: 46-49 -> LEFT/RIGHT/UP/DOWN).
# Oyun dosyalari: /roms2/ports/Carmageddon/CARMA (GOG)

XDG_DATA_HOME=${XDG_DATA_HOME:-$HOME/.local/share}
if [ -d "/opt/system/Tools/PortMaster/" ]; then
  controlfolder="/opt/system/Tools/PortMaster"
elif [ -d "/opt/tools/PortMaster/" ]; then
  controlfolder="/opt/tools/PortMaster"
elif [ -d "$XDG_DATA_HOME/PortMaster/" ]; then
  controlfolder="$XDG_DATA_HOME/PortMaster"
else
  controlfolder="/roms/ports/PortMaster"
fi

source $controlfolder/control.txt
[ -f "${controlfolder}/mod_${CFW_NAME}.txt" ] && source "${controlfolder}/mod_${CFW_NAME}.txt"
get_controls

GAMEDIR="/roms2/ports/Carmageddon/CARMA"
cd "$GAMEDIR" || exit 1

LOGFILE="/roms2/ports/Carmageddon/dethrace.log"
echo "=== Carmageddon dethrace $(date) ===" > "$LOGFILE"
echo "GAMEDIR=$GAMEDIR CFW=$CFW_NAME" >> "$LOGFILE"

$ESUDO chmod 666 /dev/uinput 2>/dev/null

export SDL_GAMECONTROLLERCONFIG="$sdl_controllerconfig"

$GPTOKEYB "dethrace" -c "$GAMEDIR/dethrace.gptk" &
echo "gptokeyb pid $!" >> "$LOGFILE"
sleep 0.3

./dethrace 2>&1 | tee -a "$LOGFILE"

$ESUDO kill -9 $(pidof gptokeyb) 2>/dev/null
$ESUDO kill -9 $(pidof gptokeyb2) 2>/dev/null
$ESUDO systemctl restart oga_events & >/dev/null 2>&1
printf "\033c" >> /dev/tty0
echo "=== end $(date) ===" >> "$LOGFILE"
