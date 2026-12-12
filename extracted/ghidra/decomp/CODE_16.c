// ===== BobsledInit @ 00100000 (CODE 16:0x0) size=276 purge=0 storage=custom callers=[SetState]
// proto: void BobsledInit(void)  ret@<VOID>

/* Lisa Pascal: callee pops 0 arg bytes */

void BobsledInit(void)

{
  char resIdx;
  int iVar1;
  int iVar2;
  undefined1 uVar3;
  undefined1 uVar4;
  undefined2 uVar5;
  int iVar6;
  Ptr buf;
  Handle res;
  
  MacTraps::UnloadSeg(jt_LoadLIMT);
  jt_OpenEventOverlay(OVL_BOBSLED,true,(Str255 *)"\aBobSled");
  ev.bobsled.chuteSpritesA = jt_LoadSpriteSet(0x1f5);
  ev.bobsled.chuteSpritesB = spriteSet;
  spriteSet = jt_LoadSpriteSet(500);
  for (resIdx = '\0'; resIdx < '\x05'; resIdx = resIdx + '\x01') {
    iVar1 = (int)resIdx << 2;
    uVar3 = 0;
    uVar4 = 0x1f;
    uVar5 = 0xfc56;
    res = jt_GetDetachedResource(DAT_0010011c,resIdx + 500);
    *(Handle *)(CONCAT22(CONCAT11(uVar3,uVar4),uVar5) + (long)iVar1) = res;
  }
  ev.bobsled.trak = (TrakSegment **)jt_GetDetachedResource(DAT_00100118,500);
  ev.bobsled.sled = (SledTable **)jt_GetDetachedResource(DAT_00100114,500);
  iVar6 = jt_SpriteSetHelper(ev.bobsled.chuteSpritesA,0x14);
  for (iVar1 = 0; iVar1 < 2; iVar1 = iVar1 + 1) {
    iVar2 = iVar1 << 2;
    uVar3 = 0;
    uVar4 = 0x1f;
    uVar5 = 0xfc72;
    buf = jt_NewPtrGapFirst((long)iVar6);
    *(Ptr *)(CONCAT22(CONCAT11(uVar3,uVar4),uVar5) + (long)iVar2) = buf;
    iVar2 = iVar1 << 2;
    uVar3 = 0;
    uVar4 = 0x1f;
    uVar5 = 0xfc7a;
    iVar6 = 10;
    buf = jt_NewPtrGapFirst(10);
    *(Ptr *)(CONCAT22(CONCAT11(uVar3,uVar4),uVar5) + (long)iVar2) = buf;
  }
  jt_SetFillPattern(&qd.black);
  MacTraps::UnloadSeg(jt_OpenEventOverlay);
  return;
}


