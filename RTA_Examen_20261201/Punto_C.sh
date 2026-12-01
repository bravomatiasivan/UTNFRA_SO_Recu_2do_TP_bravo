#!/bin/bash
# PUNTO C 
cd ~/UTNFRA_SO_Examenes/202411/docker
vim web/index.html
cat > Dockerfile << 'DF'
FROM nginx
COPY web /usr/share/nginx/html
DF
sudo lvextend -L +400M /dev/mapper/vg_datos-lv_docker
sudo resize2fs /dev/mapper/vg_datos-lv_docker
docker build -t matiasbravo08/web2-bravo:latest .
docker login -u matiasbravo08
docker push matiasbravo08/web2-bravo:latest
cat > web/file/info.txt << 'FIN'
usuario = Mbravo
ID del usuario = 1002
Hash pass del usuario = $y$j9T$jCSgAR08hOo7kC/oeaZ9E0$boy.vcf6l9O.iHoYWB4pV04iJOS0m/f0Te7IUHqAQb8
FIN
vim docker-compose.yml
docker compose up -d
docker compose ps
curl localhost:81
curl localhost:81/file/info.txt
