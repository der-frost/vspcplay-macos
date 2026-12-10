vspcplay - macOS build
======================

ENGLISH
-------

vspcplay is a visual player for SNES music files (.spc). It emulates the
Super Nintendo sound chip (SPC700 + DSP), so the music sounds like on the
real console, with the original instruments.

This is an unofficial macOS build of vspcplay by Raphael Assenat
(https://github.com/raphnet/vspcplay). Changes to the program: it opens
folders and .rsn soundtrack archives directly (also "solid" RAR archives,
via the built-in dmc_unrar decoder), and files that are not SPC files
(e.g. info.txt) are skipped instead of crashing the player.

Requirements: Intel Mac with macOS 10.13 or newer. Apple Silicon Macs
should run it through Rosetta 2 (untested). Nothing else needs to be
installed: the SDL2 library is included (SDL2.framework).

FIRST START
macOS blocks programs downloaded from the internet that are not signed by
Apple. Run this once in Terminal: type
    xattr -dr com.apple.quarantine
(with a space at the end), drag this folder into the Terminal window and
press Enter.

PLAYING MUSIC
1. Put .spc files or an .rsn archive (a soundtrack set) into this folder.
2. Double-click play-all.command. It plays all .spc files and .rsn
   archives in the folder, one track after another.

Keys in the player window:
  N / P   next / previous track
  R       restart track
  1 - 8   mute / unmute a channel, 0 = all channels
  ESC     quit

From Terminal, just give a folder or an archive:
  ./vspcplay --echo --interpolation music          (a folder)
  ./vspcplay --echo --interpolation music/*
  ./vspcplay --echo --interpolation soundtrack.rsn
  ./vspcplay --echo --interpolation --waveout track.wav music/01.spc
  ./vspcplay --help
Files that are not SPC files are skipped. Always add --echo and
--interpolation: without them the SNES reverb and sample smoothing are
missing (vspcplay turns both off by default).

LICENSES
vspcplay contains code under the Snes9x license (LICENSE-Snes9x.txt;
free for non-commercial use only) and code under the GNU GPL version 2
(LICENSE-GPL-2.0.txt), including the dmc_unrar decoder (GPL-2.0 or later).
SDL2 is under the zlib license (LICENSE-SDL2.txt).
Source code and build script: https://github.com/der-frost/vspcplay-macos
No warranty. Not affiliated with Nintendo.


DEUTSCH
-------

vspcplay ist ein grafischer Player für SNES-Musikdateien (.spc). Er
emuliert den Soundchip des Super Nintendo (SPC700 + DSP), dadurch klingt
die Musik wie auf der echten Konsole, mit den Original-Instrumenten.

Dies ist ein inoffizieller macOS-Build von vspcplay von Raphael Assenat
(https://github.com/raphnet/vspcplay). Änderungen am Programm: Es öffnet
Ordner und .rsn-Soundtrack-Archive direkt (auch "solid"-RAR-Archive, über
den eingebauten Entpacker dmc_unrar), und Dateien, die keine SPC-Dateien
sind (z. B. info.txt), werden übersprungen, statt den Player abstürzen
zu lassen.

Voraussetzungen: Intel-Mac mit macOS 10.13 oder neuer. Auf Macs mit
Apple-Chip sollte er über Rosetta 2 laufen (nicht getestet). Sonst muss
nichts installiert werden: die SDL2-Bibliothek ist dabei (SDL2.framework).

ERSTER START
macOS blockiert aus dem Internet geladene Programme, die nicht von Apple
signiert sind. Einmalig im Terminal ausführen: tippe
    xattr -dr com.apple.quarantine
(mit Leerzeichen am Ende), zieh diesen Ordner ins Terminal-Fenster und
drück Enter.

MUSIK ABSPIELEN
1. .spc-Dateien oder ein .rsn-Archiv (Soundtrack-Set) in diesen Ordner legen.
2. play-all.command doppelklicken. Es spielt alle .spc-Dateien und
   .rsn-Archive im Ordner nacheinander ab.

Tasten im Player-Fenster:
  N / P   nächstes / vorheriges Lied
  R       Lied neu starten
  1 - 8   Kanal stumm / an, 0 = alle Kanäle
  ESC     beenden

Im Terminal einfach einen Ordner oder ein Archiv angeben:
  ./vspcplay --echo --interpolation musik          (ein Ordner)
  ./vspcplay --echo --interpolation musik/*
  ./vspcplay --echo --interpolation soundtrack.rsn
  ./vspcplay --echo --interpolation --waveout lied.wav musik/01.spc
  ./vspcplay --help
Dateien, die keine SPC-Dateien sind, werden übersprungen. Immer --echo
und --interpolation angeben: ohne sie fehlen der SNES-Hall und die
Sample-Glättung (vspcplay schaltet beides standardmäßig aus).

LIZENZEN
vspcplay enthält Code unter der Snes9x-Lizenz (LICENSE-Snes9x.txt; nur
für nicht-kommerzielle Nutzung frei) und Code unter der GNU GPL Version 2
(LICENSE-GPL-2.0.txt), darunter den Entpacker dmc_unrar (GPL-2.0 oder
neuer). SDL2 steht unter der zlib-Lizenz (LICENSE-SDL2.txt).
Quellcode und Build-Skript: https://github.com/der-frost/vspcplay-macos
Keine Gewährleistung. Keine Verbindung zu Nintendo.
