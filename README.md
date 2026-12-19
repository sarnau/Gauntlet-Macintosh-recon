# Gauntlet for the Macintosh — analysis and source recreation

Gauntlet for the Mac (Mindscape / Tengen, 1989) ships in two builds: black-and-white on disk 1 and
16-colour (Mac II) on disk 2. This repository holds a full analysis of both and a **byte-identical
source recreation**. Compiling `src/` and `src_color/` with the original compiler, Borland Turbo
Pascal 1.1 for the Macintosh, inside an emulated Mac gives application files identical to the ones
on the original disks. That covers every CODE resource, the whole resource fork and the Finder
information. The build ends with a floppy image for each build whose files are all identical to the
original disk's. How this is checked is described under [Proof](#proof).

- **[ANALYSIS.md](ANALYSIS.md):** the analysis. It covers the media, program structure, compiler,
  graphics, level format, monster AI, scoring and items, sound, the save format, bugs, and the
  source recreation.
- **[ARCHITECTURE.md](ARCHITECTURE.md):** how the game is designed and works as a whole: segments and
  layers, the state machine, the world model, one frame step by step, rendering, actors, levels, sound,
  saved games, memory, the Color port, and what its design does well and badly.
- **[docs/TURBO_RULES.md](docs/TURBO_RULES.md):** how Turbo Pascal 1.1 lays out code. The
  recreation depends on these rules, and each is backed by an experiment in
  `research/turbo_experiments/`.
- **[docs/NAMES.md](docs/NAMES.md):** the names given to every former placeholder procedure,
  global and record field.
- **[docs/COLOR_MAP.md](docs/COLOR_MAP.md):** every Color procedure matched against the B&W build.
- **[docs/SOURCE.md](docs/SOURCE.md):** a guide to the recreated source: program structure, game
  states and the frame, every global, every procedure with its callers and callees, the assembler
  routines, and what the Color source changes.

## Layout

| Path | Contents |
|---|---|
| `src/`, `src_color/` | The recreated Pascal source of the B&W and Color builds, described procedure by procedure in [docs/SOURCE.md](docs/SOURCE.md). Each has `Gauntlet.pas` (types, globals at their A5 offsets, main program), one `segNN.inc` per CODE segment, `asm/*.s` (68000 assembler for the INLINE blitters and interrupt tasks), `Gauntlet.r` (resources, Rez-like), `rsrc/` (the pictures and bitmap sheets used by `Gauntlet.r`, as PNG; each picture also has a `.txt` recipe with its non-pixel bytes) and `Gauntlet.stamp` (the run-time leftovers the original files carry) |
| `data/` | The other two files on each disk: `Gauntlet.snds.r` (the sound file; its sounds are read from `sounds/*.wav`), `levels.txt` (the 127 levels as wall and object commands, each with an ASCII grid of the map; `tools/levels.py` turns it into `Level Data` and back, and `levels.py tomap` turns a level into a drawn 32×32 map that you edit directly) and `disk1.json`/`disk2.json` (volume name and dates, Finder information, and the leftover memory in the sound file) |
| `rmaker/` | The resource files as sources for RMaker, the resource compiler on the Turbo Pascal 1.1 disk (written by `tools/rmaker_src.py` from the `.r` files; see "Resources with RMaker" below) |
| `research/recreation/` | The record of how the skeletons were generated (`tools/skelgen.py`, `tools/colorskel.py`): procedure tables, the first names, and in `colormap/` the Color↔B&W maps and the early Ghidra function exports they were made from (`tools/colormap.py` regenerates `docs/COLOR_MAP.md` from them) |
| `tools/` | Python tools: disk and A2R decoding, resource forks, rendering, the build driver, Rez, the assembler bridge, Ghidra scripts (`tools/ghidra/`) and the scripted Mini vMac (`tools/mvm/`) |
| `research/turbo_experiments/` | Small Turbo Pascal programs and their compiled output, one per compiler rule |
| `docs/` | Reference documents; `docs/notes*/` are the historical per-segment working notes |
| `disk_images/`, `macbinary/`, `resources/` | The original flux images (`Gauntlet - Disk 1.a2r`, `Gauntlet - Disk 2.a2r`: Applesauce A2R, imaged by 4am), the 800K disks decoded from them (`tools/a2r2dsk.py`), and the files on them as MacBinary II plus every resource extracted (`tools/extract_disks.py`) |
| `level_editor.html` | A level editor that runs offline in any browser (`tools/build_editor.py`): paint a level with the game's tiles and sprites, see at once whether it fits the 512‑byte format, and save it into `levels.txt` (see "Designing levels" below) |
| `images/`, `sprites.html`, `map_viewer.html`, `sound.html`, `sounds/` | Two comparison images of the B&W and Color graphics (the sprite and tile sheets are in `src*/rsrc/`; the level renders are made by `tools/render_levels*.py`), the sprite browser (`tools/build_sprites.py`), the interactive level viewer (`tools/build_viewer.py`), the sound player (`tools/build_sounds.py`), and the sounds as WAV. The pages and renders are made from the sources (`tools/sources.py`), so an edited PNG, sound or level shows up in them |
| `Gauntlet.gpr` + `Gauntlet.rep/` | The Ghidra project (both builds named and commented from the source) |

## Building

Requirements:

- **Python 3 venv** at `.venv` with `machfs`, `macresources`, `pillow` and `numpy`; every tool runs
  with `.venv/bin/python`: `python3 -m venv .venv && .venv/bin/pip install machfs macresources pillow numpy`
  (numpy is only needed for the sprite browser, the level viewer and the level renders).
- **vasm** (Motorola syntax, `vasmm68k_mot`), at `~/.local/bin/vasmm68k_mot` or wherever `$VASM`
  points.
- **A Mac Plus ROM**, saved as `tools/mvm/vMac.ROM`. It is not included.
  - `tools/mvm/minivmac.app` is Mini vMac with a small automation patch (`tools/mvm/AUTOMATE.h`)
    that scripts keystrokes and screenshots.
- **Borland Turbo Pascal 1.1 and 1.00A for the Macintosh** disk images, not included. They go in
  `~/Downloads/Think Pascal/Turbo Pascal Mac 1.1/images/` and `.../Turbo Pascal Mac 1.00A/images/`,
  or wherever `$TP_DIR` points. The build boots the 1.00A system with Turbo 1.1 as its Finder.

Then:

```sh
tools/build_gauntlet.sh --make-slots 2       # create emulator slots build/mvm1, build/mvm2 (once)
tools/build_gauntlet.sh --slot 1             # B&W build
tools/build_gauntlet.sh --color --slot 2     # Color build
```

Each build:

1. checks that the assembled machine code in the Pascal files is up to date (`tools/asm2inc.py`);
2. compiles `Gauntlet.r` to a resource file (`tools/rez.py`, with the graphics read from PNG by `tools/art.py`);
3. compiles the program in the emulator;
4. compares every CODE resource with the original;
5. applies `Gauntlet.stamp` and compares the whole application with the file on the original disk;
6. writes the floppy, `build/out_mvmN/Gauntlet - Disk 1.dsk` (B&W) or `... Disk 2.dsk` (Color), with
   the application, `Gauntlet.snds` compiled from `data/Gauntlet.snds.r` and `Level Data` from
   `data/levels.txt`, and
   compares every file on it with the original disk (`tools/mkdisk.py`).

The last lines say `IDENTICAL` when everything matches. `--seg NN` limits the scoreboard to one
segment, `--procs` lists every procedure. After editing an `asm/*.s` file, run `.venv/bin/python
tools/asm2inc.py` before building.

`--disk-only` writes the floppy in under a second without compiling: it takes the application of the last
full build in that slot, or the original one from `macbinary/` (which the build reproduces exactly), adds
`Gauntlet.snds` and `Level Data` from `data/levels.txt`, and reports a changed `Level Data` as
`changed (your levels)` instead of failing:

```sh
tools/build_gauntlet.sh --slot 1 --disk-only            # disk 1 (B&W)
tools/build_gauntlet.sh --color --slot 2 --disk-only    # disk 2 (Color)
```

### Resources with RMaker

The build compiles the resources with `tools/rez.py`. To make them on the Mac itself, use the files in `rmaker/` with
RMaker, which came with Turbo Pascal 1.1. Put each group in one folder and compile in this order:

| Files | Compile first | Then | Result |
|---|---|---|---|
| `rmaker/bw/` | `GauntArt.R` (pictures, fonts, sprites as hex) | `Gauntlet.R` (dialogs, menus, icons; includes `GauntArt.Rsrc`) | `Gauntlet.Rsrc` for the B&W program |
| `rmaker/color/` | `GauntArt.R` | `Gauntlet.R` | `Gauntlet.Rsrc` for the Color program |
| `rmaker/` | `SndParts.R` (the longest sound in two parts) | `Gauntlet.snds.R` | `Gauntlet.snds`, for both |

Like the Pascal files they have Unix line ends here; RMaker needs a return (CR) instead: `tr '\n' '\r' < in > out`.

The files are generated: edit `Gauntlet.r` or its PNG files, then run `.venv/bin/python tools/rmaker_src.py write`.
`python3 tools/rmaker_src.py check` runs RMaker's own code in a CPU emulator and compares every resource. All names,
attributes and data are the same as in the original, except for two things that RMaker cannot write (the original was made
with ResEdit): the flag bytes of the dialogs (`$FFFF` instead of `$0100`, both mean "true") and the filler bytes behind
dialog texts of odd length. For the byte‑identical application use the normal build.

### Designing levels

1. Open `level_editor.html`, press **Load levels.txt…** and pick `data/levels.txt`.
2. Pick a record (1–7 are played first, in order; 118–127 are the treasure rooms), open it from the file,
   from the 1989 disk, or start **Empty**, and paint. The line above the map says whether the game will read
   the level back exactly, and how much of the 255 wall bytes and the 512‑byte record it uses.
3. **Save levels.txt** downloads the file with only that record replaced, as a drawn map. Copy it over
   `data/levels.txt` (Git shows what changed) and run `--disk-only`.
4. Boot `build/out_mvm1/Gauntlet - Disk 1.dsk` in an emulator and play.

While `data/levels.txt` holds your own levels, the full build reports `Level Data` as DIFFERENT, which is
the proof working as intended; `git checkout data/levels.txt` brings back the original levels. The flip
buttons show a level the way the game may mirror it (records 8–117), so you can check that it still works.
The page keeps your drawing in the browser between visits. `tools/levels.js` is the same map compiler as
`tools/levels.py`, and `tools/test_levels_js.py` holds the two to identical records and messages.

To copy the source's names, comments and types into Ghidra, see the files section of ANALYSIS.md
(`tools/ghidra_names.py` + `tools/ghidra/GauntletSyncNames.java`).

## Proof

The claim is that this source, compiled by the original compiler, gives exactly the shipped files.
Each build checks that itself, in four layers, and anyone can repeat it with the commands above.

1. **The reference is the original disk.** `disk_images/` holds the flux images of the original
   floppies (A2R). `tools/a2r2dsk.py` decodes them to 800K disk images, and `tools/extract_disks.py`
   extracts the files and resources that everything below is compared with.
2. **The compiler is the original one.** The source is compiled by Borland Turbo Pascal 1.1 itself,
   unmodified, running in an emulated Mac Plus; nothing reimplements or post-processes the compiler's
   code. The assembler routines are assembled with vasm into the INLINE words and code strings of the
   `.inc` files, and the build stops if those differ from what `asm/*.s` assembles to
   (`tools/asm2inc.py --check`).
3. **The code is compared byte for byte, untouched.** `tools/scoreboard.py` compares every CODE
   resource the compiler wrote with the original, and reports each procedure: B&W CODE 0–12,
   160 procedures, 118,482 bytes; Color CODE 0–11, 163 procedures, 93,270 bytes. All are identical
   before anything else is applied.
4. **The whole files are compared.** `tools/appfile.py` takes the application Turbo wrote and the one
   on the original disk, and compares them as complete MacBinary files: resource fork, data fork and
   Finder information. `tools/mkdisk.py` does the same for every file on the built floppy, the sound
   file and the level data included.

**What is not compiled.** Some bytes in the original files are not output of the source: memory
that happened to be left over on the developer's Mac when the file was written, and what the Finder
recorded later. They are kept as readable JSON and listed field by field: `Gauntlet.stamp` for each
application (Turbo's file-info buffer after the fork header, the map's handle and file reference
number, the master-pointer addresses of resources loaded when the file was written, the Color build's
CODE names read through a stray pointer, and the Finder's flags, icon position and dates), and
`data/diskN.json` for the disk (volume name and dates, each file's Finder information, the same kind
of leftover memory in `Gauntlet.snds`). In `Level Data`, the bytes after each level's object stream
are never read by the game; `data/levels.txt` keeps them as hex under `tail`. Before these are applied, 220 bytes of the B&W application,
246 of the Color application and 222 of the sound file differ, all in those places; none is code or
resource data. They only overwrite those fields, so any other difference still shows up in the
comparison of the whole files.

**What it does not prove.** That the text is the developers' text. Names, comments and layout do not
change the compiled bytes, so many sources compile identically; this is one of them. The disk images
are new HFS volumes, not copies of the originals: their files are identical, but the originals also
carry their history (a write count of 37 and 2,206, old catalog nodes, a Desktop file, the contents of
free blocks, and on disk 2 boot blocks), which is not part of the game.

## Status

Both builds are byte-identical, application files included, and the build writes both floppies.

- All 61 machine-code routines are assembler source.
- The graphics, sounds and levels are built from editable files (`rsrc/*.png`, `sounds/*.wav`, `data/levels.txt`).
- Every procedure, global and record field has a meaningful name.
- Every procedure has a comment, including the bugs found in the original code.

Gauntlet is © 1985, 1989 Tengen and Atari Games; Turbo Pascal is © Borland. This private
repository is for preservation and research.
