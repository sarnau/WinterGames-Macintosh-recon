# Disk image and file formats

## Container

`Winter Games (4am crack).dc42` is an **Apple DiskCopy 4.2** image. It has an 84-byte header, then 409,600 data bytes (a 400K single-sided GCR disk), then 9,600 bytes of tags. The volume uses the **MFS** flat file system (signature `$D2D7`):

- volume name *Winter Games*, created 1985-06-21
- 391 allocation blocks of 1024 bytes, 6 free
- 27 files, all at the root (MFS has no real folders)
- `tools/mfs_extract.py` extracts every file and writes `extracted/files/catalog.json` (type, creator, Finder flags, dates, fork sizes)

The boot blocks (`extracted/files/bootblocks.bin`) are standard `LK` boot blocks that name System, Finder, MacsBug and Disassembler.

## Files on the disk

| File | Type/Creator | Forks | Contents |
|---|---|---|---|
| WinterGames | APPL/epyx | rsrc 46,960 | Application: CODE 0–22 plus protection CODE 17886/21494/23210, dialogs, `SndT` music, icon |
| Opening | (none) | rsrc 20,610 | Opening-ceremony overlay: sprites and animation tables |
| HotDog | (none) | rsrc 29,827 | Hot Dog aerials overlay |
| Biathlon | (none) | rsrc 24,449 | Biathlon overlay (`Sect` course sections) |
| Skate | (none) | rsrc 22,671 | Figure-skating and free-skating overlay |
| SkiJump | (none) | rsrc 18,008 | Ski Jump overlay |
| BobSled | (none) | rsrc 28,702 | Bobsled overlay (`Trak`, `Part`, `Sled`) |
| Flags | (none) | rsrc 22,391 | 18 country flags (PICT 301–318) and the player-name dialog |
| *.pic (11) | ????/???? | data | 512×342 PICT v1 backgrounds, one per event or screen |
| World Records | ????/???? | data 168 | Records file, all zero on this copy |
| System | ZSYS/MACS | | System 2.0 (08-Apr-85) |
| MiniFinder | APPL/MINI | | MiniFinder (the Finder itself is not on the disk; DeskTop says Finder 1.0) |
| DeskTop | FNDR/ERIK | | Finder desktop database |
| `/)J0`, `I™•¢`, `PT;f`, `feSR` | (none) | data 512 each | Invisible artefacts (see `protection.md`) |

The overlay files have no type and no creator, and contain only a resource fork. The application opens them with `OpenResFile`.

## Resource dumps

`tools/rsrc.py` splits each resource fork into `extracted/resources/<File>/<TYPE>/<id>[_name].bin`, plus an `index.json` per file. That folder is a working copy for the extraction tools and is not committed; the game's resources are in [source/resources/](source/resources/) as Rez sources. Characters that are unsafe in file names are mapped to `_`; for example `STR ` becomes `STR_`, while `#` is kept.

## Pictures (`.pic` files and `PICT` resources)

Both are **monochrome QuickDraw PICT version 1** data with no 512-byte file header. Each `.pic` file has a 512×342 frame and usually holds 38 `PackBitsRect` (`$98`) opcodes. Each opcode draws a 9-row band of the 512-pixel-wide screen (64 bytes per row). SKIjump.pic uses larger bands. `tools/pict.py` renders them.

- Rendered backgrounds are in `extracted/images/screens/`, with a contact sheet at `extracted/images/contact_screens.png`.
- The flags, 140×90 each, are in `extracted/images/flags/` and `extracted/images/contact_flags.png`. In order: United States, France, Great Britain, CCCP, Canada, Mexico, Japan, Netherlands, **Epyx** (a joke flag), Germany, Austria, Italy, Spain, Denmark, Australia, Norway, Ireland, Brazil.

## Sprites (`SPat`)

There are 254 sprites across the six overlays. Each one has this layout:

| Offset | Type | Meaning |
|---|---|---|
| 0 | int16 | hot_x: offset added to the object position |
| 2 | int16 | hot_y |
| 4 | uint16 | bit 15: PackBits-compressed; bits 0–14: width in 16-bit words |
| 6 | uint16 | height in rows |
| 8 | … | image plane, then mask plane, each `rowBytes × height`. When compressed, both planes are one continuous PackBits stream. 138 sprites hold only the image plane (114 compressed, 24 not): all of Skate's, Bobsled's SPat 500–563 and 599, Ski Jump's 800–825 and 2000–2004, and Biathlon's hearts 440/441. |

`tools/spat.py` writes transparent PNGs to `extracted/images/sprites/<File>/<id>.png`, plus contact sheets (`sheet_<File>.png`) and `sprites.json`, which holds each sprite's header data. The rest of the animation resources are described in `animation_formats.md`.

## Icons

The `ICN#` and `ICON` resources are rendered to `extracted/images/icons/`. The application icon is a snowflake.

## Text

The text of every `DLOG`, `ALRT`, `DITL`, `STR ` and `STR#` resource is in `extracted/text_resources.txt`. The main menu offers: compete in all, some or one events; practise one event; see world records; opening ceremony; adjust sound volume (0–7); leave. The six events are Hot Dog, Biathlon, Figure Skating, Ski Jump, Free Skating and Bobsled.

The credit resource `epyx` 0 reads *"/Winter Games 10/24/85 - programmer: Alan McNeil"*. The title screen reads *"Epyx presents Winter Games by Action Graphics, © 1985 Epyx, Inc."*.
