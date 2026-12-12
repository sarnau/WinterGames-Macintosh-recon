// ===== MiniMapResetPath @ 00080014 (CODE 8:0x14) size=12 purge=0 storage=custom callers=[BobsledTrackSection]
// proto: void MiniMapResetPath(void)  ret@<VOID>

/* Points the mini-map path cursor back to the start of the path table
   asm: miniMapVars.pathPtr := miniMapPath (8:0xFE) */

void MiniMapResetPath(void)

{
  miniMapVars.pathPtr = miniMapPath;
  return;
}


// ===== MiniMapStartSegment @ 00080020 (CODE 8:0x20) size=88 purge=4 storage=custom callers=[BobsledLoadSegment]
// proto: void MiniMapStartSegment(sword steps, sword curved)  ret@<VOID>  params@[steps=Stack[0x6]:2, curved=Stack[0x4]:2]

/* Reads the next mini-map path entry: linear step for straights, centre and angular step for curves
   asm: Pascal PROCEDURE(steps, curved): reads the next path record; straight: x,y and dx,dy =
   delta/steps; curved: centre and factor; advances pathPtr */

void MiniMapStartSegment(sword steps,sword curved)

{
  undefined *nextPathPtr;
  
  miniMapVars.curved = (byte)curved;
  if ((byte)curved == 0) {
    miniMapVars.x = *(short *)miniMapVars.pathPtr;
    miniMapVars.y = *(short *)(miniMapVars.pathPtr + 2);
    miniMapVars.dx = (*(int *)(miniMapVars.pathPtr + 4) - miniMapVars.x) / steps;
    miniMapVars.dy = (*(int *)(miniMapVars.pathPtr + 6) - miniMapVars.y) / steps;
    nextPathPtr = miniMapVars.pathPtr + 4;
  }
  else {
    miniMapVars.x = *(short *)miniMapVars.pathPtr;
    miniMapVars.y = *(short *)(miniMapVars.pathPtr + 2);
    miniMapVars.curveFactor = *(short *)(miniMapVars.pathPtr + 6);
    nextPathPtr = miniMapVars.pathPtr + 8;
    miniMapVars.dx = miniMapVars.x + (*(int *)(miniMapVars.pathPtr + 4) >> 1 & 0xff80U);
    miniMapVars.dy = miniMapVars.y + ((*(int *)(miniMapVars.pathPtr + 4) << 8) >> 1);
  }
  miniMapVars.pathPtr = nextPathPtr;
  return;
}


// ===== MiniMapPlotAndStep @ 00080078 (CODE 8:0x78) size=134 purge=0 storage=custom callers=[BobsledAdvanceFrame, BobsledTrackSection]
// proto: void MiniMapPlotAndStep(void)  ret@<VOID>

/* XOR-plots the mini-map dot on both pages, then moves it one step (linear or Minsky circle)
   asm: XORs the mini-map dot (x>>7, y>>7) on both pages, then steps x,y (linear or rotation) */

void MiniMapPlotAndStep(void)

{
  byte dotMask;
  int iVar1;
  byte *screenByte;
  
  iVar1 = ((uint)miniMapVars.x >> 10) + ((uint)miniMapVars.y >> 7) * *(int *)(*A5_world + 6);
  dotMask = 0x80 >> ((uint)miniMapVars.x >> 7 & 7);
  screenByte = (byte *)((long)iVar1 + ScrnBase);
  *screenByte = dotMask ^ *screenByte;
  screenByte = (byte *)((long)iVar1 + (ScrnBase ^ 0x8000));
  *screenByte = dotMask ^ *screenByte;
  if (miniMapVars.curved == 0) {
    miniMapVars.x = miniMapVars.dx + miniMapVars.x;
    iVar1 = miniMapVars.dy;
  }
  else {
    miniMapVars.x =
         (int)((ulong)((long)(miniMapVars.dy - miniMapVars.y) * (long)miniMapVars.curveFactor) >> 7)
         + miniMapVars.x;
    iVar1 = (int)((ulong)((long)(miniMapVars.x - miniMapVars.dx) * (long)miniMapVars.curveFactor) >>
                 7);
  }
  miniMapVars.y = iVar1 + miniMapVars.y;
  return;
}


// ===== BobsledCleanup @ 00080196 (CODE 8:0x196) size=138 purge=0 storage=custom callers=[BobsledMain]
// proto: void BobsledCleanup(void)  ret@<VOID>

/* Lisa Pascal: callee pops 0 arg bytes */

void BobsledCleanup(void)

{
  char partIdx;
  int pageIdx;
  
  jt_CloseEventOverlay(OVL_BOBSLED_CLOSE);
  jt_DisposeSpriteSet((Handle)ev.bobsled.chuteSpritesA);
  jt_DisposeSpriteSet((Handle)ev.bobsled.chuteSpritesB);
  for (partIdx = '\0'; partIdx < '\x05'; partIdx = partIdx + '\x01') {
    jt_DisposHandleAnyZone(*(Handle *)((long)ev.bobsled.parts + (long)((int)partIdx << 2)));
  }
  jt_DisposHandleAnyZone((Handle)ev.bobsled.trak);
  jt_DisposHandleAnyZone((Handle)ev.bobsled.sled);
  for (pageIdx = 0; pageIdx < 2; pageIdx = pageIdx + 1) {
    jt_DisposPtrAnyZone(*(Ptr *)((long)ev.bobsled.markerSave + (long)(pageIdx << 2)));
    jt_DisposPtrAnyZone(*(Ptr *)((long)ev.bobsled.speedIconSave + (long)(pageIdx << 2)));
  }
  jt_SetFillPattern(&qd.gray);
  return;
}


// ===== BobsledDrawHUD @ 00080220 (CODE 8:0x220) size=118 purge=0 storage=custom callers=[BobsledPlayRun, BobsledTrackSection]
// proto: void BobsledDrawHUD(void)  ret@<VOID>

/* Lisa Pascal: callee pops 0 arg bytes */

void BobsledDrawHUD(void)

{
  Rect scoreRect;
  
  MacTraps::SetPort(backPort);
  MacTraps::SetRect(&scoreRect,0x178,0xd2,0x1af,0xdb);
  MacTraps::FillRect(&scoreRect,&qd.white);
  jt_DrawScore(*(sdword *)(players[0].rec.name + (long)((char)curPlayer * 0x24) + -4),ST_BOBSLED,
               0x178,0xdb);
  MacTraps::CopyBits((BitMap *)&backPort->field_0x2,(BitMap *)&frontPort->field_0x2,&scoreRect,
                     &scoreRect,0,(RgnHandle)0x0);
  return;
}


// ===== BobsledDrawFrame @ 00080296 (CODE 8:0x296) size=630 purge=6 storage=custom callers=[BobsledPlayRun]
// proto: void BobsledDrawFrame(sword chuteFrameA, sword chuteFrameB, sword markerOffset)  ret@<VOID>  params@[chuteFrameA=Stack[0x8]:2, chuteFrameB=Stack[0x6]:2, markerOffset=Stack[0x4]:2]

/* Lisa Pascal: callee pops 6 arg bytes */

void BobsledDrawFrame(sword chuteFrameA,sword chuteFrameB,sword markerOffset)

{
  undefined4 uVar1;
  bool bVar2;
  undefined2 uVar3;
  int iVar4;
  bool bVar5;
  SpatFrame **ppSVar6;
  uint uVar8;
  SpriteRectRec *pSVar7;
  undefined2 uVar9;
  sword sVar10;
  uint uVar11;
  sword sVar12;
  sword sledFrame;
  int sledV;
  char scratchSave [18];
  GrafPtr apGStack_e [2];
  SledTable *sled;
  sbyte *posEntry;
  GrafPtr port;
  SpatFrame **frame;
  
  sled = *ev.bobsled.sled;
  uVar3 = player.y.pos._0_2_ + sled->centreIdx;
  bVar5 = 0 < (int)uVar3;
  if (!bVar5) {
    uVar3 = 0;
  }
  bVar2 = (int)uVar3 < sled->maxIdx;
  if (!bVar2) {
    uVar3 = sled->maxIdx;
  }
  if ((bVar2 && bVar5) || (ev.bobsled.crashSide != BC_NONE || bVar2 && bVar5)) {
    ev.bobsled.rimTicks = 0;
  }
  else {
    ev.bobsled.rimTicks = ev.bobsled.rimTicks + 1;
    if (4 < ev.bobsled.rimTicks) {
      jt_PlaySound(SND502_CRASH);
      player.x.vmin = 0;
      if (uVar3 == 0) {
        ev.bobsled.crashSide = BC_AT_INDEX_0;
      }
      else {
        ev.bobsled.crashSide = BC_AT_MAX_INDEX;
      }
    }
  }
  if (ev.bobsled.crashSide != BC_NONE) {
    uVar3 = sled->centreIdx;
  }
  posEntry = &sled->pos[0].dx + (int)(uVar3 << 2);
  sledFrame = (sword)posEntry[2];
  iVar4 = *posEntry + 0x191;
  sledV = posEntry[1] + 0x72;
  ev.bobsled.sledIndex = uVar3;
  if (ev.bobsled.crashSide != BC_NONE) {
    sledFrame = (char)ev.bobsled.crashSide + 8;
    uVar8 = MacTraps::Random();
    iVar4 = iVar4 + (uVar8 & 3) + -2;
    uVar11 = (uint)((ulong)player.x.vel >> 0xc);
    uVar8 = 0;
    MacTraps::Random();
    sledV = sledV - (uVar8 & uVar11);
  }
  if (flipRequest == '\0') {
    MacTraps::GetPort(apGStack_e);
    bVar5 = shownPage == '\0';
    if (bVar5) {
      backPort = &altPort;
      frontPort = &screenPort;
    }
    else {
      backPort = &screenPort;
      frontPort = &altPort;
    }
    MacTraps::SetPort(backPort);
    jt_FillPatternBlock(*(SpriteRectRec **)
                         ((long)ev.bobsled.speedIconSave + (long)(int)((uint)bVar5 << 2)));
    jt_FillPatternBlock(*(SpriteRectRec **)
                         ((long)ev.bobsled.markerSave + (long)(int)((uint)bVar5 << 2)));
    port = backPort;
    sVar12 = 0x39;
    sVar10 = 0x13f;
    pSVar7 = (SpriteRectRec *)scratchSave;
    frame = jt_GetSpriteFrame(ev.bobsled.chuteSpritesA,chuteFrameA);
    jt_DrawSprite(sVar12,sVar10,pSVar7,*frame,(BitMap *)&port->field_0x2);
    sVar12 = 0x61;
    sVar10 = 0x15f;
    pSVar7 = (SpriteRectRec *)scratchSave;
    ppSVar6 = jt_GetSpriteFrame(ev.bobsled.chuteSpritesB,chuteFrameB);
    jt_DrawSprite(sVar12,sVar10,pSVar7,*ppSVar6,(BitMap *)&port->field_0x2);
    uVar1 = *(undefined4 *)((long)player.saveUnder + (long)(int)((uint)bVar5 << 2));
    uVar3 = (undefined2)((ulong)uVar1 >> 0x10);
    uVar9 = (undefined2)uVar1;
    ppSVar6 = jt_GetSpriteFrame(spriteSet,sledFrame);
    jt_DrawSpriteSaveUnder
              (sledV,iVar4,(SpriteSaveRec *)CONCAT22(uVar3,uVar9),*ppSVar6,
               (BitMap *)&port->field_0x2);
    iVar4 = 0x1ae - ((uint)((int)((ulong)player.x.vel >> 7) * 3) >> 3);
    sVar10 = 0xeb;
    uVar1 = *(undefined4 *)((long)ev.bobsled.speedIconSave + (long)(int)((uint)bVar5 << 2));
    uVar3 = (undefined2)((ulong)uVar1 >> 0x10);
    uVar9 = (undefined2)uVar1;
    ppSVar6 = jt_GetSpriteFrame(spriteSet,0xb);
    jt_DrawSprite(sVar10,iVar4,(SpriteRectRec *)CONCAT22(uVar3,uVar9),*ppSVar6,
                  (BitMap *)&port->field_0x2);
    sVar10 = 0xa5;
    iVar4 = markerOffset + 400;
    uVar1 = *(undefined4 *)((long)ev.bobsled.markerSave + (long)(int)((uint)bVar5 << 2));
    uVar3 = (undefined2)((ulong)uVar1 >> 0x10);
    uVar9 = (undefined2)uVar1;
    ppSVar6 = jt_GetSpriteFrame(ev.bobsled.chuteSpritesA,0x14);
    jt_DrawSprite(sVar10,iVar4,(SpriteRectRec *)CONCAT22(uVar3,uVar9),*ppSVar6,
                  (BitMap *)&port->field_0x2);
    flipRequest = '\x01';
    MacTraps::SetPort(apGStack_e[0]);
  }
  return;
}


// ===== BobsledReadInput @ 0008050c (CODE 8:0x50c) size=354 purge=4 storage=custom callers=[BobsledPlayRun]
// proto: void BobsledReadInput(Ptr parentFrame)  ret@<VOID>  params@[parentFrame=Stack[0x4]:4]

/* Lisa Pascal: callee pops 4 arg bytes */

void BobsledReadInput(Ptr parentFrame)

{
  int iVar1;
  long lVar2;
  sdword centrePull;
  sdword velShift;
  undefined1 uVar4;
  sdword sVar3;
  char buttonDown;
  sdword steerTerm;
  
  iVar1 = ev.bobsled.sledIndex - ((*ev.bobsled.sled)->centreIdx + *(int *)(parentFrame + -0x1c) * 6)
  ;
  if (iVar1 < 0) {
    iVar1 = -iVar1;
  }
  if (8 < iVar1) {
    iVar1 = 8;
  }
  if (*(int *)(parentFrame + -0x1c) == 0) {
    iVar1 = iVar1 * 2;
  }
  lVar2 = 0x180;
  uVar4 = 0;
  MacTraps::Button();
  buttonDown = __pascal_result(uVar4);
  if (buttonDown != '\0') {
    lVar2 = -0x20;
  }
  if (ev.bobsled.crashSide == BC_NONE) {
    sVar3 = jt__I_MUL4(((long)iVar1 * 0x90 & 0xffffU) >> 2,(ulong)player.x.vel >> 0xd);
    player.x.accel = lVar2 - sVar3;
  }
  else {
    player.x.accel = -0xc0;
  }
  iVar1 = *(int *)(parentFrame + -0x20);
  if (iVar1 < 0) {
    iVar1 = -iVar1;
  }
  lVar2 = (long)(int)(&(*ev.bobsled.sled)->pos[0].steerGain)[iVar1 << 2];
  if (*(int *)(parentFrame + -0x20) < 0) {
    lVar2 = -lVar2;
  }
  iVar1 = (*ev.bobsled.sled)->centreIdx - ev.bobsled.sledIndex;
  centrePull = 0;
  if (2 < iVar1) {
    centrePull = 0x10000;
  }
  if (iVar1 < -2) {
    centrePull = -0x10000;
  }
  if (iVar1 == -1) {
    centrePull = -0x8000;
  }
  if (iVar1 == 1) {
    centrePull = 0x8000;
  }
  sVar3 = jt__I_MUL4(player.x.vel,(long)(*(int *)(parentFrame + -0x1c) * 3));
  if (*(int *)(parentFrame + -0x1c) == 0) {
    velShift = 3;
  }
  else {
    velShift = 2;
  }
  steerTerm = jt__I_MUL4(lVar2,(ulong)player.x.vel >> velShift);
  if (ev.bobsled.onFinishStraight == '\0') {
    player.y.vel = steerTerm + centrePull + sVar3;
  }
  else {
    player.y.vel = centrePull << 1;
  }
  return;
}


// ===== BobsledLoadSegment @ 0008066e (CODE 8:0x66e) size=242 purge=4 storage=custom callers=[BobsledNextSegment, BobsledTrackSection]
// proto: void BobsledLoadSegment(Ptr parentFrame)  ret@<VOID>  params@[parentFrame=Stack[0x4]:4]

/* Reads a Trak entry (part type, repeat): frame bounds, finish/curve flags, curve sounds, mini-map
   segment
   Lisa Pascal: callee pops 4 arg bytes */

void BobsledLoadSegment(Ptr parentFrame)

{
  int curved;
  char segPartType;
  TrakSegment *trakSegs;
  
  trakSegs = *ev.bobsled.trak;
  parentFrame[-0xb] = (&trakSegs->partType)[*(int *)(parentFrame + -0xe) << 1];
  *(int *)(parentFrame + -0x14) =
       (int)(char)(&trakSegs->partType + (*(int *)(parentFrame + -0xe) << 1))[1];
  curved = 0;
  parentFrame[-0xffffffff0000000a] = '\0';
  parentFrame[-0xffffffff00000009] = '\0';
  parentFrame[-0xffffffff00000012] = '\0';
  parentFrame[-0xffffffff00000011] = '\0';
  parentFrame[-0xffffffff00000010] = '\0';
  parentFrame[-0xffffffff0000000f] = '\x14';
  segPartType = parentFrame[-0xb];
  if (segPartType == '\0') {
    parentFrame[-0xffffffff00000016] = '\0';
    parentFrame[-0xffffffff00000015] = '\a';
    ev.bobsled.onFinishStraight = '\x01';
  }
  else if (segPartType == '\x01') {
    parentFrame[-0xffffffff00000012] = '\0';
    parentFrame[-0xffffffff00000011] = '\0';
    parentFrame[-0xffffffff00000010] = '\0';
    parentFrame[-0xffffffff0000000f] = '\x03';
    parentFrame[-0xffffffff00000016] = '\0';
    parentFrame[-0xffffffff00000015] = '\x03';
  }
  else if (segPartType == '\x02') {
    parentFrame[-0xffffffff00000016] = '\0';
    parentFrame[-0xffffffff00000015] = '\a';
  }
  else if ((segPartType == '\x03') || (segPartType == '\x04')) {
    parentFrame[-0xffffffff00000012] = '\0';
    parentFrame[-0xffffffff00000011] = '\x05';
    parentFrame[-0xffffffff00000010] = '\0';
    parentFrame[-0xffffffff0000000f] = '\b';
    parentFrame[-0xffffffff00000016] = '\0';
    parentFrame[-0xffffffff00000015] = '\t';
    curved = 1;
  }
  MiniMapStartSegment(*(int *)(parentFrame + -0x16) + 1 +
                      (*(int *)(parentFrame + -0x14) + -1) *
                      ((*(int *)(parentFrame + -0x10) - *(int *)(parentFrame + -0x12)) + 1),curved);
  if (ev.bobsled.crashSide == BC_NONE) {
    if (curved == 1) {
      jt_PlaySound(SND502_CURVE_RUMBLE);
      ev.bobsled.inCurve = '\x01';
    }
    if ((ev.bobsled.inCurve != '\0') && ((-(curved == 0) & ev.bobsled.inCurve) != 0)) {
      jt_PlaySound(SND502_STRAIGHT_RUN);
      ev.bobsled.inCurve = '\0';
    }
  }
  return;
}


// ===== BobsledTrackSection @ 00080760 (CODE 8:0x760) size=156 purge=4 storage=custom callers=[BobsledRun]
// proto: void BobsledTrackSection(Ptr parentFrame)  ret@<VOID>  params@[parentFrame=Stack[0x4]:4]

/* Lisa Pascal: callee pops 4 arg bytes */

void BobsledTrackSection(Ptr parentFrame)

{
  int pageIdx;
  
  ev.bobsled.inCurve = '\0';
  jt_GetVEIN(&player,500);
  for (pageIdx = 0; pageIdx < 2; pageIdx = pageIdx + 1) {
    **(undefined1 **)((long)player.saveUnder + (long)(pageIdx << 2)) = 0xff;
    **(undefined1 **)((long)ev.bobsled.markerSave + (long)(pageIdx << 2)) = 0xff;
    **(undefined1 **)((long)ev.bobsled.speedIconSave + (long)(pageIdx << 2)) = 0xff;
  }
  parentFrame[-0xffffffff0000000e] = '\0';
  parentFrame[-0xffffffff0000000d] = '\0';
  parentFrame[-0xffffffff0000000a] = '\0';
  parentFrame[-0xffffffff00000009] = '\0';
  parentFrame[-0xb] = '\x01';
  parentFrame[-0xffffffff0000001a] = '\0';
  parentFrame[-0xffffffff00000019] = '\0';
  parentFrame[-0xffffffff00000018] = '\0';
  parentFrame[-0xffffffff00000017] = '\0';
  ev.bobsled.rimTicks = 0;
  ev.bobsled.crashSide = BC_NONE;
  parentFrame[-0xffffffff0000001c] = '\0';
  parentFrame[-0xffffffff0000001b] = '\0';
  ev.bobsled.onFinishStraight = '\0';
  MiniMapResetPath();
  BobsledLoadSegment(parentFrame);
  MiniMapPlotAndStep();
  BobsledDrawHUD();
  return;
}


// ===== BobsledNextSegment @ 000807fc (CODE 8:0x7fc) size=26 purge=4 storage=custom callers=[BobsledAdvanceFrame]
// proto: void BobsledNextSegment(Ptr parentFrame)  ret@<VOID>  params@[parentFrame=Stack[0x4]:4]

/* Advances the Trak segment index and loads the segment
   Lisa Pascal: callee pops 4 arg bytes */

void BobsledNextSegment(Ptr parentFrame)

{
  *(int *)(parentFrame + -0xe) = *(int *)(parentFrame + -0xe) + 1;
  BobsledLoadSegment(parentFrame);
  return;
}


// ===== BobsledAdvanceFrame @ 00080816 (CODE 8:0x816) size=196 purge=4 storage=custom callers=[BobsledPlayRun]
// proto: void BobsledAdvanceFrame(Ptr parentFrame)  ret@<VOID>  params@[parentFrame=Stack[0x4]:4]

/* Advances the Part frame (looping), loads the next segment or ends the run, fetches pics and
   severity
   Lisa Pascal: callee pops 4 arg bytes */

void BobsledAdvanceFrame(Ptr parentFrame)

{
  char *partEntry;
  
  if ((*(int *)(parentFrame + -10) == *(int *)(parentFrame + -0x10)) &&
     ((byte)(-(0 < *(int *)(parentFrame + -0x14)) &
            -(*(int *)(parentFrame + -10) == *(int *)(parentFrame + -0x10))) != 0)) {
    *(undefined2 *)(parentFrame + -10) = *(undefined2 *)(parentFrame + -0x12);
    *(int *)(parentFrame + -0x14) = *(int *)(parentFrame + -0x14) + -1;
  }
  else {
    *(int *)(parentFrame + -10) = *(int *)(parentFrame + -10) + 1;
  }
  if ((*(int *)(parentFrame + -10) == *(int *)(parentFrame + -0x12)) &&
     (*(int *)(parentFrame + -0x14) == 0)) {
    *(int *)(parentFrame + -10) = *(int *)(parentFrame + -0x10) + 1;
  }
  if (*(int *)(parentFrame + -0x16) < *(int *)(parentFrame + -10)) {
    if (parentFrame[-0xb] == '\0') {
      ev.bobsled.runOver = '\x01';
      return;
    }
    BobsledNextSegment(parentFrame);
  }
  partEntry = (char *)(**(long **)((long)ev.bobsled.parts + (long)((int)parentFrame[-0xb] << 2)) +
                      (long)(*(int *)(parentFrame + -10) << 2));
  *(int *)(parentFrame + -0x1a) = (int)*partEntry;
  *(int *)(parentFrame + -0x18) = (int)partEntry[1];
  *(int *)(parentFrame + -0x1e) = (int)partEntry[3];
  *(int *)(parentFrame + -0x1c) = (int)partEntry[2];
  MiniMapPlotAndStep();
  return;
}


// ===== BobsledPlayRun @ 000808da (CODE 8:0x8da) size=338 purge=4 storage=custom callers=[BobsledRun]
// proto: void BobsledPlayRun(Ptr parentFrame)  ret@<VOID>  params@[parentFrame=Stack[0x4]:4]

/* Lisa Pascal: callee pops 4 arg bytes */

void BobsledPlayRun(Ptr parentFrame)

{
  ulong uVar1;
  Point mouse;
  MoveActorFlags moveFlags [3];
  dword now;
  bool clockChanged;
  sdword playerOfs;
  int oldX;
  uchar *timeDigits;
  
  now = MacTraps::TickCount();
  *(dword *)(parentFrame + -8) = now;
  if (nextFrameTick <= *(long *)(parentFrame + -8)) {
    MacTraps::GetMouse(&mouse);
    *(short *)(parentFrame + -0x20) = mouse.h + -0x100;
    BobsledDrawFrame(*(sword *)(parentFrame + -0x1a),*(sword *)(parentFrame + -0x18),
                     *(int *)(parentFrame + -0x20) << 1);
    uVar1 = MacTraps::TickCount();
    *(ulong *)(parentFrame + -8) = uVar1;
    clockChanged = false;
    while (*(long *)(parentFrame + -4) < *(long *)(parentFrame + -8)) {
      playerOfs = (sdword)((char)curPlayer * 0x24);
      players[0].rec.name[playerOfs + -1] = players[0].rec.name[playerOfs + -1] + '\x01';
      clockChanged = true;
      if ('\t' < (char)players[0].rec.name[playerOfs + -1]) {
        players[0].rec.name[playerOfs + -1] = '\0';
        players[0].rec.name[playerOfs + -2] = players[0].rec.name[playerOfs + -2] + '\x01';
        if (';' < (char)players[0].rec.name[playerOfs + -2]) {
          players[0].rec.name[playerOfs + -2] = players[0].rec.name[playerOfs + -2] + 0xc4;
          players[0].rec.name[playerOfs + -3] = players[0].rec.name[playerOfs + -3] + '\x01';
        }
      }
      *(long *)(parentFrame + -4) = *(long *)(parentFrame + -4) + 6;
    }
    if (ev.bobsled.crashSide != BC_NONE) {
      timeDigits = players[0].rec.name + (long)((char)curPlayer * 0x24) + -4;
      timeDigits[0] = '\0';
      timeDigits[1] = 'c';
      timeDigits[2] = ';';
      timeDigits[3] = '\0';
    }
    if (clockChanged) {
      BobsledDrawHUD();
    }
    BobsledReadInput(parentFrame);
    do {
      oldX = player.x.pos._0_2_;
      if (*(long *)(parentFrame + -8) <= nextFrameTick) goto LAB_00080a0c;
      nextFrameTick = nextFrameTick + 1;
      moveFlags[0] = 0;
      jt_MoveActor(&player,moveFlags);
    } while (oldX == player.x.pos._0_2_);
    BobsledAdvanceFrame(parentFrame);
LAB_00080a0c:
    nextFrameTick = *(long *)(parentFrame + -8) + 1;
    if (player.x.vel == 0) {
      ev.bobsled.runOver = '\x01';
    }
  }
  return;
}


// ===== BobsledRun @ 00080a2c (CODE 8:0xa2c) size=146 purge=0 storage=custom callers=[BobsledMain]
// proto: void BobsledRun(void)  ret@<VOID>

/* Lisa Pascal: callee pops 0 arg bytes */

void BobsledRun(void)

{
  char runLocals [32];
  bool gotEvent;
  
  jt_ResetMouseStick();
  BobsledTrackSection(runLocals + 0x20);
  jt_WaitForStart();
  jt_ResetMouseStick();
  jt_PinMouseAroundCenter(0x12,1);
  nextFrameTick = MacTraps::TickCount();
  jt_PlaySound(2);
  do {
    gotEvent = jt_GetOSEvent(EVMASK_EVERY,&theEvent);
    if (((gotEvent) && ((theEvent.modifiers & 0x100U) != 0)) && ((theEvent.message & 0xffU) == 0x2e)
       ) {
      eventDone = '\x01';
    }
    ev.bobsled.runOver = eventDone;
    BobsledPlayRun(runLocals + 0x20);
  } while (ev.bobsled.runOver == '\0');
  return;
}


// ===== BobsledMain @ 00080abe (CODE 8:0xabe) size=46 purge=0 storage=custom callers=[RunState]
// proto: void BobsledMain(void)  ret@<VOID>

/* Lisa Pascal: callee pops 0 arg bytes */

void BobsledMain(void)

{
  eventDone = '\0';
  do {
    jt_LoadPicFile((Str255 *)"\vBobSled.pic");
    jt_BeginTurn();
    BobsledRun();
    jt_StopSound();
    jt_EndOfTurn();
  } while (eventDone == '\0');
  BobsledCleanup();
  return;
}


