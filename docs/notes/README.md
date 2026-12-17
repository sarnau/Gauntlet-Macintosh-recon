# Working notes (historical)

These notes were written segment by segment while the source was being recreated. They record how
each segment was matched, and they mention private work folders (`build/work_segNN/`,
`build/work_color_segNN/`, `build/merge/`) and generators that were retired and removed once the
recreation was finished:

- the INLINE hex generators (`gen.py`) were replaced by real 68000 assembler in `src/asm/` and
  `src_color/asm/`, assembled with vasm by `tools/asm2inc.py`;
- the patched globals and stub fixes were merged into `Gauntlet.pas` and the stubs in `research/recreation/`;
- many identifiers named here were renamed afterwards (see `docs/NAMES.md`).

The current state is in `src/`, `src_color/`, `ANALYSIS.md`, `docs/TURBO_RULES.md` and `docs/NAMES.md`.
