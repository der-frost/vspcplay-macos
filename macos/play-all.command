#!/bin/bash
# Double-click to play every .spc file in this folder (including subfolders).
# .rsn archives in this folder are unpacked into their own subfolder first.
#
# Doppelklicken, um alle .spc-Dateien in diesem Ordner (auch in Unterordnern) abzuspielen.
# .rsn-Archive in diesem Ordner werden vorher in einen eigenen Unterordner entpackt.

cd "$(dirname "$0")" || exit 1

# .rsn files are renamed RAR archives; the tar that ships with macOS can read RAR3.
for r in *.rsn *.RSN; do
    [ -f "$r" ] || continue
    d="${r%.*}"
    if [ ! -d "$d" ]; then
        echo "Unpacking / Entpacke: $r"
        mkdir "$d" && tar -xf "$r" -C "$d" || {
            echo "Could not unpack $r - please unpack it with The Unarchiver or Keka."
            echo "Konnte $r nicht entpacken - bitte mit The Unarchiver oder Keka entpacken."
            rmdir "$d" 2>/dev/null
        }
    fi
done

files=()
while IFS= read -r f; do
    files+=("$f")
done < <(find . -iname '*.spc' | sort)

if [ ${#files[@]} -eq 0 ]; then
    echo "No .spc files found. Put an .rsn archive or .spc files into this folder."
    echo "Keine .spc-Dateien gefunden. Lege ein .rsn-Archiv oder .spc-Dateien in diesen Ordner."
    read -n 1 -p "Press any key / Taste drücken ..."
    exit 1
fi

echo "${#files[@]} tracks / Lieder"
echo "Keys / Tasten: N = next/nächstes, P = previous/vorheriges, R = restart/neu starten, 1-8 = mute channel/Kanal stumm, ESC = quit/beenden"
# --echo and --interpolation give the authentic SNES sound (reverb + sample smoothing).
# --echo und --interpolation sorgen für den originalgetreuen SNES-Klang (Hall + Sample-Glättung).
./vspcplay --echo --interpolation "${files[@]}"
