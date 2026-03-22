#!/bin/zsh
set -euo pipefail

MC_DIR="${HOME}/Library/Application Support/minecraft"
STAMP="$(date +%Y%m%d-%H%M%S)"
OUT_DIR="${PWD}/minecraft-backup-${STAMP}"
STAGE_DIR="${OUT_DIR}/minecraft"
ZIP_FILE="${OUT_DIR}.zip"

mkdir -p "${STAGE_DIR}"

copy_if_exists() {
  local src="$1"
  local dest="$2"
  if [ -e "$src" ]; then
    mkdir -p "$(dirname "$dest")"
    cp -R "$src" "$dest"
  fi
}

echo "Creating staged backup at: ${OUT_DIR}"

copy_if_exists "${MC_DIR}/mods" "${STAGE_DIR}/mods"
copy_if_exists "${MC_DIR}/config" "${STAGE_DIR}/config"
copy_if_exists "${MC_DIR}/resourcepacks" "${STAGE_DIR}/resourcepacks"
copy_if_exists "${MC_DIR}/journeymap" "${STAGE_DIR}/journeymap"
copy_if_exists "${MC_DIR}/versions/1.20.1-forge-47.4.8" "${STAGE_DIR}/versions/1.20.1-forge-47.4.8"
copy_if_exists "${MC_DIR}/versions/1.20.1" "${STAGE_DIR}/versions/1.20.1"
copy_if_exists "${MC_DIR}/libraries/net/minecraftforge" "${STAGE_DIR}/libraries/net/minecraftforge"
copy_if_exists "${MC_DIR}/launcher_profiles.json" "${STAGE_DIR}/launcher_profiles.json"
copy_if_exists "${MC_DIR}/options.txt" "${STAGE_DIR}/options.txt"
copy_if_exists "${MC_DIR}/servers.dat" "${STAGE_DIR}/servers.dat"
copy_if_exists "${MC_DIR}/saves" "${STAGE_DIR}/saves"

cat > "${OUT_DIR}/README.txt" <<'EOF'
Backup contents:
- mods/
- config/
- resourcepacks/
- journeymap/
- versions/1.20.1-forge-47.4.8/
- versions/1.20.1/
- libraries/net/minecraftforge/
- launcher_profiles.json
- options.txt
- servers.dat
- saves/

This backup was designed to reproduce a Forge 1.20.1 / Forge 47.4.8 installation.
Use Java 17 on the destination system.
EOF

echo "Creating zip archive: ${ZIP_FILE}"
ditto -c -k --sequesterRsrc --keepParent "${OUT_DIR}" "${ZIP_FILE}"

echo "Backup complete."
echo "Folder: ${OUT_DIR}"
echo "Zip:    ${ZIP_FILE}"

