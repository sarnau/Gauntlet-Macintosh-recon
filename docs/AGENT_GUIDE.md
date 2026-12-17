# Guide for segment agents

The goal is Pascal source that Borland Turbo Pascal 1.1 for the Macintosh compiles into Gauntlet's code, byte for byte. Each agent owns one segment, CODE *NN*, and writes it in `src/segNN.inc`.

## Layout

| File | What it is | Who edits it |
|---|---|---|
| `src/Gauntlet.pas` | Program header (`{$U-} {$R-} {$S+}`, `uses MemTypes, QuickDraw, OSIntf, ToolIntf, PackIntf`), the record types, **all globals** at their original A5 offsets, the `{$I segNN.inc}` lines and the main body (CODE 1; already identical) | Coordinator only |
| `src/segNN.inc` | Everything in CODE *NN*, in the original body order | **The CODE *NN* agent only** |
| `skeleton/bw/stubs/` | The generated stubs, used by `--mine` | Nobody |
| `tools/skelgen.py` | Made the skeleton. **Never run it with `--force`**, because that overwrites `src/`. | Nobody |

Each include file starts with `{$S SegNN}` and its `{$D±}` line. It has two parts:

1. **Forward declarations.** They fix the order of the segment's jump-table entries. Do not reorder, add or remove them.
2. **One block per procedure, in the original body order.** A comment gives:
   - the procedure's offset in the segment (after the 4-byte CODE header, at its LINK; a zero slot comes before the LINK unless the procedure saves registers);
   - its `JT[n]`, or `DEAD` for procedures with no jump-table entry. Dead procedures must stay, because they take up space in the segment;
   - its size, its frame size (the LINK operand), and whether it saves registers;
   - its MacsBug name and its Ghidra name, where they exist.

Nested procedures (those reached through a static link) are already nested in the skeleton.

Two procedures are already matched and must not be changed: CODE 9 `GetLevelByte` (JT[149]) and CODE 10 `ChooseDirToNearestPlayer` (JT[166]). They are examples of what matching code looks like.

### Stub bodies

A stub body only makes the calls the original makes, which keeps every jump-table entry referenced. The parameter lists come from the epilogue (bytes popped) and from how the code uses `n(A6)`. Their types are guesses: `integer` for a word, `SignedByte` for a byte pushed as a word, `longint`, or `Ptr` when the address is used. Variables named `sI`, `sL` and so on are stub helpers; delete them.

## Your rules

1. **Edit only `src/segNN.inc` for your own segment.**
2. Some changes must be **reported to the coordinator** instead of made yourself:
   - any global (name, type, size, splitting a padding array `xNNNN`/`gNNNN` into real variables);
   - a record type;
   - a forward declaration;
   - the parameter list or result type of a procedure that other segments call;
   - a procedure name used in another file.

   Write the request precisely, for example: "gNNNN at A5-1234 is `array[1..8] of integer`, used as …". Until it is merged, work with what is there. For example, use `gXXXX` with a type cast, or leave that one procedure as DIFF.
3. Parameter lists of procedures that **only your segment** calls are yours to fix. Change both the forward declaration and the body heading. In Turbo, the body heading of a forward-declared procedure has no parameters.
4. Keep names that the jump table or other files refer to. Renaming a procedure that other files call needs the coordinator.

## Build and scoreboard

```sh
tools/build_gauntlet.sh --slot N --mine NN --seg NN           # your segment, with stubs for all other segments
tools/build_gauntlet.sh --slot N --mine NN --seg NN --procs   # every procedure, matched ones too
tools/build_gauntlet.sh --make-slots 8                        # creates build/mvm1..8 (once)
```

- **Slots:** each concurrent build needs its own emulator slot (`--slot N`, or `MVM_DIR=build/mvmN`). Agree on a slot number with the coordinator. Do not share a slot with anyone, because two builds in one slot overwrite each other's disk.
- **`--mine NN`:** takes your include file from `src/` and every other segment from the stubs, so other agents' half-finished files cannot break your build. Without `--mine`, the whole current `src/` is built.
- **Time:** a build takes about 20–30 s.
- **Output:** everything goes to `build/out_mvmN/`:
  - `Gauntlet.rsrc` and `Gauntlet/CODE_n.bin`;
  - `compiled.png`, Turbo's screen after compiling. Look at it when the build fails: it shows the error message and the line;
  - `build.log`.
- **Scoreboard:**
  - `CODE 0`: globals size, JT segment numbers and JT order. JT *offsets* can only match once every procedure before them has the right size, so expect differences there.
  - `CODE 1`: identical-prefix length.
  - Per procedure, matched by JT index (dead procedures by their order):
    - `same`: identical at the original offset;
    - `moved`: identical bytes at another offset, so an earlier procedure has the wrong size;
    - `loose`: identical once A5 displacements are masked, so a global or JT offset is wrong. Report it if the cause is a global;
    - `DIFF built $X n bytes, first diff +$Y`: different. Compare `build/out_mvmN/Gauntlet/CODE_NN.bin` with the original.
  - `bytes`: bytes of the original covered by `same` and `moved` procedures.
- **Disassembly:**
  - `.venv/bin/python tools/tpdis.py build/out_mvmN/Gauntlet.rsrc NN [start end]` disassembles your build;
  - the original is in Ghidra (below), or as a listing from `python3 tools/disasm/dis.py resources/d1_Gauntlet <out dir>` (its offsets *include* the 4-byte header, so they are 4 higher);
  - `tools/cmpseg.py <app.rsrc> --seg NN --procs` gives a second opinion.
- **Ghidra:** the B&W image puts CODE n at n·$10000, +4 for the header, with A5 = $200000. So global A5−d is at $200000−d.

Work from the top of the segment down. A procedure of the wrong size moves everything after it, and those procedures then show as `moved` once they match. A matching procedure stays matched, wherever it ends up.

## Codegen rules (details in [TURBO_RULES.md](TURBO_RULES.md))

### Frame and returns

- **Frame:** `[slot] LINK A6,#-locals … UNLK A6; return`.
- **Register saves:** when registers are saved, the procedure starts with the LINK, and `MOVEM.L regs,-(SP)` follows it. Otherwise a zero slot comes before the LINK.
- **Locals** are allocated downward in declaration order. 1-byte types can sit at any address; everything else is word-aligned.
- **Returns:**
  - no parameters: `UNLK; RTS`;
  - 4 bytes of parameters: `move.l (sp)+,(sp); rts`;
  - otherwise: `movea.l (sp)+,a0; addq/lea; jmp (a0)`.
- **`exit`** is a BRA to the UNLK. A dead else-branch BRA is still emitted.

### Parameters

- Pushed left to right, so the last parameter is at `8(A6)`.
- A nested procedure gets a static link as an extra, last parameter: `move.l a6,-(sp)` from its parent, `move.l 8(a6),-(sp)` from a sibling.
- Value records over 4 bytes and strings are passed by address and copied by the callee.
- Boolean and byte parameters are pushed as a byte in a word slot. Char is a word.
- For a function, the caller first reserves the result space (`subq #2/#4,sp`).

### Registers

- FOR loops count in D7, saved with `move.l d7` around the loop.
- `with` uses A2, then A3.
- Expression temporaries are D0–D2, then D3.

### Expressions

- **Integer arithmetic** uses `muls`/`divs`. `*8` becomes `lsl`. `div`/`mod` by a constant is `ext.l; divs` (plus `swap` for mod).
- **Longint** `div` and `mod` call the runtime (JT[29], JT[30]). Gauntlet has no JT entry for longint multiply, so it never multiplies two longints.
- **Commutative operands are normalised:** `a + b` and `b + a` can give different code. Try both orders.
- **Booleans** are evaluated in full with `Scc`/`neg`.
- **Builtins:** `abs` is `tst/bpl/neg`; `odd` is `lsr.b #1; bcc`.
- **Byte variables:**
  - `b or 8` on a byte variable gives `or.b`, while `ord(b) or 8` gives `ext.w; ori.w` (see `ChooseDirToNearestPlayer`);
  - `SignedByte`/subrange bytes are extended with `ext.w`;
  - `0..255` takes a word.

### Statements

- **CASE** is always a compare chain. Use `otherwise`, not `else`.
- **Sets** use the runtime: JT[34] init, JT[35] add element (in source order), JT[36] add range, JT[37] `in` test.
- **Strings:**
  - JT[32] assign, JT[31]/JT[33] concat;
  - string constants go after the procedure's return (and after its MacsBug name), each padded to an even length, in source order and never merged.
- **Arrays** use a virtual origin: `lea base-low*size(A5)` plus `index*size`. The low bound shows in the displacement.

### MacsBug names

- With `{$D+}` at the procedure heading, the procedure gets an 8-byte name: its first 8 characters in upper case.
- CODE 3–6 use `{$D+}`; all other segments use `{$D-}`.
- A name in the skeleton that is exactly a MacsBug name (for example `DRAWBLOC`) must keep those first 8 letters. You may report a longer real name that starts with them.

### Syntax and calls

- **Turbo syntax:** no typed constants; lines must be short ("Line too long" is an error).
- **INLINE:** `procedure X(a, b: Ptr); inline $48E7, ...;` pushes the arguments and emits the words in place (TURBO_RULES 2.4). The CODE 3–6 blitters are built this way. Toolbox traps from the units are inline too.
- **Calls** are always `JSR n(A5)`, even within a segment. `@Proc` gives `PEA n(A5)`.
