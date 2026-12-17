# Gauntlet for the Macintosh — analysis and source recreation

Gauntlet for the Mac (Mindscape / Tengen, 1989) ships in two builds: black-and-white on disk 1 and
16-colour (Mac II) on disk 2. This repository holds a full analysis of both and a **byte-identical
source recreation**. Compiling `src/` and `src_color/` with the original compiler, Borland Turbo
Pascal 1.1 for the Macintosh, inside an emulated Mac gives application files identical to the ones
on the original disks. That covers every CODE resource, the whole resource fork and the Finder
information.

- **[ANALYSIS.md](ANALYSIS.md):** the analysis. It covers the media, program structure, compiler,
  graphics, level format, monster AI, scoring and items, sound, the save format, bugs, and the
  source recreation.
- **[docs/TURBO_RULES.md](docs/TURBO_RULES.md):** how Turbo Pascal 1.1 lays out code. The
  recreation depends on these rules, and each is backed by an experiment in
  `research/turbo_experiments/`.
- **[docs/NAMES.md](docs/NAMES.md):** the names given to every former placeholder procedure,
  global and record field.
- **[docs/COLOR_MAP.md](docs/COLOR_MAP.md):** every Color procedure matched against the B&W build.

## Layout

| Path | Contents |
|---|---|
| `src/`, `src_color/` | The recreated Pascal source of the B&W and Color builds. Each has `Gauntlet.pas` (types, globals at their A5 offsets, main program), one `segNN.inc` per CODE segment, `asm/*.s` (68000 assembler for the INLINE blitters and interrupt tasks), `Gauntlet.r` (resources, Rez-like), `rsrc/` (pictures and maps used by `Gauntlet.r`) and `Gauntlet.stamp` (the run-time leftovers the original files carry) |
| `research/recreation/` | The record of how the skeletons were generated (`tools/skelgen.py`, `tools/colorskel.py`): procedure tables, the first names, and in `colormap/` the Color↔B&W maps and the early Ghidra function exports they were made from (`tools/colormap.py` regenerates `docs/COLOR_MAP.md` from them) |
| `tools/` | Python tools: disk and A2R decoding, resource forks, rendering, the build driver, Rez, the assembler bridge, Ghidra scripts (`tools/ghidra/`) and the scripted Mini vMac (`tools/mvm/`) |
| `research/turbo_experiments/` | Small Turbo Pascal programs and their compiled output, one per compiler rule |
| `docs/` | Reference documents; `docs/notes*/` are the historical per-segment working notes |
| `disk_images/`, `macbinary/`, `resources/` | The original flux images (`Gauntlet - Disk 1.a2r`, `Gauntlet - Disk 2.a2r`: Applesauce A2R, imaged by 4am), the 800K disks decoded from them (`tools/a2r2dsk.py`), and the files on them as MacBinary II plus every resource extracted (`tools/extract_disks.py`) |
| `images/`, `sprites.html`, `map_viewer.html`, `sound.html`, `sounds/` | Rendered sprite and tile sheets, every level as an ASCII grid (`images/levels/levels.txt`; the level renders are made by `tools/render_levels*.py`), the sprite browser (`tools/build_sprites.py`), the interactive level viewer (`tools/build_viewer.py`), the sound player (`tools/build_sounds.py`), and the sounds as WAV |
| `Gauntlet.gpr` + `Gauntlet.rep/` | The Ghidra project (both builds named and commented from the source) |

## Building

Requirements:

- **Python 3 venv** at `.venv` with `machfs`, `macresources` and `pillow`:
  `python3 -m venv .venv && .venv/bin/pip install machfs macresources pillow numpy` (numpy is only
  for the sprite browser, level viewer and Color level renders).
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
2. compiles `Gauntlet.r` to a resource file (`tools/rez.py`);
3. compiles the program in the emulator;
4. compares every CODE resource with the original;
5. applies `Gauntlet.stamp` and compares the whole application with the file on the original disk.

The last line says `IDENTICAL` when everything matches. `--seg NN` limits the scoreboard to one
segment, `--procs` lists every procedure. After editing an `asm/*.s` file, run `.venv/bin/python
tools/asm2inc.py` before building.

To copy the source's names, comments and types into Ghidra, see the files section of ANALYSIS.md
(`tools/ghidra_names.py` + `tools/ghidra/GauntletSyncNames.java`).

## Status

Both builds are byte-identical, application files included.

- All 61 machine-code routines are assembler source.
- Every procedure, global and record field has a meaningful name.
- Every procedure has a comment, including the bugs found in the original code.

Gauntlet is © 1985, 1989 Tengen and Atari Games; Turbo Pascal is © Borland. This private
repository is for preservation and research.
