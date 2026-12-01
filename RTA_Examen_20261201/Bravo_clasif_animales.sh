#!/bin/bash
# Clasificacion de animales segun habitat
LISTA="$1"
if [ -z "$LISTA" ] || [ ! -f "$LISTA" ]; then
  echo "Uso: $0 <ruta>/Lista_Animales.txt"
  exit 1
fi

FECHA=$(date +%Y%m%d)
mkdir -p /tmp/Animales/{Agua,Tierra/{Mamiferos,Oviparos}}
: > /tmp/animales.txt

while read -r animal habitat; do
  case "$animal" in ""|\#*) continue ;; esac
  habitat="${habitat^^}"
  case "$habitat" in
    TM) destino="/tmp/Animales/Tierra/Mamiferos" ;;
    TO) destino="/tmp/Animales/Tierra/Oviparos" ;;
    AG) destino="/tmp/Animales/Agua" ;;
    *) echo "Habitat desconocido ($habitat) para ($animal), se omite"; continue ;;
  esac
  linea="$FECHA - Animal: $animal - Habitat: $habitat"
  echo "$linea" >> /tmp/animales.txt
  echo "$linea" > "$destino/$animal.txt"
done < <(tr -d '\r' < "$LISTA")
