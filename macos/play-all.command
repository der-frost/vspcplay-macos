#!/bin/bash
# Double-click to play every .spc file and .rsn archive in this folder
# (.spc files also in subfolders).
#
# Doppelklicken, um alle .spc-Dateien und .rsn-Archive in diesem Ordner
# abzuspielen (.spc-Dateien auch in Unterordnern).

cd "$(dirname "$0")" || exit 1

files=()
while IFS= read -r f; do
    files+=("$f")
done < <( { find . -iname '*.spc'; find . -maxdepth 1 -iname '*.rsn'; } | sort)

if [ ${#files[@]} -eq 0 ]; then
    echo "No .spc or .rsn files found. Put an .rsn archive or .spc files into this folder."
    echo "Keine .spc- oder .rsn-Dateien gefunden. Lege ein .rsn-Archiv oder .spc-Dateien in diesen Ordner."
    read -n 1 -p "Press any key / Taste drücken ..."
    exit 1
fi

echo "Keys / Tasten: N = next/nächstes, P = previous/vorheriges, R = restart/neu starten, 1-8 = mute channel/Kanal stumm, ESC = quit/beenden"
# --echo and --interpolation give the authentic SNES sound (reverb + sample smoothing).
# --echo und --interpolation sorgen für den originalgetreuen SNES-Klang (Hall + Sample-Glättung).
./vspcplay --echo --interpolation "${files[@]}"
