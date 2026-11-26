# Unlocking WD My Passport on Fedora Linux

## Overview

Using wdpass, a Linux utility for managing WD Passport hardware encryption and password protection.

**Device:** WD My Passport 25E1

**OS:** Fedora Linux

**Goal:** Unlock the drive without running WD's Windows WD Drive Unlock.exe, ideally removing password protection permanently.

## Prerequisites

Install lsscsi, which wdpass uses to identify SCSI devices:

```bash
sudo dnf install lsscsi
```

The py3-sg dependency may also require Python development headers to compile:

```bash
sudo dnf install python3-devel
```

Make sure wdpass is installed:

```bash
uv tool install wdpass
```

## Diagnostics

```bash
# Find the device
lsblk -o NAME,SIZE,FSTYPE,LABEL,MODEL,TRAN,MOUNTPOINTS

# Check the status
sudo "$(which wdpass)" --status
```

## Accessing the drive

```bash
# Unlock and mount
sudo "$(which wdpass)" --unlock --mount
```

## Sync files to the drive

Example involving syncing all the music:
```bash
rsync -avh --delete --info=progress2 ~/Music/ /run/media/dylan/dylan_external_1/Music/
```
