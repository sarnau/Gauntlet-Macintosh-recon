// Ghidra script for Gauntlet_Color_Mac.bin: apply names from research/recreation/colormap/color_names.tsv
// (output of match_builds.py) plus the Color-only routines identified by hand.
import ghidra.app.script.GhidraScript;
import ghidra.program.model.address.*;
import ghidra.program.model.listing.*;
import ghidra.program.model.symbol.*;
import java.io.*;

public class ApplyColorNames extends GhidraScript {
  public void run() throws Exception {
    AddressSpace sp = currentProgram.getAddressFactory().getDefaultAddressSpace();
    BufferedReader br = new BufferedReader(new FileReader(getScriptArgs()[0]));
    String line;
    while ((line = br.readLine()) != null) {
      String[] f = line.split("\t");
      Function fn = getFunctionAt(sp.getAddress(Long.parseLong(f[0], 16)));
      if (fn != null) { fn.setName(f[1], SourceType.USER_DEFINED); fn.setComment("Matched to B&W " + f[1] + " @" + f[3] + " (mnemonic similarity " + f[2] + ")"); }
    }
    String[][] X = {{"20c86","InitGlobalsAndTileTable"},{"2061a","SelectFloorSet"},{"20846","SelectWallSet"},
                    {"50068","LOADFLOO"},{"50294","LOADWALL"},{"20a4e","InitColorScreen"},{"20a1a","ShowAlertAndWait"}};
    for (String[] e : X) { Function fn = getFunctionAt(sp.getAddress(Long.parseLong(e[0], 16))); if (fn != null) fn.setName(e[1], SourceType.USER_DEFINED); }
    getFunctionAt(sp.getAddress(0x20a4e)).setComment("Requires the main screen at 4 bits/pixel (PixMap.pixelSize == 4); otherwise shows an alert and calls ExitToShell.");
    currentProgram.getSymbolTable().createLabel(sp.getAddress(0x1faaf6), "g_TilePtrByCell", SourceType.USER_DEFINED);
  }
}
