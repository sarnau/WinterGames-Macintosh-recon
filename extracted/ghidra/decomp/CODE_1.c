// ===== code1_start @ 00010000 (CODE 1:0x0) size=4 purge=? callers=[BobsledReadInput, Main]
// proto: undefined code1_start(void)  ret@<UNASSIGNED>

void code1_start(void)

{
  long in_stack_0000000c;
  undefined2 uStack00000156;
  undefined2 uStack00000166;
  undefined2 uStack0000017e;
  undefined2 uStack000001b6;
  undefined2 uStack000001d6;
  undefined2 uStack000001f6;
  undefined1 auStack_7ffffffe [2147482696];
  undefined1 auStack_3b6 [432];
  undefined2 uStack_206;
  undefined1 uStack_203;
  undefined2 uStack_1fa;
  char cStack_5d;
  undefined1 auStack_5c [72];
  undefined1 auStack_14 [4];
  sword sStack_10;
  undefined1 auStack_e [4];
  undefined1 auStack_a [2];
  undefined4 uStack_8;
  
  PasRT_Begin();
  in_stack_0000000c = -in_stack_0000000c;
  *(undefined4 *)(auStack_a + in_stack_0000000c + 2) = 0x10016;
  PasRT_InitHeap();
  *(undefined4 *)(auStack_a + in_stack_0000000c + 2) = 0x1001a;
  MoreMasters();
  *(undefined1 **)(auStack_a + in_stack_0000000c + 2) = auStack_3b6;
  MacTraps::InitGraf(*(GrafPtr **)(auStack_a + in_stack_0000000c + 2));
  *(undefined4 *)(auStack_a + in_stack_0000000c + 2) = 0;
  MacTraps::TickCount();
  MacTraps::InitFonts();
  *(undefined2 *)(auStack_a + in_stack_0000000c + 4) = 0xffff;
  *(undefined2 *)(auStack_a + in_stack_0000000c + 2) = 0;
  MacTraps::FlushEvents
            ((short)*(undefined4 *)(auStack_a + in_stack_0000000c + 2),
             (short)((ulong)*(undefined4 *)(auStack_a + in_stack_0000000c + 2) >> 0x10));
  MacTraps::InitWindows();
  MacTraps::InitMenus();
  *(undefined4 *)(auStack_a + in_stack_0000000c + 2) = 0;
  MacTraps::InitDialogs(*(ProcPtr *)(auStack_a + in_stack_0000000c + 2));
  MacTraps::TEInit();
  *(undefined2 *)(auStack_a + in_stack_0000000c + 4) = 0xffc9;
  *(undefined4 *)(auStack_a + in_stack_0000000c) = 0x10052;
  EnsureAltScreen(*(sword *)(auStack_a + in_stack_0000000c + 4));
  *(undefined4 *)(auStack_a + in_stack_0000000c) = 0x10056;
  (*(code *)&uStack00000156)();
  *(undefined2 **)(auStack_a + in_stack_0000000c) = &uStack00000156;
  MacTraps::UnloadSeg(*(void **)(auStack_a + in_stack_0000000c));
  uStack_8 = 0x10000;
  *(undefined4 *)(auStack_a + in_stack_0000000c) = 0;
  *(undefined4 **)(auStack_e + in_stack_0000000c) = &uStack_8;
  *(undefined4 *)(auStack_14 + in_stack_0000000c + 2) = 0x10070;
  MaxMem(*(sdword **)(auStack_e + in_stack_0000000c));
  uStack_8 = *(undefined4 *)(auStack_a + in_stack_0000000c);
  uStack_206 = 0x80;
  uStack_203 = 0;
  auStack_a[in_stack_0000000c + 2] = 1;
  *(undefined4 *)(auStack_e + in_stack_0000000c + 2) = 0x10086;
  (*(code *)&uStack000001d6)();
  do {
    *(undefined4 *)(auStack_e + in_stack_0000000c + 2) = 0x1008a;
    (*(code *)&uStack000001b6)();
  } while (cStack_5d == '\0');
  *(undefined4 *)(auStack_e + in_stack_0000000c + 2) = 0x10094;
  (*(code *)((long)register_SP + 0x24e))();
  *(undefined4 *)(auStack_e + in_stack_0000000c + 2) = 0x10098;
  (*(code *)&uStack0000017e)();
  *(undefined4 *)(auStack_e + in_stack_0000000c + 2) = 0x1009c;
  (*(code *)&uStack00000166)();
  *(undefined4 *)(auStack_e + in_stack_0000000c + 2) = 0x100a0;
  (*(code *)&uStack000001f6)();
  MacTraps::InitCursor();
  *(undefined1 **)(auStack_e + in_stack_0000000c + 2) = auStack_5c;
  MacTraps::SetCursor(*(Cursor **)(auStack_e + in_stack_0000000c + 2));
  *(undefined2 *)(auStack_a + in_stack_0000000c) = 0;
  *(undefined4 *)(auStack_e + in_stack_0000000c) = 0;
  *(undefined2 *)(auStack_14 + in_stack_0000000c + 4) = 0;
  *(undefined4 *)(auStack_14 + in_stack_0000000c) = 0x100b2;
  Eject(*(Str255 **)(auStack_e + in_stack_0000000c),*(sword *)(auStack_14 + in_stack_0000000c + 4));
  uStack_1fa = *(undefined2 *)(auStack_a + in_stack_0000000c);
                    /* WARNING: Subroutine does not return */
  *(undefined4 *)(auStack_e + in_stack_0000000c + 2) = 0x100ba;
  RebootViaROM();
}


// ===== Main @ 00010004 (CODE 1:0x4) size=182 purge=? callers=[]
// proto: undefined Main(void)  ret@<UNASSIGNED>

void Main(void)

{
  long in_stack_0000000c;
  undefined2 uStack00000156;
  undefined2 uStack00000166;
  undefined2 uStack0000017e;
  undefined2 uStack000001b6;
  undefined2 uStack000001d6;
  undefined2 uStack000001f6;
  undefined1 auStack_7ffffffe [2147482696];
  undefined1 auStack_3b6 [432];
  undefined2 local_206;
  undefined1 local_203;
  undefined2 local_1fa;
  char local_5d;
  undefined1 auStack_5c [72];
  undefined1 auStack_14 [4];
  sword sStack_10;
  undefined1 auStack_e [4];
  undefined1 auStack_a [2];
  undefined4 local_8;
  
  in_stack_0000000c = -in_stack_0000000c;
  *(undefined4 *)(auStack_a + in_stack_0000000c + 2) = 0x10016;
  PasRT_InitHeap();
  *(undefined4 *)(auStack_a + in_stack_0000000c + 2) = 0x1001a;
  MoreMasters();
  *(undefined1 **)(auStack_a + in_stack_0000000c + 2) = auStack_3b6;
  MacTraps::InitGraf(*(GrafPtr **)(auStack_a + in_stack_0000000c + 2));
  *(undefined4 *)(auStack_a + in_stack_0000000c + 2) = 0;
  MacTraps::TickCount();
  MacTraps::InitFonts();
  *(undefined2 *)(auStack_a + in_stack_0000000c + 4) = 0xffff;
  *(undefined2 *)(auStack_a + in_stack_0000000c + 2) = 0;
  MacTraps::FlushEvents
            ((short)*(undefined4 *)(auStack_a + in_stack_0000000c + 2),
             (short)((ulong)*(undefined4 *)(auStack_a + in_stack_0000000c + 2) >> 0x10));
  MacTraps::InitWindows();
  MacTraps::InitMenus();
  *(undefined4 *)(auStack_a + in_stack_0000000c + 2) = 0;
  MacTraps::InitDialogs(*(ProcPtr *)(auStack_a + in_stack_0000000c + 2));
  MacTraps::TEInit();
  *(undefined2 *)(auStack_a + in_stack_0000000c + 4) = 0xffc9;
  *(undefined4 *)(auStack_a + in_stack_0000000c) = 0x10052;
  EnsureAltScreen(*(sword *)(auStack_a + in_stack_0000000c + 4));
  *(undefined4 *)(auStack_a + in_stack_0000000c) = 0x10056;
  (*(code *)&uStack00000156)();
  *(undefined2 **)(auStack_a + in_stack_0000000c) = &uStack00000156;
  MacTraps::UnloadSeg(*(void **)(auStack_a + in_stack_0000000c));
  local_8 = 0x10000;
  *(undefined4 *)(auStack_a + in_stack_0000000c) = 0;
  *(undefined4 **)(auStack_e + in_stack_0000000c) = &local_8;
  *(undefined4 *)(auStack_14 + in_stack_0000000c + 2) = 0x10070;
  MaxMem(*(sdword **)(auStack_e + in_stack_0000000c));
  local_8 = *(undefined4 *)(auStack_a + in_stack_0000000c);
  local_206 = 0x80;
  local_203 = 0;
  auStack_a[in_stack_0000000c + 2] = 1;
  *(undefined4 *)(auStack_e + in_stack_0000000c + 2) = 0x10086;
  (*(code *)&uStack000001d6)();
  do {
    *(undefined4 *)(auStack_e + in_stack_0000000c + 2) = 0x1008a;
    (*(code *)&uStack000001b6)();
  } while (local_5d == '\0');
  *(undefined4 *)(auStack_e + in_stack_0000000c + 2) = 0x10094;
  (*(code *)((long)register_SP + 0x24e))();
  *(undefined4 *)(auStack_e + in_stack_0000000c + 2) = 0x10098;
  (*(code *)&uStack0000017e)();
  *(undefined4 *)(auStack_e + in_stack_0000000c + 2) = 0x1009c;
  (*(code *)&uStack00000166)();
  *(undefined4 *)(auStack_e + in_stack_0000000c + 2) = 0x100a0;
  (*(code *)&uStack000001f6)();
  MacTraps::InitCursor();
  *(undefined1 **)(auStack_e + in_stack_0000000c + 2) = auStack_5c;
  MacTraps::SetCursor(*(Cursor **)(auStack_e + in_stack_0000000c + 2));
  *(undefined2 *)(auStack_a + in_stack_0000000c) = 0;
  *(undefined4 *)(auStack_e + in_stack_0000000c) = 0;
  *(undefined2 *)(auStack_14 + in_stack_0000000c + 4) = 0;
  *(undefined4 *)(auStack_14 + in_stack_0000000c) = 0x100b2;
  Eject(*(Str255 **)(auStack_e + in_stack_0000000c),*(sword *)(auStack_14 + in_stack_0000000c + 4));
  local_1fa = *(undefined2 *)(auStack_a + in_stack_0000000c);
                    /* WARNING: Subroutine does not return */
  *(undefined4 *)(auStack_e + in_stack_0000000c + 2) = 0x100ba;
  RebootViaROM();
}


// ===== CompactMem @ 000100ca (CODE 1:0xca) size=10 purge=4 storage=custom callers=[]
// proto: sdword CompactMem(sdword cbNeeded)  ret@Stack[0x8]:4  params@[cbNeeded=Stack[0x4]:4]

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* Memory Manager glue with no callers
   asm: FUNCTION CompactMem(cbNeeded: Size): Size; falls into GlueSetMemErr (0xd4); no callers */

sdword CompactMem(sdword cbNeeded)

{
  Size SVar1;
  
  SVar1 = MacTraps::CompactMem(cbNeeded);
  _DAT_00000220 = 0;
  return SVar1;
}


// ===== GlueSetMemErr @ 000100d4 (CODE 1:0xd4) size=10 purge=-4 storage=custom callers=[MaxMem]
// proto: void GlueSetMemErr(void * retAddr)  ret@<VOID>  params@[retAddr=A1:4]

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* Common exit of the CompactMem/MaxMem glue: MemErr := D0, return
   asm: shared tail of the Memory Manager glue, reached by JMP with the return address in A1; 0xd4
   sets D0=0, 0xd6 keeps D0 and pushes A1, 0xd8 skips the push; MemErr := D0w; RTS to A1 (net SP
   change 0 = purge -4 against a call) */

void GlueSetMemErr(void *retAddr)

{
  _DAT_00000220 = 0;
  return;
}


// ===== MaxMem @ 000100e2 (CODE 1:0xe2) size=16 purge=4 storage=custom callers=[Main, OpenEventOverlay]
// proto: sdword MaxMem(sdword * grow)  ret@Stack[0x8]:4  params@[grow=Stack[0x4]:4]

/* asm: FUNCTION MaxMem(VAR grow: Size): Size; JMP GlueSetMemErr */

sdword MaxMem(sdword *grow)

{
  Size SVar1;
  sdword extraout_A0;
  void *retAddr;
  
  SVar1 = MacTraps::MaxMem();
  *grow = extraout_A0;
  GlueSetMemErr(retAddr);
  return SVar1;
}


// ===== NewHandle @ 000100f2 (CODE 1:0xf2) size=12 purge=4 storage=custom callers=[LoadPicFile, OpeningInit]
// proto: Handle NewHandle(sdword byteCount)  ret@Stack[0x8]:4  params@[byteCount=Stack[0x4]:4]

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* asm: FUNCTION NewHandle(byteCount: Size): Handle; JMP 0xd6 (MemErr := D0) */

Handle NewHandle(sdword byteCount)

{
  undefined2 extraout_D0w;
  Handle ppcVar1;
  
  ppcVar1 = MacTraps::NewHandle(byteCount);
  _DAT_00000220 = extraout_D0w;
  return ppcVar1;
}


// ===== DisposHandle @ 000100fe (CODE 1:0xfe) size=10 purge=4 storage=custom callers=[LoadPicFile, OpeningCleanup]
// proto: void DisposHandle(Handle h)  ret@<VOID>  params@[h=Stack[0x4]:4]

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* asm: PROCEDURE DisposHandle(h); JMP 0xd6 */

void DisposHandle(Handle h)

{
  undefined2 extraout_D0w;
  
  MacTraps::DisposeHandle(h);
  _DAT_00000220 = extraout_D0w;
  return;
}


// ===== HLock @ 00010108 (CODE 1:0x108) size=10 purge=4 storage=custom callers=[LoadPicFile, OpeningInit]
// proto: void HLock(Handle h)  ret@<VOID>  params@[h=Stack[0x4]:4]

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* asm: PROCEDURE HLock(h); JMP 0xd6 */

void HLock(Handle h)

{
  undefined2 extraout_D0w;
  
  MacTraps::HLock(h);
  _DAT_00000220 = extraout_D0w;
  return;
}


// ===== HUnlock @ 00010112 (CODE 1:0x112) size=10 purge=4 storage=custom callers=[CloseEventOverlay, LoadPicFile, OpeningInit, RunRegistration, RunResultsDialog, RunWorldRecords]
// proto: void HUnlock(Handle h)  ret@<VOID>  params@[h=Stack[0x4]:4]

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* asm: PROCEDURE HUnlock(h); JMP 0xd6 */

void HUnlock(Handle h)

{
  undefined2 extraout_D0w;
  
  MacTraps::HUnlock(h);
  _DAT_00000220 = extraout_D0w;
  return;
}


// ===== HPurge @ 0001011c (CODE 1:0x11c) size=10 purge=4 storage=custom callers=[CloseEventOverlay, ReleaseLIMT, RunRegistration, RunResultsDialog, RunWorldRecords]
// proto: void HPurge(Handle h)  ret@<VOID>  params@[h=Stack[0x4]:4]

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* asm: PROCEDURE HPurge(h); JMP 0xd6 */

void HPurge(Handle h)

{
  undefined2 extraout_D0w;
  
  MacTraps::HPurge(h);
  _DAT_00000220 = extraout_D0w;
  return;
}


// ===== HNoPurge @ 00010126 (CODE 1:0x126) size=10 purge=4 storage=custom callers=[LoadLIMT, Setup]
// proto: void HNoPurge(Handle h)  ret@<VOID>  params@[h=Stack[0x4]:4]

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* asm: PROCEDURE HNoPurge(h); JMP 0xd6 */

void HNoPurge(Handle h)

{
  undefined2 extraout_D0w;
  
  MacTraps::HNoPurge(h);
  _DAT_00000220 = extraout_D0w;
  return;
}


// ===== MoreMasters @ 00010130 (CODE 1:0x130) size=6 purge=0 storage=custom callers=[Main]
// proto: void MoreMasters(void)  ret@<VOID>

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* asm: PROCEDURE MoreMasters; JMP 0xd8 (MemErr := D0, RTS) */

void MoreMasters(void)

{
  undefined2 extraout_D0w;
  
  MacTraps::MoreMasters();
  _DAT_00000220 = extraout_D0w;
  return;
}


// ===== BlockMove @ 00010136 (CODE 1:0x136) size=16 purge=12 storage=custom callers=[CopyAltPageToScreen, EnterRegistration, RunRegistration, UnpackSpriteFrame]
// proto: void BlockMove(Ptr srcPtr, Ptr destPtr, sdword byteCount)  ret@<VOID>  params@[srcPtr=Stack[0xc]:4, destPtr=Stack[0x8]:4, byteCount=Stack[0x4]:4]

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* asm: PROCEDURE BlockMove(srcPtr, destPtr: Ptr; byteCount: Size); JMP 0xd6 */

void BlockMove(Ptr srcPtr,Ptr destPtr,sdword byteCount)

{
  undefined2 extraout_D0w;
  
  MacTraps::BlockMove(srcPtr,destPtr,byteCount);
  _DAT_00000220 = extraout_D0w;
  return;
}


// ===== Delay @ 00010146 (CODE 1:0x146) size=14 purge=8 storage=custom callers=[HotDogScore, ShowJudgesScores]
// proto: void Delay(sdword numTicks, sdword * finalTicks)  ret@<VOID>  params@[numTicks=Stack[0x8]:4, finalTicks=Stack[0x4]:4]

/* asm: PROCEDURE Delay(numTicks: LONGINT; VAR finalTicks: LONGINT) */

void Delay(sdword numTicks,sdword *finalTicks)

{
  long lVar1;
  long *extraout_A1;
  
  lVar1 = MacTraps::Delay(numTicks);
  *extraout_A1 = lVar1;
  return;
}


// ===== RebootViaROM @ 00010154 (CODE 1:0x154) size=10 purge=0 storage=custom callers=[Main]
// proto: void RebootViaROM(void)  ret@<VOID>

/* asm: jumps to ROMBase+10 (ROM boot entry) */

void RebootViaROM(void)

{
  (*(code *)(ROMBase + 10))();
  return;
}


// ===== FSOpen @ 0001015e (CODE 1:0x15e) size=58 purge=10 storage=custom callers=[LoadPicFile, OpenRecordsFile]
// proto: short FSOpen(Str255 * fileName, sword vRefNum, sword * refNum)  ret@Stack[0xe]:2  params@[fileName=Stack[0xa]:4, vRefNum=Stack[0x8]:2, refNum=Stack[0x4]:4]

/* Lisa Pascal: callee pops 10 arg bytes, result slot (2 bytes) at A6+18 */

short FSOpen(Str255 *fileName,sword vRefNum,sword *refNum)

{
  OSErr OVar1;
  long extraout_A0;
  IOParamPB pb;
  
  pb.ioNamePtr = fileName;
  pb.ioVRefNum = vRefNum;
  pb.ioVersNum = 0;
  pb.ioPermssn = 0;
  pb.ioMisc = (Ptr)0x0;
  OVar1 = MacTraps::PBOpenSync((ParmBlkPtr)&pb);
  *refNum = *(sword *)(extraout_A0 + 0x18);
  return OVar1;
}


// ===== FSClose @ 00010198 (CODE 1:0x198) size=28 purge=2 storage=custom callers=[CloseRecordsFile, LoadPicFile]
// proto: short FSClose(sword refNum)  ret@Stack[0x6]:2  params@[refNum=Stack[0x4]:2]

/* Lisa Pascal: callee pops 2 arg bytes, result slot (2 bytes) at A6+10 */

short FSClose(sword refNum)

{
  OSErr OVar1;
  IOParamPB pb;
  
  pb.ioRefNum = refNum;
  OVar1 = MacTraps::PBCloseSync((ParmBlkPtr)&pb);
  return OVar1;
}


// ===== FSRead @ 000101b4 (CODE 1:0x1b4) size=4 purge=10 storage=custom callers=[LoadPicFile, OpenRecordsFile]
// proto: short FSRead(sword refNum, sdword * count, Ptr buffPtr)  ret@Stack[0xe]:2  params@[refNum=Stack[0xc]:2, count=Stack[0x8]:4, buffPtr=Stack[0x4]:4]

/* WARNING: Removing unreachable block (ram,0x000101e6) */
/* Lisa Pascal: callee pops 10 arg bytes, result slot (2 bytes) at A6+18 (shares FSWrite's body,
   D1=false selects _Read) */

short FSRead(sword refNum,sdword *count,Ptr buffPtr)

{
  OSErr OVar1;
  long extraout_A0;
  IOParamPB pb;
  
  pb.ioBuffer = buffPtr;
  pb.ioRefNum = refNum;
  pb.ioReqCount = *count;
  pb.ioPosMode = 0;
  pb.ioPosOffset = 0;
  OVar1 = MacTraps::PBReadSync((ParmBlkPtr)&pb);
  *count = *(sdword *)(extraout_A0 + 0x28);
  return OVar1;
}


// ===== FSWrite @ 000101b8 (CODE 1:0x1b8) size=72 purge=10 storage=custom callers=[CloseRecordsFile]
// proto: short FSWrite(sword refNum, sdword * count, Ptr buffPtr)  ret@Stack[0xe]:2  params@[refNum=Stack[0xc]:2, count=Stack[0x8]:4, buffPtr=Stack[0x4]:4]

/* WARNING: Removing unreachable block (ram,0x000101e2) */
/* Lisa Pascal: callee pops 10 arg bytes, result slot (2 bytes) at A6+18 */

short FSWrite(sword refNum,sdword *count,Ptr buffPtr)

{
  OSErr OVar1;
  long extraout_A0;
  IOParamPB pb;
  
  pb.ioBuffer = buffPtr;
  pb.ioRefNum = refNum;
  pb.ioReqCount = *count;
  pb.ioPosMode = 0;
  pb.ioPosOffset = 0;
  OVar1 = MacTraps::PBWriteSync((ParmBlkPtr)&pb);
  *count = *(sdword *)(extraout_A0 + 0x28);
  return OVar1;
}


// ===== GetFInfo @ 00010200 (CODE 1:0x200) size=60 purge=10 storage=custom callers=[OpenRecordsFile]
// proto: short GetFInfo(Str255 * fileName, sword vRefNum, void * fndrInfo)  ret@Stack[0xe]:2  params@[fileName=Stack[0xa]:4, vRefNum=Stack[0x8]:2, fndrInfo=Stack[0x4]:4]

/* Lisa Pascal: callee pops 10 arg bytes, result slot (2 bytes) at A6+18 */

short GetFInfo(Str255 *fileName,sword vRefNum,void *fndrInfo)

{
  undefined2 extraout_D0u;
  OSErr OVar1;
  long extraout_A0;
  FileParamPB pb;
  
  pb.ioNamePtr = fileName;
  pb.ioVRefNum = vRefNum;
  pb.ioFVersNum = 0;
  pb.ioFDirIndex = 0;
  OVar1 = MacTraps::PBGetFInfoSync((ParmBlkPtr)&pb);
  MacTraps::BlockMove((void *)(extraout_A0 + 0x20),fndrInfo,CONCAT22(extraout_D0u,0x10));
  return OVar1;
}


// ===== Eject @ 0001023c (CODE 1:0x23c) size=34 purge=6 storage=custom callers=[Main]
// proto: short Eject(Str255 * volName, sword vRefNum)  ret@Stack[0xa]:2  params@[volName=Stack[0x6]:4, vRefNum=Stack[0x4]:2]

/* Lisa Pascal: callee pops 6 arg bytes, result slot (2 bytes) at A6+14 */

short Eject(Str255 *volName,sword vRefNum)

{
  OSErr OVar1;
  VolumeParamPB pb;
  
  pb.ioVRefNum = vRefNum;
  pb.ioNamePtr = volName;
  OVar1 = MacTraps::PBEject((ParmBlkPtr)&pb);
  return OVar1;
}


// ===== FlushVol @ 0001025e (CODE 1:0x25e) size=34 purge=6 storage=custom callers=[CloseRecordsFile]
// proto: short FlushVol(Str255 * volName, sword vRefNum)  ret@Stack[0xa]:2  params@[volName=Stack[0x6]:4, vRefNum=Stack[0x4]:2]

/* Lisa Pascal: callee pops 6 arg bytes, result slot (2 bytes) at A6+14 */

short FlushVol(Str255 *volName,sword vRefNum)

{
  OSErr OVar1;
  VolumeParamPB pb;
  
  pb.ioVRefNum = vRefNum;
  pb.ioNamePtr = volName;
  OVar1 = MacTraps::PBFlushVolSync((ParmBlkPtr)&pb);
  return OVar1;
}


// ===== Create @ 00010280 (CODE 1:0x280) size=68 purge=14 storage=custom callers=[OpenRecordsFile]
// proto: short Create(Str255 * fileName, sword vRefNum, ResType creator, ResType fileType)  ret@Stack[0x12]:2  params@[fileName=Stack[0xe]:4, vRefNum=Stack[0xc]:2, creator=Stack[0x8]:4, fileType=Stack[0x4]:4]

/* Lisa Pascal: callee pops 14 arg bytes, result slot (2 bytes) at A6+22 */

short Create(Str255 *fileName,sword vRefNum,ResType creator,ResType fileType)

{
  OSErr OVar1;
  ParmBlkPtr pb_00;
  ParmBlkPtr pb_01;
  FileParamPB pb;
  
  pb.ioNamePtr = fileName;
  pb.ioVRefNum = vRefNum;
  pb.ioFVersNum = 0;
  OVar1 = MacTraps::PBCreateSync((ParmBlkPtr)&pb);
  if (OVar1 == 0) {
    *(undefined2 *)&pb_00->field_0x1c = 0;
    MacTraps::PBGetFInfoSync(pb_00);
    *(ResType *)&pb_01->field_0x20 = fileType;
    *(ResType *)&pb_01->field_0x24 = creator;
    OVar1 = MacTraps::PBSetFInfoSync(pb_01);
  }
  return OVar1;
}


// ===== FSDelete @ 000102c4 (CODE 1:0x2c4) size=38 purge=6 storage=custom callers=[OpenRecordsFile]
// proto: short FSDelete(Str255 * fileName, sword vRefNum)  ret@Stack[0xa]:2  params@[fileName=Stack[0x6]:4, vRefNum=Stack[0x4]:2]

/* Lisa Pascal: callee pops 6 arg bytes, result slot (2 bytes) at A6+14 */

short FSDelete(Str255 *fileName,sword vRefNum)

{
  OSErr OVar1;
  IOParamPB pb;
  
  pb.ioNamePtr = fileName;
  pb.ioVRefNum = vRefNum;
  pb.ioVersNum = 0;
  OVar1 = MacTraps::PBDeleteSync((ParmBlkPtr)&pb);
  return OVar1;
}


// ===== SetFPos @ 000102ea (CODE 1:0x2ea) size=40 purge=8 storage=custom callers=[CloseRecordsFile]
// proto: short SetFPos(sword refNum, sword posMode, sdword posOff)  ret@Stack[0xc]:2  params@[refNum=Stack[0xa]:2, posMode=Stack[0x8]:2, posOff=Stack[0x4]:4]

/* Lisa Pascal: callee pops 8 arg bytes, result slot (2 bytes) at A6+16 */

short SetFPos(sword refNum,sword posMode,sdword posOff)

{
  OSErr OVar1;
  IOParamPB pb;
  
  pb.ioRefNum = refNum;
  pb.ioPosMode = posMode;
  pb.ioPosOffset = posOff;
  OVar1 = MacTraps::PBSetFPosSync((ParmBlkPtr)&pb);
  return OVar1;
}


// ===== OSEventAvail @ 00010312 (CODE 1:0x312) size=28 purge=6 storage=custom callers=[OpeningRunParade, WaitForStart, WaitTicksOrInput]
// proto: bool OSEventAvail(EventMask mask, EventRecord * theEvent)  ret@Stack[0xa]:1  params@[mask=Stack[0x8]:2, theEvent=Stack[0x4]:4]

/* asm: FUNCTION OSEventAvail(mask: INTEGER; VAR theEvent: EventRecord): BOOLEAN */

bool OSEventAvail(EventMask mask,EventRecord *theEvent)

{
  short sVar1;
  
  sVar1 = MacTraps::OSEventAvail(mask,theEvent);
  return sVar1 == 0;
}


// ===== GetOSEvent @ 0001032e (CODE 1:0x32e) size=28 purge=6 storage=custom callers=[BiathlonSkiSection, BobsledRun, HotDogReadKeys, ReadMouseStick]
// proto: bool GetOSEvent(EventMask mask, EventRecord * theEvent)  ret@Stack[0xa]:1  params@[mask=Stack[0x8]:2, theEvent=Stack[0x4]:4]

/* asm: FUNCTION GetOSEvent(mask: INTEGER; VAR theEvent: EventRecord): BOOLEAN */

bool GetOSEvent(EventMask mask,EventRecord *theEvent)

{
  short sVar1;
  
  sVar1 = MacTraps::GetOSEvent(mask,theEvent);
  return sVar1 == 0;
}


// ===== SetSoundVol @ 0001034a (CODE 1:0x34a) size=124 purge=2 storage=custom callers=[UpdateVolumeRadios]
// proto: void SetSoundVol(sword level)  ret@<VOID>  params@[level=Stack[0x4]:2]

/* Lisa Pascal: callee pops 0 arg bytes
   asm: PROCEDURE SetSoundVol(level: INTEGER); pops ret+level, re-pushes ret. ROM85>=0:
   _Control(refNum -4, csCode 2, level); else SdVolume := level&7 and VIA vBufA bits (Lisa/XL
   variant at 0xFCDD81) */

void SetSoundVol(sword level)

{
  CntrlParamPB pb;
  
  if (-1 < DAT_0000028e) {
    pb.ioCRefNum = -4;
    pb.csCode = 2;
    pb.csParam[0] = level;
    MacTraps::PBControlSync((ParmBlkPtr)&pb);
    return;
  }
  if (DAT_00400009 == -1) {
    SdVolume = (char)(level & 7U);
    DAT_00fcdd81 = (byte)((level & 7U) << 1) | DAT_00fcdd81 & 0xf1;
    return;
  }
  SdVolume = (byte)level & 7;
  DAT_00effffe = SdVolume | DAT_00effffe & 0xf8;
  return;
}


// ===== GetSoundVol @ 000103c6 (CODE 1:0x3c6) size=12 purge=4 storage=custom callers=[RunVolumeDialog]
// proto: void GetSoundVol(sword * level)  ret@<VOID>  params@[level=Stack[0x4]:4]

/* asm: PROCEDURE GetSoundVol(VAR level: INTEGER): level := SdVolume */

void GetSoundVol(sword *level)

{
  *(undefined1 *)level = 0;
  *(undefined1 *)((long)level + 1) = SdVolume;
  return;
}


// ===== NumToString @ 000103d2 (CODE 1:0x3d2) size=18 purge=8 storage=custom callers=[BiathlonDrawHUDNumber, BiathlonInit, RunResultsDialog]
// proto: void NumToString(sdword theNum, Str255 * theString)  ret@<VOID>  params@[theNum=Stack[0x8]:4, theString=Stack[0x4]:4]

/* asm: PROCEDURE NumToString(theNum: LONGINT; VAR theString: Str255) via _Pack7 */

void NumToString(sdword theNum,Str255 *theString)

{
  MacTraps::NumToString(theNum,*theString);
  return;
}


// ===== PasRT_Begin @ 000103e4 (CODE 1:0x3e4) size=14 purge=0 storage=custom callers=[code1_start]
// proto: void PasRT_Begin(void)  ret@<VOID>

/* Lisa Pascal %_BEGIN: called first from code start; clears the long at SP+16 and saves the outer
   return address in the code-space slot at 1:0x3f2
   asm: Pascal runtime init, JSR at code start: clears the long at SP+16, saves the outer return
   address (SP+4) into the code-space slot at 1:0x3f2; RTS */

void PasRT_Begin(void)

{
  undefined4 in_stack_00000004;
  
  DAT_000103f2 = in_stack_00000004;
  return;
}


// ===== PasRT_End @ 000103f6 (CODE 1:0x3f6) size=2 purge=0 storage=custom callers=[]
// proto: void PasRT_End(void)  ret@<VOID>

/* Pascal runtime termination stub (RTS); only called from Main's unreachable tail
   asm: Pascal runtime termination stub: RTS */

void PasRT_End(void)

{
  return;
}


// ===== PasRT_InitHeap @ 000103f8 (CODE 1:0x3f8) size=12 purge=0 storage=custom callers=[Main]
// proto: void PasRT_InitHeap(void)  ret@<VOID>

/* WARNING: This function may have set the stack pointer */
/* Pascal runtime: unlinks the A5 frame and calls %INITHEAP
   asm: pops ret, UNLK A5 (undoes the main program's LINK A5 globals frame), re-pushes ret, calls
   the runtime-globals clear at 1:0x65a; real SP change depends on the frame (not expressible) */

void PasRT_InitHeap(void)

{
  undefined4 in_stack_00000000;
  
  maxMemResult = 0x10402;
  A5_world = in_stack_00000000;
  _INITHEAP();
  return;
}


// ===== PasRT_LinkA5 @ 00010404 (CODE 1:0x404) size=8 purge=-4 storage=custom callers=[]
// proto: void PasRT_LinkA5(void)  ret@<VOID>

/* Pascal runtime: re-links A5; only called from Main's unreachable tail
   asm: pops ret, LINK A5,#0, JMP ret (leaves old A5 pushed: purge -4); its only call is unreachable
   (after RebootViaROM) */

void PasRT_LinkA5(void)

{
  return;
}


// ===== __CAT @ 0001040c (CODE 1:0x40c) size=88 purge=18 storage=custom callers=[BiathlonDrawHUDNumber, RunResultsDialog]
// proto: void __CAT(sword count, Str255 * dest, Str255 * s3, Str255 * s2, Str255 * s1)  ret@<VOID>  params@[count=Stack[0x4]:2, dest=Stack[0x6]:4, s3=Stack[0xa]:4, s2=Stack[0xe]:4, s1=Stack[0x12]:4]

/* asm: Lisa %_CAT string concat, variadic: caller pushes s1..sN, dest, word N; callee removes 6+4N
   bytes. Shown for N=3 (CODE 21); the CODE 15 call has N=2 (purge 14) */

void __CAT(sword count,Str255 *dest,Str255 *s3,Str255 *s2,Str255 *s1)

{
  sword strsLeft;
  uchar totalLen;
  uint charsLeft;
  uchar *destPtr;
  undefined4 *argPtr;
  byte *srcPtr;
  undefined4 in_stack_00000000;
  undefined4 auStack_7ffa [8186];
  
  argPtr = (undefined4 *)((long)&s3 + (long)(count << 2));
  totalLen = '\0';
  destPtr = *dest + 1;
  strsLeft = count;
  while (strsLeft = strsLeft + -1, strsLeft != -1) {
    argPtr = argPtr + -1;
    srcPtr = (byte *)*argPtr;
    charsLeft = (uint)*srcPtr;
    totalLen = *srcPtr + totalLen;
    while( true ) {
      srcPtr = srcPtr + 1;
      charsLeft = charsLeft - 1;
      if (charsLeft == 0xffff) break;
      *destPtr = *srcPtr;
      destPtr = destPtr + 1;
    }
  }
  (*dest)[0] = totalLen;
  *(undefined4 *)((long)&dest + (long)(count << 2)) = in_stack_00000000;
  return;
}


// ===== _I_MUL4 @ 00010470 (CODE 1:0x470) size=58 purge=4 storage=custom callers=[BiathlonSkiSection, BobsledReadInput, GroundHeightAt, MaxFrameBufSize, SpriteSetHelper, UnpackSpriteFrame]
// proto: sdword _I_MUL4(sdword a, sdword b)  ret@Stack[0x8]:4  params@[a=Stack[0x8]:4, b=Stack[0x4]:4]

/* WARNING: Variable defined which should be unmapped: a */
/* asm: Lisa %I_MUL4: caller pushes a, then b; a*b overwrites a's slot (the result shares a's
   storage), b is popped; saves D0/D1 */

sdword _I_MUL4(sdword a,sdword b)

{
  a = (a & 0xffffU) * (b & 0xffffU) + (ulong)(uint)(b._0_2_ * a._2_2_ + a._0_2_ * b._2_2_) * 0x10000
  ;
  return a;
}


// ===== IDIVMOD @ 000104b6 (CODE 1:0x4b6) size=38 purge=4 storage=custom callers=[BiathlonStepFrame, GroundHeightAt]
// proto: sdword IDIVMOD(sdword dividend, sdword divisor)  ret@Stack[0x8]:4  params@[dividend=Stack[0x8]:4, divisor=Stack[0x4]:4]

/* WARNING: Variable defined which should be unmapped: dividend */
/* asm: signed 32-bit DIV: caller pushes dividend, then divisor; the quotient overwrites the
   dividend's slot (the result shares its storage), divisor popped */

sdword IDIVMOD(sdword dividend,sdword divisor)

{
  dividend = DivMod32(dividend,divisor);
  return dividend;
}


// ===== DivMod32 @ 000104dc (CODE 1:0x4dc) size=104 purge=0 storage=custom callers=[IDIVMOD]
// proto: sdword DivMod32(sdword dividend, sdword divisor)  ret@D1:4  params@[dividend=D0:4, divisor=D1:4]

/* Signed 32-bit divide core for IDIVMOD: D0/D1 -> quotient D0, remainder D1
   asm: register helper: signed 32/32 divide, quotient in D1, remainder in D0; saves D2-D6 */

sdword DivMod32(sdword dividend,sdword divisor)

{
  undefined2 remHi;
  ulong absDividend;
  long remainder;
  ulong absDivisor;
  long quotient;
  undefined2 quotHi;
  int bitCount;
  bool carry;
  ulong dividendHi;
  
  absDividend = dividend;
  if (dividend < 0) {
    absDividend = -dividend;
  }
  absDivisor = divisor;
  if (divisor < 0) {
    absDivisor = -divisor;
  }
  if ((int)(absDivisor >> 0x10) == 0) {
    dividendHi = absDividend >> 0x10;
    quotHi = 0;
    remHi = 0;
    if (dividendHi != 0) {
      quotHi = (undefined2)(dividendHi / (absDivisor & 0xffff));
      remHi = (undefined2)(dividendHi % (absDivisor & 0xffff));
    }
    quotient = CONCAT22(quotHi,(int)(CONCAT22(remHi,(int)absDividend) / (absDivisor & 0xffff)));
  }
  else {
    remainder = 0;
    quotient = 0;
    bitCount = 0x1f;
    do {
      carry = CARRY4(absDividend,absDividend);
      absDividend = absDividend * 2;
      remainder = remainder * 2 + (ulong)carry;
      quotient = quotient * 2;
      if ((long)absDivisor <= remainder) {
        remainder = remainder - absDivisor;
        quotient = CONCAT31((int3)((ulong)quotient >> 8),(char)quotient + '\x01');
      }
      bitCount = bitCount + -1;
    } while (bitCount != -1);
  }
  if ((dividend ^ divisor) < 0) {
    quotient = -quotient;
  }
  return quotient;
}


// ===== __SetSingleton @ 00010550 (CODE 1:0x550) size=66 purge=-2 storage=custom callers=[RunEventSelect, RunSequencer]
// proto: void __SetSingleton(sword element)  ret@<VOID>  params@[element=Stack[0x4]:2]

/* asm: Lisa %_SetSingleton: element word -> stack set [size n][n bytes], n = 2*((e>>4)+1); SP drops
   by n (purge -2 for the 2-byte sets used here) */

void __SetSingleton(sword element)

{
  int numWords;
  int setBytes;
  int copyCount;
  int *piVar1;
  int *piVar3;
  int *piVar2;
  int *piVar4;
  int aiStack_20 [4];
  
  numWords = ((uint)element >> 4) + 1;
  setBytes = numWords * 2;
  copyCount = 0x12;
  piVar1 = aiStack_20;
  piVar2 = (int *)((long)aiStack_20 - (long)setBytes);
  do {
    piVar3 = piVar2;
    piVar2 = piVar3 + 1;
    *piVar3 = *piVar1;
    copyCount = copyCount + -1;
    piVar1 = piVar1 + 1;
    piVar4 = piVar2;
  } while (copyCount != 0);
  do {
    *piVar4 = 0;
    numWords = numWords + -1;
    piVar4 = piVar4 + 1;
  } while (numWords != 0);
  *piVar2 = setBytes;
  piVar3[2] = (int)(1LL << (element & 0xfU));
  return;
}


// ===== __SetUnion @ 00010592 (CODE 1:0x592) size=80 purge=4 storage=custom callers=[RunEventSelect]
// proto: void __SetUnion(sword sizeB, word setB, sword sizeA, word setA)  ret@<VOID>  params@[sizeB=Stack[0x4]:2, setB=Stack[0x6]:2, sizeA=Stack[0x8]:2, setA=Stack[0xa]:2]

/* asm: Lisa %_SetUnion: A := A+B on stack sets (B pushed last), removes B; shown for 2-byte sets;
   result left at SP+4 */

void __SetUnion(sword sizeB,word setB,sword sizeA,word setA)

{
  bool bVar1;
  uint uVar2;
  uint uVar3;
  uint uVar4;
  uint *srcB;
  uint *dstA;
  undefined4 in_stack_00000000;
  
  srcB = (uint *)((long)&setB + (long)sizeB);
  uVar3 = *srcB;
  dstA = (uint *)((long)&sizeA + (long)(int)uVar3 + (long)sizeB);
  uVar4 = sizeB;
  if ((int)uVar3 < sizeB) {
    uVar4 = uVar3;
  }
  uVar4 = uVar4 >> 1;
  while (uVar4 = uVar4 - 1, -1 < (int)uVar4) {
    srcB = srcB + -1;
    dstA = dstA + -1;
    *dstA = *srcB | *dstA;
  }
  uVar4 = sizeB - uVar3;
  if (uVar4 != 0) {
    if (sizeB < (int)uVar3) {
      dstA = (uint *)((long)(int)uVar4 + (long)dstA);
    }
    else {
      uVar3 = uVar4 + uVar3;
      uVar4 = uVar4 >> 1;
      do {
        srcB = srcB + -1;
        dstA = dstA + -1;
        *dstA = *srcB;
        uVar2 = uVar4 - 1;
        bVar1 = 0 < (int)uVar4;
        uVar4 = uVar2;
      } while (uVar2 != 0 && bVar1);
    }
  }
  dstA[-1] = uVar3;
  *(undefined4 *)(dstA + -3) = in_stack_00000000;
  return;
}


// ===== __SetDiff @ 000105e2 (CODE 1:0x5e2) size=68 purge=4 storage=custom callers=[RunEventSelect, RunSequencer]
// proto: void __SetDiff(sword sizeB, word setB, sword sizeA, word setA)  ret@<VOID>  params@[sizeB=Stack[0x4]:2, setB=Stack[0x6]:2, sizeA=Stack[0x8]:2, setA=Stack[0xa]:2]

/* asm: Lisa %_SetDiff: A := A-B on stack sets, removes B; shown for 2-byte sets; result left at
   SP+4 */

void __SetDiff(sword sizeB,word setB,sword sizeA,word setA)

{
  uint wordCount;
  uint *srcB;
  uint *dstA;
  undefined4 in_stack_00000000;
  uint lenA;
  
  srcB = (uint *)((long)&setB + (long)sizeB);
  lenA = *srcB;
  dstA = (uint *)((long)&sizeA + (long)(int)lenA + (long)sizeB);
  wordCount = sizeB;
  if ((int)lenA < sizeB) {
    wordCount = lenA;
  }
  wordCount = wordCount >> 1;
  while (wordCount = wordCount - 1, -1 < (int)wordCount) {
    srcB = srcB + -1;
    dstA = dstA + -1;
    *dstA = ~*srcB & *dstA;
  }
  if (sizeB - lenA == 0 || sizeB < (int)lenA) {
    dstA = (uint *)((long)(int)(sizeB - lenA) + (long)dstA);
  }
  dstA[-1] = lenA;
  *(undefined4 *)(dstA + -3) = in_stack_00000000;
  return;
}


// ===== __SetPop @ 00010626 (CODE 1:0x626) size=52 purge=4 storage=custom callers=[RunEventSelect, RunSequencer]
// proto: void __SetPop(sword newSize, sword setSize, word setData)  ret@<VOID>  params@[newSize=Stack[0x4]:2, setSize=Stack[0x6]:2, setData=Stack[0x8]:2]

/* asm: Lisa %_SetPop: stack set [size][data] -> raw data of newSize bytes; shown for 2->2; raw set
   left at SP+4 */

void __SetPop(sword newSize,sword setSize,word setData)

{
  int sizeDiff;
  word *setPtr;
  undefined4 in_stack_00000000;
  
  setPtr = &setData;
  sizeDiff = setSize - newSize;
  if (setSize < newSize) {
    do {
      setPtr = setPtr + -1;
      *setPtr = 0;
      sizeDiff = sizeDiff + 2;
    } while (sizeDiff < 0);
  }
  else {
    setPtr = (word *)((long)sizeDiff + (long)setPtr);
  }
  *(undefined4 *)(setPtr + -2) = in_stack_00000000;
  return;
}


// ===== _INITHEAP @ 0001065a (CODE 1:0x65a) size=32 purge=0 storage=custom callers=[PasRT_InitHeap]
// proto: void _INITHEAP(void)  ret@<VOID>

/* Lisa Pascal: callee pops 0 arg bytes */

void _INITHEAP(void)

{
  pasHeapVars.l_1c = 0;
  pasHeapVars.b_16 = '\0';
  pasHeapVars.b_17 = '\0';
  pasHeapVars.l_10 = 0;
  pasHeapVars.l_0c = 0;
  pasHeapVars.l_00 = 0;
  return;
}


// ===== GetAltScreenBase @ 00010684 (CODE 1:0x684) size=14 purge=0 storage=custom callers=[CloseEventOverlay, InitScreenPorts]
// proto: Ptr GetAltScreenBase(void)  ret@Stack[0x4]:4

/* asm: FUNCTION: ScrnBase XOR 0x8000 (alternate page) */

Ptr GetAltScreenBase(void)

{
  return (Ptr)(ScrnBase ^ 0x8000);
}


// ===== EnsureAltScreen @ 00010692 (CODE 1:0x692) size=88 purge=0 storage=custom callers=[Main]
// proto: void EnsureAltScreen(sword pageOption)  ret@<VOID>  params@[pageOption=Stack[0x4]:2]

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* asm: if pageOption = CurPageOption: RTS leaving the argument on the stack (the caller never pops
   it); else flushes volumes and re-_Launches with that page option */

void EnsureAltScreen(sword pageOption)

{
  ParmBlkPtr extraout_A0;
  ParmBlkPtr pb;
  undefined4 *extraout_A0_00;
  long *vcb;
  undefined1 paramBlock [8];
  long lStack_2a;
  undefined4 ioNamePtr;
  
  if (pageOption == CurPageOption) {
    return;
  }
  pb = (ParmBlkPtr)paramBlock;
  ioNamePtr = 0;
  vcb = DAT_00000358;
  do {
    *(undefined2 *)&pb->field_0x16 = *(undefined2 *)((long)vcb + 0x4e);
    if (*(int *)(vcb + 0x12) != 0) {
      MacTraps::PBFlushVolSync(pb);
      pb = extraout_A0;
    }
    vcb = (long *)*vcb;
  } while (vcb != (long *)0x0);
  DAT_00000261 = DAT_00000261 & 0x7f;
  MacTraps::SetHandleSize(AppParmHandle,4);
  *(undefined4 *)*extraout_A0_00 = 0;
  _DAT_00000000 = 0;
  DAT_00000940 = 0;
  DAT_0000093e = pageOption;
  DAT_0000093a = 0x910;
  MacTraps::LaunchApplication((LaunchParamBlockRec *)&DAT_0000093a);
  DAT_0001076a = lStack_2a;
  if (lStack_2a == 0) {
    MacTraps::VRemove(&flipVBLTask);
  }
  else {
    DAT_0001076e = paramBlock._4_4_;
    flipVBLTask.vblAddr = FlipVBLTask;
    flipVBLTask.qLink = (QElemPtr)DAT_00000162;
    DAT_00000162 = &flipVBLTask;
  }
  return;
}


// ===== InstallFlipVBL @ 000106ea (CODE 1:0x6ea) size=64 purge=8 storage=custom callers=[StartPageFlipper, StopPageFlipper]
// proto: void InstallFlipVBL(uchar * flipRequest, uchar * pageState)  ret@<VOID>  params@[flipRequest=Stack[0x8]:4, pageState=Stack[0x4]:4]

/* asm: NIL flipRequest: _VRemove the VBL task at 1:0x75c; else stores both pointers and links
   FlipVBLTask into VBLQueue with interrupts masked */

void InstallFlipVBL(uchar *flipRequest,uchar *pageState)

{
  DAT_0001076a = flipRequest;
  if (flipRequest == (uchar *)0x0) {
    MacTraps::VRemove(&flipVBLTask);
  }
  else {
    DAT_0001076e = pageState;
    flipVBLTask.vblAddr = FlipVBLTask;
    flipVBLTask.qLink = (QElemPtr)DAT_00000162;
    DAT_00000162 = &flipVBLTask;
  }
  return;
}


// ===== FlipVBLTask @ 0001072a (CODE 1:0x72a) size=50 purge=0 storage=custom callers=[InstallFlipVBL]
// proto: void FlipVBLTask(void)  ret@<VOID>

/* VBL task installed by InstallFlipVBL: if flipRequest is set, clears it, toggles shownPage and
   switches the VIA page-select bit (vBufA bit 6)
   asm: VBL task: vblCount := 1; if *flipRequest: clear it, toggle bit 0 of *pageState, set/clear
   VIA ORA bit 6 (page select) */

void FlipVBLTask(void)

{
  byte oldPageState;
  long viaBase;
  byte *viaBufA;
  
  flipVBLTask.vblCount = 1;
  if (*DAT_0001076a != '\0') {
    *DAT_0001076a = '\0';
    viaBase = VIA;
    oldPageState = *DAT_0001076e;
    *DAT_0001076e = oldPageState ^ 1;
    if ((oldPageState & 1) != 0) {
      viaBufA = (byte *)(viaBase + 0x1e00);
      *viaBufA = *viaBufA | 0x40;
      return;
    }
    viaBufA = (byte *)(viaBase + 0x1e00);
    *viaBufA = *viaBufA & 0xbf;
  }
  return;
}


// ===== SetFillPattern @ 00010772 (CODE 1:0x772) size=16 purge=4 storage=custom callers=[BobsledCleanup, BobsledInit, ClearBothPages, SkateInit, SkiJumpInit]
// proto: void SetFillPattern(Pattern * pat)  ret@<VOID>  params@[pat=Stack[0x4]:4]

/* asm: copies the pattern to low-mem 0xA3C */

void SetFillPattern(Pattern *pat)

{
  DAT_00000a3c = *(undefined4 *)pat->pat;
  DAT_00000a40 = *(undefined4 *)(pat->pat + 4);
  return;
}


// ===== GetPicBytesProc @ 00010782 (CODE 1:0x782) size=32 purge=6 storage=custom callers=[LoadPicFile]
// proto: void GetPicBytesProc(Ptr dataPtr, sword byteCount)  ret@<VOID>  params@[dataPtr=Stack[0x6]:4, byteCount=Stack[0x4]:2]

/* asm: QuickDraw getPicProc: BlockMove byteCount bytes from the stream pointer at 0xA78 to dataPtr,
   advances 0xA78 */

void GetPicBytesProc(Ptr dataPtr,sword byteCount)

{
  void *src;
  
  src = DAT_00000a78;
  DAT_00000a78 = (void *)((long)byteCount + (long)DAT_00000a78);
  MacTraps::BlockMove(src,dataPtr,(long)byteCount);
  return;
}


// ===== WaitTicksOrInput @ 000107a2 (CODE 1:0x7a2) size=92 purge=4 storage=custom callers=[CheckWorldRecords, EndOfTurn, RunWorldRecords, Setup]
// proto: void WaitTicksOrInput(bool flushEvents, sword ticks)  ret@<VOID>  params@[flushEvents=Stack[0x6]:1, ticks=Stack[0x4]:2]

/* Lisa Pascal: callee pops 4 arg bytes */

void WaitTicksOrInput(bool flushEvents,sword ticks)

{
  bool bStack_c;
  ulong uStack_e;
  long deadline;
  
  uStack_e = MacTraps::TickCount();
  deadline = uStack_e + (long)ticks;
  do {
    uStack_e = MacTraps::TickCount();
    if ((deadline < (long)uStack_e) && ((byte)(-(ticks != 0) & -(deadline < (long)uStack_e)) != 0))
    break;
    bStack_c = OSEventAvail(EVMASK_KEY_DOWN|EVMASK_MOUSE_DOWN,&theEvent);
  } while (!bStack_c);
  if (flushEvents) {
    MacTraps::FlushEvents(-1,0);
  }
  return;
}


// ===== CopyAltPageToScreen @ 000107fe (CODE 1:0x7fe) size=30 purge=0 storage=custom callers=[BiathlonLoadSection, HotDogSetupRun, LoadPicFile, SkateSetupRun, SkiJumpMain]
// proto: void CopyAltPageToScreen(void)  ret@<VOID>

/* Lisa Pascal: callee pops 0 arg bytes */

void CopyAltPageToScreen(void)

{
  BlockMove((Ptr)altPort._2_4_,(Ptr)screenPort._2_4_,0x5580);
  return;
}


// ===== LoadPicFile @ 0001081c (CODE 1:0x81c) size=222 purge=4 storage=custom callers=[BiathlonLoadSection, BobsledMain, HotDogInit, OpeningInit, Setup, SkateInit, SkiJumpFlightView, SkiJumpShowHill]
// proto: void LoadPicFile(Str255 * fileName)  ret@<VOID>  params@[fileName=Stack[0x4]:4]

/* Lisa Pascal: callee pops 4 arg bytes */

void LoadPicFile(Str255 *fileName)

{
  bool bVar1;
  int iVar2;
  int copyCount;
  PicHandle pic;
  QDProcs procs;
  sdword byteCount;
  sword refNum [2];
  uchar nameCopy [256];
  short err;
  uchar *nameDst;
  PicPtr picPtr;
  
  nameDst = nameCopy;
  copyCount = 0x40;
  do {
    *(undefined4 *)nameDst = *(undefined4 *)fileName;
    iVar2 = copyCount + -1;
    bVar1 = 0 < copyCount;
    fileName = (Str255 *)((long)fileName + 4);
    nameDst = nameDst + 4;
    copyCount = iVar2;
  } while (iVar2 != 0 && bVar1);
  err = FSOpen(&nameCopy,0,refNum);
  if (err == 0) {
    jt_ShowAltPage();
    MacTraps::SetPort(&altPort);
    MacTraps::SetStdProcs(&procs);
    procs.getPicProc = GetPicBytesProc;
    byteCount = 10;
    pic = (PicHandle)NewHandle(10);
    HLock((Handle)pic);
    FSRead(refNum[0],&byteCount,(Ptr)*pic);
    HUnlock((Handle)pic);
    picPtr = *pic;
    *(undefined4 *)&picPtr->field_0x2 = altPort._16_4_;
    *(undefined4 *)&picPtr->field_0x6 = altPort._20_4_;
    DAT_00000a78 = (Ptr)screenPort._2_4_;
    byteCount = 0x5580;
    MacTraps::HideCursor();
    FSRead(refNum[0],&byteCount,DAT_00000a78);
    altPort._104_4_ = &procs;
    MacTraps::DrawPicture(pic,(Rect *)&altPort.field_0x10);
    altPort._104_4_ = 0;
    DisposHandle((Handle)pic);
    FSClose(refNum[0]);
    CopyAltPageToScreen();
  }
  return;
}


// ===== ClearBothPages @ 000108fa (CODE 1:0x8fa) size=70 purge=4 storage=custom callers=[InitScreenPorts, SetState]
// proto: void ClearBothPages(Pattern * pat)  ret@<VOID>  params@[pat=Stack[0x4]:4]

/* Lisa Pascal: callee pops 4 arg bytes */

void ClearBothPages(Pattern *pat)

{
  Pattern patCopy;
  
  patCopy.pat._0_4_ = *(undefined4 *)pat->pat;
  patCopy.pat._4_4_ = *(undefined4 *)(pat->pat + 4);
  MacTraps::SetPort(&screenPort);
  MacTraps::BackPat(&patCopy);
  MacTraps::EraseRect((Rect *)&screenPort.field_0x10);
  MacTraps::SetPort(&altPort);
  MacTraps::BackPat(&patCopy);
  MacTraps::EraseRect((Rect *)&altPort.field_0x10);
  SetFillPattern(&patCopy);
  return;
}


// ===== GetCrsrPin @ 00010940 (CODE 1:0x940) size=18 purge=4 storage=custom callers=[Setup]
// proto: void GetCrsrPin(Rect * r)  ret@<VOID>  params@[r=Stack[0x4]:4]

/* asm: copies CrsrPin (0x834) to *r */

void GetCrsrPin(Rect *r)

{
  undefined2 uVar1;
  
  uVar1 = DAT_00000834._2_2_;
  r->top = DAT_00000834._0_2_;
  r->left = uVar1;
  uVar1 = DAT_00000838._2_2_;
  r->bottom = DAT_00000838._0_2_;
  r->right = uVar1;
  return;
}


