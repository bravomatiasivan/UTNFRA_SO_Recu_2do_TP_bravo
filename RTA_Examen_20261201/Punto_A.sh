#!/bin/bash
sudo fdisk -l
sudo fdisk /dev/sdc << FIN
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
FIN
sudo fdisk /dev/sdd << FIN
n
p
1


t
8e
w
FIN
free -h
sudo mkswap /dev/sdc1
sudo swapon /dev/sdc1
free -h
swapon -s
sudo wipefs -a /dev/sdc2
sudo wipefs -a /dev/sdd1
sudo pvcreate /dev/sdc2 /dev/sdd1
sudo pvs
sudo vgcreate vg_datos /dev/sdc2 /dev/sdd1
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
echo "/dev/mapper/vg_datos-lv_docker /var/lib/docker ext4 defaults 0 0" | sudo tee -a /etc/fstab
echo "/dev/mapper/vg_datos-lv_multimedia /Multimedia ext4 defaults 0 0" | sudo tee -a /etc/fstab
echo "UUID=b079d708-51eb-4858-a116-626b795ff10a none swap sw 0 0" | sudo tee -a /etc/fstab
cat /etc/fstab
sudo mount -a
sudo reboot
df -h
free -h
swapon -s
