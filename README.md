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

## Local backup created

A full backup archive was created locally on the Mac and is intentionally not stored in GitHub because it is too large for a normal repository.

- local zip: `minecraft-backup-20260321-212717.zip`
- local staged folder: `minecraft-backup-20260321-212717/`
- location on this Mac: `/Users/ronblandford/Documents/New project/minecraft-migration-repo/`

Plan to move that zip to Windows later by USB drive, cloud storage, network transfer, or another file-sharing method.

## Typical workflow

1. Review `minecraft-java-inspection-report.md` to understand the source install.
2. Run `backup-minecraft-mac.sh` on the Mac if you want to package the important files.
3. Copy the backup zip to the Windows machine.
4. Follow `windows-minecraft-migration-plan.md`.
5. Run `restore-minecraft-windows.ps1` on Windows to restore the backup contents.

## Windows quick restore

When the Windows machine is ready:

1. Install Minecraft Launcher.
2. Install Forge `1.20.1-forge-47.4.8`.
3. Launch Forge once, then close Minecraft and the launcher.
4. Copy `minecraft-backup-20260321-212717.zip` to the Windows machine and extract it.
5. Open PowerShell in the folder that contains the extracted `minecraft/` directory.
6. Run:

```powershell
powershell -ExecutionPolicy Bypass -File .\restore-minecraft-windows.ps1 -BackupRoot .
```

7. Open Minecraft Launcher again and start the Forge profile.
