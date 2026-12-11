# v1.0 Desactiva todos los dispositivos reales

# View devices
xinput list

# Disable mouse and keyboard:
xinput list --id-only "CZW USB Keyboard" | xargs -r -n1 xinput disable
xinput list --id-only "PixArt USB Optical Mouse" | xargs -r -n1 xinput disable

# Enable mouse and keybard:
xinput list --id-only "CZW USB Keyboard" | xargs -r -n1 xinput enable
xinput list --id-only "PixArt USB Optical Mouse" | xargs -r -n1 xinput enable




