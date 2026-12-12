// ===== InitScreenPorts @ 00020000 (CODE 2:0x0) size=62 purge=0 storage=custom callers=[Setup, SkiJumpFlight]
// proto: void InitScreenPorts(void)  ret@<VOID>

/* Resets the WMgr port, opens screenPort and altPort (altPort on the alternate screen buffer),
   makes alt the back page and clears both pages to dark gray; called from Setup and SkiJumpFlight
   (original MacsBug name SETUPINT)
   Lisa Pascal: callee pops 0 arg bytes */

void InitScreenPorts(void)

{
  ResetWMgrPort();
  frontPort = &screenPort;
  backPort = &altPort;
  MacTraps::OpenPort(&screenPort);
  MacTraps::OpenPort(&altPort);
  altPort._2_4_ = jt_GetAltScreenBase();
  jt_ClearBothPages(&qd.dkGray);
  return;
}


// ===== Setup @ 0002003e (CODE 2:0x3e) size=126 purge=0 storage=custom callers=[Main]
// proto: void Setup(void)  ret@<VOID>

/* Lisa Pascal: callee pops 0 arg bytes */

void Setup(void)

{
  bool bVar1;
  int iVar2;
  int copyCount;
  CursPtr pCVar3;
  Cursor *pCVar4;
  CursHandle res;
  Handle h;
  
  quitFlag = '\0';
  numPlayers = '\0';
  curPlayer = '\0';
  jt_GetCrsrPin(&savedCrsrPin);
  pendingStates = 0;
  res = MacTraps::GetCursor(4);
  pCVar3 = *res;
  pCVar4 = &watchCursor;
  copyCount = 0x11;
  do {
    *(undefined4 *)pCVar4->data = *(undefined4 *)pCVar3->data;
    iVar2 = copyCount + -1;
    bVar1 = 0 < copyCount;
    pCVar3 = (CursPtr)(pCVar3->data + 2);
    pCVar4 = (Cursor *)(pCVar4->data + 2);
    copyCount = iVar2;
  } while (iVar2 != 0 && bVar1);
  MacTraps::ReleaseResource((Handle)res);
  MacTraps::SetCursor(&watchCursor);
  InitScreenPorts();
  h = MacTraps::GetResource((ResType)s_CDEF_000200c6,0);
  jt_HNoPurge(h);
  jt_LoadPicFile((Str255 *)"\tTitle.Pic");
  jt_WaitTicksOrInput(true,0x4b0);
  MacTraps::ShowCursor();
  jt_StartSoundDriver();
  StartPageFlipper();
  return;
}


// ===== StartPageFlipper @ 000200ca (CODE 2:0xca) size=32 purge=0 storage=custom callers=[Setup]
// proto: void StartPageFlipper(void)  ret@<VOID>

/* Lisa Pascal: callee pops 0 arg bytes */

void StartPageFlipper(void)

{
  shownPage = '\0';
  flipRequest = '\0';
  jt_InstallFlipVBL(&flipRequest,&shownPage);
  return;
}


// ===== ResetWMgrPort @ 000200f4 (CODE 2:0xf4) size=22 purge=0 storage=custom callers=[InitScreenPorts]
// proto: void ResetWMgrPort(void)  ret@<VOID>

/* asm: _InitPort(WMgrPort), _RectRgn(GrayRgn, WMgrPort^.portRect) */

void ResetWMgrPort(void)

{
  MacTraps::InitPort(WMgrPort);
  MacTraps::RectRgn(GrayRgn,(Rect *)&WMgrPort->field_0x10);
  return;
}


