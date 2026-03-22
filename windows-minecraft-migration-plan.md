# Windows Migration Plan

## Verified target setup to reproduce

- Launcher type: official Minecraft Launcher
- Minecraft version: `1.20.1`
- Loader: Forge
- Forge version: `47.4.8`
- Java: `17`
- Verified Forge launch heap: `-Xmx2G`
- Main Windows target directory: `%APPDATA%\\.minecraft`

## Recommended migration order

1. Install Minecraft Launcher on Windows.
2. Sign in with the same Microsoft account if you want the same entitlements and profile context.
3. Install or create a Forge profile for `1.20.1-forge-47.4.8`.
4. Launch that Forge profile once.
5. Close the launcher and the game.
6. Restore the backed-up files into `%APPDATA%\\.minecraft`.
7. Start the launcher again and select the Forge profile.
8. Verify that the game launches and the mod list appears.

## Backup package to use

Use the backup archive created on the Mac:

- `minecraft-backup-20260321-212717.zip`

After extracting it on Windows, the extracted folder should contain:

- `README.txt`
- `minecraft/`

The `minecraft/` folder is the one that contains the files restored into `%APPDATA%\\.minecraft`.

## Restore command

After extracting the backup and placing `restore-minecraft-windows.ps1` next to the extracted backup folder, run this from PowerShell in that directory:

```powershell
powershell -ExecutionPolicy Bypass -File .\restore-minecraft-windows.ps1 -BackupRoot .
```

If you extract the backup somewhere else and want to point directly at it, you can also run:

```powershell
powershell -ExecutionPolicy Bypass -File .\restore-minecraft-windows.ps1 -BackupRoot "C:\path\to\minecraft-backup-20260321-212717"
```

## What to copy

Required for the modded setup:

- `mods/`
- `config/`
- `resourcepacks/`
- `journeymap/`
- `options.txt`

Recommended for exact fidelity:

- `versions/1.20.1-forge-47.4.8/`
- `libraries/net/minecraftforge/`
- `launcher_profiles.json`

Optional:

- `saves/`
- `servers.dat`
- `crash-reports/`
- `logs/`

## What not to rely on cross-platform

- macOS launcher runtime binaries under `runtime/` are platform-specific
- macOS native libraries and launcher internals should be regenerated on Windows

## Java guidance

Use Java 17.

Best option:

- let the Minecraft Launcher manage the runtime automatically

Fallback option:

- install a Windows Java 17 runtime and point the launcher/profile at it if needed

## JVM argument guidance

Verified Forge launch used:

- `-Xmx2G`

If performance is poor on the Windows laptop, you can raise heap later, but that would be a user choice, not a verified match to this Mac launch.

## Validation checklist

- Forge profile name or version shows `1.20.1-forge-47.4.8`
- Main menu opens without missing-mod errors
- Mod list count is consistent with the backup
- Resource pack `SE Vanilla Consistency 1.20.1.zip` is present
- No shader pack is expected
- JourneyMap data is present if copied

## Likely failure points

- wrong Forge version
- wrong Java major version
- copying mods without the matching `config/`
- overwriting a different Windows modpack already in `%APPDATA%\\.minecraft`
- relying on macOS `runtime/` files on Windows
