#!/usr/bin/bash

# Color
CR='\e[31m'; CG='\e[32m'; CY='\e[33m'; CB='\e[34m'; NC='\e[m'

# Mensages de estado
OK="[${CG} OK ${NC}]"
INFO="${CB} -> ${NC}"
ERROR="[${CR} ERROR ${NC}]"

if [[ $(command -v wget ) ]]; then
    echo -en "$INFO Descargando wget ..... "
    mkdir -p tmp
    wget -cq "https://github.com/yt-dlp/yt-dlp/releases/latest/download/yt-dlp" -O "tmp/yt-dlp" 2>/dev/null
fi

if [[ $? == 0 ]]; then
    echo -e "$OK"
else 
    echo -e "$ERROR"
    exit 1
fi

# Comprobar si se ejecuta con privilegios
if (( EUID != 0 )); then
    echo -e "$ERROR Ejecute con privilegios de root:"
    echo -e "     ${CG}sudo -e ./install.sh ${NC}\n"
    exit 1
fi


if (( $? == 0 )); then
    echo -en "$INFO Estableciendo permiso de ejecución ..... "
    cp "tmp/yt-dlp" "/usr/bin/yt-dlp"
    chmod a+rx "/usr/bin/yt-dlp"
    echo -e "$OK"
    echo -e "$INFO Asegurece de tener instalado:"
    echo -e "     ${CG}sudo apt install ffmpeg python3 ${NC}\n"
    rm -r tmp
    exit
fi


