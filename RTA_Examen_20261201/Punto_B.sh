#!/bin/bash
# PUNTO B 
# El contenido del script esta copiado en Bravo_clasif_animales.sh 
sudo tee /usr/local/bin/Bravo_clasif_animales.sh 
#contenido del script
sudo chmod +x /usr/local/bin/Bravo_clasif_animales.sh
Bravo_clasif_animales.sh ~/UTN-FRA_SO_Examenes/202411/bash_script/Lista_Animales.txt
cat /tmp/animales.txt
tree /tmp/Animales
mkdir -p ~/RTA_Examen_20261201/tmp
cp -r /tmp/Animales ~/RTA_Examen_20261201/tmp/
cp /tmp/animales.txt ~/RTA_Examen_20261201/tmp/
cp /usr/local/bin/Bravo_clasif_animales.sh ~/RTA_Examen_20261201/
tree ~/RTA_Examen_20261201
