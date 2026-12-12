// Installs call fixups (p-code injected in place of a call) as a program specification extension and
// assigns them to their functions. Stored in the program; the Ghidra installation is not changed.
//
// AddClamp (CODE 4:0x8ec) is a BSR helper of MoveActor with three outputs that custom storage cannot
// express: D0 (the clamped sum), A1 (advanced by 12) and D4's low byte (flags shifted left by 2, bit 0 =
// clamped at min, bit 1 = clamped at max). It also stores D0 back at A1-12. With the fixup the decompiler
// sees the real data flow and MoveActor's bounce code (NEG.L of the velocity) reappears. The final
// SP += 4 drops the return address the BSR pushed (the fixup replaces only the call, not the push).
//@category WinterGames
import ghidra.app.script.GhidraScript;
import ghidra.program.database.SpecExtension;
import ghidra.program.model.listing.Function;

public class WGCallFixups extends GhidraScript {
  static final String ADDCLAMP =
      "<callfixup name=\"WG_AddClamp\">\n"
    + "  <pcode>\n"
    + "    <body><![CDATA[\n"
    + "      D4b = D4b << 2;\n"
    + "      D1 = *:4 A1;\n"
    + "      D2 = *:4 (A1 + 4);\n"
    + "      D3 = *:4 (A1 + 8);\n"
    + "      A1 = A1 + 12;\n"
    + "      D0 = D0 + D1;\n"
    + "      if (D0 s>= D2) goto <nomin>;\n"
    + "      D0 = D2;\n"
    + "      D4b = D4b | 1;\n"
    + "      <nomin>\n"
    + "      if (D0 s<= D3) goto <nomax>;\n"
    + "      D0 = D3;\n"
    + "      D4b = D4b | 2;\n"
    + "      <nomax>\n"
    + "      *:4 (A1 - 12) = D0;\n"
    + "      SP = SP + 4;\n"
    + "    ]]></body>\n"
    + "  </pcode>\n"
    + "</callfixup>\n";

  public void run() throws Exception {
    SpecExtension ext = new SpecExtension(currentProgram);
    ext.addReplaceCompilerSpecExtension(ADDCLAMP, monitor);
    Function f = getFunctionAt(toAddr(0x408ec));
    if (f == null || !f.getName().equals("AddClamp")) throw new IllegalStateException("AddClamp not at 4:0x8ec");
    f.setCallFixup("WG_AddClamp");
    println("WG_CALL_FIXUPS AddClamp=" + f.getCallFixup());
  }
}
