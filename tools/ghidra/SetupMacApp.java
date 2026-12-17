// Ghidra script: prepare a flat classic-Mac image built by tools/build_flat.py.
// Import the .bin as raw binary with language 68000:BE:32:Macintosh (no auto-analysis), then run with args:
//   <image>.bin.syms  <macsbug_names.txt>
// Sets A5=0x200000, creates functions at every jump-table target, makes JT entries thunks,
// applies MacsBug names, then run Auto-Analyze.
import ghidra.app.script.GhidraScript;
import ghidra.program.model.address.*;
import ghidra.program.model.lang.*;
import ghidra.program.model.symbol.*;
import ghidra.program.model.listing.*;
import java.math.BigInteger;
import java.io.*;

public class SetupMacApp extends GhidraScript {
  public void run() throws Exception {
    String[] a = getScriptArgs();
    Program p = currentProgram;
    AddressSpace sp = p.getAddressFactory().getDefaultAddressSpace();
    BufferedReader br = new BufferedReader(new FileReader(a[0]));
    String hdr = br.readLine();
    long below = Long.decode(hdr.split(" ")[1].split("=")[1]);
    Register a5 = p.getRegister("A5");
    p.getProgramContext().setValue(a5, sp.getAddress(0x10000), sp.getAddress(0x1EFFFF), BigInteger.valueOf(0x200000));
    SymbolTable st = p.getSymbolTable();
    st.createLabel(sp.getAddress(0x200000), "A5_WORLD", SourceType.USER_DEFINED);
    st.createLabel(sp.getAddress(0x200000 - below), "GLOBALS_START", SourceType.USER_DEFINED);
    String line;
    java.util.List<String[]> jt = new java.util.ArrayList<>();
    while ((line = br.readLine()) != null) jt.add(line.split(" "));
    for (String[] f : jt) {
      Address ta = sp.getAddress(Long.decode(f[3]));
      disassemble(ta);
      if (getFunctionAt(ta) == null) createFunction(ta, String.format("%s_%05x", f[2], Long.decode(f[3]) & 0xffff));
    }
    for (String[] f : jt) {
      Address ja = sp.getAddress(0x200000 + Long.decode(f[1].substring(3)));
      disassemble(ja);
      Function th = createFunction(ja, "JT_" + f[0]);
      Function tf = getFunctionAt(sp.getAddress(Long.decode(f[3])));
      if (th != null && tf != null) th.setThunkedFunction(tf);
    }
    if (a.length > 1) {
      br = new BufferedReader(new FileReader(a[1]));
      while ((line = br.readLine()) != null) {
        String[] f = line.trim().split(" ", 2);
        if (f.length < 2 || !f[1].matches("[A-Z0-9]+")) continue;
        Address ad = sp.getAddress(Long.parseLong(f[0], 16));
        disassemble(ad);
        Function fn = getFunctionAt(ad);
        if (fn == null) createFunction(ad, f[1]); else fn.setName(f[1], SourceType.USER_DEFINED);
      }
    }
    println("JT entries: " + jt.size());
  }
}
