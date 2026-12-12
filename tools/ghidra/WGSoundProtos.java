// Prototypes for the hand-written assembly sound routines in CODE 3 (Pascal stack convention).
//@category WinterGames
import ghidra.app.script.GhidraScript;
import ghidra.program.model.listing.*;
import ghidra.program.model.data.*;
import ghidra.program.model.symbol.SourceType;
import java.util.*;
public class WGSoundProtos extends GhidraScript {
  void proto(long a, DataType t, int purge, String note) throws Exception {
    Function f = getFunctionAt(toAddr(a));
    if (f == null) f = createFunction(toAddr(a), null);
    List<ParameterImpl> ps = new ArrayList<>();
    if (t != null) ps.add(new ParameterImpl("p1", t, new VariableStorage(currentProgram, 4, t.getLength()), currentProgram));
    f.updateFunction("__stdcall", new ReturnParameterImpl(VoidDataType.dataType, VariableStorage.VOID_STORAGE, true, currentProgram),
        ps, Function.FunctionUpdateType.CUSTOM_STORAGE, true, SourceType.ANALYSIS);
    f.setStackPurgeSize(purge);
    f.setComment((f.getComment() == null ? "" : f.getComment() + "\n") + note);
    println(f.getEntryPoint() + " " + f.getSignature().getPrototypeString());
  }
  public void run() throws Exception {
    DataType h = currentProgram.getDataTypeManager().getDataType("/Macintosh/Toolbox/Handle");
    proto(0x30000, h != null ? h : new DWordDataType(), 4, "Assembly, Pascal stack convention: pops 4 (SndT resource handle)");
    proto(0x30018, null, 0, "Assembly: no arguments (stops the current sound)");
    proto(0x3004e, new ShortDataType(), 2, "Assembly, Pascal stack convention: pops 2 (SndT entry number, & 31)");
    proto(0x300ca, null, 0, "Assembly: no arguments (installs the sound VBL task)");
    proto(0x3012c, null, 0, "Assembly: no arguments (removes the sound VBL task, KillIO on the Sound Driver)");
  }
}
