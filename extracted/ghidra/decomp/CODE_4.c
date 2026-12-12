// ===== StopPageFlipper @ 00040000 (CODE 4:0x0) size=20 purge=0 storage=custom callers=[Main, Setup]
// proto: void StopPageFlipper(void)  ret@<VOID>

/* Removes the VBL page-flip task (InstallFlipVBL(nil,nil)) and shows the main screen page; called
   at shutdown and from Setup (original MacsBug name STOPINT)
   Lisa Pascal: callee pops 0 arg bytes */

void StopPageFlipper(void)

{
  jt_InstallFlipVBL((uchar *)0x0,(uchar *)0x0);
  ShowMainPage();
  return;
}


// ===== ShowAltPage @ 0004001e (CODE 4:0x1e) size=12 purge=0 storage=custom callers=[LoadPicFile]
// proto: void ShowAltPage(void)  ret@<VOID>

/* asm: clears VIA vBufA bit 6 (alternate screen page) */

void ShowAltPage(void)

{
  *(byte *)(VIA + 0x1e00) = *(byte *)(VIA + 0x1e00) & 0xbf;
  return;
}


// ===== ShowMainPage @ 0004002a (CODE 4:0x2a) size=12 purge=0 storage=custom callers=[BeginTurn, BiathlonScore, EndOfTurn, Main, OpenGameDialog, SetState, ShowJudgesScores, SkiJumpScore, StopPageFlipper]
// proto: void ShowMainPage(void)  ret@<VOID>

/* asm: sets VIA vBufA bit 6 (main screen page) */

void ShowMainPage(void)

{
  *(byte *)(VIA + 0x1e00) = *(byte *)(VIA + 0x1e00) | 0x40;
  return;
}


// ===== InitGapZone @ 00040036 (CODE 4:0x36) size=52 purge=0 storage=custom callers=[OpenEventOverlay]
// proto: void InitGapZone(void)  ret@<VOID>

/* asm: builds a heap zone in the alternate-screen gap (ScrnBase+0x5580, bit 15 flipped; limit
   +0x2A80), saved at 0xA7C; _InitZone (MemFullDeath on error), SetZone(ApplZone), _MaxMem */

void InitGapZone(void)

{
  short sVar1;
  
  DAT_00000a7c = (undefined *)(ScrnBase + 0x5580U ^ 0x8000);
  gapZoneParams.limitPtr = DAT_00000a7c + 0x2a80;
  gapZoneParams.startPtr = DAT_00000a7c;
  sVar1 = MacTraps::InitZone(&gapZoneParams);
  if (sVar1 != 0) {
                    /* WARNING: Subroutine does not return */
    MemFullDeath();
  }
  MacTraps::SetZone(ApplZone);
  MacTraps::MaxMem();
  return;
}


// ===== NewHandleGapFirst @ 00040078 (CODE 4:0x78) size=40 purge=4 storage=custom callers=[LoadIndexedResSet]
// proto: Handle NewHandleGapFirst(sdword byteCount)  ret@Stack[0x8]:4  params@[byteCount=Stack[0x4]:4]

/* asm: Pascal FUNCTION(size): Handle; NewHandle in the gap zone, else ApplZone, else MemFullDeath;
   leaves ApplZone current */

Handle NewHandleGapFirst(sdword byteCount)

{
  int extraout_D0w;
  int extraout_D0w_00;
  Handle ppcVar1;
  bool bVar2;
  
  MacTraps::SetZone(DAT_00000a7c);
  bVar2 = extraout_D0w == 0;
  ppcVar1 = NewHandleGapFirstAlloc(byteCount);
  if (!bVar2) {
    MacTraps::SetZone(ApplZone);
    bVar2 = extraout_D0w_00 == 0;
    ppcVar1 = NewHandleGapFirstAlloc(byteCount);
    if (!bVar2) {
                    /* WARNING: Subroutine does not return */
      MemFullDeath();
    }
  }
  MacTraps::SetZone(ApplZone);
  return ppcVar1;
}


// ===== NewHandleGapFirstAlloc @ 000400a0 (CODE 4:0xa0) size=8 purge=0 storage=custom callers=[NewHandleGapFirst]
// proto: Handle NewHandleGapFirstAlloc(sdword byteCount)  ret@A0:4  params@[byteCount=Stack[0x8]:4]

/* Fallback inside NewHandleGapFirst: plain NewHandle(size)
   asm: bsr helper of 4:0x78; size past two return addresses; _NewHandle in the current zone; OSErr
   in D0, Z set on success */

Handle NewHandleGapFirstAlloc(sdword byteCount)

{
  Handle ppcVar1;
  
  ppcVar1 = MacTraps::NewHandle(byteCount);
  return ppcVar1;
}


// ===== NewPtrGapFirst @ 000400a8 (CODE 4:0xa8) size=50 purge=4 storage=custom callers=[BobsledInit, OpenEventOverlay, OpeningInit, SkiJumpInit]
// proto: Ptr NewPtrGapFirst(sdword byteCount)  ret@Stack[0x8]:4  params@[byteCount=Stack[0x4]:4]

/* asm: Pascal FUNCTION(size): Ptr; NewPtr in the gap zone, else ApplZone, else SysZone, else
   MemFullDeath; leaves ApplZone current */

Ptr NewPtrGapFirst(sdword byteCount)

{
  int extraout_D0w;
  int extraout_D0w_00;
  int extraout_D0w_01;
  Ptr pcVar1;
  bool bVar2;
  
  MacTraps::SetZone(DAT_00000a7c);
  bVar2 = extraout_D0w == 0;
  pcVar1 = NewPtrGapFirstAlloc(byteCount);
  if (!bVar2) {
    MacTraps::SetZone(ApplZone);
    bVar2 = extraout_D0w_00 == 0;
    pcVar1 = NewPtrGapFirstAlloc(byteCount);
    if (!bVar2) {
      MacTraps::SetZone(SysZone);
      bVar2 = extraout_D0w_01 == 0;
      pcVar1 = NewPtrGapFirstAlloc(byteCount);
      if (!bVar2) {
                    /* WARNING: Subroutine does not return */
        MemFullDeath();
      }
    }
  }
  MacTraps::SetZone(ApplZone);
  return pcVar1;
}


// ===== NewPtrGapFirstAlloc @ 000400da (CODE 4:0xda) size=8 purge=0 storage=custom callers=[NewPtrGapFirst]
// proto: Ptr NewPtrGapFirstAlloc(sdword byteCount)  ret@A0:4  params@[byteCount=Stack[0x8]:4]

/* Fallback inside NewPtrGapFirst: plain NewPtr(size)
   asm: bsr helper of 4:0xa8; _NewPtr in the current zone; OSErr in D0, Z set on success */

Ptr NewPtrGapFirstAlloc(sdword byteCount)

{
  Ptr pcVar1;
  
  pcVar1 = MacTraps::NewPtr(byteCount);
  return pcVar1;
}


// ===== DisposHandleAnyZone @ 000400e2 (CODE 4:0xe2) size=30 purge=4 storage=custom callers=[BobsledCleanup, DisposeSpriteSet]
// proto: void DisposHandleAnyZone(Handle h)  ret@<VOID>  params@[h=Stack[0x4]:4]

/* asm: Pascal PROCEDURE(h): HandleZone+SetZone, DisposHandle, SetZone(ApplZone) */

void DisposHandleAnyZone(Handle h)

{
  int extraout_D0w;
  int extraout_D0w_00;
  THz hz;
  
  hz = MacTraps::HandleZone(h);
  if ((extraout_D0w == 0) && (MacTraps::SetZone(hz), extraout_D0w_00 == 0)) {
    MacTraps::DisposeHandle(h);
    MacTraps::SetZone(ApplZone);
  }
  return;
}


// ===== DisposPtrAnyZone @ 00040100 (CODE 4:0x100) size=30 purge=4 storage=custom callers=[BobsledCleanup, CloseEventOverlay, OpeningCleanup, SkiJumpCleanup]
// proto: void DisposPtrAnyZone(Ptr p)  ret@<VOID>  params@[p=Stack[0x4]:4]

/* asm: Pascal PROCEDURE(p): PtrZone+SetZone, DisposPtr, SetZone(ApplZone) */

void DisposPtrAnyZone(Ptr p)

{
  int extraout_D0w;
  int extraout_D0w_00;
  THz hz;
  
  hz = MacTraps::PtrZone(p);
  if ((extraout_D0w == 0) && (MacTraps::SetZone(hz), extraout_D0w_00 == 0)) {
    MacTraps::DisposePtr(p);
    MacTraps::SetZone(ApplZone);
  }
  return;
}


// ===== MemFullDeath @ 0004011e (CODE 4:0x11e) size=18 purge=0 storage=custom callers=[GetDetachedResource, InitGapZone, LoadIndexedResSet, NewHandleGapFirst, NewPtrGapFirst]
// proto: void MemFullDeath(void)  ret@<VOID>

/* asm: ShowMainPage, _SysError(-108 memFullErr), loops forever */

void MemFullDeath(void)

{
  *(byte *)(VIA + 0x1e00) = *(byte *)(VIA + 0x1e00) | 0x40;
  MacTraps::SysError(-0x6c);
  do {
                    /* WARNING: Do nothing block with infinite loop */
  } while( true );
}


// ===== GetDetachedResource @ 00040130 (CODE 4:0x130) size=46 purge=6 storage=custom callers=[BobsledInit, LoadIndexedResSet, OpenEventOverlay]
// proto: Handle GetDetachedResource(ResType theType, sword theID)  ret@Stack[0xa]:4  params@[theType=Stack[0x6]:4, theID=Stack[0x4]:2]

/* asm: Pascal FUNCTION(type, id): Handle; GetResource in the gap zone, else ApplZone, else
   MemFullDeath; DetachResource; restores ApplZone */

Handle GetDetachedResource(ResType theType,sword theID)

{
  int extraout_D0w;
  int extraout_D0w_00;
  Handle res;
  bool bVar1;
  
  MacTraps::SetZone(DAT_00000a7c);
  bVar1 = extraout_D0w == 0;
  res = GetDetachedResourceLoad(theType,theID);
  if (!bVar1) {
    MacTraps::SetZone(ApplZone);
    bVar1 = extraout_D0w_00 == 0;
    res = GetDetachedResourceLoad(theType,theID);
    if (!bVar1) {
                    /* WARNING: Subroutine does not return */
      MemFullDeath();
    }
  }
  MacTraps::DetachResource(res);
  MacTraps::SetZone(ApplZone);
  return res;
}


// ===== GetDetachedResourceLoad @ 0004015e (CODE 4:0x15e) size=20 purge=0 storage=custom callers=[GetDetachedResource]
// proto: Handle GetDetachedResourceLoad(ResType theType, sword theID)  ret@A0:4  params@[theType=Stack[0xa]:4, theID=Stack[0x8]:2]

/* Helper of GetDetachedResource: GetResource(type,id), returns ResErr
   asm: bsr helper of 4:0x130; _GetResource; ResErr in D0w, Z set when 0 */

Handle GetDetachedResourceLoad(ResType theType,sword theID)

{
  Handle res;
  
  res = MacTraps::GetResource(theType,theID);
  return res;
}


// ===== UnpackSpriteFrame @ 00040172 (CODE 4:0x172) size=148 purge=4 storage=custom callers=[GetSpriteFrame]
// proto: void UnpackSpriteFrame(SpatFrame * * frame)  ret@<VOID>  params@[frame=Stack[0x4]:4]

/* Lisa Pascal: callee pops 4 arg bytes */

void UnpackSpriteFrame(SpatFrame **frame)

{
  short len;
  SpatFrame *srcPtr;
  SpatFrame *dstPtr [2];
  sdword planeWords;
  
  planeWords = jt__I_MUL4((ulong)(*frame)->widthWords & 0x7fff,(long)(int)(*frame)->height);
  len = (short)(planeWords << 1);
  srcPtr = *frame;
  dstPtr[0] = frameUnpackBuf;
  jt_BlockMove((Ptr)srcPtr,(Ptr)frameUnpackBuf,8);
  srcPtr = (SpatFrame *)(*frame)->data;
  dstPtr[0] = (SpatFrame *)frameUnpackBuf->data;
  MacTraps::UnpackBits((Ptr *)&srcPtr,(Ptr *)dstPtr,len);
  MacTraps::UnpackBits((Ptr *)&srcPtr,(Ptr *)dstPtr,len);
  frameUnpackBuf->widthWords = frameUnpackBuf->widthWords & 0x7fff;
  return;
}


// ===== GetSpriteFrame @ 00040206 (CODE 4:0x206) size=94 purge=6 storage=custom callers=[BiathlonLoadSection, BobsledDrawFrame, CurrentAnimFrame, SkateDrawFrame, SkiJumpDrawFrame]
// proto: SpatFrame * * GetSpriteFrame(SpinList * * spriteSet, sword frameIndex)  ret@Stack[0xa]:4  params@[spriteSet=Stack[0x6]:4, frameIndex=Stack[0x4]:2]

/* Lisa Pascal: callee pops 6 arg bytes, result slot (4 bytes) at A6+14 */

SpatFrame ** GetSpriteFrame(SpinList **spriteSet,sword frameIndex)

{
  SpatFrame **frame;
  
  if (frameIndex < 0 || (*spriteSet)->last < frameIndex) {
    frameIndex = 0;
  }
  frame = *(SpatFrame ***)((long)(*spriteSet)->frames + (long)(frameIndex << 2));
  if (((*frame)->widthWords & 0x8000) != 0) {
    UnpackSpriteFrame(frame);
    frame = &frameUnpackBuf;
  }
  return frame;
}


// ===== DisposeSpriteSet @ 00040264 (CODE 4:0x264) size=70 purge=4 storage=custom callers=[BobsledCleanup, CloseEventOverlay]
// proto: void DisposeSpriteSet(Handle spriteSet)  ret@<VOID>  params@[spriteSet=Stack[0x4]:4]

/* Lisa Pascal: callee pops 4 arg bytes */

void DisposeSpriteSet(Handle spriteSet)

{
  int i;
  bool overflow;
  int lastIndex;
  
  if (spriteSet != (Handle)0x0) {
    lastIndex = *(int *)*spriteSet;
    i = 0;
    do {
      if (lastIndex < i) break;
      DisposHandleAnyZone(*(Handle *)(*spriteSet + (long)(i << 2) + 2));
      overflow = SCARRY2(i,1);
      i = i + 1;
    } while (!overflow);
    DisposHandleAnyZone(spriteSet);
  }
  return;
}


// ===== GetVEIN @ 000402aa (CODE 4:0x2aa) size=46 purge=6 storage=custom callers=[BobsledTrackSection, InitActor, OpeningInit, OpeningParade, OpeningRunParade, SkateDrawFrame, SkateEnterMove, SkateSetupRun]
// proto: void GetVEIN(GameObject * obj, sword resID)  ret@<VOID>  params@[obj=Stack[0x6]:4, resID=Stack[0x4]:2]

/* Lisa Pascal: callee pops 6 arg bytes */

void GetVEIN(GameObject *obj,sword resID)

{
  bool bVar1;
  int iVar2;
  int count;
  Handle veinRes;
  Fixed *src;
  
  veinRes = MacTraps::GetResource((ResType)s_VEIN_000402d8,resID);
  src = (Fixed *)*veinRes;
  count = 0xe;
  do {
    (obj->x).accel = *src;
    iVar2 = count + -1;
    bVar1 = 0 < count;
    src = src + 1;
    obj = (GameObject *)&(obj->x).vel;
    count = iVar2;
  } while (iVar2 != 0 && bVar1);
  return;
}


// ===== ReleaseAllVEIN @ 000402dc (CODE 4:0x2dc) size=78 purge=2 storage=custom callers=[CloseEventOverlay]
// proto: void ReleaseAllVEIN(OverlayResID baseID)  ret@<VOID>  params@[baseID=Stack[0x4]:2]

/* Lisa Pascal: callee pops 2 arg bytes */

void ReleaseAllVEIN(OverlayResID baseID)

{
  int indx;
  bool overflow;
  Handle res;
  short count;
  
  MacTraps::SetResLoad('\0');
  count = MacTraps::CountResources((ResType)s_VEIN_0004032a);
  indx = 1;
  do {
    if (count < indx) break;
    res = MacTraps::GetIndResource((ResType)s_VEIN_0004032a,indx);
    if (res != (Handle)0x0) {
      MacTraps::ReleaseResource(res);
    }
    overflow = SCARRY2(indx,1);
    indx = indx + 1;
  } while (!overflow);
  MacTraps::SetResLoad('\x01');
  return;
}


// ===== AppendChar @ 0004032e (CODE 4:0x32e) size=74 purge=6 storage=custom callers=[Append2Digits, AppendDigit, FormatScore]
// proto: void AppendChar(char ch, Ptr parentFrame)  ret@<VOID>  params@[ch=Stack[0x9]:1, parentFrame=Stack[0x4]:4]

/* Lisa Pascal: callee pops 6 arg bytes
   asm: nested in FormatScore: appends ch (pushed as a word; the low byte) to the parent's Str255 at
   parentFrame-256 */

void AppendChar(char ch,Ptr parentFrame)

{
  char len;
  
  len = parentFrame[-0x100];
  parentFrame[(long)(int)(char)(len + '\x01') + -0x100] = ch;
  parentFrame[-0x100] = len + '\x01';
  return;
}


// ===== AppendDigit @ 00040378 (CODE 4:0x378) size=30 purge=6 storage=custom callers=[Append2Digits, FormatScore]
// proto: void AppendDigit(sword digit, Ptr parentFrame)  ret@<VOID>  params@[digit=Stack[0x8]:2, parentFrame=Stack[0x4]:4]

/* Lisa Pascal: callee pops 6 arg bytes */

void AppendDigit(sword digit,Ptr parentFrame)

{
  AppendChar((char)digit + '0',parentFrame);
  return;
}


// ===== Append2Digits @ 00040396 (CODE 4:0x396) size=88 purge=8 storage=custom callers=[FormatScore]
// proto: void Append2Digits(sword value, bool blankLeadingZero, Ptr parentFrame)  ret@<VOID>  params@[value=Stack[0xa]:2, blankLeadingZero=Stack[0x8]:1, parentFrame=Stack[0x4]:4]

/* Lisa Pascal: callee pops 8 arg bytes */

void Append2Digits(sword value,bool blankLeadingZero,Ptr parentFrame)

{
  if ((value / 10 == 0) && (blankLeadingZero)) {
    AppendChar(' ',parentFrame);
  }
  else {
    AppendDigit(value / 10,parentFrame);
  }
  AppendDigit(value % 10,parentFrame);
  return;
}


// ===== FormatScore @ 000403ee (CODE 4:0x3ee) size=310 purge=6 storage=custom callers=[BiathlonScore, DrawScore, RunResultsDialog, SkiJumpScore]
// proto: Str255 * FormatScore(sdword score, GameState state)  ret@Stack[0xa]:4  params@[score=Stack[0x6]:4, state=Stack[0x4]:1]

/* Lisa Pascal: callee pops 6 arg bytes
   asm: Lisa Pascal FUNCTION FormatScore(score: LONGINT; state): Str255. The caller pushes the
   address of a 256-byte temporary first (the string result), then score and state; the callee fills
   the temporary and pops 6, leaving the address on the stack as the result. state = gameState of
   the event (8..14) selects the format (points, time, distance) */

Str255 * FormatScore(sdword score,GameState state)

{
  bool bVar1;
  int iVar2;
  int iVar3;
  uchar *in_stack_0000000a;
  undefined4 buf [64];
  uchar *dst;
  undefined4 *temp_79ff0696cdc;
  
  buf[0]._0_1_ = 0;
  switch(state) {
  case ST_HOT_DOG:
  case ST_FIGURE_SKATING:
  case ST_FREE_SKATING:
    Append2Digits((int)(char)score / 10,true,(Ptr)(buf + 0x40));
    AppendChar('.',(Ptr)(buf + 0x40));
    AppendDigit((int)(char)score % 10,(Ptr)(buf + 0x40));
    break;
  case ST_BIATHLON:
  case ST_BOBSLED:
    Append2Digits((int)score._1_1_,true,(Ptr)(buf + 0x40));
    AppendChar(':',(Ptr)(buf + 0x40));
    Append2Digits((int)score._2_1_,false,(Ptr)(buf + 0x40));
    AppendChar('.',(Ptr)(buf + 0x40));
    AppendDigit((int)(char)score,(Ptr)(buf + 0x40));
    break;
  case ST_SKI_JUMP:
    Append2Digits(score._2_2_ / 100,true,(Ptr)(buf + 0x40));
    AppendDigit((score._2_2_ / 10) % 10,(Ptr)(buf + 0x40));
    AppendChar('.',(Ptr)(buf + 0x40));
    AppendDigit(score._2_2_ % 10,(Ptr)(buf + 0x40));
    break;
  case ST_FINAL_STANDINGS:
    Append2Digits((int)(char)score,true,(Ptr)(buf + 0x40));
  }
  dst = in_stack_0000000a;
  temp_79ff0696cdc = buf;
  iVar3 = 0x40;
  do {
    *(undefined4 *)dst = *temp_79ff0696cdc;
    iVar2 = iVar3 + -1;
    bVar1 = 0 < iVar3;
    dst = dst + 4;
    temp_79ff0696cdc = temp_79ff0696cdc + 1;
    iVar3 = iVar2;
  } while (iVar2 != 0 && bVar1);
  return (Str255 *)in_stack_0000000a;
}


// ===== DrawScore @ 00040532 (CODE 4:0x532) size=60 purge=10 storage=custom callers=[BeginTurn, BiathlonDrawElapsedTime, BobsledDrawHUD, DrawRecordLine, ShowJudgesScores, SkateDrawClock, SkiJumpUpdateDistance]
// proto: void DrawScore(sdword score, GameState eventState, sword h, sword v)  ret@<VOID>  params@[score=Stack[0xa]:4, eventState=Stack[0x8]:1, h=Stack[0x6]:2, v=Stack[0x4]:2]

/* Lisa Pascal: callee pops 10 arg bytes */

void DrawScore(sdword score,GameState eventState,sword h,sword v)

{
  bool bVar1;
  int iVar2;
  int count;
  uchar *puVar3;
  Str255 scoreStr;
  uchar *dst;
  
  puVar3 = *FormatScore(score,eventState);
  dst = scoreStr;
  count = 0x40;
  do {
    *(undefined4 *)dst = *(undefined4 *)puVar3;
    iVar2 = count + -1;
    bVar1 = 0 < count;
    puVar3 = puVar3 + 4;
    dst = dst + 4;
    count = iVar2;
  } while (iVar2 != 0 && bVar1);
  MacTraps::MoveTo(h,v);
  MacTraps::DrawString(scoreStr);
  return;
}


// ===== DrawSpriteSaveUnder @ 0004056e (CODE 4:0x56e) size=222 purge=16 storage=custom callers=[BiathlonLoadSection, BiathlonStepFrame, BobsledDrawFrame, HotDogDrawFrame, OpeningParade, SkiJumpDrawFrame]
// proto: void DrawSpriteSaveUnder(sword v, sword h, SpriteSaveRec * saveBuf, SpatFrame * frame, BitMap * dstBits)  ret@<VOID>  params@[v=Stack[0x12]:2, h=Stack[0x10]:2, saveBuf=Stack[0xc]:4, frame=Stack[0x8]:4, dstBits=Stack[0x4]:4]

/* Lisa Pascal: callee pops 16 arg bytes */

void DrawSpriteSaveUnder(sword v,sword h,SpriteSaveRec *saveBuf,SpatFrame *frame,BitMap *dstBits)

{
  int iVar6;
  uint top;
  ulong shiftFlags;
  word cols;
  ushort rows;
  int iVar9;
  Ptr dst;
  long extraout_A0;
  uchar *src;
  long extraout_A1;
  uchar *mask;
  bool bVar10;
  word colsAvail;
  int dstRowBytes;
  word frameWords;
  uint left;
  ushort rowsAvail;
  
  frameWords = frame->widthWords;
  rows = frame->height;
  src = frame->data;
  iVar9 = frameWords * 2 * rows;
  left = h + frame->hotX;
  top = v + frame->hotY;
  if (SCARRY2(v,frame->hotY) != (int)top < 0) {
    src = src + -(long)(int)(frameWords * 2 * top);
    bVar10 = SCARRY2(top,rows);
    rows = top + rows;
    if (rows == 0 || bVar10 != (int)rows < 0) goto LAB_000405e0;
    top = 0;
  }
  rowsAvail = (dstBits->bounds).bottom - top;
  if (((int)rows <= (int)rowsAvail) || (rows = rowsAvail, 0 < (int)rowsAvail)) {
    shiftFlags = (ulong)(left & 0xf);
    if ((left & 0xf) == 0) {
      shiftFlags = shiftFlags | 0x20000;
    }
    iVar6 = (int)left >> 4;
    cols = frameWords;
    if (((int)left < 0 != iVar6 < 0) != iVar6 < 0) {
      shiftFlags = shiftFlags | 0x10000;
      src = src + (-(long)iVar6 - (long)iVar6);
      cols = iVar6 + frameWords;
      if (SCARRY2(iVar6,frameWords) != (int)cols < 0) goto LAB_000405e0;
      iVar6 = 0;
    }
    dstRowBytes = dstBits->rowBytes;
    colsAvail = (dstRowBytes >> 1) - iVar6;
    if (((int)cols < (int)colsAvail) ||
       (shiftFlags = shiftFlags | 0x20000, cols = colsAvail, 0 < (int)colsAvail)) {
      dst = dstBits->baseAddr + (long)(iVar6 * 2) + (ulong)top * (ulong)(uint)dstBits->rowBytes;
      mask = src + iVar9;
      iVar6 = (frameWords - cols) * 2;
      iVar9 = rows - 1;
      saveBuf->colsMinus1 = cols;
      saveBuf->rowsMinus1 = iVar9;
      saveBuf->screenAddr = dst;
      if ((shiftFlags & 0x20000) != 0) {
        saveBuf->colsMinus1 = saveBuf->colsMinus1 + -1;
      }
      do {
        BlitRowMaskedSave(dst,(word *)src,(word *)mask,saveBuf->saved,cols - 1,shiftFlags);
        src = (uchar *)(iVar6 + extraout_A1);
        mask = mask + iVar6;
        dst = (Ptr)((int)(dstRowBytes + cols * -2) + extraout_A0);
        iVar9 = iVar9 + -1;
      } while (iVar9 != -1);
      return;
    }
  }
LAB_000405e0:
  saveBuf->colsMinus1 = -1;
  return;
}


// ===== BlitRowMaskedSave @ 0004064c (CODE 4:0x64c) size=94 purge=0 storage=custom callers=[DrawSpriteSaveUnder]
// proto: void BlitRowMaskedSave(Ptr dst, word * src, word * mask, word * save, sword wordsMinus1, dword shiftFlags)  ret@<VOID>  params@[dst=A0:4, src=A1:4, mask=A2:4, save=A3:4, wordsMinus1=D6w:2, shiftFlags=D4:4]

/* Sprite blitter inner loop: saves the destination row, then draws a shifted, masked source row
   asm: inner loop of DrawSpriteSaveUnder: one shifted masked row dst = (dst & ~mask) | src, old
   words to save; D4 bits 0-3 shift, bit 16 left-clipped, bit 17 no trailing word; advances A0-A3,
   clobbers D0-D3, D5 */

void BlitRowMaskedSave(Ptr dst,word *src,word *mask,word *save,sword wordsMinus1,dword shiftFlags)

{
  uint prevSrc;
  uint srcWord;
  uint local_D3w_24;
  uint maskWord;
  uint *dstPtr;
  word *savePtr;
  uint oldDst;
  
  dstPtr = (uint *)dst;
  savePtr = save;
  local_D3w_24 = 0;
  prevSrc = 0;
  if ((shiftFlags & 0x10000) != 0) {
    srcWord = src[-1];
    maskWord = mask[-1];
    local_D3w_24 = maskWord;
    prevSrc = srcWord;
    if (wordsMinus1 < 0) goto LAB_00040688;
  }
  do {
    srcWord = *src;
    maskWord = *mask;
    oldDst = *dstPtr;
    save = savePtr + 1;
    *savePtr = oldDst;
    dst = (Ptr)(dstPtr + 1);
    *dstPtr = srcWord << 0x20 - (shiftFlags & 0x3f) |
              (uint)(CONCAT22(prevSrc,srcWord) >> (shiftFlags & 0x3f)) |
              ~(maskWord << 0x20 - (shiftFlags & 0x3f) |
               (uint)(CONCAT22(local_D3w_24,maskWord) >> (shiftFlags & 0x3f))) & oldDst;
    wordsMinus1 = wordsMinus1 + -1;
    dstPtr = (uint *)dst;
    src = src + 1;
    mask = mask + 1;
    savePtr = save;
    local_D3w_24 = maskWord;
    prevSrc = srcWord;
  } while (wordsMinus1 != -1);
LAB_00040688:
  if ((shiftFlags & 0x20000) == 0) {
    local_D3w_24 = *(uint *)dst;
    *save = local_D3w_24;
    *(uint *)dst = (uint)(((ulong)srcWord << 0x10) << 0x20 - (shiftFlags & 0x3f)) |
                   (uint)(((ulong)srcWord << 0x10) >> (shiftFlags & 0x3f)) |
                   ~((uint)(((ulong)maskWord << 0x10) << 0x20 - (shiftFlags & 0x3f)) |
                    (uint)(((ulong)maskWord << 0x10) >> (shiftFlags & 0x3f))) & local_D3w_24;
  }
  return;
}


// ===== RestoreSpriteBackgrounds @ 000406aa (CODE 4:0x6aa) size=52 purge=4 storage=custom callers=[BiathlonCheckTargetHit, BiathlonLoadSection, BiathlonStepFrame, HotDogDrawFrame, HotDogSetupRun, OpeningParade, SkiJumpDrawFrame, SkiJumpRestoreSprites]
// proto: void RestoreSpriteBackgrounds(SpriteSaveRec * saveUnder)  ret@<VOID>  params@[saveUnder=Stack[0x4]:4]

/* asm: Pascal PROCEDURE(buf): restores one save-under buffer {word cols-1 (<0 empty); word rows-1;
   long screenAddr; words...}; row stride from ScreenRow */

void RestoreSpriteBackgrounds(SpriteSaveRec *saveUnder)

{
  int colsLeft;
  int rowsLeft;
  ushort *dst;
  int colsMinus1;
  ushort *puVar4;
  ushort *puVar5;
  int rowSkip;
  ushort *src;
  
  colsMinus1 = saveUnder->colsMinus1;
  rowsLeft = saveUnder->rowsMinus1;
  if (-1 < colsMinus1) {
    rowSkip = ScreenRow + colsMinus1 * -2;
    src = saveUnder->saved;
    dst = (ushort *)saveUnder->screenAddr;
    colsLeft = colsMinus1;
    do {
      do {
        puVar4 = src + 1;
        puVar5 = dst + 1;
        *dst = *src;
        colsLeft = colsLeft + -1;
        src = puVar4;
        dst = puVar5;
      } while (colsLeft != -1);
      dst = (ushort *)((long)(rowSkip + -2) + (long)puVar5);
      rowsLeft = rowsLeft + -1;
      colsLeft = colsMinus1;
    } while (rowsLeft != -1);
  }
  return;
}


// ===== DrawSprite @ 000406de (CODE 4:0x6de) size=214 purge=16 storage=custom callers=[BiathlonStepFrame, BobsledDrawFrame, SkateDrawFrame, SkiJumpDrawFrame]
// proto: void DrawSprite(sword v, sword h, SpriteRectRec * rect, SpatFrame * frame, BitMap * dstBits)  ret@<VOID>  params@[v=Stack[0x12]:2, h=Stack[0x10]:2, rect=Stack[0xc]:4, frame=Stack[0x8]:4, dstBits=Stack[0x4]:4]

/* Lisa Pascal: callee pops 16 arg bytes */

void DrawSprite(sword v,sword h,SpriteRectRec *rect,SpatFrame *frame,BitMap *dstBits)

{
  uint top;
  ulong shiftFlags;
  ushort span;
  ushort rows;
  int iVar7;
  Ptr dst;
  long extraout_A0;
  uchar *src;
  long extraout_A1;
  bool bVar9;
  ushort colsAvail;
  int dstRowBytes;
  ushort frameWords;
  uint left;
  
  dst = dstBits->baseAddr;
  frameWords = frame->widthWords;
  rows = frame->height;
  src = frame->data;
  left = h + frame->hotX;
  top = v + frame->hotY;
  rect->patternRow = top;
  if ((int)top < 0) {
    src = src + -(long)(int)(frameWords * 2 * top);
    bVar9 = SCARRY2(top,rows);
    rows = top + rows;
    if (rows == 0 || bVar9 != (int)rows < 0) goto LAB_0004074e;
    top = 0;
  }
  span = (dstBits->bounds).bottom - top;
  if (((int)rows <= (int)span) || (rows = span, 0 < (int)span)) {
    shiftFlags = (ulong)(left & 0xf);
    if ((left & 0xf) == 0) {
      shiftFlags = shiftFlags | 0x20000;
    }
    iVar7 = (int)left >> 4;
    span = frameWords;
    if (((int)left < 0 != iVar7 < 0) != iVar7 < 0) {
      shiftFlags = shiftFlags | 0x10000;
      src = src + (-(long)iVar7 - (long)iVar7);
      span = iVar7 + frameWords;
      if (SCARRY2(iVar7,frameWords) != (int)span < 0) goto LAB_0004074e;
      iVar7 = 0;
    }
    dstRowBytes = dstBits->rowBytes;
    colsAvail = (dstRowBytes >> 1) - iVar7;
    if (((int)span < (int)colsAvail) ||
       (shiftFlags = shiftFlags | 0x20000, span = colsAvail, 0 < (int)colsAvail)) {
      dst = dst + (long)(iVar7 * 2) + (ulong)top * (ulong)(uint)dstBits->rowBytes;
      iVar7 = rows - 1;
      rect->colsMinus1 = span;
      rect->rowsMinus1 = iVar7;
      rect->screenAddr = dst;
      if ((shiftFlags & 0x20000) != 0) {
        rect->colsMinus1 = rect->colsMinus1 + -1;
      }
      do {
        BlitRowOpaque(dst,(word *)src,span - 1,shiftFlags);
        src = (uchar *)((int)((frameWords - span) * 2) + extraout_A1);
        dst = (Ptr)((int)(dstRowBytes + span * -2) + extraout_A0);
        iVar7 = iVar7 + -1;
      } while (iVar7 != -1);
      return;
    }
  }
LAB_0004074e:
  rect->colsMinus1 = -1;
  return;
}


// ===== BlitRowOpaque @ 000407b4 (CODE 4:0x7b4) size=92 purge=0 storage=custom callers=[DrawSprite]
// proto: void BlitRowOpaque(Ptr dst, word * src, sword wordsMinus1, dword shiftFlags)  ret@<VOID>  params@[dst=A0:4, src=A1:4, wordsMinus1=D6w:2, shiftFlags=D4:4]

/* Sprite blitter inner loop: draws a shifted source row without mask
   asm: inner loop of DrawSprite: like BlitRowMaskedSave without mask and save buffer; advances A0,
   A1, clobbers D0-D3, D5 */

void BlitRowOpaque(Ptr dst,word *src,sword wordsMinus1,dword shiftFlags)

{
  ulong uVar1;
  uint prevSrc;
  uint srcWord;
  undefined2 local_D3w_24;
  uint *dstPtr;
  
  local_D3w_24 = 0;
  dstPtr = (uint *)dst;
  prevSrc = 0;
  if ((shiftFlags & 0x10000) != 0) {
    srcWord = src[-1];
    local_D3w_24 = 0xffff;
    prevSrc = srcWord;
    if (wordsMinus1 < 0) goto LAB_000407f0;
  }
  do {
    srcWord = *src;
    uVar1 = CONCAT22(local_D3w_24,0xffff);
    local_D3w_24 = 0xffff;
    dst = (Ptr)(dstPtr + 1);
    *dstPtr = srcWord << 0x20 - (shiftFlags & 0x3f) |
              (uint)(CONCAT22(prevSrc,srcWord) >> (shiftFlags & 0x3f)) |
              ~(-1 << 0x20 - (shiftFlags & 0x3f) | (uint)(uVar1 >> (shiftFlags & 0x3f))) & *dstPtr;
    wordsMinus1 = wordsMinus1 + -1;
    dstPtr = (uint *)dst;
    src = src + 1;
    prevSrc = srcWord;
  } while (wordsMinus1 != -1);
LAB_000407f0:
  if ((shiftFlags & 0x20000) == 0) {
    *(uint *)dst = (uint)(((ulong)srcWord << 0x10) << 0x20 - (shiftFlags & 0x3f)) |
                   (uint)(((ulong)srcWord << 0x10) >> (shiftFlags & 0x3f)) |
                   ~((uint)(-0x10000 << 0x20 - (shiftFlags & 0x3f)) |
                    (uint)(0xffff0000 >> (shiftFlags & 0x3f))) & *(uint *)dst;
  }
  return;
}


// ===== FillPatternBlock @ 00040810 (CODE 4:0x810) size=74 purge=4 storage=custom callers=[BobsledDrawFrame, SkateDrawFrame, SkateSetupRun, SkiJumpDrawFrame]
// proto: void FillPatternBlock(SpriteRectRec * block)  ret@<VOID>  params@[block=Stack[0x4]:4]

/* asm: Pascal PROCEDURE(rec): {word cols-1 (<0 skip); word rows-1; word patternRow; long
   screenAddr}; fills rows with the pattern byte at 0xA3C[(patternRow+i)&7] doubled to a word */

void FillPatternBlock(SpriteRectRec *block)

{
  int col;
  int rowsLeft;
  uint patRow;
  Ptr pcVar1;
  Ptr dstPtr;
  int colCount;
  undefined1 patByte;
  int rowSkip;
  
  colCount = block->colsMinus1;
  rowsLeft = block->rowsMinus1;
  patRow = block->patternRow;
  if (-1 < colCount) {
    dstPtr = block->screenAddr;
    rowSkip = ScreenRow + colCount * -2;
    do {
      patByte = *(undefined1 *)((long)(int)(patRow & 7) + 0xa3c);
      col = colCount;
      do {
        pcVar1 = dstPtr + 2;
        *(uint *)dstPtr = CONCAT11(patByte,patByte);
        col = col + -1;
        dstPtr = pcVar1;
      } while (col != -1);
      dstPtr = pcVar1 + (rowSkip + -2);
      patRow = (patRow & 7) + 1;
      rowsLeft = rowsLeft + -1;
    } while (rowsLeft != -1);
  }
  return;
}


// ===== SetCrsrPin @ 0004085a (CODE 4:0x85a) size=18 purge=4 storage=custom callers=[BiathlonLoadSection, OpenGameDialog, PinMouseAroundCenter]
// proto: void SetCrsrPin(Rect * r)  ret@<VOID>  params@[r=Stack[0x4]:4]

/* asm: Pascal PROCEDURE(VAR r: Rect): copies r to CrsrPin (0x834) */

void SetCrsrPin(Rect *r)

{
  DAT_00000834._0_2_ = r->top;
  DAT_00000834._2_2_ = r->left;
  DAT_00000838._0_2_ = r->bottom;
  DAT_00000838._2_2_ = r->right;
  return;
}


// ===== SetMousePos @ 0004086c (CODE 4:0x86c) size=26 purge=4 storage=custom callers=[BiathlonLoadSection, ReadMouseStick, ResetMouseStick]
// proto: void SetMousePos(Point pt)  ret@<VOID>  params@[pt=Stack[0x4]:4]

/* asm: Pascal PROCEDURE(pt: Point): pt to MTemp, RawMouse, Mouse; CrsrNew := 1 */

void SetMousePos(Point pt)

{
  MTemp = pt;
  RawMouse = pt;
  Mouse = pt;
  DAT_000008ce = 1;
  return;
}


// ===== MoveActor @ 00040886 (CODE 4:0x886) size=102 purge=8 storage=custom callers=[BiathlonStepFrame, BobsledPlayRun, HotDogDrawFrame, OpeningParade, SkateDrawFrame, SkiJumpDrawFrame]
// proto: void MoveActor(GameObject * obj, MoveActorFlags * flags)  ret@<VOID>  params@[obj=Stack[0x8]:4, flags=Stack[0x4]:4]

/* WARNING: Function: AddClamp replaced with injection: WG_AddClamp */
/* Lisa Pascal: callee pops 8 arg bytes */

void MoveActor(GameObject *obj,MoveActorFlags *flags)

{
  Fixed *pFVar1;
  undefined1 uVar2;
  long lVar3;
  long lVar4;
  long lVar5;
  undefined3 uVar6;
  ulong uVar7;
  byte bVar9;
  MoveActorFlags MVar8;
  VeinAxis *axis;
  
  MVar8 = *flags;
  uVar2 = (undefined1)(MVar8 >> 8);
  uVar7 = (ulong)MVar8 & 0xffffff00;
  if ((MVar8 & MV_Y_ONLY) == 0) {
    lVar4 = (obj->x).vmin;
    lVar5 = (obj->x).vmax;
    lVar3 = (obj->x).accel + (obj->x).vel;
    bVar9 = lVar3 < lVar4;
    if ((bool)bVar9) {
      lVar3 = lVar4;
    }
    if (lVar5 < lVar3) {
      bVar9 = bVar9 | 2;
      lVar3 = lVar5;
    }
    (obj->x).vel = lVar3;
    uVar7 = (ulong)CONCAT11(uVar2,bVar9 << 2);
    lVar4 = (obj->x).pmin;
    lVar5 = (obj->x).pmax;
    lVar3 = lVar3 + (obj->x).pos;
    if (lVar3 < lVar4) {
      uVar7 = (ulong)CONCAT11(uVar2,bVar9 << 2) | 1;
      lVar3 = lVar4;
    }
    if (lVar5 < lVar3) {
      uVar7 = uVar7 | 2;
      lVar3 = lVar5;
    }
    (obj->x).pos = lVar3;
    if (((uVar7 & 0x200) != 0) && ((uVar7 & 3) != 0)) {
      pFVar1 = &(obj->x).vel;
      *pFVar1 = -*pFVar1;
    }
    if ((uVar7 & 0x400) != 0) {
      MVar8 = (MoveActorFlags)CONCAT31((int3)(uVar7 >> 8),(char)uVar7 << 4);
      goto LAB_000408dc;
    }
  }
  uVar6 = (undefined3)(uVar7 >> 8);
  bVar9 = (char)uVar7 << 2;
  lVar4 = (obj->y).vmin;
  lVar5 = (obj->y).vmax;
  lVar3 = (obj->y).accel + (obj->y).vel;
  if (lVar3 < lVar4) {
    bVar9 = bVar9 | 1;
    lVar3 = lVar4;
  }
  if (lVar5 < lVar3) {
    bVar9 = bVar9 | 2;
    lVar3 = lVar5;
  }
  (obj->y).vel = lVar3;
  uVar7 = CONCAT31(uVar6,bVar9 << 2);
  lVar4 = (obj->y).pmin;
  lVar5 = (obj->y).pmax;
  lVar3 = lVar3 + (obj->y).pos;
  if (lVar3 < lVar4) {
    uVar7 = CONCAT31(uVar6,bVar9 << 2) | 1;
    lVar3 = lVar4;
  }
  if (lVar5 < lVar3) {
    uVar7 = uVar7 | 2;
    lVar3 = lVar5;
  }
  MVar8 = (MoveActorFlags)uVar7;
  (obj->y).pos = lVar3;
  if (((uVar7 & 0x100) != 0) && ((uVar7 & 3) != 0)) {
    pFVar1 = &(obj->y).vel;
    *pFVar1 = -*pFVar1;
  }
LAB_000408dc:
  *flags = MVar8;
  return;
}


// ===== AddClamp @ 000408ec (CODE 4:0x8ec) size=34 purge=0 storage=custom callers=[MoveActor]
// proto: sdword AddClamp(sdword value, sdword * vec, uchar flags)  ret@D0:4  params@[value=D0:4, vec=A1:4, flags=D4b:1]

/* WARNING: This is an inlined function */
/* Move helper: v := clamp(v + D0, min, max) for a (value, min, max) triple of longs
   asm: bsr from MoveActor: D4b <<= 2; {delta,min,max} from (A1)+; D0 = clamp(D0+delta) written back
   over delta; D4 bit 0 = hit min, bit 1 = hit max; A1 and D4 are outputs too. Custom storage models
   only D0, so callers see the helper through the call fixup WG_AddClamp (WGCallFixups.java), which
   injects these exact semantics in place of each BSR */

sdword AddClamp(sdword value,sdword *vec,uchar flags)

{
  long clamped;
  
  clamped = *vec + value;
  if (*vec + value < vec[1]) {
    clamped = vec[1];
  }
  if (vec[2] < clamped) {
    clamped = vec[2];
  }
  *vec = clamped;
  return clamped;
}


// ===== OpenGameDialog @ 0004090e (CODE 4:0x90e) size=72 purge=4 storage=custom callers=[EndOfTurn, EnterEventSelect, EnterMainMenu, EnterRegistration, EnterVolumeDialog, RunResultsDialog]
// proto: void OpenGameDialog(DialogID dlogID, bool eraseScreen)  ret@<VOID>  params@[dlogID=Stack[0x6]:2, eraseScreen=Stack[0x4]:1]

/* Lisa Pascal: callee pops 4 arg bytes */

void OpenGameDialog(DialogID dlogID,bool eraseScreen)

{
  flipRequest = '\0';
  ShowMainPage();
  SetCrsrPin(&savedCrsrPin);
  MacTraps::SetPort(&screenPort);
  if (eraseScreen) {
    MacTraps::BackPat(&qd.gray);
    MacTraps::EraseRect((Rect *)&screenPort.field_0x10);
  }
  curDialog = MacTraps::GetNewDialog(dlogID,(void *)0x0,(WindowPtr)0xffffffff);
  MacTraps::InitCursor();
  return;
}


// ===== EndOfTurn @ 00040956 (CODE 4:0x956) size=216 purge=0 storage=custom callers=[BiathlonMain, BobsledMain, HotDogMain, SkateMain, SkiJumpMain]
// proto: void EndOfTurn(void)  ret@<VOID>

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* Lisa Pascal: callee pops 0 arg bytes */

void EndOfTurn(void)

{
  DlgPracticeItem itemHit;
  
  do {
  } while (flipRequest != '\0');
  lastEvent = gameState;
  _SysEvtMask = 0xffef;
  MacTraps::FlushEvents(-1,0);
  if (eventDone == '\0') {
    if (competing != '\0') {
      jt_WaitTicksOrInput(true,600);
    }
    ShowMainPage();
    curPlayer = curPlayer + '\x01';
    if ((char)numPlayers < (char)curPlayer) {
      curPlayer = '\x01';
      attempt = attempt + '\x01';
      if (((char)attemptsPerEvent < (char)attempt) ||
         ((competing & -((char)attempt <= (char)attemptsPerEvent)) == 0)) {
        if (competing == '\0') {
          OpenGameDialog(DLG_PRACTICE_AGAIN,false);
          MacTraps::ModalDialog((ModalFilterUPP)0x0,(short *)&itemHit);
          MacTraps::DisposeDialog(curDialog);
          MacTraps::HideCursor();
          eventDone = itemHit != PRAC_YES;
        }
        else {
          eventDone = '\x01';
          showResults = '\x01';
        }
        if (eventDone != '\0') {
          SetState(ST_SEQUENCER);
        }
      }
    }
  }
  else {
    SetState(ST_SEQUENCER);
  }
  return;
}


// ===== EnterMainMenu @ 00040a2e (CODE 4:0xa2e) size=24 purge=0 storage=custom callers=[SetState]
// proto: void EnterMainMenu(void)  ret@<VOID>

/* Lisa Pascal: callee pops 0 arg bytes */

void EnterMainMenu(void)

{
  gameState = ST_MAIN_MENU;
  OpenGameDialog(DLG_MAIN_MENU,true);
  return;
}


// ===== SetState @ 00040a46 (CODE 4:0xa46) size=178 purge=2 storage=custom callers=[EndOfTurn, EnterRegistration, Main, OpeningMain, RunEventSelect, RunMainMenu, RunRegistration, RunResultsDialog, RunSequencer, RunVolumeDialog, RunWorldRecords, StartCompetition]
// proto: void SetState(GameState newState)  ret@<VOID>  params@[newState=Stack[0x4]:1]

/* Lisa Pascal: callee pops 2 arg bytes */

void SetState(GameState newState)

{
  curPlayer = '\0';
  MacTraps::FlushEvents(-1,0);
  MacTraps::SetCursor(&watchCursor);
  ShowMainPage();
  MacTraps::SetPort(&screenPort);
  gameState = newState;
  jt_ClearBothPages(&qd.gray);
  switch(newState) {
  case ST_MAIN_MENU:
    EnterMainMenu();
    break;
  case ST_SEQUENCER:
    break;
  case ST_REGISTRATION:
    jt_EnterRegistration();
    break;
  case ST_EVENT_SELECT:
    jt_EnterEventSelect();
    break;
  case ST_WORLD_RECORDS:
    jt_EnterWorldRecords();
    break;
  case ST_EVENT_RESULTS:
    jt_CheckWorldRecords();
    break;
  case ST_SOUND_VOLUME:
    jt_EnterVolumeDialog();
    break;
  case ST_OPENING_CEREMONY:
    jt_OpeningInit();
    break;
  case ST_HOT_DOG:
    jt_HotDogInit();
    break;
  case ST_BIATHLON:
    jt_BiathlonInit();
    break;
  case ST_FIGURE_SKATING:
    jt_SkateInit();
    break;
  case ST_SKI_JUMP:
    jt_SkiJumpInit();
    break;
  case ST_FREE_SKATING:
    jt_SkateInit();
    break;
  case ST_BOBSLED:
    jt_BobsledInit();
    MacTraps::UnloadSeg(jt_BobsledInit);
    break;
  case ST_FINAL_STANDINGS:
    jt_ComputeMedalStandings();
  }
  return;
}


// ===== RunMainMenu @ 00040b16 (CODE 4:0xb16) size=142 purge=0 storage=custom callers=[RunState]
// proto: void RunMainMenu(void)  ret@<VOID>

/* Lisa Pascal: callee pops 0 arg bytes */

void RunMainMenu(void)

{
  DlgMainMenuItem itemHit;
  
  do {
    MacTraps::ModalDialog((ModalFilterUPP)0x0,(short *)&itemHit);
  } while (itemHit == MM_TITLE);
  MacTraps::DisposeDialog(curDialog);
  switch(itemHit) {
  case MM_COMPETE_ALL:
    jt_StartCompetition(CM_ALL,true);
    break;
  case MM_COMPETE_SOME:
    jt_StartCompetition(CM_SOME,true);
    break;
  case MM_COMPETE_ONE:
    jt_StartCompetition(CM_ONE,true);
    break;
  case MM_PRACTICE_ONE:
    jt_StartCompetition(CM_ONE,false);
    break;
  case MM_WORLD_RECORDS:
    SetState(ST_WORLD_RECORDS);
    break;
  case MM_OPENING_CEREMONY:
    SetState(ST_OPENING_CEREMONY);
    break;
  case MM_SOUND_VOLUME:
    SetState(ST_SOUND_VOLUME);
    break;
  case MM_QUIT:
    quitFlag = '\x01';
  }
  return;
}


// ===== RunSequencer @ 00040bb4 (CODE 4:0xbb4) size=134 purge=0 storage=custom callers=[RunState]
// proto: void RunSequencer(void)  ret@<VOID>

/* Lisa Pascal: callee pops 0 arg bytes */

void RunSequencer(void)

{
  uint uVar1;
  word setB;
  GameState newState;
  bool isPending;
  sword sizeB;
  sword sizeA;
  StateSet setA;
  
  if (showResults == '\0') {
    if (pendingStates != 0) {
      for (newState = ST_MAIN_MENU; (char)newState < '\x0f'; newState = newState + ST_SEQUENCER) {
        uVar1 = (uint)(char)newState;
        isPending = uVar1 == 0;
        if ((-1 < (int)uVar1) && (isPending = uVar1 == 0xf, (int)uVar1 < 0x10)) {
          isPending = (*(byte *)((long)&pendingStates + (long)(int)-(uVar1 >> 3) + 1) &
                      '\x01' << ((ulong)uVar1 & 7)) != 0;
        }
        if (isPending) {
          setB = (word)(char)newState;
          sizeA = 2;
          sizeB = 0xc08;
          setA = pendingStates;
          jt___SetSingleton(setB);
          jt___SetDiff(sizeB,setB,sizeA,setA);
          jt___SetPop(2,sizeA,setA);
          pendingStates = setA;
          SetState(newState);
          return;
        }
      }
    }
    SetState(ST_MAIN_MENU);
  }
  else {
    SetState(ST_EVENT_RESULTS);
  }
  return;
}


// ===== RunState @ 00040c3a (CODE 4:0xc3a) size=220 purge=0 storage=custom callers=[Main]
// proto: void RunState(void)  ret@<VOID>

/* Lisa Pascal: callee pops 0 arg bytes */

void RunState(void)

{
  MacTraps::UnloadSeg(jt_LoadSpriteSet);
  switch(gameState) {
  case ST_MAIN_MENU:
    RunMainMenu();
    break;
  case ST_SEQUENCER:
    RunSequencer();
    break;
  case ST_REGISTRATION:
    jt_RunRegistration();
    break;
  case ST_EVENT_SELECT:
    jt_RunEventSelect();
    break;
  case ST_WORLD_RECORDS:
    jt_RunWorldRecords();
    break;
  case ST_EVENT_RESULTS:
  case ST_FINAL_STANDINGS:
    jt_RunResultsDialog();
    break;
  case ST_SOUND_VOLUME:
    jt_RunVolumeDialog();
    break;
  case ST_OPENING_CEREMONY:
    jt_OpeningMain();
    break;
  case ST_HOT_DOG:
    jt_HotDogMain();
    break;
  case ST_BIATHLON:
    jt_BiathlonMain();
    break;
  case ST_FIGURE_SKATING:
    jt_SkateMain();
    break;
  case ST_SKI_JUMP:
    jt_SkiJumpMain();
    break;
  case ST_FREE_SKATING:
    jt_SkateMain();
    break;
  case ST_BOBSLED:
    jt_BobsledMain();
  }
  MacTraps::UnloadSeg(jt_SkiJumpMain);
  MacTraps::UnloadSeg(jt_SkateMain);
  MacTraps::UnloadSeg(jt_BiathlonMain);
  MacTraps::UnloadSeg(jt_HotDogMain);
  MacTraps::UnloadSeg(jt_BobsledMain);
  MacTraps::UnloadSeg(jt_RunEventSelect);
  MacTraps::UnloadSeg(jt_OpeningMain);
  MacTraps::UnloadSeg(jt_RunResultsDialog);
  MacTraps::UnloadSeg(jt_RunRegistration);
  MacTraps::UnloadSeg(jt_RunWorldRecords);
  MacTraps::UnloadSeg(jt_RunVolumeDialog);
  MacTraps::UnloadSeg(jt_StepAnimation);
  return;
}


// ===== CloseEventOverlay @ 00040d34 (CODE 4:0xd34) size=184 purge=2 storage=custom callers=[BiathlonCleanup, BobsledCleanup, HotDogCleanup, OpeningCleanup, SkateCleanup, SkiJumpCleanup]
// proto: void CloseEventOverlay(OverlayResID baseID)  ret@<VOID>  params@[baseID=Stack[0x4]:2]

/* Lisa Pascal: callee pops 2 arg bytes */

void CloseEventOverlay(OverlayResID baseID)

{
  int i;
  Ptr altBase;
  undefined2 uVar1;
  undefined2 uVar2;
  Rect portRect;
  
  jt_StopSound();
  for (i = 0; i < 2; i = i + 1) {
    uVar1 = 0x1f;
    uVar2 = 0xfe98;
    altBase = jt_GetAltScreenBase();
    if (*(long *)(CONCAT22(uVar1,uVar2) + (long)(i << 2)) < (long)altBase) {
      DisposPtrAnyZone(*(Ptr *)((long)player.saveUnder + (long)(i << 2)));
    }
    *(undefined4 *)((long)player.saveUnder + (long)(i << 2)) = 0;
  }
  DisposeSpriteSet((Handle)spriteSet);
  DisposeSpriteSet((Handle)animSet);
  jt_HUnlock((Handle)sndTable);
  jt_HPurge((Handle)sndTable);
  ReleaseAllVEIN(baseID);
  DisposPtrAnyZone((Ptr)frameUnpackBuf);
  MacTraps::CloseResFile(overlayRefNum);
  MacTraps::SetPort(&screenPort);
  portRect.top = screenPort._16_2_;
  portRect.left = screenPort._18_2_;
  portRect.bottom = screenPort._20_2_;
  portRect.right = screenPort._22_2_;
  MacTraps::ClipRect(&portRect);
  MacTraps::SetPort(&altPort);
  MacTraps::ClipRect(&portRect);
  return;
}


// ===== InitActor @ 00040dec (CODE 4:0xdec) size=92 purge=6 storage=custom callers=[BiathlonLoadSection, HotDogSetupRun, OpeningInit, SkiJumpFlightView, SkiJumpShowHill]
// proto: void InitActor(sword limtID, sword veinID, sword animIndex)  ret@<VOID>  params@[limtID=Stack[0x8]:2, veinID=Stack[0x6]:2, animIndex=Stack[0x4]:2]

/* Lisa Pascal: callee pops 6 arg bytes */

void InitActor(sword limtID,sword veinID,sword animIndex)

{
  int i;
  
  if (animSet != (AninList **)0x0) {
    jt_SetAnimation(&player.anim,animIndex,animSet,spriteSet);
  }
  GetVEIN(&player,veinID);
  jt_LoadLIMT(limtID,0);
  for (i = 0; i < 2; i = i + 1) {
    **(undefined1 **)((long)player.saveUnder + (long)(i << 2)) = 0xff;
  }
  return;
}


// ===== BeginTurn @ 00040e48 (CODE 4:0xe48) size=380 purge=0 storage=custom callers=[BiathlonMain, BobsledMain, HotDogMain, SkateMain, SkiJumpMain]
// proto: void BeginTurn(void)  ret@<VOID>

/* Lisa Pascal: callee pops 0 arg bytes */

void BeginTurn(void)

{
  long lVar1;
  uchar *puVar2;
  bool higherIsBetter;
  RgnHandle rh;
  Rect barRect;
  uint state;
  
  ShowMainPage();
  shownPage = '\x01';
  state = (uint)(char)gameState;
  higherIsBetter = state == 0;
  if ((-1 < (int)state) && (higherIsBetter = state == 0xf, (int)state < 0x10)) {
    higherIsBetter =
         (setScoreEvents_BeginTurn[(long)(int)-(state >> 3) + 1] & '\x01' << ((ulong)state & 7)) !=
         0;
  }
  lVar1 = (long)((char)curPlayer * 0x24);
  puVar2 = players[0].rec.name + lVar1 + -8;
  if (attempt == '\x01') {
    if (higherIsBetter == false) {
      puVar2[0] = '\0';
      puVar2[1] = 'c';
      puVar2[2] = ';';
      puVar2[3] = '\t';
    }
    else {
      puVar2[0] = '\0';
      puVar2[1] = '\0';
      puVar2[2] = '\0';
      puVar2[3] = '\0';
    }
  }
  else if (*(long *)puVar2 < *(long *)(players[0].rec.name + lVar1 + -4) == higherIsBetter) {
    *(long *)puVar2 = *(long *)(players[0].rec.name + lVar1 + -4);
  }
  puVar2 = players[0].rec.name + lVar1 + -4;
  puVar2[0] = '\0';
  puVar2[1] = '\0';
  puVar2[2] = '\0';
  puVar2[3] = '\0';
  MacTraps::SetPort(&altPort);
  MacTraps::ClipRect((Rect *)&altPort.field_0x10);
  MacTraps::SetPort(&screenPort);
  MacTraps::ClipRect((Rect *)&screenPort.field_0x10);
  MacTraps::SetRect(&barRect,0,0x147,300,0x156);
  MacTraps::FillRect(&barRect,&qd.black);
  MacTraps::TextMode(0xb);
  MacTraps::MoveTo(10,0x153);
  MacTraps::DrawString(players[0].rec.name + (char)curPlayer * 0x24);
  MacTraps::MoveTo(0xb4,0x153);
  MacTraps::DrawString(players[0].rec.country + (char)curPlayer * 0x24);
  if ('\x01' < (char)attempt) {
    DrawScore(*(sdword *)(players[0].rec.name + (long)((char)curPlayer * 0x24) + -8),gameState,0xf0,
              0x153);
  }
  MacTraps::TextMode(9);
  MacTraps::CopyBits((BitMap *)&screenPort.field_0x2,(BitMap *)&altPort.field_0x2,&barRect,&barRect,
                     0,(RgnHandle)0x0);
  MacTraps::SetPort(&screenPort);
  rh = MacTraps::NewRgn();
  MacTraps::RectRgn(rh,&barRect);
  MacTraps::DiffRgn((RgnHandle)screenPort._28_4_,rh,rh);
  MacTraps::SetClip(rh);
  MacTraps::SetPort(&altPort);
  MacTraps::SetClip(rh);
  MacTraps::DisposeRgn(rh);
  return;
}


// ===== WaitForStart @ 00040fc6 (CODE 4:0xfc6) size=132 purge=0 storage=custom callers=[BeginTurn, BiathlonLoadSection, BobsledRun, HotDogPlayRun, SkateSetupRun, SkiJumpMain]
// proto: void WaitForStart(void)  ret@<VOID>

/* Lisa Pascal: callee pops 0 arg bytes */

void WaitForStart(void)

{
  GrafPort port;
  Rect flashRect;
  bool inverted;
  bool gotEvent;
  dword nextTick;
  dword now;
  
  jt_PlaySound(0);
  MacTraps::SetRect(&flashRect,0,0x147,300,0x156);
  MacTraps::OpenPort(&port);
  MacTraps::SetPort(&port);
  nextTick = MacTraps::TickCount();
  inverted = false;
  do {
    now = MacTraps::TickCount();
    if ((long)nextTick < (long)now) {
      MacTraps::InvertRect(&flashRect);
      nextTick = nextTick + 0x28;
      inverted = (bool)(inverted ^ 1);
    }
    gotEvent = jt_OSEventAvail(EVMASK_KEY_DOWN|EVMASK_MOUSE_DOWN,&theEvent);
  } while (!gotEvent);
  if (inverted) {
    MacTraps::InvertRect(&flashRect);
  }
  MacTraps::ClosePort(&port);
  jt_StopSound();
  return;
}


