# vspcplay – macOS build

![vspcplay screenshot](/screenshots/playing.png?raw=true "vspcplay")

**English** · [Deutsch](#deutsch)

vspcplay is a visual player for SNES music files (`.spc`). It emulates the Super Nintendo sound chip (SPC700 + DSP), so the music sounds exactly like on the real console, with the original instruments.

This repository is an unofficial **macOS build** of [vspcplay by Raphael Assenat](https://github.com/raphnet/vspcplay). Changes to the program: it can now open folders and `.rsn` soundtrack archives directly (also "solid" RAR archives, via the built-in [dmc_unrar](https://github.com/DrMcCoy/dmc_unrar) decoder), and files that are not SPC files (e.g. an `info.txt`) are skipped instead of crashing the player. Added: a macOS build script, a double-click launcher and license files.

### Download

Get the zip from the [Releases](../../releases) page. It contains everything needed, including the SDL2 library (`SDL2.framework`).

- Intel Mac, macOS 10.13 or newer
- Apple Silicon Macs should run it through Rosetta 2 (untested)

### First start

macOS blocks programs downloaded from the internet that are not signed by Apple. Unzip the download, open Terminal, type `xattr -dr com.apple.quarantine ` (with a space at the end), drag the unzipped folder into the Terminal window and press Enter. This is needed only once.

### Playing music

1. Put `.spc` files or an `.rsn` archive (a soundtrack set) into the vspcplay folder.
2. Double-click `play-all.command`. It plays all `.spc` files and `.rsn` archives in the folder, one track after another.

Keys: `N` / `P` next / previous track · `R` restart · `1`–`8` mute a channel · `0` all channels · `ESC` quit

From Terminal, just give a folder or an archive: `./vspcplay --echo --interpolation music` (a folder), `music/*` or `soundtrack.rsn`. Files that are not SPC files are skipped. `./vspcplay --help` lists all options.

### Building it yourself

`macos/build-macos.sh` cross-compiles the program with [Zig](https://ziglang.org) on Linux or macOS and packages the release zip. It downloads the official SDL2 framework from [libsdl.org](https://github.com/libsdl-org/SDL/releases).

### Licenses

vspcplay contains code under the Snes9x license ([LICENSE-Snes9x.txt](LICENSE-Snes9x.txt), free for non-commercial use only) and code under the GNU GPL version 2 ([COPYING](COPYING)), including the dmc_unrar decoder (GPL-2.0-or-later). SDL2 is under the zlib license. No warranty. Not affiliated with Nintendo.

---

<a id="deutsch"></a>

## Deutsch

vspcplay ist ein grafischer Player für SNES-Musikdateien (`.spc`). Er emuliert den Soundchip des Super Nintendo (SPC700 + DSP), dadurch klingt die Musik genau wie auf der echten Konsole, mit den Original-Instrumenten.

Dieses Repository ist ein inoffizieller **macOS-Build** von [vspcplay von Raphael Assenat](https://github.com/raphnet/vspcplay). Änderungen am Programm: Es kann jetzt Ordner und `.rsn`-Soundtrack-Archive direkt öffnen (auch „solid“-RAR-Archive, über den eingebauten Entpacker [dmc_unrar](https://github.com/DrMcCoy/dmc_unrar)), und Dateien, die keine SPC-Dateien sind (z. B. eine `info.txt`), werden übersprungen, statt den Player abstürzen zu lassen. Hinzugekommen sind ein macOS-Build-Skript, ein Startskript zum Doppelklicken und Lizenzdateien.

### Download

Die ZIP-Datei gibt es auf der Seite [Releases](../../releases). Sie enthält alles Nötige, auch die SDL2-Bibliothek (`SDL2.framework`).

- Intel-Mac, macOS 10.13 oder neuer
- Auf Macs mit Apple-Chip sollte es über Rosetta 2 laufen (nicht getestet)

### Erster Start

macOS blockiert aus dem Internet geladene Programme, die nicht von Apple signiert sind. Entpacke die ZIP-Datei, öffne das Terminal, tippe `xattr -dr com.apple.quarantine ` (mit Leerzeichen am Ende), zieh den entpackten Ordner ins Terminal-Fenster und drück Enter. Das ist nur einmal nötig.

### Musik abspielen

1. `.spc`-Dateien oder ein `.rsn`-Archiv (Soundtrack-Set) in den vspcplay-Ordner legen.
2. `play-all.command` doppelklicken. Es spielt alle `.spc`-Dateien und `.rsn`-Archive im Ordner nacheinander ab.

Tasten: `N` / `P` nächstes / vorheriges Lied · `R` neu starten · `1`–`8` Kanal stumm · `0` alle Kanäle · `ESC` beenden

Im Terminal einfach einen Ordner oder ein Archiv angeben: `./vspcplay --echo --interpolation musik` (ein Ordner), `musik/*` oder `soundtrack.rsn`. Dateien, die keine SPC-Dateien sind, werden übersprungen. `./vspcplay --help` zeigt alle Optionen.

### Selbst bauen

`macos/build-macos.sh` kompiliert das Programm mit [Zig](https://ziglang.org) unter Linux oder macOS und packt die Release-ZIP. Es lädt dafür das offizielle SDL2-Framework von [libsdl.org](https://github.com/libsdl-org/SDL/releases).

### Lizenzen

vspcplay enthält Code unter der Snes9x-Lizenz ([LICENSE-Snes9x.txt](LICENSE-Snes9x.txt), nur für nicht-kommerzielle Nutzung frei) und Code unter der GNU GPL Version 2 ([COPYING](COPYING)), darunter den Entpacker dmc_unrar (GPL-2.0 oder neuer). SDL2 steht unter der zlib-Lizenz. Keine Gewährleistung. Keine Verbindung zu Nintendo.

---

# Original README (upstream)


## Overview

This is vspcplay, a visual spc player and optimisation tool.

I used the code from the spc-xmms plugin, which uses the snes9x APU emulation
code. I updated the snes9x code using a newer version of snes9x (I dont remember
which version exactly).

The display code is mine.

** WARNING **
I coded this really fast and added feature after feature without any planning and minimal
thinking. The code is really *really* ugly.


## Use (graphical)

vspcplay does not have a built-in file browser, so you must pass one or more files
on the command line to start it. For instance, to listen to all the .SPC files in 
subdirectory music, you would use this command:

`./vspcplay music/*.spc`

Since version 1.4, the following keyboard controls are available:

 - `N` `P` : Play next / previous song
 - `R` : Restart current song
 - `ESC` : Quit program
 - `1` to `8` : Toggle mute on channel
 - `0` : Toggle mute all / mute enone


## Use (command-line)

### Playing without opening a window

vspcplay can also be used from the command-line and can play files without opening a
window. Just add the `--novideo` and optionally, `--status_line` options.

Example:
`./vspcplay music/*.spc --novideo --status_line`


### Generating a wave file (SPC to Wav)

It has been requested, so a `--waveout` option was added to version 1.4. In addition
of playing the files (unless `--nosound` was specified) a copy of the output is
saved to the specified wave file.

Note that if you play several .spc files, only one .wav file will be created.

Example:

`./vspcplay music/ct-304.spc --nosound --novideo --waveout corridor-of-time.wav --status`

Note: When --nosound is used, the SPC is played as fast as possible. Otherwise playback
is done at normal speed.


### Generating a wave file for a specific channel

Channels can be muted interactively (toggled using the 1-8 and 0 keys) or from the command-line (with --mute and --unmute).

For instance, to generate a wave from channel 5:

`./vspcplay music/ct-304.spc --nosound --novideo --mute all --unmute 5 --waveout corridor_ch5.wav`

As shown above, multiple `--mute` and `--unmute` arguments can be used and are processed from left to right.


### Command-line option reference

The supported option can be listed by passing `-help` in argument:

```
./vspcplay --help

vspcplay v1.5
Usage: ./vspcplay [options] files...

Valid options:
 -h, --help             Print help
 --nosound              Do not output sound
 --novideo              Do not open video window
 --waveout file.wav     (Also) Create a wave file
 --update_in_callback   Update spc sound buffer inside
                        sdl audio callback
 --interpolation        Use sound interpolatoin
 --echo                 Enable echo
 --auto_write_mask      Write mask file automatically when a
                        tune ends due to playtime from tag or
                        default play time.
 --default_time t       Set the default play time in seconds
                        for when there is not id666 tag. (default: 300
 --ignore_tag_time      Ignore the time from the id666 tag and
                        use default time
 --extra_time t         Set the number of extra seconds to play (relative to
                        the tag time or default time).
 --nice                 Try to use less cpu for graphics
 --status_line          Enable a text mode status line
 --mute channel         Start with channel muted (1-8 or all)
 --unmute channel       Unmute specified channel (1-8)
 --id666                Display id666 tag info and exit.

!!! Careful with those!, they can ruin your sets so backup first!!!
 --apply_mask_block  Apply the mask to the file (replace unused blocks(256 bytes) with a pattern)
 --filler val        Set the pattern byte value. Use with the option above. Default 0

The mask will be applied when the tune ends due to playtime from tag
or default playtime.
```


## Compilation

 * libsdl2
 * gcc and g++
 * make

If all goes well, a single executable named vspcplay will be generated.

## Authors

* **Raphael Assenat**

## License

This work is derived from the Snes9x code, to which the Snes9x license applies.
See the header of spc700.cpp for details.

