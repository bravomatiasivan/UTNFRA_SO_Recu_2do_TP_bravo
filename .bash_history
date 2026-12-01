whoami
sudo apt update
sudo apt install git
git clone https://github.com/upszot/UTN-FRA_SO_Examenes.git
./UTN-FRA_SO_Examenes/202411/script_Precondicion.sh
ls -l
ls -l UTN-FRA_SO_Examenes/
cd UTN-FRA_SO_Examenes/
ls -l
ls -la
ls 202407_Recu/
ls -l 202311_Recu/
ls -l 202406_Recu/
cd ..
ls -l
rmdir -rf UTN-FRA_SO_Examenes/
rm -rf UTN-FRA_SO_Examenes/
ls -l
git clone https://github.com/sofiasartori/UTN-FRA_SO_Examenes.git
ls -l
cd UTN-FRA_SO_Examenes/
ls -l
./UTN-FRA_SO_Examenes/202411/script_Precondicion.sh
ls -l 202411/
cd ..
./UTN-FRA_SO_Examenes/202411/script_Precondicion.sh
source  ~/.bashrc
history -a
sudo apt install tree
sudo apt install wget gpg
UBUNTU_CODENAME=jammy
KEY=0x6125E2A8C77F2818FB7BD15B93C4A3FD7BB9C367
wget -O- "https://keyserver.ubuntu.com/pks/lookup?fingerprint=on&op=get&search=$KEY"  | sudo gpg --dearmour -o /usr/share/keyrings/ansible-archive-keyring.gpg
echo "deb [signed-by=/usr/share/keyrings/ansible-archive-keyring.gpg] \
http://ppa.launchpad.net/ansible/ansible/ubuntu $UBUNTU_CODENAME main" q
echo "deb [signed-by=/usr/share/keyrings/ansible-archive-keyring.gpg] \
http://ppa.launchpad.net/ansible/ansible/ubuntu $UBUNTU_CODENAME main"  | sudo tee /etc/apt/sources.list.d/ansible.lis
sudo apt update && sudo apt install ansible
ansible --version
sudo apt-get update
sudo apt-get install ca-certificates curl
sudo install -m 0755 -d /etc/apt/keyrings
sudo curl -fsSL https://download.docker.com/linux/ubuntu/gpg -o /etc/apt/keyrings/docker.asc
sudo chmod a+r /etc/apt/keyrings/docker.asc
echo  "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.asc] \
 https://download.docker.com/linux/ubuntu \ $(. /etc/os-release && echo "$VERSION_CODENAME") stable" |  sudo tee /etc/apt/sources.list.d/docker.list > /dev/null
sudo apt-get update
sudo apt-get install docker-ce docker-ce-cli containerd.io  docker-buildx-plugin dock
sudo systemctl status docker
system ctl status docker
systemctl status docker
# Add Docker's official GPG key:
sudo apt update
sudo apt install ca-certificates curl
sudo install -m 0755 -d /etc/apt/keyrings
sudo curl -fsSL https://download.docker.com/linux/ubuntu/gpg -o /etc/apt/keyrings/docker.asc
sudo chmod a+r /etc/apt/keyrings/docker.asc
# Add the repository to Apt sources:
sudo tee /etc/apt/sources.list.d/docker.sources <<EOF
Types: deb
URIs: https://download.docker.com/linux/ubuntu
Suites: $(. /etc/os-release && echo "${UBUNTU_CODENAME:-$VERSION_CODENAME}")
Components: stable
Architectures: $(dpkg --print-architecture)
Signed-By: /etc/apt/keyrings/docker.asc
EOF

sudo apt update
sudo apt install docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin
sudo docker run hello-world
sudo systemctl status docker
sudo docker run hello-world
sudo usermod -a -G docker Mbravo 
groups
sudo su - Vagrant
groups
sudo fdisk -l
sudo fdisk /dev/sdc << EOF
n
p
1

+512M
t
82
n
p
2

+1G
t
2
8e
w
EOF

sudo fdisk /dev/sdd << EOF
n
p
1


t
8e
w
EOF

sudo fdisk -l /dev/sdc
sudo fdisk -l /dev/sdd
free -h
sudo mkswap /dev/sdc1
sudo swapon /dev/sdc1
free -h
swapon -s
sudo wipefs -a /dev/sdc2
sudo wipefs -a /dev/sdc1
sudo wipefs -a /dev/sds1
sudo wipefs -a /dev/sdd1
sudo pvcreate /dev/sdc2 /dev/sdd1
sudo pvs
sudo vgcreate vg_datos /dev/sdc2 /dev/sdd1
sudo vgs
sudo lvcreate -L 10M vg_datos -n lv_docker
sudo lvcreate -L 1.5G vg_datos -n lv_multimedia
ls -l
cd RTA_Examen_20261201/
ls -l
cat Punto_A.sh 
cd ..
cd RTA_Examen_20261201/
vim Punto_A.sh 
cd ..
free -h
sweapon -s
swapon -s
sudo vgs
sudo lvcreate -L 10M vg_datos -n lv_docker
sudo lvcreate -L 1.5G vg_datos -n lv_multimedia
sudo lvs
sudo mkfs.ext4 /dev/mapper/vg_datos-lv_docker
sudo mkfs.ext4 /dev/mapper/vg_datos-lv_multimedia
sudo mkdir -p /Multimedia
sudo mount /dev/mapper/vg_datos-lv_multimedia /Multimedia
sudo mount /dev/mapper/vg_datos-lv_docker /var/lib/docker
df -h
sudo lsblk -f
sudo systemctl restart docker
sudo systemctl status docker
sudo ls /var/lib/docker
sudo lsblk -f
echo "/dev/mapper/vg_datos-lv_docker /var/lib/docker ext4 defaults 0 0" | sudo tee -a /etc/fstab
echo "/dev/mapper/vg_datos-lv_multimedia /Multimedia ext4 defaults 0 0" | sudo tee -a /etc/fstab
echo "UUID=<UUID_de_sdc1> none swap sw 0 0" | sudo tee -a /etc/fstab
cat /etc/fstab
sudo mount -a
matia@matias MINGW64 ~/OneDrive/Documentos/UTN-FRA_SO_Vagrant/VagrantFiles/recuperatorio_tp2 (master)
$ vagrant up
==> vagrant: You have enabled the experimental flag with all features enabled.
==> vagrant: Please use with caution, as some of the features may not be fully
==> vagrant: functional yet.
Bringing machine 'default' up with 'virtualbox' provider...
==> default: Cloning VM...
==> default: Matching MAC address for NAT networking...
==> default: Checking if box 'ubuntu/jammy64' version '20241002.0.0' is up to date...
==> default: Setting the name of the VM: recuTp2
==> default: Clearing any previously set network interfaces...
==> default: Preparing network interfaces based on configuration...
==> default: Forwarding ports...
==> default: Configuring storage mediums...
==> default: Running 'pre-boot' VM customizations...
==> default: Booting VM...
==> default: Waiting for machine to boot. This may take a few minutes...
==> default: Machine booted and ready!
==> default: Checking for guest additions in VM...
==> default: Setting hostname...
==> default: Configuring and enabling network interfaces...
==> default: Mounting shared folders...
==> default: Running provisioner: shell...
matia@matias MINGW64 ~/OneDrive/Documentos/UTN-FRA_SO_Vagrant/VagrantFiles/recuperatorio_tp2 (master)
$ vagrant ssh
==> vagrant: You have enabled the experimental flag with all features enabled.
==> vagrant: Please use with caution, as some of the features may not be fully
==> vagrant: functional yet.
Welcome to Ubuntu 22.04.5 LTS (GNU/Linux 5.15.0-190-generic x86_64)
Expanded Security Maintenance for Applications is not enabled.
0 updates can be applied immediately.
Enable ESM Apps to receive additional future security updates.
See https://ubuntu.com/esm or run: sudo pro status
The list of available updates is more than a week old.
To check for new updates run: sudo apt update
New release '24.04.5 LTS' available.
Run 'do-release-upgrade' to upgrade to it.
vagrant@recuTp2:~$ sudo fsdisk -l
sudo: fsdisk: command not found
vagrant@recuTp2:~$ sudo fdisk -l
Disk /dev/loop0: 73.99 MiB, 77586432 bytes, 151536 sectors
Units: sectors of 1 * 512 = 512 bytes
Sector size (logical/physical): 512 bytes / 512 bytes
I/O size (minimum/optimal): 512 bytes / 512 bytes
Disk /dev/loop1: 115.31 MiB, 120909824 bytes, 236152 sectors
Units: sectors of 1 * 512 = 512 bytes
Sector size (logical/physical): 512 bytes / 512 bytes
I/O size (minimum/optimal): 512 bytes / 512 bytes
Disk /dev/loop2: 50.1 MiB, 52535296 bytes, 102608 sectors
Units: sectors of 1 * 512 = 512 bytes
Sector size (logical/physical): 512 bytes / 512 bytes
I/O size (minimum/optimal): 512 bytes / 512 bytes
Disk /dev/sda: 40 GiB, 42949672960 bytes, 83886080 sectors
Disk model: HARDDISK
Units: sectors of 1 * 512 = 512 bytes
Sector size (logical/physical): 512 bytes / 512 bytes
I/O size (minimum/optimal): 512 bytes / 512 bytes
Disklabel type: dos
Disk identifier: 0x8cafc74e
Device     Boot Start      End  Sectors Size Id Type
/dev/sda1  *     2048 83886046 83883999  40G 83 Linux
Disk /dev/sdb: 10 MiB, 10485760 bytes, 20480 sectors
Disk model: HARDDISK
Units: sectors of 1 * 512 = 512 bytes
Sector size (logical/physical): 512 bytes / 512 bytes
I/O size (minimum/optimal): 512 bytes / 512 bytes
Disk /dev/sdd: 1 GiB, 1073741824 bytes, 2097152 sectors
Disk model: HARDDISK
Units: sectors of 1 * 512 = 512 bytes
Sector size (logical/physical): 512 bytes / 512 bytes
I/O size (minimum/optimal): 512 bytes / 512 bytes
Disk /dev/sdc: 2 GiB, 2147483648 bytes, 4194304 sectors
Disk model: HARDDISK
Units: sectors of 1 * 512 = 512 bytes
Sector size (logical/physical): 512 bytes / 512 bytes
I/O size (minimum/optimal): 512 bytes / 512 bytes
vagrant@recuTp2:~$ sudo useradd -m -s /bin/bash -G sudo <Mbravo>
-bash: syntax error near unexpected token `newline'
vagrant@recuTp2:~$ sudo useradd -m -s /bin/bash -G sudo Mbravo
vagrant@recuTp2:~$ sudo passwd mbravo
passwd: user 'mbravo' does not exist
vagrant@recuTp2:~$ ls -l /home
total 12
drwxr-x--- 2 Mbravo  Mbravo  4096 Dec  1 10:24 Mbravo
drwxr-x--- 3 ubuntu  ubuntu  4096 Dec  1 10:16 ubuntu
drwxr-x--- 5 vagrant vagrant 4096 Dec  1 10:16 vagrant
vagrant@recuTp2:~$ sudo passwd Mbravo
New password:
Retype new password:
passwd: password updated successfully
vagrant@recuTp2:~$ echo "Mbravo ALL=(ALL) NOPASSWD:ALL" | sudo tee /etc/sudoers.d/Mbravo
Mbravo ALL=(ALL) NOPASSWD:ALL
vagrant@recuTp2:~$ sudo chmod 440 /etc/sudoers.d/Mbravo
vagrant@recuTp2:~$ sudo ls -l /etc/sudoers.d
total 16
-r--r----- 1 root root  139 Dec  1 10:16 90-cloud-init-users
-r--r----- 1 root root   30 Dec  1 10:26 Mbravo
-r--r----- 1 root root 1096 Feb  8  2022 README
-r--r----- 1 root root   31 Aug 29 11:08 vagrant
vagrant@recuTp2:~$ sudo su - Mbravo
To run a command as administrator (user "root"), use "sudo <command>".
See "man sudo_root" for details.

Mbravo@recuTp2:~$ whoami
Mbravo
Mbravo@recuTp2:~$ sudo apt update
Hit:1 http://archive.ubuntu.com/ubuntu jammy InRelease
Get:2 http://security.ubuntu.com/ubuntu jammy-security InRelease [129 kB]
Get:3 http://archive.ubuntu.com/ubuntu jammy-updates InRelease [128 kB]
Get:4 http://archive.ubuntu.com/ubuntu jammy-backports InRelease [127 kB]
Get:5 http://security.ubuntu.com/ubuntu jammy-security/main amd64 Packages [3773 kB]
Get:6 http://archive.ubuntu.com/ubuntu jammy/universe amd64 Packages [14.1 MB]
Get:7 http://archive.ubuntu.com/ubuntu jammy/universe Translation-en [5652 kB]
Get:8 http://archive.ubuntu.com/ubuntu jammy/universe amd64 c-n-f Metadata [286 kB]
Get:9 http://archive.ubuntu.com/ubuntu jammy/multiverse amd64 Packages [217 kB]
Get:10 http://archive.ubuntu.com/ubuntu jammy/multiverse Translation-en [112 kB]
Get:11 http://archive.ubuntu.com/ubuntu jammy/multiverse amd64 c-n-f Metadata [8372 B]
Get:12 http://archive.ubuntu.com/ubuntu jammy-updates/main amd64 Packages [4042 kB]
Get:13 http://archive.ubuntu.com/ubuntu jammy-updates/main Translation-en [592 kB]
Get:14 http://archive.ubuntu.com/ubuntu jammy-updates/restricted amd64 Packages [6945 kB]
Get:15 http://archive.ubuntu.com/ubuntu jammy-updates/restricted Translation-en [1329 kB]
Get:16 http://archive.ubuntu.com/ubuntu jammy-updates/universe amd64 Packages [1304 kB]
Get:17 http://archive.ubuntu.com/ubuntu jammy-updates/universe Translation-en [328 kB]
Get:18 http://archive.ubuntu.com/ubuntu jammy-updates/universe amd64 c-n-f Metadata [30.8 kB]
Get:19 http://archive.ubuntu.com/ubuntu jammy-updates/multiverse amd64 Packages [86.1 kB]
Get:20 http://archive.ubuntu.com/ubuntu jammy-updates/multiverse Translation-en [16.5 kB]
Get:21 http://archive.ubuntu.com/ubuntu jammy-updates/multiverse amd64 c-n-f Metadata [756 B]
Get:22 http://archive.ubuntu.com/ubuntu jammy-backports/main amd64 Packages [70.2 kB]
Get:23 http://archive.ubuntu.com/ubuntu jammy-backports/main Translation-en [11.4 kB]
Get:24 http://archive.ubuntu.com/ubuntu jammy-backports/main amd64 c-n-f Metadata [412 B]
Get:25 http://archive.ubuntu.com/ubuntu jammy-backports/restricted amd64 c-n-f Metadata [116 B]
Get:26 http://archive.ubuntu.com/ubuntu jammy-backports/universe amd64 Packages [30.8 kB]
Get:27 http://archive.ubuntu.com/ubuntu jammy-backports/universe Translation-en [16.9 kB]
Get:28 http://archive.ubuntu.com/ubuntu jammy-backports/universe amd64 c-n-f Metadata [676 B]
Get:29 http://archive.ubuntu.com/ubuntu jammy-backports/multiverse amd64 c-n-f Metadata [116 B]
Get:30 http://security.ubuntu.com/ubuntu jammy-security/main Translation-en [524 kB]
Get:31 http://security.ubuntu.com/ubuntu jammy-security/restricted amd64 Packages [6696 kB]
Get:32 http://security.ubuntu.com/ubuntu jammy-security/restricted Translation-en [1283 kB]
Get:33 http://security.ubuntu.com/ubuntu jammy-security/universe amd64 Packages [1072 kB]
Get:34 http://security.ubuntu.com/ubuntu jammy-security/universe Translation-en [240 kB]
Get:35 http://security.ubuntu.com/ubuntu jammy-security/universe amd64 c-n-f Metadata [23.2 kB]
Get:36 http://security.ubuntu.com/ubuntu jam


q


q

wq
sudo reboot
df -h
swapon -s
free -h
sudo lsblk -f
sudo swapon /dev/sdc1
free -h
swapon -s
echo "UUID=b079d708-51eb-4858-a116-626b795ff10a none swap sw 0 0" | sudo tee -a /etc/fstab
cat /etc/fstab
vim /etc/fstab
cat /etc/fstab
sudo vim /etc/fstab 
sudo mount -a
sudo swapon /dev/sdc1
free -h
ls -l
cd RTA_Examen_20261201/
ls -l
vim Punto_A.sh 
cat Punto_A.sh << FIN
#!/bin/bash
#PUNTO A

sudo fdisk /dev/sdc << FIN
n
p
1

+512M
cat Punto_A.sh << FIN
#!/bin/bash
#PUNTO A

sudo fdisk /dev/sdc << FIN
n
p
1

+512M
q
FIN

cat Punto_A.sh 
vim Punto_A.sh 
cat Punto_A.sh 
vim Punto_A.sh 
ls -l
cd ..
ls -l
UTN-FRA_SO_Examenes/
cd u
cd UTN-FRA_SO_Examenes/
ls -l
ls -l lista_usuario 
cd ..
cat $REPO/202411/bash_script/Lista_Animales.txt
cd UTN-FRA_SO_Examenes/
cd 202411/
ls -l
cd bash_script/
ls -l
cat Lista_Animales.txt 
cd ..
cat history
sudo tee /usr/local/bin/Bravo_clasif_animales.sh > /dev/null << 'EOF'
#!/bin/bash
# Clasificacion de animales segun habitat
LISTA="$1"
if [ -z "$LISTA"] || [ ! -f "$LISTA"]; then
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
EOF

ls -l
ls -l /usr/local/bin
sudo chmod +x /usr/local/bin/Bravo_clasif_animales.sh
ls -l /usr/local/bin
Bravo_clasif_animales.sh ~/UTN-FRA_SO_Examenes/202411/bash_script/Lista_Animales.txt
cat /tmp/animales.txt
sed -n 4p /usr/local/bin/Bravo_clasif_animales.sh | cat -A
sudo vim /usr/local/bin/Bravo_clasif_animales.sh 
cat /tmp/Animales/
cat /tmp/animales.txt 
tree /tmp/Animales/
cat /tmp/animales.txt 
ls -l
ls -l RTA_Examen_20261201/
cat > ~/RTA_Examen_20261201/Punto_B.sh << 'EOF'
EOF

mkdir -p ~/RTA_Examen_20261201/tmp
cp -r /tmp/Animales ~/RTA_Examen_20261201/tmp/
cp /tmp/animales.txt ~/RTA_Examen_20261201/tmp/
sudo cat /usr/local/bin/Bravo_clasif_animales.sh 
sudo cp /usr/local/bin/Bravo_clasif_animales.sh ~/RTA_Examen_20261201/tree ~/RTA_Examen_20261201/
sudo cp /usr/local/bin/Bravo_clasif_animales.sh ~/RTA_Examen_20261201/
tree ~/RTA_Examen_20261201/
ls -l RTA_Examen_20261201/
cat RTA_Examen_20261201/Bravo_clasif_animales.sh 
cat > ~/RTA_Examen_20261201/Punto_B.sh << 'EOF'
#!/bin/bash
# PUNTO B 
# El contenido del script esta copiado en Bravo_clasif_animales.sh 
sudo tee /usr/local/bin/Bravo_clasif_animales.sh   # (contenido del script)
sudo chmod +x /usr/local/bin/Bravo_clasif_animales.sh
Bravo_clasif_animales.sh ~/UTN-FRA_SO_Examenes/202411/bash_script/Lista_Animales.txt
mkdir -p ~/RTA_Examen_<fecha>/tmp
cp -r /tmp/Animales ~/RTA_Examen_<fecha>/tmp/
cp /tmp/animales.txt ~/RTA_Examen_<fecha>/tmp/
cp /usr/local/bin/Bravo_clasif_animales.sh ~/RTA_Examen_<fecha>/
EOF

cat > ~/RTA_Examen_20261201/Punto_B.sh << 'EOF'
cat > $RTA/Punto_B.sh << 'EOF'
#!/bin/bash
# PUNTO B - Bash scripting
# El contenido del script esta copiado en Bravo_clasif_animales.sh (misma carpeta)
sudo tee /usr/local/bin/Bravo_clasif_animales.sh   # (contenido del script)
sudo chmod +x /usr/local/bin/Bravo_clasif_animales.sh
Bravo_clasif_animales.sh ~/UTN-FRA_SO_Examenes/202411/bash_script/Lista_Animales.txt
mkdir -p ~/RTA_Examen_20261201/tmp
cp -r /tmp/Animales ~/RTA_Examen_20261201/tmp/
cp /tmp/animales.txt ~/RTA_Examen_20261201/tmp/
cp /usr/local/bin/Bravo_clasif_animales.sh ~/RTA_Examen_20261201/

EOF

ls -l RTA_Examen_20261201/Punto_B.sh 
cat RTA_Examen_20261201/Punto_B.sh 
vim RTA_Examen_20261201/Punto_B.sh 
ls -l
vim RTA_Examen_20261201/Punto_B.sh 
vim web/index,html
ls -l
cd UTN-FRA_SO_Examenes/
ls -l
cd 202411/
ls -l
cd docker/
ls -l
cd web/
ls -l
cd ..
ls -l
cd docker/
ls -l
vim web/index.html 
cat > Dockerfile << 'EOF'
FROM nginx
COPY web /usr/share/nginx/html
EOF

cat Dockerfile 
sudo vgs
def -h /var/lib/docker/
df -h /var/lib/docker/
sudo lvexntend -L +400M /dev/mapper/vg_datos-lv_docker 
sudo lvextend -L +400M /dev/mapper/vg_datos-lv_docker 
sudo resize2fs /dev/mapper/vg_datos-lv_docker 
df -h /var/lib/docker/
docker build matiasbravo08/web2-Bravo:latest
docker build matiasbravo08/web2-Bravo:latest .
docker build  -t matiasbravo08/web2-Bravo:latest .
docker build -t matiasbravo08/web2-Bravo:latest .
docker build -t matiasbravo08/web2-bravo:latest .
docker image list
docker login -u matiasbravo08
docker push matiasbravo08/web2-bravo:latest
ls -l
ls -l web/
ls web/file/
vim web/file/info.txt 
grep -i Mbravo /etc/shadow
sudo grep -i Mbravo /etc/shadow
sudo grep -i Mbravo /etc/passwd
sudo grep -i Mbravo /etc/passwd | awk -F ":" '{print$3}'
sudo grep -i Mbravo /etc/shadow | awk -F ":" '{print$w}'
sudo grep -i Mbravo /etc/shadow | awk -F ":" '{print$2

q
exit
print$@
print$2
ls -l
cd UTN-FRA_SO_Examenes/
cd 202411/
cd docker/web/
cd ..
cat > archivo.txt << EOF
echo "usuario = $(sudo grep -i Mbravo /etc/passwd | awk -F ":" '{print$1}')"
EOF

ls -l
cat archivo.txt 
rm -rf archivo.txt 
cat > archivo.txt << EOF
usuario = $(sudo grep -i Mbravo /etc/passwd | awk -F ":" '{print$1}')
EOF

cat archivo.txt 
cat >> archivo.txt << EOF
ID del usuario = $(sudo grep -i Mbravo /etc/passwd | awk _F ":" '{print$3}')
Hash pass del usuario = $(sudo grep -i Mbravo /etc/shadow | awk -F ":" '{print$2}')
EOF

cat archivo.txt 
rm -rf archivo.txt 
cat >> web/file/info.txt 
cd UTN-FRA_SO_Examenes/202411/docker/
cat >> web/file/info.txt << EOF
usuario = $(sudo grep -i Mbravo /etc/passwd | awk -F ":" '{print$1}')
ID del usuario = $(sudo grep -i Mbravo /etc/passwd | awk -F ":" '{print$3}')
Hash pass del usuario = $(sudo grep -i Mbravo /etc/shadow | awk -F ":" '{print$2}')
EOF

cat web/file/info.txt 
cat > web/file/info.txt << EOF
usuario = $(sudo grep -i Mbravo /etc/passwd | awk -F ":" '{print$1}')
ID del usuario = $(sudo grep -i Mbravo /etc/passwd | awk -F ":" '{print$3}')
Hash pass del usuario = $(sudo grep -i Mbravo /etc/shadow | awk -F ":" '{print$2}')
EOF

cat web/file/info.txt 
docker compose up -d
vim docker-compose.yml 
docker compose up -d
docker compose ps
docker ps
curl localhost:81
curl localhost:81/web/file/info.txt
curl localhost:81/file/info.txt
vim web/index.html 
cd ..
cd RTA_Examen_20261201/
ls -l
cat > ~/RTA_Examen_20261201/Punto_C.sh << EOF
#!/bin/bash
#Punto C
cd ~/UTNFRA_SO_Examenes/202411/docker
vim web/index.html
cat > Dockefile << 'EOF'
FROM nginx
COPY web /usr/share/nginx/html
EOF

cat > ~/RTA_Examen_20261201/Punto_C.sh << EOF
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
usuario = $(sudo grep -i Mbravo /etc/passwd | awk -F ":" '{print$1}')
ID del usuario = $(sudo grep -i Mbravo /etc/passwd | awk -F ":" '{print$3}')
Hash pass del usuario = $(sudo grep -i Mbravo /etc/shadow | awk -F ":" '{print$2}')
FIN
vim docker-compose.yml
docker compose up -d
docker compose ps
curl localhost:81
curl localhost:81/file/info.txt
EOF

cat Punto_C.sh 
cd ..
ls -l
cd UTN-FRA_SO_Examenes/202411/ansible/
tree
ls -l
mkdir -p roles
cd roles
ansible-galaxy role init 2recuperatorio
ansible-galaxy role init Crea_carpetas_bravo
ansible-galaxy role init Cambia_propiedad_bravo
ansible-galaxy role init Sudoers_bravo
cd ..
tree roles
vim roles/2PRecuperatorio/tasks/main.yml.
vim roles/Crea_carpetas_bravo/tasks/main.yml.
vim roles/Cambia_propiedad_bravo/tasks/main.yml.
vim roles/Sudoers_bravo/tasks/main.yml.
tree
cat > inventory << 'EOF'
[local]
localhost ansible_connection=local
EOF

cat > playbook.yml << 'EOF'
---
- hosts: all
 roles:
 - 2PRecuperatorio
 - Crea_Carpetas_<apellido>
 - Cambia_Propiedad_<apellido>
 - Sudoers_<apellido>
EOF

tree
cat > playbook.yml << 'EOF'
---
- hosts: all
 roles:
 - 2PRecuperatorio
 - Crea_Carpetas_bravo
 - Cambia_Propiedad_bravo
 - Sudoers_bravo
EOF

tree
cd
ls -l UTN-FRA_SO_Examenes/
grep -E "profesor|alumno" /etc/passwd
sudo su - profesor
history -a
sudo cat /home/vagrant/.bash_history  | grep -E "useradd|passwd|sudoers.d|usermod"
sudo cat /home/vagrant/.bash_history  | grep -E "useradd|passwd|sudoers.d|usermod" > ~/historial_creacion_usuario.txt
cat historial_creacion_usuario.txt 
mkdir UTNFRA_SO_Recu_2do_TP_bravo
cd UTNFRA_SO_Recu_2do_TP_bravo/
ls -l
cp -r ~/UTNFRA_SO_Examenes/202411 .
cp -r UTNFRA_SO_Examenes/202411 .
ls /home
cd ..
ls -l
cd UTNFRA_SO_Recu_2do_TP_bravo/
cp -r UTN-FRA_SO_Examenes/202411 .
cp -r UTN-FRA_SO_Examenes/202411 
cp -r ~/UTN-FRA_SO_Examenes/202411 .
tree
cp -r ~/UTN-FRA_SO_Examenes/ .
tree
rm -rf UTN-FRA_SO_Examenes/
tree
cp -r ~/RTA_Examen_20261201/ .
tree
history -a
