#!/bin/dash

device="/dev/disk/by-uuid/<your-uuid>"      # change
mpoint="/media/<your-mount-point-name>"     # change
dest="$mpoint/<your-destination-directory>" # change
src="
     /path/to/resource1 
     /path/to/resource2
     /path/to/resource3
"                                           # change
alias callrsync='rsync --archive --verbose --progress --delete-delay'

[ $(id -u) != 0 ] && echo "No permissions !!!" && exit
[ ! -L $device ] && echo "Filesystem not found !!!" && exit

echo "mount USB drive..."
mount --mkdir $device $mpoint
echo ; sleep 1 ;
callrsync --dry-run $src $dest

echo "Do you want to continue? (y/n): "
read answer

if [ "$answer" = "y" ] ; then
	callrsync $src $dest ; sync ;
else
	echo "ABORTED..."
fi

echo
echo "unmount USB drive..."
umount $device
echo "eject USB drive..."
eject $device

