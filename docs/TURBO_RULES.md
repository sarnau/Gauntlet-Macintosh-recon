# Turbo Pascal 1.1 (Mac) build rules for a byte-identical Gauntlet

These rules come from compiling small programs with the real Turbo Pascal 1.1 in the emulator
and comparing the output with Gauntlet's B&W CODE resources. Each rule names the experiment in
`research/turbo_experiments/<name>/` (source in `src/`, build output in `out/`) that shows it.

**Status.** Two real Gauntlet procedures were rebuilt byte for byte:
- CODE 9 JT[149] (98 bytes; experiment `m9a`).
- CODE 10 JT[166] (416 bytes, globals at the exact A5 offsets; experiment `m10a`).

The runtime plus all the toolbox glue in CODE 1 (`$0000–$218D`, 8,590 bytes) also comes out identical (`glue1`).

## 0. Tools and commands

```sh
# compile: boot the emulated Mac, open Main.pas in Turbo, Compile > To Disk (Cmd-K)
#   -> <out>/<App>.rsrc (resource fork), <out>/<App>/CODE_n.bin, opened.png, compiled.png, disk.dsk
MVM_DIR=$PWD/build/mvm1 .venv/bin/python tools/tpbuild.py compile <src dir> Main.pas <out dir> [Unit1.pas ...]
#   (extra files are compiled first, e.g. units; a compile takes about 25 s)
research/turbo_experiments/run.sh <experiment> Main.pas <slot 1-4>       # same, for research/turbo_experiments/<experiment>/src
# compare with resources/d1_Gauntlet
.venv/bin/python tools/cmpseg.py <out>/<App>.rsrc                      # all segments + CODE 0 summary
.venv/bin/python tools/cmpseg.py <out>/<App>.rsrc --seg 2=10 --procs   # built CODE 2 against Gauntlet CODE 10
.venv/bin/python tools/cmpseg.py ... --loose                           # ignore A5 displacements (JT calls, globals)
.venv/bin/python tools/tpdis.py <out>/<App>.rsrc [seg] [start end]     # disassembly with JT entry labels
python3 -I tools/tpunits.py <App.rsrc | CODE_1.bin>   # which Turbo unit routine sits where in CODE 1
python3 tools/globpad.py spec.txt   # VAR section that puts globals at exact A5 offsets (padding arrays)
.venv/bin/python tools/relgen.py out.Rel --src file.s  # MDS .Rel object for {$L}
```

- **Parallel runs:** `build/mvm1`–`build/mvm4` are private emulator copies, so four compiles can run at once (one per `MVM_DIR`).
- **Compile errors:** no APPL is made, and the error bar is visible in `compiled.png`.

## 1. Compiler options Gauntlet used

| Directive | Meaning (tested) | Gauntlet |
|---|---|---|
| `{$U-}` + `uses MemTypes, QuickDraw, OSIntf, ToolIntf, PackIntf;` | `$U-` stops the automatic PasInOut/PasConsole. Without it they add code, their init calls in the start-up code and 310 bytes of globals (`hello`). | Exactly this list. CODE 1 `$0000–$218D` is identical to Gauntlet with it (`glue1`). |
| `{$S+}` | Segmentation on. Without it, `{$S name}` is ignored and everything goes into CODE 1 with PC-relative calls (`seg1` vs `seg2`). | On from the start: the start-up code calls the runtime init through the JT. |
| `{$S name}` | Starts or continues the named segment (section 3). | 11 segments |
| `{$R-}` | Range checking off; this is the default. `{$R+}` adds `JSR $04EA` plus 2 bound words per index (`directives/dir_R`). | Off: Gauntlet has no checks. |
| `{$D+}` / `{$D-}` | Old-style MacsBug name after each procedure (section 2.9). | `+` for the code of CODE 3–6, `-` elsewhere |
| `{$B+}`, `{$T APPLIRON}`, `{$R file}` | Bundle bit, type/creator, resource file to copy into the app (`rsrc1`) | Used: `{$B+} {$T APPLIRON} {$R Gauntlet.Rsrc}` reproduce the whole application file. |
| `{$I}` | I/O checking: no difference without Pascal I/O | n/a |
| `{$L file}` | Links an MDS `.Rel` object (section 6) | Not used |
| `{$O file}` | Unit output library (`unit1`) | Not used |

- **Other letters:** `{$A+ $C+ $E+ $F+ $G+ $H+ $J+ $K+ $M+ $N+ $P+ $Q+ $V+ $W+ $X+ $Y+ $Z+}` all give "Invalid compiler directive" (`directives/`).
- **No typed constants:** `const x: integer = 5` is "'=' expected" (`tconst`). Gauntlet builds its tables at run time (StuffHex).
- **CASE:** uses `otherwise`, not `else`.
- **Line length:** lines must stay short; about 130 characters gives "Line too long".

## 2. Code generation (`cg1`, `cg2`, `params`, `orv`, `m9a`, `m10a`)

### 2.1 Procedure frame
- **Layout:** every procedure, function, nested procedure and the main body is `[4-byte slot] LINK A6,#-locals ... UNLK A6; return`. There are no MacsBug names unless `{$D+}` (2.9).
- **The 4-byte slot:**
  - It holds the `MOVEM.L regs,-(SP)` that saves registers.
  - When the procedure saves nothing, the slot stays `0000 0000` and sits in front of the LINK.
  - When it does save registers, the LINK moves up into the slot and the MOVEM follows it, so the procedure starts directly with `4E56`.
  - This explains every `0000 0000` in Gauntlet: 37 Gauntlet procedures start with LINK+MOVEM and no zeros.
  - Registers saved: D3 (expression temp after D0–D2), A2/A3 (WITH), and D2–D3/A2–A3 or D3–D4 in some Gauntlet procedures.
- **FOR loops:** the counter's remaining count lives in D7. D7 is saved around each loop with `MOVE.L D7,-(SP)` … `MOVE.L (SP)+,D7`, not with MOVEM, so the slot stays zero. Nested FOR loops reuse D7 and save it again. The pattern is `moveq #lo,d0; moveq #hi,d7; sub.w d0,d7; blt; …; dbf d7`.
- **Locals:** declared order goes downward from -1 or -2 (`i, r: integer` gives i = -2, r = -4). Bytes are not padded and anything larger is word-aligned. The frame size is rounded to even (`globodd`). Unused locals still take space. Set and expression temporaries (32 bytes for a `set of 0..255` constructor) are added to the frame.
- **Returns:**
  - No parameters: `UNLK; RTS`.
  - 4 bytes of parameters: `UNLK; MOVE.L (SP)+,(SP); RTS`.
  - Otherwise: `UNLK; MOVEA.L (SP)+,A0; ADDQ.L #n,SP` (n ≤ 8) or `LEA n(SP),SP`, then `JMP (A0)`.
- **`exit`:** compiles to `BRA` to the UNLK. A following `else` still gets its jump (dead code).

### 2.2 Parameters and results
- **Push order:** parameters are pushed left to right, so the last parameter is at 8(A6). Nested procedures get the static link as an extra last parameter: `MOVE.L A6,-(SP)` from the parent, `MOVE.L 8(A6),-(SP)` from a sibling.
- **By value:**
  - integer, char (word), boolean (byte pushed as a word slot), longint and pointers are pushed by value.
  - Point (4 bytes) is pushed by value with `MOVE.L`.
- **By address:**
  - Records larger than 4 bytes and strings are passed by address. The callee copies them into a local (records with `MOVE.L (A0)+,(A1)+`, strings with the runtime copy at `$0116`).
  - VAR parameters are passed as addresses.
- **Function results:** the caller reserves space (`SUBQ.L #2/#4,SP`) before the arguments. The callee stores the result at 8+params(A6) and the caller pops it. Assigning the function name stores to that slot directly; there is no local temporary.

### 2.3 Expressions
- **16-bit integer:** `MULS`/`DIVS`. `x*8` becomes `LSL #3`. `div` and `mod` by constants use `EXT.L; DIVS #c` (and `SWAP` for mod), even for powers of 2.
- **32-bit longint:** runtime calls (JT entries into CODE 1): multiply `$0000`, div `$001C`, mod `$005C`, operands in D0/D1.
- **Evaluation order:** commutative operators are normalised: `r + (1 shl (i-1))` and `(1 shl (i-1)) + r` give the same bytes (`m9a`).
- **Booleans:** fully evaluated (`Scc; NEG.B`, `AND.B`/`OR.B`), with no short-circuit.
- **Small helpers:** `abs` is `TST; BPL; NEG`, and `odd(x)` is `LSR.B #1; BCC`.
- **Byte-sized operands:** `b or 8` on a byte subrange is `OR.B`. `ord(b) or 8` is `EXT.W; ORI.W; MOVE.B`, which is what Gauntlet has (`orv`, `m10a`).
- **`case`:** always a compare chain (`CMPI.W #k; BNE` per label, `BLT/BGT` pairs for ranges), never a jump table, and `otherwise` comes last.
- **Sets:**
  - Constructors always go through the runtime: init `$02E6`, add element `$02FC`, assign `$0336` (with byte count), test `in` `$03C2`.
  - Elements are added in source order. Gauntlet's main has `state in [2, 1]` and `[0, 5, 6]`.
  - A set of at most 8 elements is 1 byte.
- **Strings:** assign is runtime `$0116` (with max length), compare is `$0134`.
- **Arrays:** the base address uses a virtual origin (`a[1..2]` of a 10-byte record is addressed from base - 10). Indexing is `index * size` (shift or `MULS`), then `LEA base(A5); ... (A0,D0.W)`.
- **WITH:** loads `LEA` into A2 (A3 for the next level).

### 2.4 INLINE procedures
`procedure X(a, b: Ptr); inline $48E7,$00C0,...;` pushes its arguments and then emits the words in place. Gauntlet's DRAWBLOC/DRAWSPRI blitters are Pascal procedures that call such inline procedures: each body pops its own arguments with `ADDA.L #8,SP` at the end. Toolbox traps are inline as well (OSIntf `FlushEvents` is `move.w #-1; clr.w; move.l (sp)+,d0; _FlushEvents`).

**Machine code in this recreation.** Turbo 1.1 has no assembler, so machine code can only be an INLINE word list or a hex string for StuffHex. The developer surely wrote it in assembler and pasted the words; our source does the same. All of it (the blitters, tile copies, row shifters and glyph movers of CODE 3–6, `GetScreenBase`, and the sound and mouse VBL tasks that CODE 2 builds with StuffHex) comes from `src/asm/*.s` and `src_color/asm/*.s`. `tools/asm2inc.py` assembles these with vasm (`vasmm68k_mot -Fbin -m68000 -no-opt`; `--opt-report` lists what vasm would encode differently without `-no-opt`). It then rewrites only the regions between `{ asm: file.s Label begin }` and `{ asm: file.s Label end }`, with each source instruction as a comment next to its words. `tools/build_gauntlet.sh` runs `asm2inc.py --check` first. After you edit a `.s` file, run `tools/asm2inc.py`. Keep each StuffHex piece to one word, and keep the split into calls: a `<Label>_partN` label starts a new call. StuffHex data tables stay hand-written hex.

### 2.5 Constants in code
- **Placement:** string and real constants go after the procedure's return, after the MacsBug name if there is one.
- **Order and padding:** they appear in source order, each padded to an even length, with no merging of duplicates (`'One'` three times gives three copies, `cg2`).
- **Reals:** stored as 10-byte extended.
- **Addressing:** constants are referenced with `PEA d(PC)`.

### 2.6 Globals (`glob`, `globodd`, `glue1`, `m10a`)
- **Start point:** QuickDraw's globals take A5-206..-1. The program's first global starts below -206.
- **Order:** global variables are allocated downward in declaration order. Later `var` sections between procedures continue the same sequence.
- **Byte objects:** these take 1 byte at any address:
  - boolean
  - enumerations of up to 256 values
  - subranges that fit in -128..127
  - sets of up to 8 elements
  - packed char and packed byte-sized fields
- **Word and larger:** everything else is word-aligned:
  - char is 2 bytes
  - 0..255 is 2 bytes
  - integer
  - longint, pointer, real (4 bytes)
  - records, arrays and strings (string[n] is n+1 bytes), even when their size is odd
- **Fields inside records:** these follow the same rules.
- **Below-A5 size:** CODE 0's below-A5 size is the total, rounded up to even.
- **Gauntlet:** the first declared global is the level-order table `array[1..120] of integer` at A5-446..-207 in B&W (its element-0 base, A5-448, is the address the code uses); 4 unreferenced bytes follow at -450..-447. The single-byte padding Turbo inserts before word-aligned globals needs no declaration (both builds stay identical without it).
- **Placing a global at a known offset:** use `tools/globpad.py` to generate padding arrays, as `m10a` does.

### 2.7 Units (`unit1`)
A unit compiled with `{$O lib}` and used with `{$U lib}`, plus `uses {$S seg} Unit`, behaves like this:
- its globals sit next to A5, before the program's;
- its code goes into the segment named in `uses`, after the program's procedures in that segment;
- all of its procedures get JT entries after the program's entries of that segment (interface first).

### 2.8 Toolbox calls
- **Traps:** inline.
- **Glue:** routines that are not traps call the unit glue in CODE 1 through the JT.

### 2.9 MacsBug names (`directives/dir_D`, `seg3`, `dplace`, `dplace2`)
- **Format:** with `{$D+}` each procedure is followed by 8 bytes: the name upper-cased and cut to 8 characters, padded with spaces, the first byte with bit 7 set. `A` becomes `C1 20 20 20 20 20 20 20`; LongNameProc becomes `LONGNAME`.
- **When the name is emitted:** the `$D` state counts at the procedure *heading*. `procedure X; {$D-} begin…` still names X, while `procedure {$D-} X;` does not.
- **Main program:** never gets a name.

## 3. Segmentation and the jump table (`seg2`, `seg3`, `fwd`, `fwd2`, `uncalled`, `rel3`)

- **Segment numbering:** with `{$S+}`, `{$S name}` switches segments. CODE ids are given in the order a name first appears: CODE 2 for the first name, CODE 3 for the next, and so on. Naming a segment again continues it, and its code is appended.
  - Code before the first `{$S name}` goes to CODE 1.
  - The main program body always goes to CODE 1, whatever segment is active.
  - Segment names are not stored anywhere in the output, so Gauntlet's names cannot be recovered and do not matter.
- **Calls:** every call to a Pascal procedure is `JSR n(A5)`, even inside the same segment. Taking a procedure's address (`@P`, as in `UnloadSeg(@P)`) gives its JT address `PEA n(A5)`.
- **Which procedures get a JT entry:** exactly the procedures that are referenced (called or `@`-taken) somewhere. An unreferenced procedure is still compiled into its segment but gets no entry (`uncalled`). Gauntlet has 4 such dead procedures, at CODE 6 $15DC (DRAWCODE), CODE 7 $0A62, CODE 8 $14A8 and CODE 11 $0B8C.
- **JT order:**
  - Entries are grouped by segment in CODE-id order.
  - Within a segment they follow the order in which the procedures were first declared (`forward` declarations and nested headings count). A nested procedure's body comes before its parent's body, but the parent's entry comes first (`seg3`).
  - The segment of a forward-declared procedure is the segment of its body, wherever the `forward` stands (`fwd2`).
  - Gauntlet's out-of-order entries come from forward declarations (and a few nested procedures, for example CODE 9 JT[150] with 151–152): in each segment the procedures called from other segments get low JT numbers while their bodies come later. One example is CODE 10 JT[164] UpdateMonsters, whose body is last.
- **CODE 1's jump table:**
  1. [0] the start-up code (`JSR init(A5); JSR main(A5); _ExitToShell`, placed after the main body)
  2. [1] the main body
  3. referenced CODE 1 user procedures and `{$L}` externals, in declaration order
  4. referenced unit glue, grouped by unit in reverse `uses` order (PackIntf, ToolIntf, OSIntf), ascending within each unit
  5. referenced runtime (PasSystem) routines, with the runtime init `$04AE` first

  The order does not depend on which order the routines are referenced in (`glue1` vs `glue2`). Gauntlet's JT[2–4] are PackIntf, JT[5–27] OSIntf, JT[28] init and JT[29–37] runtime, which fits this.
- **Segment header:** `firstJT*8, count`. CODE 0 holds above A5 (32 + 8·n), below A5 (globals), JT length and 32, then entries of the form `offset, 3F3C seg, A9F0`.
- **Resource attributes:** CODE 1 has attributes $14, the others $20, the same as Gauntlet.
- **Gauntlet's segments 3–12:** each starts with an empty procedure (`LINK #0; UNLK; RTS`). CODE 12's preloader calls it to load the segment (LOADBLOC, LOADSPRI, LOADSCRO, LOADSCRE…). These are ordinary Pascal procedures declared first in their segment.

## 4. Program or units?

Gauntlet is one program, not a program plus units:
- (a) In CODE 6/8/9/10/11 the empty LOAD procedure is called from CODE 12 but is not among the low, pre-declared JT entries. In a unit it would have to be in the interface, so it would come first.
- (b) The pre-declared entries are almost exactly the procedures called from other segments, which fits forward declarations.
- (c) Nothing in any segment fits a unit's layout (section 2.7).

Every procedure body (with its string constants) fits the Turbo frame pattern. **There is no hand-written assembly linked as an object:** the "assembly" routines with MacsBug names are Pascal procedures compiled with `{$D+}` that call INLINE procedures. The VBL sound task is built at run time with StuffHex.

## 5. CODE 1 contents (`hello`, `glue1`, `tools/tpunits.py`)

1. `$0000–$0513`: the PasSystem runtime (multiply, divide, string, set and init routines), always included in full.
2. The **entire** relocatable code (RELC resource in the Turbo application) of every unit in `uses`, in `uses` order. Turbo links whole units, not single routines. MemTypes and QuickDraw have no code. For Gauntlet this is:
   - OSIntf, 6,490 bytes at `$0514`
   - ToolIntf, 502 bytes at `$1E6E`
   - PackIntf, 298 bytes at `$2064`
3. User procedures of the main segment, in source order. Gauntlet has none.
4. `{$L}` object modules (`rel1`).
5. The main program body (Gauntlet `$218E`: slot + `LINK A6,#-32`; the 32 bytes are the set temporary).
6. The start-up code.

`glue1` (a program with exactly Gauntlet's `uses` list) gives CODE 1 identical to Gauntlet up to the main body's LINK operand.

## 6. Assembly: `{$L}` and MDS .Rel (`rel1`, `rel2`, `rel3`, `tools/relgen.py`)

- **Declaring and linking:**
  - `procedure X; external;` declares the routine. `{$L file.Rel}` links the object file, and Turbo looks for it on the volume (default directory `$L`).
  - The object's code goes into **CODE 1** (before the main body), whatever segment is active (`rel3`). It is included whole, every routine.
  - Its entries get JT entries like other procedures.
- **Format:** Turbo reads the MDS (Macintosh 68000 Development System) `.Rel` format, and TML Pascal's `SCSIGlue.Rel` links unchanged (`rel2`). The structure:
  - a long holding the trailer offset;
  - code records: `$C3 len name` (file name), `$C2` (statement), `$42 b b` (2 literal bytes), `$03 id.w …` (symbol reference), `$C0` (end);
  - a trailer: count.w, code size.l, 0.l, then `len name id.w value.l flags` (`$06` XDEF, `$08` XREF, `$02` local label).
- **`tools/relgen.py`:** writes literal code plus entry points, and Turbo linked its output byte-exact (`rel1`: `7007 4E75 4E71 4E75` came out unchanged). Gauntlet does not need it.

## 7. Recreation checklist
1. Write the header and `uses` list exactly as in section 1, with `{$S+}`.
2. Write the global `var` section in descending A5 order, starting at -206 (the first referenced global is at -448).
3. Write the procedures with segment directives in CODE order. Start each segment with forward declarations of the procedures that CODE 12/main call (in JT order), then the LOAD procedure, then the bodies in segment order.
4. Turn `{$D+}` on for the headings of CODE 3–6.
5. Finish with the main body.
6. Compare with `cmpseg.py`.

`m10a` shows how to rebuild a single procedure, using `globpad.py` to put globals at their exact offsets.

## 8. Unknown or not checked
- **Full resource fork:** `{$R file}` keeps the input file's layout: the type order, map order, data order and name list are copied unchanged, and CODE 0..n are appended at the end of the data and the map. With the input laid out like the original's (`src/Gauntlet.r`, `layout` statements), the result differs from the shipped application only in leftover memory (see `tools/appstamp.py`). `{$T APPLIRON}` sets type and creator, `{$B+}` the bundle bit. The whole application does not fit on an 800K build disk: `tools/tpbuild.py` takes the disk size from `TPBUILD_DISK_KB`.
- **Unit glue order inside one unit:** whether this is PTAB index order or address order. Both give the same order for Gauntlet's entries.
- **Register allocation:** the exact rule for when D2, D4 or A3 are saved (seen in 9 Gauntlet procedures).
- **Code generation not covered here:** reals, files and Pascal I/O, `goto`, and value parameters of arrays.
- **`{$L}` objects with XREFs** (calls back into Pascal or A5 references): not tested. relgen writes only literal code.
- **Directives:** whether `{$S Main}` puts later procedures back into CODE 1. The behaviour of `$I` and `$B` beyond what is listed.
