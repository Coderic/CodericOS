# CodericOS — instalación a disco (dev / qemu). Sin livesys.
# Usar con netinst Fedora + Anaconda; paquetes desde mirrors + canal DNF.

text
lang es_ES.UTF-8
keyboard es
timezone America/Caracas --utc
network --bootproto=dhcp --device=link --activate --hostname=coderic
firewall --enabled --service=mdns
selinux --enforcing
services --disabled="sshd" --enabled="NetworkManager"
rootpw --plaintext coderic
zerombr
clearpart --all --initlabel --drives=vda
reqpart --add-boot
part / --fstype=ext4 --size=1 --grow
bootloader --location=mbr --boot-drive=vda
shutdown

url --mirrorlist=https://mirrors.fedoraproject.org/mirrorlist?repo=fedora-45&arch=x86_64
repo --name=updates --mirrorlist=https://mirrors.fedoraproject.org/mirrorlist?repo=updates-released-f45&arch=x86_64
repo --name=coderic --baseurl=https://oss.coderic.org/coderic-packages/45/$basearch/

%packages
@^workstation-product-environment
git
podman
glibc-all-langpacks
kernel
kernel-modules
grub2
shim
efibootmgr
coderic-release
coderic-repos
coderic-logos
-fedora-release-identity-*
-fedora-logos
-generic-logos
-gnome-boxes
%end

%post
rpm -q coderic-release coderic-repos coderic-logos
rpm -q fedora-logos && exit 1 || true
test -f /usr/share/codericos/pixmaps/logo-gdm.svg
test -f /usr/share/plymouth/themes/spinner/watermark.png
grep -E '^(NAME|ID|VARIANT)=' /usr/lib/os-release
command -v git
command -v podman
test -f /etc/yum.repos.d/coderic.repo
%end
