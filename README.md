# USB Backup Script

This script automates backing up selected directories to a USB drive using `rsync`.

---

## Features

* Automatically mounts a USB drive by UUID
* Performs a **dry-run preview** before copying
* Keeps destination in sync (`--delete-delay`)
* Requires root privileges for safety
* Clean unmount and eject after completion

---

## Configuration

Before using the script, make it executable and update the following variables:

```sh
device="/dev/disk/by-uuid/<your-uuid>"
mpoint="/media/<your-mount-point-name>"
dest="$mpoint/<your-destination-directory>"
src="
     /path/to/resource1 
     /path/to/resource2
     /path/to/resource3
"
```

