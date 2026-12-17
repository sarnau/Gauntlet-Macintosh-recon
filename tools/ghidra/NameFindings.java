// Ghidra script: apply the function/global names found during the Gauntlet analysis (B&W build).
import ghidra.app.script.GhidraScript;
import ghidra.program.model.address.*;
import ghidra.program.model.symbol.*;
import ghidra.program.model.listing.*;

public class NameFindings extends GhidraScript {
  String[][] N = {
    {"9180c","LoadLevel"},{"904e8","DecodeWallStream"},{"90076","WallStream_Step"},{"902da","WallStream_Goto"},
    {"90ef4","DecodeObjectStream"},{"907d0","PlaceObjectCode"},{"910a4","AutoTileWallsDoors"},{"91284","AutoTileConnectors"},
    {"9103c","IsWallOrDoorCell"},{"9122c","IsConnectorCell"},{"90014","GetLevelByte"},{"91508","MirrorMapA"},{"9168a","MirrorMapB"},
    {"91c42","PickNextLevel"},{"b1358","PickupItem"},{"b1252","PoisonRemovePower"},{"8125e","DamagePlayer"},{"8199c","PlaySound"},
    {"800bc","PlaceCollisionObject"},{"818e6","SpawnMonster"},{"b0b12","UseMagicPotion"},{"c03d2","MoveShots"},{"c1464","GameLoop"},
    {"2267a","SelectFloorSet"},{"227fc","SelectWallSet"},{"20004","InitGlobalsAndTileTable"},{"1229a","Main"},
    {"a0820","UpdateMonsters"},{"a01b0","MonsterStepChase"},{"a0558","MonsterStepFlee"},{"a0010","ChooseDirToNearestPlayer"},
    {"80014","IsArea2x2Free"},{"8135e","LaunchProjectile"},{"8185c","KillMonster"},{"c024c","GeneratorSpawn"},{"80246","MoveActor"},
    {"b220e","UpdatePlayer"},{"8189c","MeleeHitMonster"},{"81742","HitGenerator"},{"b08de","MagicBlast"},
    {"b1a36","UseTransporter"},{"b19a6","TelefragMonster"},{"71002","InitPlayerClass"},{"81132","PlayerDies"}
  };
  public void run() throws Exception {
    AddressSpace sp = currentProgram.getAddressFactory().getDefaultAddressSpace();
    for (String[] e : N) {
      Function f = getFunctionAt(sp.getAddress(Long.parseLong(e[0], 16)));
      if (f != null) f.setName(e[1], SourceType.USER_DEFINED);
    }
    SymbolTable st = currentProgram.getSymbolTable();
    String[][] G = {{"1ffa3e","g_MapCells32x32"},{"1fd63e","g_CollisionGrid96x96"},{"1faaf6","g_TilePtrByCell"},{"1fa4d4","g_Players38b"},
                    {"1faf0c","g_CellToPixel"},{"1fb004","g_DirVectors"},
                    {"1fb0ea","g_Monsters14b"},{"1fbd38","g_DirRotations"},{"1fb02c","g_Projectiles12b"},{"1fa2ee","g_OnScreenMonsterCount"},
                    {"1fa2f4","g_P2InvisTimer"},{"1fa2f6","g_P1InvisTimer"}};
    for (String[] g : G) st.createLabel(sp.getAddress(Long.parseLong(g[0], 16)), g[1], SourceType.USER_DEFINED);
  }
}
