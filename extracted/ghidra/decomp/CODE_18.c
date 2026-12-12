// ===== OpeningInit @ 00120000 (CODE 18:0x0) size=460 purge=0 storage=custom callers=[SetState]
// proto: void OpeningInit(void)  ret@<VOID>

/* Lisa Pascal: callee pops 0 arg bytes */

void OpeningInit(void)

{
  GameObject *obj;
  int iVar1;
  int unaff_D4w;
  sword unaff_D5w;
  uint uVar2;
  uchar marcherIdx;
  bool bVar3;
  Ptr pcVar4;
  short sVar5;
  int iVar6;
  Handle res;
  int saveSize;
  ParadeBuf *parade;
  sbyte *stridePtr;
  
  jt_OpenEventOverlay(OVL_OPENING,true,(Str255 *)"\aOpening");
  jt_LoadPicFile((Str255 *)"\vOpening.pic");
  jt_InitActor(100,100,0);
  paradeBuf = (ParadeBuf **)jt_NewHandle(0x1f2);
  jt_HLock((Handle)paradeBuf);
  parade = *paradeBuf;
  for (marcherIdx = '\0'; (char)marcherIdx < '\x06'; marcherIdx = marcherIdx + '\x01') {
                    /* CASE i OF 0,1,2: marchers with anim 3, VEIN 130 (0x74); 3,4,5: anim 4, VEIN
                       137+i (0x94). */
    switch(marcherIdx) {
    case '\0':
    case '\x01':
    case '\x02':
      sVar5 = jt_SpriteSetHelper(spriteSet,0x14);
      saveSize = sVar5 + 0x20;
      unaff_D5w = 3;
      unaff_D4w = 0x82;
      break;
    case '\x03':
    case '\x04':
    case '\x05':
      sVar5 = jt_SpriteSetHelper(spriteSet,0x17);
      saveSize = sVar5 + 0x20;
      unaff_D5w = 4;
      unaff_D4w = (char)marcherIdx + 0x89;
    }
    obj = (GameObject *)
          ((long)parade->marchers[0].saveUnder + (long)((char)marcherIdx * 0x4e) + -0x38);
    for (iVar1 = 0; iVar1 < 2; iVar1 = iVar1 + 1) {
      iVar6 = iVar1 << 2;
      pcVar4 = jt_NewPtrGapFirst((long)saveSize);
      *(Ptr *)((long)obj->saveUnder + (long)iVar6) = pcVar4;
      **(undefined1 **)((long)obj->saveUnder + (long)(iVar1 << 2)) = 0xff;
    }
    jt_SetAnimation(&obj->anim,unaff_D5w,animSet,spriteSet);
    jt_GetVEIN(obj,unaff_D4w);
    uVar2 = (uint)(char)marcherIdx;
    bVar3 = uVar2 == 0;
    if ((-1 < (int)uVar2) && (bVar3 = uVar2 == 7, (int)uVar2 < 8)) {
      bVar3 = (setMarchers0to2_Init[(long)(int)-(uVar2 >> 3) + 1] & '\x01' << ((ulong)uVar2 & 7)) !=
              0;
    }
    if (bVar3) {
      *(int *)&(obj->x).pos = *(int *)&(obj->x).pos + (char)marcherIdx * -8;
      *(int *)&(obj->y).pos = *(int *)&(obj->y).pos + (char)marcherIdx * -8;
      uVar2 = MacTraps::Random();
      *(uint *)((long)&(obj->y).vel + 2) = uVar2 & 0xf000;
      uVar2 = MacTraps::Random();
      *(uint *)((long)&(obj->x).vel + 2) = uVar2 & 0xf000;
      (obj->anim).cursor = marcherIdx;
    }
  }
  parade->stage = PAR_BEARER_RUNS_IN;
  parade->jitterH = 0;
  parade->jitterV = 0;
  res = MacTraps::GetResource(DAT_001201d8,100);
  pcVar4 = *res;
  stridePtr = parade->strides;
  iVar1 = 6;
  do {
    *(undefined4 *)stridePtr = *(undefined4 *)pcVar4;
    iVar6 = iVar1 + -1;
    bVar3 = 0 < iVar1;
    pcVar4 = pcVar4 + 4;
    stridePtr = stridePtr + 4;
    iVar1 = iVar6;
  } while (iVar6 != 0 && bVar3);
  MacTraps::ReleaseResource(res);
  jt_HUnlock((Handle)paradeBuf);
  return;
}


// ===== OpeningCleanup @ 001201f2 (CODE 18:0x1f2) size=84 purge=0 storage=custom callers=[OpeningMain]
// proto: void OpeningCleanup(void)  ret@<VOID>

/* Lisa Pascal: callee pops 0 arg bytes */

void OpeningCleanup(void)

{
  int bufIdx;
  uint marcherIdx;
  ParadeBuf *parade;
  
  parade = *paradeBuf;
  for (marcherIdx = 0; (char)marcherIdx < '\x06'; marcherIdx = (uint)(byte)((char)marcherIdx + 1)) {
    for (bufIdx = 0; bufIdx < 2; bufIdx = bufIdx + 1) {
      marcherIdx = (uint)(char)marcherIdx;
      jt_DisposPtrAnyZone(*(Ptr *)((long)parade->marchers[0].saveUnder +
                                  (long)(int)(bufIdx * 4 + marcherIdx * 0x4e)));
    }
  }
  jt_DisposHandle((Handle)paradeBuf);
  jt_CloseEventOverlay(OVL_OPENING);
  return;
}


// ===== OpeningParade @ 00120246 (CODE 18:0x246) size=862 purge=4 storage=custom callers=[OpeningRunParade]
// proto: bool OpeningParade(sdword tick)  ret@Stack[0x8]:1  params@[tick=Stack[0x4]:4]

/* WARNING: Restarted to delay deadcode elimination for space: ram */
/* Lisa Pascal: callee pops 4 arg bytes, result slot (1 bytes) at A6+12 */

bool OpeningParade(sdword tick)

{
  GameObject *obj;
  undefined4 uVar1;
  MoveActorFlags MVar2;
  long unaff_D4;
  char marcherIdx;
  bool bVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  uint uVar6;
  int h;
  sword h_00;
  undefined1 uVar7;
  int v;
  undefined1 uVar8;
  ulong ticks;
  MoveActorFlags local_8 [2];
  SpatFrame **curFrame;
  ParadeBuf *parade;
  
  do {
  } while (flipRequest != '\0');
  bVar3 = shownPage == '\0';
  if (bVar3) {
    backPort = &altPort;
    frontPort = &screenPort;
  }
  else {
    backPort = &screenPort;
    frontPort = &altPort;
  }
  MacTraps::SetPort(backPort);
  parade = *paradeBuf;
  if ('\x01' < (char)parade->stage) {
    for (marcherIdx = '\x05'; -1 < marcherIdx; marcherIdx = marcherIdx + -1) {
      if (('\x02' < marcherIdx) ||
         ((byte)(-((char)parade->stage < '\x03') & -(marcherIdx < '\x03')) == 0)) {
        jt_RestoreSpriteBackgrounds
                  (*(SpriteSaveRec **)
                    ((long)parade->marchers[0].saveUnder +
                    (long)(int)((uint)bVar3 << 2) + (long)(marcherIdx * 0x4e)));
      }
    }
  }
  jt_RestoreSpriteBackgrounds
            (*(SpriteSaveRec **)((long)player.saveUnder + (long)(int)((uint)bVar3 << 2)));
  v = player.y.pos._0_2_ + (*paradeBuf)->jitterV;
  h = player.x.pos._0_2_ + (*paradeBuf)->jitterH;
  uVar1 = *(undefined4 *)((long)player.saveUnder + (long)(int)((uint)bVar3 << 2));
  uVar4 = (undefined2)((ulong)uVar1 >> 0x10);
  uVar5 = (undefined2)uVar1;
  curFrame = jt_CurrentAnimFrame(&player.anim);
  jt_DrawSpriteSaveUnder
            (v,h,(SpriteSaveRec *)CONCAT22(uVar4,uVar5),*curFrame,(BitMap *)&backPort->field_0x2);
  parade = *paradeBuf;
  if ('\x01' < (char)parade->stage) {
    for (marcherIdx = '\0'; marcherIdx < '\x06'; marcherIdx = marcherIdx + '\x01') {
      if (('\x02' < marcherIdx) ||
         ((byte)(-((char)parade->stage < '\x03') & -(marcherIdx < '\x03')) == 0)) {
        uVar4 = *(undefined2 *)
                 ((long)parade->marchers[0].saveUnder + (long)(marcherIdx * 0x4e) + -0xc);
        uVar7 = (undefined1)((uint)uVar4 >> 8);
        uVar8 = (undefined1)uVar4;
        h_00 = *(sword *)((long)parade->marchers[0].saveUnder + (long)(marcherIdx * 0x4e) + -0x28);
        uVar1 = *(undefined4 *)
                 ((long)parade->marchers[0].saveUnder +
                 (long)(int)((uint)bVar3 << 2) + (long)(marcherIdx * 0x4e));
        uVar4 = (undefined2)((ulong)uVar1 >> 0x10);
        uVar5 = (undefined2)uVar1;
        curFrame = jt_CurrentAnimFrame((AnimState *)
                                       ((long)parade->marchers[0].saveUnder +
                                       (long)(marcherIdx * 0x4e) + 8));
        jt_DrawSpriteSaveUnder
                  (CONCAT11(uVar7,uVar8),h_00,(SpriteSaveRec *)CONCAT22(uVar4,uVar5),*curFrame,
                   (BitMap *)&backPort->field_0x2);
      }
    }
  }
  flipRequest = '\x01';
  ticks = MacTraps::TickCount();
  local_8[0] = (MoveActorFlags)player.anim.cursor;
  jt_StepAnimation(&player.anim,ticks);
  parade = *paradeBuf;
  if (player.anim.cursor != local_8[0]) {
    if ((char)parade->stage < '\x02') {
      player.x.pos._0_2_ = player.x.pos._0_2_ - (*paradeBuf)->strides[(int)local_8[0]];
    }
    else {
      uVar6 = MacTraps::Random();
      parade->jitterH = (uVar6 & 3) - 2;
      uVar6 = MacTraps::Random();
      parade->jitterV = (uVar6 & 3) - 1;
    }
  }
  local_8[0] = MV_X_ONLY;
  jt_MoveActor(&player,local_8);
  MVar2 = local_8[0] & (MV_X_AT_MAX|MV_X_AT_MIN);
  jt_SelectLIMTSegment(0);
  jt_GroundHeightAt(&player);
  local_8[0] = MV_Y_ONLY;
  jt_MoveActor(&player,local_8);
  parade = *paradeBuf;
  if ('\x01' < (char)parade->stage) {
    for (marcherIdx = '\0'; marcherIdx < '\x06'; marcherIdx = marcherIdx + '\x01') {
      obj = (GameObject *)((long)parade->marchers[0].saveUnder + (long)(marcherIdx * 0x4e) + -0x38);
      if (('\x02' < marcherIdx) ||
         ((byte)(-((char)parade->stage < '\x03') & -(marcherIdx < '\x03')) == 0)) {
        jt_StepAnimation(&obj->anim,ticks);
        local_8[0] = 0;
        if ('\x02' < marcherIdx) {
          local_8[0] = MV_Y_ONLY;
        }
        for (unaff_D4 = nextFrameTick; unaff_D4 < (long)ticks; unaff_D4 = unaff_D4 + 3) {
          jt_MoveActor(obj,local_8);
        }
        uVar6 = (uint)marcherIdx;
        bVar3 = uVar6 == 0;
        if ((-1 < (int)uVar6) && (bVar3 = uVar6 == 7, (int)uVar6 < 8)) {
          bVar3 = (setMarchers0to2_Parade[(long)(int)-(uVar6 >> 3) + 1] &
                  '\x01' << ((ulong)uVar6 & 7)) != 0;
        }
        if ((bVar3) && ((local_8[0] & (MV_X_AT_MAX|MV_Y_AT_MIN)) != 0)) {
          jt_GetVEIN(obj,0x82);
          *(int *)&(obj->x).pos = *(int *)&(obj->x).pos + marcherIdx * -8;
          *(int *)&(obj->y).pos = *(int *)&(obj->y).pos + marcherIdx * -8;
          uVar6 = MacTraps::Random();
          *(uint *)((long)&(obj->y).vel + 2) = uVar6 & 0xf000;
          uVar6 = MacTraps::Random();
          *(uint *)((long)&(obj->x).vel + 2) = uVar6 & 0xf000;
        }
      }
    }
    nextFrameTick = unaff_D4;
  }
  return MVar2 != 0;
}


// ===== OpeningRunParade @ 001205a6 (CODE 18:0x5a6) size=334 purge=0 storage=custom callers=[OpeningMain, OpeningParade]
// proto: void OpeningRunParade(void)  ret@<VOID>

/* Parade loop until mouse/key: stages the flag-bearer sequence (paradeBuf[0x1d4] 1..3) and steps
   OpeningParade
   Lisa Pascal: callee pops 0 arg bytes */

void OpeningRunParade(void)

{
  ParadeBuf *pPVar1;
  long lVar2;
  bool firstFinish;
  char i;
  long unaff_D6;
  uint uStackY_36;
  int iVar3;
  undefined2 uVar4;
  undefined1 uVar6;
  ulong uVar5;
  dword temp_ff574239a8;
  dword now;
  bool paradeDone;
  undefined1 temp_17ff652d3360;
  
  firstFinish = true;
  do {
    eventDone = jt_OSEventAvail(EVMASK_KEY_DOWN|EVMASK_MOUSE_DOWN,&theEvent);
    now = MacTraps::TickCount();
    if (((*paradeBuf)->stage == PAR_BEARER_STOPPED) && (unaff_D6 <= (long)now)) {
      (*paradeBuf)->stage = PAR_MARCHERS_ENTER;
      uVar5 = MacTraps::TickCount();
      nextFrameTick = uVar5 + 10;
      for (i = '\x03'; i < '\x06'; i = i + '\x01') {
        pPVar1 = *paradeBuf;
        lVar2 = (long)(int)i * 0x4e;
        uVar4 = (undefined2)((ulong)pPVar1 >> 0x10);
        uVar6 = (undefined1)((ulong)pPVar1 >> 8);
        temp_17ff652d3360 = SUB41(pPVar1,0);
        uVar5 = MacTraps::TickCount();
        iVar3 = (int)lVar2;
        lVar2 = uVar5 + 0x3c;
        uStackY_36 = MacTraps::Random();
        *(ulong *)(CONCAT31(CONCAT21(uVar4,uVar6),temp_17ff652d3360) + 0x40 + (long)iVar3) =
             lVar2 + ((ulong)uStackY_36 & 0x1f);
      }
      temp_ff574239a8 = MacTraps::TickCount();
      unaff_D6 = temp_ff574239a8 + 0x168;
      jt_SetAnimation(&player.anim,2,animSet,spriteSet);
      jt_GetVEIN(&player,0x66);
      *(undefined1 *)&player.saveUnder[1]->colsMinus1 = 0xff;
      *(undefined1 *)&player.saveUnder[0]->colsMinus1 = 0xff;
    }
    if (((*paradeBuf)->stage == PAR_MARCHERS_ENTER) && (unaff_D6 <= (long)now)) {
      (*paradeBuf)->stage = PAR_ALL_MARCH;
    }
    paradeDone = OpeningParade(now);
    if ((paradeDone) && (firstFinish)) {
      firstFinish = false;
      (*paradeBuf)->stage = PAR_BEARER_STOPPED;
      uVar5 = MacTraps::TickCount();
      unaff_D6 = uVar5 + 0x78;
      jt_SetAnimation(&player.anim,1,animSet,spriteSet);
    }
  } while (eventDone == '\0');
  return;
}


// ===== OpeningMain @ 001206f4 (CODE 18:0x6f4) size=56 purge=0 storage=custom callers=[RunState]
// proto: void OpeningMain(void)  ret@<VOID>

/* Lisa Pascal: callee pops 0 arg bytes */

void OpeningMain(void)

{
  eventDone = '\0';
  MacTraps::FlushEvents(-1,0);
  jt_PlaySound(0x14);
  OpeningRunParade();
  OpeningCleanup();
  MacTraps::FlushEvents(-1,0);
  jt_SetState(ST_SEQUENCER);
  return;
}


