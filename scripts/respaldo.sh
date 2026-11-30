#!/usr/bin/env bash
set -euo pipefail

DEST_BASE="/srv/respaldos"
FECHA="$(date +%Y-%m-%d_%H%M%S)"
DEST="${DEST_BASE}/${FECHA}"
ULTIMO="${DEST_BASE}/ultimo"

mountpoint -q "${DEST_BASE}"
mkdir -p "${DEST}"

LINK_OPT=()
if [ -L "${ULTIMO}" ] && [ -d "$(readlink -f "${ULTIMO}")" ]; then
    LINK_OPT=(--link-dest="$(readlink -f "${ULTIMO}")")
fi

rsync -aAX --delete "${LINK_OPT[@]}" /srv/proyecto "${DEST}/"
rsync -aAX --delete "${LINK_OPT[@]}" /srv/estado "${DEST}/"

ln -sfn "${DEST}" "${ULTIMO}"

# Conservar solo los 7 respaldos más recientes
ls -1dt "${DEST_BASE}"/20* 2>/dev/null | tail -n +8 | xargs -r rm -rf
