param(
    [Parameter(Mandatory = $true)]
    [string]$BackupRoot
)

$ErrorActionPreference = "Stop"

$mcDir = Join-Path $env:APPDATA ".minecraft"
if (-not (Test-Path $mcDir)) {
    New-Item -ItemType Directory -Path $mcDir | Out-Null
}

if (-not (Test-Path $BackupRoot)) {
    throw "BackupRoot does not exist: $BackupRoot"
}

function Copy-IfExists {
    param(
        [string]$Source,
        [string]$Destination
    )

    if (Test-Path $Source) {
        $parent = Split-Path $Destination -Parent
        if ($parent -and -not (Test-Path $parent)) {
            New-Item -ItemType Directory -Path $parent -Force | Out-Null
        }
        Copy-Item -Path $Source -Destination $Destination -Recurse -Force
    }
}

Write-Host "Restoring into $mcDir"

Copy-IfExists (Join-Path $BackupRoot "minecraft\mods") (Join-Path $mcDir "mods")
Copy-IfExists (Join-Path $BackupRoot "minecraft\config") (Join-Path $mcDir "config")
Copy-IfExists (Join-Path $BackupRoot "minecraft\resourcepacks") (Join-Path $mcDir "resourcepacks")
Copy-IfExists (Join-Path $BackupRoot "minecraft\journeymap") (Join-Path $mcDir "journeymap")
Copy-IfExists (Join-Path $BackupRoot "minecraft\versions\1.20.1-forge-47.4.8") (Join-Path $mcDir "versions\1.20.1-forge-47.4.8")
Copy-IfExists (Join-Path $BackupRoot "minecraft\versions\1.20.1") (Join-Path $mcDir "versions\1.20.1")
Copy-IfExists (Join-Path $BackupRoot "minecraft\libraries\net\minecraftforge") (Join-Path $mcDir "libraries\net\minecraftforge")
Copy-IfExists (Join-Path $BackupRoot "minecraft\launcher_profiles.json") (Join-Path $mcDir "launcher_profiles.json")
Copy-IfExists (Join-Path $BackupRoot "minecraft\options.txt") (Join-Path $mcDir "options.txt")
Copy-IfExists (Join-Path $BackupRoot "minecraft\servers.dat") (Join-Path $mcDir "servers.dat")
Copy-IfExists (Join-Path $BackupRoot "minecraft\saves") (Join-Path $mcDir "saves")

Write-Host "Restore complete."
Write-Host "Next steps:"
Write-Host "1. Open Minecraft Launcher."
Write-Host "2. Ensure Forge 1.20.1-forge-47.4.8 is installed."
Write-Host "3. Use Java 17."
Write-Host "4. Launch the Forge profile."
