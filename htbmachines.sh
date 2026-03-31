#!/bin/bash

#Colours
readonly greenColour="\e[0;32m\033[1m"
readonly endColour="\033[0m\e[0m"
readonly redColour="\e[0;31m\033[1m"
readonly blueColour="\e[0;34m\033[1m"
readonly yellowColour="\e[0;33m\033[1m"
readonly purpleColour="\e[0;35m\033[1m"
readonly turquoiseColour="\e[0;36m\033[1m"
readonly grayColour="\e[0;37m\033[1m"

function ctrl_c() {
  echo -e "\n\n${redColour}[!] Saliendo...${endColour} 👋\n"
  tput cnorm && exit 1
}

# Ctrl + c
trap ctrl_c INT

# Variable globales
readonly main_url="https://htbmachines.github.io/bundle.js"

function helpPanel() {
  echo -e "${yellowColour}[+]${endColour}${grayColour} Opciones:${endColour}"
  echo -e "\t ${purpleColour}-u${endColour} -> ${grayColour}Actualizar los archivos necesarios${endColour}"
  echo -e "\t ${purpleColour}-m${endColour} -> ${grayColour}Buscar una maquina por su nombre${endColour}"
  echo -e "\t ${purpleColour}-i${endColour} -> ${grayColour}Buscar una maquina por IP${endColour}"
  echo -e "\t ${purpleColour}-y${endColour} -> ${grayColour}Buscar por link de resolución de la máquina${endColour}"
  echo -e "\t ${purpleColour}-o${endColour} -> ${grayColour}Buscar máquina por sistema operativo${endColour}"
  echo -e "\t ${purpleColour}-s${endColour} -> ${grayColour}Buscar por skill${endColour}"
  echo -e "\t ${purpleColour}-d${endColour} -> ${grayColour}Buscar por la dificultad de la máquina${endColour} {Fácil, Media, Difícil, Insane}"
  echo -e "\t ${purpleColour}-h${endColour} -> ${grayColour}Mostrar este panel de ayuda${endColour}\n"
}

function updateFiles() {
  if [ ! -f bundle.js ]; then
    # ocultar el cursor mientras se descargan los archivos
    tput civis
    # Descargar el archivo bundle.js desde la url principal y guardarlo en el directorio actual
    echo -e "${yellowColour}[+]${endColour} ${greenColour}Descargando el archivos necesarios...${endColour}"
    curl -s $main_url >bundle.js
    js-beautify bundle.js | sponge bundle.js
    echo -e "${yellowColour}[+]${endColour} ${greenColour}Todos los archivos han sido descargados.${endColour}"
    # mostrar el cursor
    tput cnorm
  else
    tput civis
    echo -e "${yellowColour}[+]${endColour} ${greenColour}Validando si hay actualizaciones pendientes...${endColour}"

    curl -s $main_url >bundle_temp.js
    js-beautify bundle_temp.js | sponge bundle_temp.js

    md5_temp_value=$(md5sum bundle_temp.js | awk '{print $1}')
    md5_original_value=$(md5sum bundle.js | awk '{print $1}')

    if [ "$md5_temp_value" == "$md5_original_value" ]; then
      echo -e "${yellowColour}[+]${endColour} ${greenColour}Sin actualizaciones.${endColour}"
      rm bundle_temp.js
    else
      echo -e "${yellowColour}[⬇️]${endColour} ${greenColour}Hay actualizaciones${endColour}"
      sleep 1
      echo -e "${yellowColour}[󰚰]${endColour} ${greenColour}Trabajando en las actualizaciones...${endColour}"
      rm bundle.js && mv bundle_temp.js bundle.js
      sleep 2
      echo -e "${yellowColour}[+]${endColour} ${greenColour}Actualizaciones aplicadas.  ${endColour}"
    fi
    tput cnorm
  fi
}

function searchMachine() {
  machineName="$1"

  echo -e "\n${yellowColour}[+]${endColour} ${grayColour}Listando la máquina${endColour} ${blueColour}$machineName${endColour}:\n"
  cat bundle.js | awk "/name: \"$machineName\"/,/resuelta:/" | grep -vE "id:|sku:|resuelta:" | tr -d '"' | sed 's/^ *//' | sed 's/:/ ->/'
}

function searchIP() {
  ipAddress="$1"

  echo -e "\n${yellowColour}[+]${endColour} ${grayColour}Buscando la máquina con la IP${endColour} ${blueColour}$ipAddress${endColour}...\n"
  machineName="$(cat bundle.js | grep "ip: \"$ipAddress\"" -B 3 | grep "name:" | awk 'NF{print $NF}' | tr -d '"' | tr -d ',')"
  sleep 2

  if [ -z "$machineName" ]; then
    machineName="Unknown"
  fi
  echo -e "\n${yellowColour}[+]${endColour} ${grayColour}La máquina correspondiente a la IP${endColour} ${blueColour}$ipAddress${endColour} ${grayColour}es:${endColour} ${purpleColour}$machineName${endColour}\n"
}

function searchLink() {
  machineName="$1"

  echo -e "\n${yellowColour}[+]${endColour} ${grayColour}Obteniendo el link de la máquina${endColour} ${blueColour}$machineName${endColour}...\n"
  sleep 1
  cat bundle.js | awk "/name: \"$machineName\"/,/resuelta:/" | grep -vE "id:|sku:|resuelta:" | tr -d '"' | sed 's/^ *//' | sed 's/:/ ->/' | grep youtube | awk 'NF{print $NF}' | tr -d ','

  echo -e "\n${yellowColour}[+]${endColour} ${grayColour}Link de la máquina ${endColour}${purpleColour}$machineName${endColour}${grayColour} obtenida correctamente.${endColour}\n"
}

function searchDificult() {
  dificult="$1"

  echo -e "\n${yellowColour}[+]${endColour} ${grayColour}Obteniendo las máquinas con la dificultad: ${endColour} ${blueColour}$dificult${endColour}...\n"
  sleep 1
  echo -e "${turquoiseColour}$(cat bundle.js | grep "dificultad: \"$dificult\"" -B 5 | grep name | awk 'NF{print $NF}' | tr -d '"' | tr -d ',' | column)${endColour}"

  echo -e "\n${yellowColour}[+]${endColour} ${grayColour}Las máquinas con la ${endColour}${purpleColour}$dificult${endColour}${grayColour} fueron obtenidas correctamente.${endColour}\n"
}

function searchOS() {
  system="$1"

  echo -e "${turquoiseColour}$(cat bundle.js | grep "so: \"$system\"" -B 5 | grep "name: " | awk 'NF{print $NF}' | tr -d ',' | tr -d '"' | column)${endColour}"
}

function getOsDificultyMachines() {
  dificult="$1"
  system="$2"

  echo -e "\n${yellowColour}[+]${endColour} ${grayColour}Obteniendo las máquinas con la dificultad ${endColour}${blueColour}$dificult${endColour}${grayColour} y el sistema operativo ${endColour}${blueColour}$system${endColour}${grayColour}...${endColour}\n"
  sleep 1
  echo -e "${turquoiseColour}$(cat bundle.js | grep "dificultad: \"$dificult\"" -B 5 | grep "so: \"$system\"" -C 5 | grep "name: " | awk 'NF{print $NF}' | tr -d ',' | tr -d '"' | column)${endColour}"

  echo -e "\n${yellowColour}[+]${endColour} ${grayColour}Las máquinas con la dificultad ${endColour}${purpleColour}$dificult${endColour}${grayColour} y el sistema operativo ${endColour}${purpleColour}$system${endColour}${grayColour} fueron obtenidas correctamente.${endColour}\n"
}

searchSkill() {
  skill="$1"

  echo -e "$(cat bundle.js | grep "skills: " -B 6 | grep "$skill" -i -B 6 | grep "name: " | awk 'NF{print $NF}' | tr -d '"' | tr -d ',' | column)"

}

# indicadores
declare -i parameter_counter=0 # contador de parametros

# Chivatos
declare -i chivato_dificulty=0
declare -i chivato_system=0

# agregamos los parametrso m y h para mostrar el menu de ayuda
# m para mostrar el menu de maquinas
# h para mostrar el menu de ayuda
# arg para almacenar el valor del parametro
while getopts "m:ui:y:d:o:s:h" arg; do
  case $arg in
  m)
    machineName=$OPTARG
    ((parameter_counter += 1))
    ;;
  u) ((parameter_counter += 2)) ;;
  i)
    ipAddress=$OPTARG
    ((parameter_counter += 3))
    ;;
  y)
    machineName=$OPTARG
    ((parameter_counter += 4))
    ;;
  d)
    dificult=$OPTARG
    chivato_dificulty=1
    ((parameter_counter += 5))
    ;;
  o)
    system=$OPTARG
    chivato_system=1
    ((parameter_counter += 6))
    ;;
  s)
    skill=$OPTARG
    ((parameter_counter += 7))
    ;;
  h)
    helpPanel
    exit 0
    ;; # mostrar el menu de ayuda
  *)   # opcion invalida
    echo -e "\n${redColour}[!] opcion invalida. \nusa -h para ver el menu de ayuda.${endColour}\n"
    exit 1
    ;;
  esac
done

if [ $parameter_counter -eq 1 ]; then
  searchMachine "$machineName"
elif [ $parameter_counter -eq 2 ]; then
  updateFiles
elif [ $parameter_counter -eq 3 ]; then
  searchIP "$ipAddress"
elif [ $parameter_counter -eq 4 ]; then
  searchLink "$machineName"
elif [ $parameter_counter -eq 5 ]; then
  searchDificult "$dificult"
elif [ $parameter_counter -eq 6 ]; then
  searchOS "$system"
elif [ $parameter_counter -eq 7 ]; then
  searchSkill "$skill"
elif [ $chivato_dificulty -eq 1 ] && [ $chivato_system -eq 1 ]; then
  getOsDificultyMachines "$dificult" "$system"
else
  helpPanel
fi
