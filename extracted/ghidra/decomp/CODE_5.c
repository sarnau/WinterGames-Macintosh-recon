// ===== LoadIndexedResSet @ 00050000 (CODE 5:0x0) size=156 purge=10 storage=custom callers=[LoadAnimSet, LoadSpriteSet]
// proto: Handle LoadIndexedResSet(ResType listType, ResType itemType, sword resID)  ret@Stack[0xe]:4  params@[listType=Stack[0xa]:4, itemType=Stack[0x6]:4, resID=Stack[0x4]:2]

/* Lisa Pascal: callee pops 10 arg bytes, result slot (4 bytes) at A6+18 */

Handle LoadIndexedResSet(ResType listType,ResType itemType,sword resID)

{
  int iVar1;
  int i;
  bool overflow;
  Handle res;
  Handle item;
  Handle resSet;
  
  res = MacTraps::GetResource(listType,resID);
  if (res == (Handle)0x0) {
    resSet = (Handle)0x0;
  }
  else {
    iVar1 = *(int *)*res;
    resSet = jt_NewHandleGapFirst((long)(iVar1 * 4 + 2));
    iVar1 = iVar1 + -1;
    if (resSet == (Handle)0x0) {
                    /* WARNING: Subroutine does not return */
      jt_MemFullDeath();
    }
    *(int *)*resSet = iVar1;
    i = 0;
    do {
      if (iVar1 < i) break;
      item = jt_GetDetachedResource(itemType,*(sword *)(*res + (long)(i << 1) + 2));
      *(Handle *)(*resSet + (long)(i << 2) + 2) = item;
      overflow = SCARRY2(i,1);
      i = i + 1;
    } while (!overflow);
    MacTraps::ReleaseResource(res);
  }
  return resSet;
}


// ===== LoadSpriteSet @ 0005009c (CODE 5:0x9c) size=40 purge=2 storage=custom callers=[BobsledInit, OpenEventOverlay, RunState]
// proto: SpinList * * LoadSpriteSet(sword resID)  ret@Stack[0x6]:4  params@[resID=Stack[0x4]:2]

/* Lisa Pascal: callee pops 2 arg bytes, result slot (4 bytes) at A6+10 */

SpinList ** LoadSpriteSet(sword resID)

{
  SpinList **spinList;
  
  spinList = (SpinList **)LoadIndexedResSet(DAT_000500c8,DAT_000500c4,resID);
  return spinList;
}


// ===== SpriteSetHelper @ 000500cc (CODE 5:0xcc) size=76 purge=6 storage=custom callers=[BobsledInit, OpeningInit]
// proto: short SpriteSetHelper(SpinList * * spriteSet, sword frameIndex)  ret@Stack[0xa]:2  params@[spriteSet=Stack[0x6]:4, frameIndex=Stack[0x4]:2]

/* Lisa Pascal: callee pops 6 arg bytes, result slot (2 bytes) at A6+14 */

short SpriteSetHelper(SpinList **spriteSet,sword frameIndex)

{
  long framePtr;
  sdword words;
  
  framePtr = **(long **)((long)(*spriteSet)->frames + (long)(frameIndex << 2));
  words = jt__I_MUL4(((ulong)*(uint *)(framePtr + 4) & 0x7fff) + 1,(long)*(int *)(framePtr + 6));
  return (int)words * 2 + 8;
}


// ===== MaxFrameBufSize @ 00050118 (CODE 5:0x118) size=100 purge=4 storage=custom callers=[OpenEventOverlay]
// proto: sword MaxFrameBufSize(SpinList * * frames)  ret@Stack[0x8]:2  params@[frames=Stack[0x4]:4]

/* asm: Pascal FUNCTION(h): INTEGER: largest frame buffer size ((rowWords&0x7FFF)+1)*rows*2+8 over
   {word lastIdx; Handle[]}; running max in D5 is never initialised */

sword MaxFrameBufSize(SpinList **frames)

{
  int unaff_D5w;
  int i;
  bool overflow;
  int bufSize;
  long framePtr;
  int lastIndex;
  SpinList *list;
  sdword words;
  
  list = *frames;
  lastIndex = list->last;
  i = 0;
  do {
    if (lastIndex < i) {
      return unaff_D5w;
    }
    framePtr = **(long **)((long)list->frames + (long)(i << 2));
    words = jt__I_MUL4(((ulong)*(uint *)(framePtr + 4) & 0x7fff) + 1,(long)*(int *)(framePtr + 6));
    bufSize = (int)words * 2 + 8;
    if (unaff_D5w < bufSize) {
      unaff_D5w = bufSize;
    }
    overflow = SCARRY2(i,1);
    i = i + 1;
  } while (!overflow);
  return unaff_D5w;
}


// ===== LoadAnimSet @ 0005017c (CODE 5:0x17c) size=34 purge=2 storage=custom callers=[OpenEventOverlay]
// proto: AninList * * LoadAnimSet(sword resID)  ret@Stack[0x6]:4  params@[resID=Stack[0x4]:2]

/* Lisa Pascal: callee pops 2 arg bytes, result slot (4 bytes) at A6+10 */

AninList ** LoadAnimSet(sword resID)

{
  AninList **aninList;
  
  aninList = (AninList **)LoadIndexedResSet(DAT_000501a2,DAT_0005019e,resID);
  return aninList;
}


// ===== OpenEventOverlay @ 000501a6 (CODE 5:0x1a6) size=300 purge=8 storage=custom callers=[BiathlonInit, BobsledInit, HotDogInit, OpeningInit, SkateInit, SkiJumpInit]
// proto: void OpenEventOverlay(OverlayResID baseID, bool bigLists, Str255 * fileName)  ret@<VOID>  params@[baseID=Stack[0xa]:2, bigLists=Stack[0x8]:1, fileName=Stack[0x4]:4]

/* Lisa Pascal: callee pops 8 arg bytes */

void OpenEventOverlay(OverlayResID baseID,bool bigLists,Str255 *fileName)

{
  int iVar1;
  bool bVar2;
  undefined2 uVar3;
  int iVar4;
  undefined2 uVar5;
  sdword grow [2];
  Str255 fileNameCopy;
  uchar *dst;
  Ptr saveBuf;
  int slotOffset;
  uint state;
  
  dst = fileNameCopy;
  iVar4 = 0x40;
  do {
    *(undefined4 *)dst = *(undefined4 *)fileName;
    iVar1 = iVar4 + -1;
    bVar2 = 0 < iVar4;
    fileName = (Str255 *)((long)fileName + 4);
    dst = dst + 4;
    iVar4 = iVar1;
  } while (iVar1 != 0 && bVar2);
  jt_InitGapZone();
  grow[0] = -0x2000;
  jt_MaxMem(grow);
  overlayRefNum = MacTraps::OpenResFile(fileNameCopy);
  spriteSet = LoadSpriteSet(baseID);
  iVar4 = MaxFrameBufSize(spriteSet);
  frameUnpackBuf = (SpatFrame *)jt_NewPtrGapFirst((long)(iVar4 * 2 + 0x14));
  if (!bigLists) {
    iVar4 = 10;
  }
  for (iVar1 = 0; iVar1 < 2; iVar1 = iVar1 + 1) {
    slotOffset = iVar1 << 2;
    uVar3 = 0x1f;
    uVar5 = 0xfe98;
    saveBuf = jt_NewPtrGapFirst((long)iVar4);
    *(Ptr *)(CONCAT22(uVar3,uVar5) + (long)slotOffset) = saveBuf;
    **(undefined1 **)((long)player.saveUnder + (long)(iVar1 << 2)) = 0xff;
  }
  animSet = LoadAnimSet(baseID);
  sndTable = (SndTBank **)jt_GetDetachedResource((ResType)s_SndT_000502d4,baseID);
  jt_SetSoundTable(sndTable);
  nextFrameTick = MacTraps::TickCount();
  curPlayer = '\x01';
  attempt = '\x01';
  state = (uint)(char)gameState;
  bVar2 = state == 0;
  if ((-1 < (int)state) && (bVar2 = state == 0xf, (int)state < 0x10)) {
    bVar2 = (setThreeAttemptEvents[(long)(int)-(state >> 3) + 1] & '\x01' << ((ulong)state & 7)) !=
            0;
  }
  if (bVar2) {
    attemptsPerEvent = '\x03';
  }
  else {
    attemptsPerEvent = '\x01';
  }
  return;
}


