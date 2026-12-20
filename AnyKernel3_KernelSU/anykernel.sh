# AnyKernel3 installer
# Boot-only package for the Galaxy A30 (a30).

properties() { '
kernel.string=A30 KernelSU-Next legacy
do.devicecheck=1
do.modules=0
do.cleanup=1
do.cleanuponabort=0
device.name1=a30
supported.versions=10-12
'; }

block=/dev/block/platform/13500000.dwmmc0/by-name/boot
is_slot_device=0
ramdisk_compression=auto

. tools/ak3-core.sh

if [ ! -s "$home/Image" ]; then
  abort "Kernel image is missing. Aborting..."
fi

ui_print "Installing A30 KernelSU-Next kernel..."
dump_boot
repack_ramdisk
flash_boot
ui_print "Boot partition updated. DTB/DTBO and system partitions were not touched."
