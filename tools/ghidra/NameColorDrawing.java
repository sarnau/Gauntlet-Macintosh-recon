// Names the Color build's rewritten drawing routines (CODE 3-5) and adds a plate comment to each.
// Pairs come from aligning call sites with the B&W build (tools/ghidra/pair_by_calls.py) and were
// checked by reading each routine. Run on Gauntlet_Color_Mac.bin.
import ghidra.app.script.GhidraScript;
import ghidra.program.model.listing.*;
import ghidra.program.model.symbol.SourceType;

public class NameColorDrawing extends GhidraScript {
  String[][] N = {
    {"30014", "DRAWBLOC", "Draw a 24x24 4-bit tile into the offscreen pixmap (B&W DRAWBLOC)."},
    {"40014", "DRAWSPRI", "Draw a 32x32 4-bit sprite into the offscreen pixmap; bytes equal to $77 are skipped, so colour 7 is transparent (B&W DRAWSPRI)."},
    {"50014", "COPYFROM", "CopyBits from the window into the offscreen pixmap (B&W COPYFROM)."},
    {"5003e", "COPYTOSC", "CopyBits from the offscreen pixmap to the window (B&W COPYTOSC)."},
    {"5082a", "EraseStatusGlyph", "EraseStatusGlyph(h, v, wide): set the port to the offscreen buffer and fill a 16x16 (wide) or 12x16 rect. Used by HIDEPOIN and ERASEITE."},
    {"5089a", "DrawGlyph16", "DrawGlyph16(h, v, bits): point the glyph pixmap at bits and CopyBits a 16x16 glyph to (h, v) offscreen. Digits and item icons."},
    {"508fe", "DrawGlyph12", "DrawGlyph12(h, v, bits): as DrawGlyph16 but 12 wide x 16 high. Inventory counter marks."},
    {"509c0", "DrawNumberRecursive", "Recursive decimal printer using DrawGlyph16. Only calls itself: dead code."},
    {"50a1c", "DRAW2DIG", "Draw a 2-digit number with DrawGlyph16 (B&W DRAW2DIG). Clock and level numbers below 100."},
    {"50a7c", "DRAW4DIG", "Draw a 4-digit number with DrawGlyph16 (B&W DRAW4DIG)."},
    {"50b40", "DRAW6DIG", "Draw a 6-digit number with DrawGlyph16 (B&W DRAW6DIG). Scores."},
    {"50cf2", "ShowLevelNumber", "ShowLevelNumber(level): clear the panel at (320..342, 336..512), draw PICT 9008 at (384, 320) and the level number with DRAW2DIG or DRAW4DIG. Split out of the B&W INTROSCR."},
    {"50d52", "ClearLevelPanel", "Fill rect top 320 left 336 bottom 342 right 512 (the level-number panel)."},
    {"50da6", "DRAWITEM", "DRAWITEM(player, slot, item): in player 1's or player 2's status block (marks at v=175 or 300, icons at v=103 or 228), draw item 7 as a 12x16 mark counting right from h=324, item 10 counting left from h=512, or items 11-16 as 16x16 icons (B&W DRAWITEM)."},
    {"50e9c", "ERASEITE", "ERASEITE(player, slot, item): erase what DRAWITEM drew with EraseStatusGlyph (B&W ERASEITE)."},
    {"514ce", "SPLASHSC", "Title/credits splash with PICTs and DRAWITEM samples (B&W SPLASHSC)."},
    {"51710", "REQUESTS", "Set the port to the offscreen buffer and CopyBits it to the window (B&W REQUESTS)."},
  };
  public void run() throws Exception {
    for (String[] e : N) {
      Function f = getFunctionAt(toAddr(Long.parseLong(e[0], 16)));
      if (f == null) { println("no function at " + e[0]); continue; }
      String old = f.getName();
      f.setName(e[1], SourceType.USER_DEFINED);
      f.setComment(e[2]);
      println(e[0] + " " + old + " -> " + e[1]);
    }
  }
}
