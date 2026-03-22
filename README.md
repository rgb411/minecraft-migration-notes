# Minecraft Migration Notes

This repo contains the inspection notes and migration scripts created for moving a modded Minecraft Java install from a Mac to a Windows machine.

## What's included

- `minecraft-java-inspection-report.md`: summary of the installed Minecraft, Forge, Java, and mod setup
- `windows-minecraft-migration-plan.md`: plain-English migration checklist for the Windows machine
- `backup-minecraft-mac.sh`: script to create a backup from the Mac install
- `restore-minecraft-windows.ps1`: script to restore that backup on Windows
- `minecraft-mod-list.txt`: inventory of the installed mods that were found
- `minecraft-important-configs.txt`: inventory of the most important config files and folders

## What is not included

- the actual `.minecraft` game files
- the mod `.jar` files themselves
- saves, logs, or backup archives

## Typical workflow

1. Review `minecraft-java-inspection-report.md` to understand the source install.
2. Run `backup-minecraft-mac.sh` on the Mac if you want to package the important files.
3. Copy the backup zip to the Windows machine.
4. Follow `windows-minecraft-migration-plan.md`.
5. Run `restore-minecraft-windows.ps1` on Windows to restore the backup contents.
