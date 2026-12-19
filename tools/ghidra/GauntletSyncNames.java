// Apply the recreated source's names, comments, record types and constants (as enums) to a Gauntlet program in Ghidra.
// Input: the JSON written by tools/ghidra_names.py (arg 1), "dry" as arg 2 to only report.
// CODE n is loaded at n*$10000 (entry = n*$10000 + 4 + source offset); A5 = $200000.
//@category Gauntlet
import ghidra.app.script.GhidraScript;
import ghidra.app.cmd.disassemble.DisassembleCommand;
import ghidra.program.model.address.*;
import ghidra.program.model.data.*;
import ghidra.program.model.listing.*;
import ghidra.program.model.symbol.*;
import com.google.gson.*;
import java.io.FileReader;
import java.util.*;

public class GauntletSyncNames extends GhidraScript {
  DataTypeManager dtm;
  CategoryPath cat = new CategoryPath("/Gauntlet");
  Map<String, DataType> types = new HashMap<>();

  DataType put(DataType t) {
    DataType r = dtm.addDataType(t, DataTypeConflictHandler.REPLACE_HANDLER);
    types.put(t.getName().toLowerCase(), r);
    return r;
  }

  StructureDataType st(String name, int size) {
    StructureDataType s = new StructureDataType(cat, name, size, dtm);
    return s;
  }

  void field(StructureDataType s, int off, DataType t, String name, String c) {
    s.replaceAtOffset(off, t, t.getLength(), name, c);
  }

  DataType enumOf(JsonObject d, String name, String prefix) { return enumOf(d, name, prefix, 1); }

  /** Enum from the source constants with this prefix; of two names for one value the first wins.
      Left out: the bases sndXxx0, which are not slots, and tileFirstDoor, so that 11 is tileDoorUL. */
  DataType enumOf(JsonObject d, String name, String prefix, int size) {
    EnumDataType e = new EnumDataType(cat, name, size, dtm);
    Set<Long> seen = new HashSet<>();
    for (JsonElement x : d.getAsJsonArray("constants")) {
      JsonArray c = x.getAsJsonArray();
      String n = c.get(0).getAsString();
      long v = c.get(1).getAsLong();
      if (n.matches("snd\\w+0|tileFirstDoor")) continue;
      if (n.matches(prefix + "[A-Z].*") && seen.add(v)) e.add(n, v, c.get(2).getAsString());
    }
    return put(e);
  }

  void makeTypes(JsonObject d) {
    dtm = currentProgram.getDataTypeManager();
    DataType ps = enumOf(d, "PlayerState", "ps"), mt = enumOf(d, "MonsterType", "mt"),
             ma = enumOf(d, "MonsterAction", "ma"), sk = enumOf(d, "ShotKind", "sk");
    DataType cl = enumOf(d, "CharacterClass", "cl"), di = enumOf(d, "Direction", "dir");
    enumOf(d, "GameState", "st");
    enumOf(d, "GridId", "id");
    enumOf(d, "MapTile", "tile");
    enumOf(d, "ControlScheme", "ctl");
    enumOf(d, "SoundSlot", "snd", 2);
    enumOf(d, "SoundSlotLong", "snd", 4);
    // longint is Ghidra's long: its int has 2 bytes with this program's compiler spec
    DataType b = SignedByteDataType.dataType, w = ShortDataType.dataType, l = LongDataType.dataType;
    types.put("integer", w); types.put("longint", l); types.put("signedbyte", b);
    types.put("boolean", BooleanDataType.dataType); types.put("char", CharDataType.dataType);
    types.put("ptr", PointerDataType.dataType); types.put("handle", PointerDataType.dataType);
    types.put("0..255", ByteDataType.dataType);
    StructureDataType pt = st("Point", 4);
    field(pt, 0, w, "v", null); field(pt, 2, w, "h", null);
    DataType P = put(pt);
    StructureDataType rc = st("Rect", 8);
    field(rc, 0, w, "top", null); field(rc, 2, w, "left", null);
    field(rc, 4, w, "bottom", null); field(rc, 6, w, "right", null);
    DataType R = put(rc);
    types.put("windowptr", PointerDataType.dataType); types.put("grafptr", PointerDataType.dataType);
    types.put("dialogptr", PointerDataType.dataType);
    StructureDataType bm = st("BitMap", 14);
    field(bm, 0, PointerDataType.dataType, "baseAddr", null); field(bm, 4, w, "rowBytes", null);
    field(bm, 6, R, "bounds", null);
    put(bm);
    StructureDataType vb = st("VBLTask", 14);
    field(vb, 0, PointerDataType.dataType, "qLink", null); field(vb, 4, w, "qType", null);
    field(vb, 6, PointerDataType.dataType, "vblAddr", null); field(vb, 10, w, "vblCount", null);
    field(vb, 12, w, "vblPhase", null);
    put(vb);
    types.put("cgrafport", put(new TypedefDataType(cat, "CGrafPort",
        new ArrayDataType(ByteDataType.dataType, 108, 1), dtm)));
    types.put("grafport", types.get("cgrafport"));   // same 108 bytes
    types.put("paramblockrec", put(new TypedefDataType(cat, "ParamBlockRec",
        new ArrayDataType(ByteDataType.dataType, 80, 1), dtm)));
    StructureDataType pr = st("PlayerRec", 38);
    field(pr, 0, cl, "pClass", "0 Elf, 1 Valkyrie, 2 Warrior, 3 Wizard, 4 nobody");
    field(pr, 1, b, "pFrame", "animation frame (SpriteSet 2nd index)");
    field(pr, 2, di, "pDir", "facing direction mask 1 up 2 left 4 down 8 right");
    field(pr, 3, ps, "pState", "1 walking, 2 firing, 3 melee, 4 leaving by an exit");
    field(pr, 4, new ArrayDataType(b, 6, 1), "pPowers", "power-up owned flags");
    String[] ws = {"pShield", "pMagic", "pShotSpeed", "pShotPower", "pMelee", "pCapacity", "pKeys", "pPotions"};
    for (int i = 0; i < ws.length; i++) field(pr, 10 + 2 * i, w, ws[i], null);
    field(pr, 26, w, "y", null); field(pr, 28, w, "x", null);
    field(pr, 30, l, "pHealth", null); field(pr, 34, l, "pScore", null);
    put(pr);
    StructureDataType mr = st("MonsterRec", 14);
    field(mr, 0, mt, "mType", "1 ghost, 2 grunt, 3 sorcerer, 4 lobber, 5 demon, 6 death; 0 free");
    field(mr, 1, b, "mFrame", "0..3 walk, 4 special, 5 melee");
    field(mr, 2, w, "mStrength", null);
    field(mr, 4, w, "mY", null); field(mr, 6, w, "mX", null);
    field(mr, 8, di, "mDir", null);
    field(mr, 9, ma, "mAction", "1 walking, 2 special action, 3 melee");
    field(mr, 10, l, "mStamp", "frame counter at spawn (never read)");
    put(mr);
    StructureDataType sr = st("ShotRec", 12);
    field(sr, 0, sk, "sKind", "1..4 hero class+1, 5 fireball, 6 rock, 7 hit spark; 0 free");
    field(sr, 2, P, "sTarget", null); field(sr, 6, P, "sPos", null);
    field(sr, 10, b, "sDir", "direction; picture number for a rock or a hit spark, so not a Direction"); field(sr, 11, b, "sStep", null);
    put(sr);
    StructureDataType dp = st("DirProbe", 4);
    field(dp, 0, w, "dy", null); field(dp, 2, w, "dx", null);
    put(dp);
    types.put("spriteset", put(new TypedefDataType(cat, "SpriteSet",
        new ArrayDataType(new ArrayDataType(l, 7, 4), 13, 28), dtm)));
    types.put("str255", new ArrayDataType(ByteDataType.dataType, 256, 1));
  }

  /** Name the constant that a call pushes as an argument: equate on the MOVE.W #n,-(SP) that is
      "back" instructions before each call of the procedure (direct, or through the jump table). */
  void equates(JsonObject d, String proc, String prefix, int back) throws Exception {
    Map<Long, String> names = new HashMap<>();
    for (JsonElement x : d.getAsJsonArray("constants")) {
      JsonArray c = x.getAsJsonArray();
      String n = c.get(0).getAsString();
      if (n.matches(prefix + "[A-Z]\\w*[^0]")) names.putIfAbsent(c.get(1).getAsLong(), n);
    }
    Set<Address> entry = new HashSet<>();
    for (Symbol s : currentProgram.getSymbolTable().getGlobalSymbols(proc)) {
      entry.add(s.getAddress());
      for (Reference x : getReferencesTo(s.getAddress()))
        if (x.getReferenceType().isJump() && x.getFromAddress().getOffset() >= 0x200000L) entry.add(x.getFromAddress());
    }
    EquateTable et = currentProgram.getEquateTable();
    int calls = 0, named = 0;
    for (Instruction i : currentProgram.getListing().getInstructions(true)) {
      if (!i.getFlowType().isCall()) continue;
      boolean hit = false;
      for (Address f : i.getFlows()) hit |= entry.contains(f);
      for (Reference x : i.getReferencesFrom()) hit |= entry.contains(x.getToAddress());
      if (!hit) continue;
      calls++;
      Instruction p = i;
      for (int k = 0; k < back && p != null; k++) p = p.getPrevious();
      if (p == null || (p.getShort(0) & 0xffff) != 0x3F3C) continue;   // MOVE.W #n,-(SP)
      long v = p.getShort(2);
      String n = names.get(v);
      if (n == null) continue;
      Equate q = et.getEquate(n);
      if (q == null) q = et.createEquate(n, v);
      q.addReference(p.getAddress(), 0);
      named++;
    }
    println("equates: " + proc + " " + calls + " calls, " + named + " constants named");
  }

  /** Pascal type -> Ghidra type, or null when it is not understood. */
  DataType pascal(String t) {
    t = t.trim().replaceFirst("(?i)^packed\\s+", "");
    java.util.regex.Matcher m = java.util.regex.Pattern
        .compile("(?i)^array\\s*\\[([^\\]]+)\\]\\s*of\\s+(.+)$").matcher(t);
    if (m.matches()) {
      DataType e = pascal(m.group(2));
      if (e == null) return null;
      String[] dims = m.group(1).split(",");
      for (int i = dims.length - 1; i >= 0; i--) {
        String[] lh = dims[i].trim().split("\\.\\.");
        if (lh.length != 2) return null;
        int n;
        try { n = Integer.parseInt(lh[1].trim()) - Integer.parseInt(lh[0].trim()) + 1; }
        catch (NumberFormatException x) { return null; }
        e = new ArrayDataType(e, n, e.getLength());
      }
      return e;
    }
    return types.get(t.toLowerCase());
  }

  public void run() throws Exception {
    String[] a = getScriptArgs();
    boolean dry = a.length > 1 && a[1].equals("dry");
    JsonObject d = JsonParser.parseReader(new FileReader(a[0])).getAsJsonObject();
    if (!dry) makeTypes(d); else { dtm = currentProgram.getDataTypeManager(); }
    FunctionManager fm = currentProgram.getFunctionManager();
    SymbolTable symtab = currentProgram.getSymbolTable();
    Listing listing = currentProgram.getListing();
    int renamed = 0, created = 0, same = 0, bad = 0;
    for (JsonElement e : d.getAsJsonArray("procs")) {
      JsonObject p = e.getAsJsonObject();
      Address at = toAddr(p.get("addr").getAsLong());
      String name = p.get("name").getAsString();
      int op = currentProgram.getMemory().getShort(at) & 0xffff;
      // LINK A6 (4E56) or MOVEM.L regs,-(SP) (48E7) or the asm entry of an INLINE-only proc
      if (op != 0x4E56 && op != 0x48E7) {
        println("CHECK " + at + " " + name + " starts with " + Integer.toHexString(op));
      }
      Function f = fm.getFunctionAt(at);
      if (f == null) {
        Function in = fm.getFunctionContaining(at);
        if (dry) { println("NEW " + at + " " + name + (in != null ? " (inside " + in.getName() + ")" : "")); created++; continue; }
        if (listing.getInstructionAt(at) == null) {
          // an earlier wrong decode may overlap the entry: clear the code unit that covers it
          CodeUnit cu = listing.getCodeUnitContaining(at);
          if (cu != null && !cu.getMinAddress().equals(at))
            listing.clearCodeUnits(cu.getMinAddress(), at.add(1), false);
          DisassembleCommand dc = new DisassembleCommand(at, null, true);
          dc.applyTo(currentProgram, monitor);
        }
        f = createFunction(at, name);
        if (f == null) { println("FAILED " + at + " " + name); bad++; continue; }
        created++;
      }
      String old = f.getName();
      if (!old.equals(name)) {
        if (dry) println("RENAME " + at + " " + old + " -> " + name);
        else {
          f.setName(name, SourceType.USER_DEFINED);
          if (!old.startsWith("FUN_") && !old.matches("seg\\d+_[0-9a-f]+"))
            symtab.createLabel(at, old, SourceType.USER_DEFINED).setPrimary();
          f.getSymbol().setPrimary();
        }
        renamed++;
      } else same++;
      if (!dry) {
        StringBuilder c = new StringBuilder(p.get("header").getAsString());
        String desc = p.get("desc").getAsString();
        if (!desc.isEmpty()) c.append("\n").append(desc);
        c.append("\n[source: seg").append(String.format("%02d", p.get("seg").getAsInt()))
         .append(".inc $").append(String.format("%04X", p.get("off").getAsInt()))
         .append(" ").append(p.get("info").getAsString()).append("]");
        f.setComment(c.toString());
      }
    }
    println("procedures: " + renamed + " renamed, " + same + " already named, " + created + " created, " + bad + " failed");

    int gl = 0, typed = 0;
    List<String> untyped = new ArrayList<>();
    for (JsonElement e : d.getAsJsonArray("globals")) {
      JsonObject g = e.getAsJsonObject();
      Address at = toAddr(0x200000L + g.get("a5").getAsLong());
      String name = g.get("name").getAsString();
      if (dry) { println("GLOBAL " + at + " " + name); continue; }
      Symbol prim = symtab.getPrimarySymbol(at);
      if (prim == null || !prim.getName().equals(name)) {
        Symbol s = symtab.createLabel(at, name, SourceType.USER_DEFINED);
        s.setPrimary();
        gl++;
      }
      DataType t = pascal(g.get("type").getAsString());
      if (name.equals("gState")) t = types.get("gamestate");
      if (name.matches("gP[12]Controls")) t = types.get("controlscheme");
      if (name.equals("gCurSound")) t = types.get("soundslotlong");
      if (name.matches("gSpeech(First|Next)")) t = types.get("soundslot");
      if (name.equals("gMap")) t = new ArrayDataType(new ArrayDataType(types.get("maptile"), 32, 1), 32, 32);
      if (name.equals("gCollision") && t != null) {
        DataType id = types.get("gridid");
        t = new ArrayDataType(new ArrayDataType(id, 96, 1), 96, 96);
      }
      if (name.matches("gNextDir|g_DirRotations") && t != null) {
        DataType dr = types.get("direction");
        t = name.equals("gNextDir") ? new ArrayDataType(dr, t.getLength(), 1)
                                    : new ArrayDataType(new ArrayDataType(dr, 8, 1), t.getLength() / 8, 8);
      }
      if (t == null) { untyped.add(name + ": " + g.get("type").getAsString()); continue; }
      try {
        listing.clearCodeUnits(at, at.add(t.getLength() - 1), false);
        listing.createData(at, t);
        typed++;
      } catch (Exception x) { untyped.add(name + " (" + x.getMessage() + ")"); }
      // Turbo indexes array[lo..hi] from where element 0 would be; for lo <> 0 that address lies
      // in a neighbouring variable, so label it to show which array an access belongs to
      java.util.regex.Matcher lm = java.util.regex.Pattern
          .compile("(?i)^(packed\\s+)?array\\s*\\[\\s*(-?\\d+)\\s*\\.\\.").matcher(g.get("type").getAsString());
      if (lm.find() && t instanceof Array) {
        int lo = Integer.parseInt(lm.group(2));
        if (lo != 0) {
          Address z = at.subtract((long) lo * ((Array) t).getElementLength());
          String zn = name + "_0";
          boolean have = false;
          for (Symbol s : symtab.getSymbols(z)) if (s.getName().equals(zn)) have = true;
          if (!have) symtab.createLabel(z, zn, SourceType.USER_DEFINED);
          listing.setComment(z, CodeUnit.EOL_COMMENT, "element 0 of " + name + " (array starts at " + lo + ")");
        }
      }
      String note = g.get("type").getAsString() + (g.get("note").getAsString().isEmpty() ? "" : "; " + g.get("note").getAsString());
      listing.setComment(at, CodeUnit.PLATE_COMMENT, name + ": " + note);
    }
    // labels from the first Ghidra pass that the source names replace (the first three sat on
    // element 0 of arrays that start at 1, one record below the real array)
    for (String n : new String[] {"g_Players38b", "g_Monsters14b", "g_Projectiles12b",
                                  "g_CollisionGrid96x96", "g_MapCells32x32"})
      for (Symbol s : symtab.getGlobalSymbols(n))
        if (s.getSymbolType() == SymbolType.LABEL) { println("removed old label " + n); s.delete(); }
    if (!dry) {
      equates(d, "PlaySound", "snd", 1);
      equates(d, "QueueSpeech", "say", 1);
      equates(d, "LoadSoundSlot", "snd", 3);
    }
    println("globals: " + gl + " labels set, " + typed + " typed; untyped: " + untyped);
  }
}
