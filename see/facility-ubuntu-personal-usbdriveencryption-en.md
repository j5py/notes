
<br />

# USB Drive Encryption on Ubuntu with LUKS

**LUKS** (Linux Unified Key Setup).


## Key Benefits
- **Native Integration**: No third-party software required on Ubuntu
- **Strong Security**: AES 256-bit encryption by default
- **Seamless Workflow**: Ubuntu automatically prompts for the passphrase on connection and mounts the volume

## Initial Setup (One-Time)

```bash
# 1. Identify the USB device
lsblk /dev/<DEVICE>

# 2. Format the entire disk with LUKS encryption
sudo cryptsetup luksFormat /dev/<DEVICE>

# 3. Open the LUKS container
sudo cryptsetup luksOpen /dev/<DEVICE> <VOLUME_NAME>

# 4. Create ext4 filesystem
sudo mkfs.ext4 /dev/mapper/<VOLUME_NAME>

# 5. (Optional) Manual mount if auto-mount does not occur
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
    - If auto-mount fails, manually unlock with: `sudo cryptsetup luksOpen /dev/<DEVICE> <VOLUME_NAME>`
