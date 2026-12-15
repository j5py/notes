
<br />

# USB Drive Encryption on Ubuntu with LUKS

**LUKS** (Linux Unified Key Setup).


## Key Benefits
- **Native Integration**: No third-party software required on Ubuntu
- **Strong Security**: AES 256-bit encryption by default
- **Seamless Workflow**: Ubuntu automatically prompts for the passphrase on connection and mounts the volume

## Initial Setup (One-Time)

> **Warning**: formatting erases all data on the USB drive, double-check `<DEVICE>` before step 3

```bash
# 1. Identify the USB device, by comparing the list before and after plugging it in (e.g. sdb)
lsblk

# 2. Unmount its partitions if Ubuntu mounted them ("not mounted" errors are harmless)
sudo umount /dev/<DEVICE>?*

# 3. Format the entire disk with LUKS encryption
sudo cryptsetup luksFormat /dev/<DEVICE>

# 4. Open the LUKS container
sudo cryptsetup luksOpen /dev/<DEVICE> <VOLUME_NAME>

# 5. Create ext4 filesystem, owned by your user so you can write without sudo
sudo mkfs.ext4 -E root_owner=$(id -u):$(id -g) /dev/mapper/<VOLUME_NAME>

# 6. (Optional) Manual mount if auto-mount does not occur
sudo mkdir -p /mnt/<VOLUME_NAME>
sudo mount /dev/mapper/<VOLUME_NAME> /mnt/<VOLUME_NAME>
```

## Before Disconnecting

```bash
sudo umount /dev/mapper/<VOLUME_NAME>
```

```bash
sudo cryptsetup luksClose <VOLUME_NAME>
```


### Upon Reconnection
- Ubuntu automatically prompts for the passphrase
- The volume mounts automatically
    - If auto-mount fails, manually unlock with: `sudo cryptsetup luksOpen /dev/<DEVICE> <VOLUME_NAME>`, then mount it as in step 6