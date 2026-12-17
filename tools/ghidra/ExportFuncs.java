// Ghidra script: export every non-thunk function as "addr<TAB>name<TAB>mnemonic sequence".
// Arg: output .tsv path. Used by tools/ghidra/match_builds.py to carry names from B&W to Color.
import ghidra.app.script.GhidraScript;
import ghidra.program.model.listing.*;
import java.io.*;

public class ExportFuncs extends GhidraScript {
  public void run() throws Exception {
    PrintWriter w = new PrintWriter(new FileWriter(getScriptArgs()[0]));
    Listing l = currentProgram.getListing();
    for (Function f : currentProgram.getFunctionManager().getFunctions(true)) {
      if (f.isThunk() || f.getEntryPoint().getOffset() >= 0x1f0000) continue;
      StringBuilder sb = new StringBuilder();
      InstructionIterator it = l.getInstructions(f.getBody(), true);
      while (it.hasNext()) sb.append(it.next().getMnemonicString()).append(' ');
      w.println(Long.toHexString(f.getEntryPoint().getOffset()) + "\t" + f.getName() + "\t" + sb.toString().trim());
    }
    w.close();
  }
}
